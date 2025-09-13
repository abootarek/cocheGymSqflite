
import 'package:fitness_time/core/db/db_helper.dart';
import 'package:fitness_time/core/theming/style_app.dart';
import 'package:fitness_time/featuers/home/data/model/home_screen.dart';
import 'package:fitness_time/featuers/home/ui/screen/add_subscribe_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final db = DataBaseHelper.dataBaseHelper;
  List<SubscriptionModel> subscriptions = [];
  List<SubscriptionModel> filteredSubscriptions = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  fetchData() async {
    final data = await db.getAllSubscriptions();
    setState(() {
      subscriptions = data;
      filteredSubscriptions = data;
    });
  }

  void searchSubscription(String query) {
    final results = subscriptions.where((sub) {
      return sub.name.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredSubscriptions = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.teal,
        title: TextField(
          controller: searchController,
          decoration: const InputDecoration(
            hintText: "🔍 ابحث باسم المشترك...",
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.white70),
          ),
          style: TextStyles.font18White,
          onChanged: searchSubscription,
        ),
      ),
      body: filteredSubscriptions.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon(Icons.people_alt_outlined, size: 80, color: Colors.grey),
                  SizedBox(height: 10),
                  Lottie.asset(
                    'assets/lottie/no_fount_search.json',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  Text(
                    "لا يوجد مشتركات",
                    style: TextStyles.font18DarkBlack,
                  ),
                ],
              ),
            )
          : ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
              itemCount: filteredSubscriptions.length,
              itemBuilder: (context, index) {
                final sub = filteredSubscriptions[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      title: Text(
                        sub.name,
                        style: TextStyles.font18DarkBlack,
                      ),
                      subtitle: Padding(
                        padding: EdgeInsets.only(top: 6),
                        child: Text(
                          "📅 من: ${sub.startDate} ⬅️ إلى: ${sub.endDate}\n💰 السعر: ${sub.price}",
                          style: TextStyles.font14DarkBlackSemiBold,
                        ),
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) async {
                          if (value == 'edit') {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    AddSubscriptionPage(subscription: sub),
                              ),
                            );
                            if (result == true) {
                              fetchData();
                            }
                          } else if (value == 'delete') {
                            await db.deleteOneSubscription(sub.id!);
                            fetchData();
                          }
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 'edit',
                            child: Text('✏️ تعديل',
                                style: TextStyles.font18DarkBlack),
                          ),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text('🗑️ حذف',
                                style: TextStyles.font18DarkBlack),
                          ),
                        ],
                      ),
                      leading: CircleAvatar(
                        backgroundColor: Colors.teal,
                        child: Text(
                          sub.name.substring(0, 1).toUpperCase(),
                          style: TextStyles.font18White,
                        ),
                      )),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.teal,
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddSubscriptionPage(),
            ),
          );
          if (result == true) {
            fetchData();
          }
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text("إضافة مشترك", style: TextStyles.font18White),
      ),
    );
  }
}
