import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_app/app_colors.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';

// ignore: unused_import
import 'package:my_app/cards/contact_screen.dart';
import 'package:my_app/login_user.dart';
import 'package:my_app/menu/about_us.dart';
import 'package:my_app/menu/change_password.dart';
import 'package:my_app/menu/contact_us.dart';
import 'package:my_app/menu/faqs.dart';
import 'package:my_app/menu/feedback.dart';
import 'package:my_app/menu/invite_friend.dart';
// import 'package:my_app/menu/logout.dart';
import 'package:my_app/menu/my_profile.dart';
import 'package:my_app/menu/promotion.dart';
import 'package:my_app/menu/terms_of_user.dart';

class NavigationMenu extends StatefulWidget {
  const NavigationMenu({super.key});
  Future<void> logOut() async {
    final sp = await SharedPreferences.getInstance();
    await sp.clear();
    await FirebaseAuth.instance.signOut();
  }

  @override
  State<NavigationMenu> createState() => _NavigationMenuState();
}

class _NavigationMenuState extends State<NavigationMenu> {
  String? fullName;
  String? email;
  Future<void> _loadData() async {
    final sp = await SharedPreferences.getInstance();
    setState(() {
      fullName = sp.getString('FULLName') ?? '';
      email = sp.getString('EMAIL') ?? '';
    });
  }
  @override
  void initState() {
    super.initState();
    _loadData();
  }
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          UserAccountsDrawerHeader(
            accountName: Text('$fullName'),
            accountEmail: Text('$email'),
            currentAccountPicture: CircleAvatar(
              radius: 30,
              child: Padding(
                padding: EdgeInsets.all(3.0),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/profile.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            decoration: BoxDecoration(color: AppColors.bgColor),
          ),
          ListTile(
            leading: Icon(Icons.account_circle),
            title: Text('About Us'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutUs()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.phone_in_talk),
            title: Text('Contact Us'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ContactUs()),
              );
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Promotions'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Promotion()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.question_mark_sharp),
            title: Text('FAQs'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Faqs()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.message),
            title: Text('Feedback'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Feedbacks()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.list_alt),
            title: Text('Terms of User'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TermsOfUser()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.share),
            title: Text('Invite Frinds'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => InviteFriend()),
              );
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.people),
            title: Text('My Profile'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyProfile()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.password),
            title: Text('Change Password'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ChangePassword()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text('Logout'),
                    content: const Text('Are you sure you want to logout?'),
                    actions: <Widget>[
                      TextButton(
                        child: const Text('Cancel'),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                      TextButton(
                        child: const Text('Logout'),
                        onPressed: () {
                          Navigator.of(context).pop();
                          Navigator.pop(context); // Close the drawer
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginUser(),
                            ),
                            (route) => false,
                          );
                        },
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}


  
