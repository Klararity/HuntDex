import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/monster.dart';
import '../model/wishlist_item.dart';
import '../service/api_service.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  List<WishlistItem> _wishlist = [];
  List<Monster> _availableMonsters = dummyMonsters;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadWishlist();
    _fetchMonsters();
  }

  Future<void> _loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedData = prefs.getString('saved_wishlist');
    if (savedData != null && savedData.isNotEmpty) {
      try {
        final List<dynamic> decoded = jsonDecode(savedData);
        if (mounted) {
          setState(() {
            _wishlist = decoded.map((item) => WishlistItem.fromJson(item)).toList();
            _isLoading = false;
          });
        }
        return;
      } catch (e) {
        debugPrint('Error decode wishlist: $e');
      }
    }

    if (mounted) {
      setState(() {
        _wishlist = [];
        _isLoading = false;
      });
      _saveWishlist();
    }
  }

  Future<void> _saveWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded =
        jsonEncode(_wishlist.map((item) => item.toJson()).toList());
    await prefs.setString('saved_wishlist', encoded);
  }

  Future<void> _fetchMonsters() async {
    try {
      final monsters = await ApiService().getMonsters();
      if (mounted && monsters.isNotEmpty) {
        setState(() {
          _availableMonsters = monsters;
        });
      }
    } catch (e) {
      debugPrint('Error fetch monsters for wishlist: $e');
    }
  }

  Map<String, String> _getMaterialsMap(Monster monster) {
    Map<String, String> results = {};
    List<String> parts = monster.rewards.split(',');

    String current = '';
    for (String part in parts) {
      if (current.isEmpty) {
        current = part.trim();
      } else {
        current += ', ${part.trim()}';
      }

      int openCount = '('.allMatches(current).length;
      int closeCount = ')'.allMatches(current).length;

      if (openCount == closeCount) {
        if (current.contains('(') && current.endsWith(')')) {
          int openIndex = current.indexOf('(');
          String name = current.substring(0, openIndex).trim();
          String condition =
              current.substring(openIndex + 1, current.length - 1).trim();
          results[name] = condition;
        } else {
          results[current] = 'Target Reward';
        }
        current = '';
      }
    }

    if (results.isEmpty) {
      results['${monster.name} Material'] = 'Target Reward';
    }

    return results;
  }

  void _showAddMaterialDialog() {
    if (_availableMonsters.isEmpty) return;

    Monster selectedMonster = _availableMonsters.first;
    Map<String, String> materialMap = _getMaterialsMap(selectedMonster);
    String selectedMaterial = materialMap.keys.first;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            String currentCondition =
                materialMap[selectedMaterial] ?? 'Target Reward';

            return AlertDialog(
              backgroundColor: const Color(0xFF1A1A1A),
              title: const Text(
                'Add Target Material',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Select Monster:',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<Monster>(
                        value: selectedMonster,
                        isExpanded: true,
                        dropdownColor: const Color(0xFF2A2A2A),
                        style: const TextStyle(color: Colors.white),
                        items: _availableMonsters.map((monster) {
                          return DropdownMenuItem<Monster>(
                            value: monster,
                            child: Text(
                              monster.name,
                              style: const TextStyle(color: Colors.white),
                            ),
                          );
                        }).toList(),
                        onChanged: (Monster? newMonster) {
                          if (newMonster != null) {
                            setDialogState(() {
                              selectedMonster = newMonster;
                              materialMap = _getMaterialsMap(newMonster);
                              selectedMaterial = materialMap.keys.first;
                            });
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Select Target Material:',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: materialMap.containsKey(selectedMaterial)
                            ? selectedMaterial
                            : materialMap.keys.first,
                        isExpanded: true,
                        dropdownColor: const Color(0xFF2A2A2A),
                        style: const TextStyle(color: Colors.white),
                        items: materialMap.keys.map((mat) {
                          return DropdownMenuItem<String>(
                            value: mat,
                            child: Text(
                              mat,
                              style: const TextStyle(color: Colors.white),
                            ),
                          );
                        }).toList(),
                        onChanged: (String? newMaterial) {
                          if (newMaterial != null) {
                            setDialogState(() {
                              selectedMaterial = newMaterial;
                            });
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Condition: $currentCondition',
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child:
                      const Text('Cancel', style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () {
                    setState(() {
                      _wishlist.add(
                        WishlistItem(
                          monsterName: selectedMonster.name,
                          materialName: selectedMaterial,
                          condition: currentCondition,
                          isCompleted: false,
                        ),
                      );
                    });
                    _saveWishlist();
                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showDeleteConfirm(WishlistItem item) {
    showDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1A1A1A),
          title: const Text(
            'Delete Material',
            style: TextStyle(color: Colors.white)
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel',
              style: TextStyle(color: Colors.white)),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _wishlist.remove(item);
                  });
                  _saveWishlist();
                  Navigator.pop(context);
                },
                child: const Text('Delete', 
                style: TextStyle(color: Colors.white)
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0D0D),
        elevation: 0,
        titleSpacing: 16,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.asset(
                'assets/images/icon/HuntDex.png',
                width: 24,
                height: 24,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'HuntDex',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text(
              'Material Wishlist',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              height: 1,
              color: Colors.white60,
            ),
            const SizedBox(height: 16),
            if (_isLoading)
              const Expanded(
                child: Center(
                  child: CircularProgressIndicator(color: Colors.orange),
                ),
              )
            else if (_wishlist.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Text(
                    'No target materials yet.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: _wishlist.length,
                  itemBuilder: (context, index) {
                    final item = _wishlist[index];
                    return Card(
                      color: const Color(0xFF141414),
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF141414),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: Row(
                          children: [
                            Checkbox(
                              value: item.isCompleted,
                              activeColor: Colors.orange,
                              onChanged: (bool? value) {
                                setState(() {
                                  item.isCompleted = value ?? false;
                                });
                                _saveWishlist();
                              },
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.monsterName,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Text(
                                    item.materialName,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: item.isCompleted
                                          ? Colors.grey
                                          : Colors.white,
                                    ),
                                  ),
                                  Text(
                                    'Condition: ${item.condition}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.grey,
                                size: 20,
                              ),
                              onPressed: () => _showDeleteConfirm(item),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'fab_wishlist',
        backgroundColor: Colors.orange,
        onPressed: _showAddMaterialDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
