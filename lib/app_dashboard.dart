import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_app/app_colors.dart';
import 'package:my_app/cards/category_screen.dart';
import 'package:my_app/cards/contact_screen.dart';
import 'package:my_app/cards/group_screen.dart';
import 'package:my_app/cards/help_screen.dart';
import 'package:my_app/cards/my_order.dart';
import 'package:my_app/cards/product_screen.dart';
import 'package:my_app/cards/setting_screen.dart';
import 'package:my_app/cards/top_news.dart';
import 'package:my_app/menu/favorite_items.dart';
import 'package:my_app/menu/new_order.dart';
import 'package:my_app/menu/popular_items.dart';
import 'package:my_app/navigation_menu.dart';

class AppDashboard extends StatefulWidget {
  const AppDashboard({super.key});

  @override
  State<AppDashboard> createState() => _AppDashboardState();
}

class _AppDashboardState extends State<AppDashboard> {
  String? fullName;

  Future<void> _loadData() async {
    final sp = await SharedPreferences.getInstance();
    setState(() {
      fullName = sp.getString('FULLName') ?? '';
    });
  }

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  String msggreeting() {
    DateTime now = DateTime.now();
    int hour = now.hour;
    var smg = '';
    if (hour >= 1 && hour < 12) {
      smg = 'Good Morning';
    } else if (hour >= 12 && hour <= 16) {
      smg = 'Good Afternoon';
    } else {
      smg = 'Good Evening';
    }
    return smg;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BBU STORE'),
        actions: [
          PopupMenuButton<int>(
            itemBuilder:
                (context) => [
                  PopupMenuItem(
                    value: 1,
                    child: ListTile(
                      leading: Icon(Icons.add_shopping_cart),
                      title: Text('News Items'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 2,
                    child: ListTile(
                      leading: Icon(Icons.share),
                      title: Text('Popular Items'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 3,
                    child: ListTile(
                      leading: Icon(Icons.favorite, color: AppColors.red),
                      title: Text('Favorite Items'),
                    ),
                  ),
                ],
            onSelected: (value) {
              switch (value) {
                case 1:
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NewOrder()),
                  );
                  break;
                case 2:
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PopularItems(),
                    ),
                  );
                  break;
                case 3:
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FavoriteListPage(),
                    ),
                  );
                  break;
              }
            },
          ),
        ],
      ),
      drawer: NavigationMenu(),
      body: Container(
        color: AppColors.bgHome,
        child: Stack(
          children: <Widget>[
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.bgColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
            ),
            ListView(
              padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
              children: [
                Container(
                  height: 140,
                  margin: EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: Stack(
                      children: <Widget>[
                        Container(
                          margin: EdgeInsets.all(10),
                          child: Text(
                            msggreeting(),
                            style: TextStyle(
                              color: AppColors.bgColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.fromLTRB(10, 40, 10, 10),
                          child: Text('$fullName'),
                        ),
                        Positioned(
                          left: 10,
                          bottom: 10,
                          child: Row(
                            children: <Widget>[
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.bgColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6.0),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const MyOrder(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'My Order'.toUpperCase(),
                                  style: TextStyle(color: AppColors.white),
                                ),
                                // Action for the button},
                              ),
                              SizedBox(width: 10),
                              OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(color: AppColors.bgColor),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6.0),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const TopNews(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'Top News'.toUpperCase(),
                                  style: TextStyle(color: AppColors.bgColor),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: 10,
                          right: 10,
                          bottom: 10,

                          child: CircleAvatar(
                            radius: 30,
                            child: Padding(
                              padding: EdgeInsets.all(3.0),
                              child: ClipOval(
                                child: Image.asset('assets/images/profile.jpg'),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  children: <Widget>[
                    cardBox('Contacts', Icons.person),
                    cardBox('Groups', Icons.people),
                    cardBox('Products', Icons.shopping_cart),
                    cardBox('Categories', Icons.playlist_add_check),
                    cardBox('Help', Icons.question_mark),
                    cardBox('Setting', Icons.settings),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget cardBox(String title, IconData icon) {
    return SizedBox(
      child: Card(
        //  InkWell, InkResponse,
        child: InkWell(
          onTap: () {
            if (title == 'Contacts') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ContactScreen()),
              );
            } else if (title == 'Groups') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const GroupScreen()),
              );
            } else if (title == 'Products') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProductScreen()),
              );
            } else if (title == 'Categories') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CategoryScreen()),
              );
            } else if (title == 'Help') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HelpScreen()),
              );
            } else if (title == 'Setting') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingScreen()),
              );
            }
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(icon, size: 50, color: AppColors.bgColor),
              SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.bgColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
