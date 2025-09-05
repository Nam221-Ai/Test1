import 'package:flutter/material.dart';
import 'package:flutter_application_test/detail/detail.dart';
import 'package:flutter_application_test/detail/page.dart';
import 'package:flutter_application_test/screen/addform.dart';

class ItemPage extends StatefulWidget {
  const ItemPage({super.key});

  @override
  State<ItemPage> createState() => _ItemPageState();
}

class _ItemPageState extends State<ItemPage> {
  final categories = Category.values;

  List<ActivityDetail> _filteredByTab(int tabIndex) {
    final cat = categories[tabIndex];
    return cat.label == 'ทั้งหมด'
        ? activityList
        : activityList.where((e) => e.category == cat).toList();
  }

  Future<void> _goToAdd() async {
    final result = await Navigator.push<ActivityDetail>(
      context,
      MaterialPageRoute(builder: (_) => const AddItemPage()),
    );
    if (result != null) {
      setState(() {
        activityList.insert(0, result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('RMUTR Activities'),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: Container(
              color: const Color.fromARGB(255, 112, 93, 201), 
              child: TabBar(
                isScrollable: true,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                indicatorColor: Colors.white,
                tabs: categories.map((cat) {
                  return Tab(
                    icon: Icon(cat.icon),
                    text: cat.label,
                  );
                }).toList(),
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: List.generate(categories.length, (tabIndex) {
            final list = _filteredByTab(tabIndex);
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: list.length,
              itemBuilder: (context, i) {
                final activity = list[i];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(activity: activity),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 3,
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(
                            activity.imageUrl,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: 180,
                            errorBuilder: (c, e, s) => Container(
                              height: 180,
                              color: Colors.grey[300],
                              alignment: Alignment.center,
                              child: const Icon(Icons.image_not_supported),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  activity.title,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  activity.description,
                                  style: TextStyle(fontSize: 14),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Icon(activity.category.icon,
                                        size: 16, color: const Color.fromARGB(255, 33, 82, 243)),
                                    const SizedBox(width: 6),
                                    Text(
                                      activity.category.label,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    const Spacer(),
                                    Icon(Icons.calendar_today,
                                         size: 16, color: Color.fromARGB(255, 33, 82, 243)),
                                     const SizedBox(width: 6),
                                     Text(
                                       activity.dateTime,
                                       style: const TextStyle(fontSize: 12),
                                     )
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(Icons.location_on,
                                        size: 16, color:Color.fromARGB(255, 33, 82, 243)),
                                    const SizedBox(width: 6),
                                    Text(
                                      activity.location,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _goToAdd,
          backgroundColor: const Color.fromARGB(255, 202, 238, 255),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 6,
          child: const Icon(Icons.add, color: Color.fromARGB(255, 0, 58, 102), size: 25
          ),
        ),
      ),
    );
  }
}