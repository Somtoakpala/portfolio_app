import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:portfolio_app/models/theme_swamp.dart';
import 'package:provider/provider.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Drawer(
        backgroundColor: themeProvider.themeData.scaffoldBackgroundColor,
        /* surfaceTintColor: themeProvider.themeData.scaffoldBackgroundColor, */
      child: ListView(
        padding: EdgeInsets.symmetric(vertical: 40, horizontal: 10),
        children: [
      Center(child: Text("Color Mode".toUpperCase())),
      CupertinoSwitch(value: themeProvider.isDarkMode , onChanged:(bool change){
      themeProvider.toggleTheme();
      
      },
       activeTrackColor: Theme.of(context).colorScheme.onSurface,),

          // Payment
          ListTile(
            leading: const Icon(Icons.account_balance_wallet_outlined),
            title: const Text("About"),
            onTap: () {
              Navigator.pushNamed(context, "/about");


            },
          ),

          
          // My Rides
          ListTile(
            leading: const Icon(Icons.event_note_outlined),
            title: const Text("Skills"),
            onTap: () {
Navigator.pushNamed(context, "/skills");

            },
          ),

          // Safety
          ListTile(
            leading: const Icon(Icons.shield_outlined),
            title: const Text("Contact"),
            onTap: () {
Navigator.pushNamed(context, "/contact");

            },
          ),

         

             /* Center(child: Text("Color Mode".toUpperCase())),
      CupertinoSwitch(value: themeProvider.isDarkMode , onChanged:(bool change){
      themeProvider.toggleTheme();
      
      },
       activeTrackColor: Theme.of(context).colorScheme.onSurface,), */
        ],
      ),
    );
  }
}
