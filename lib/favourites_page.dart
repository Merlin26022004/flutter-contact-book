import 'package:flutter/material.dart';
import 'package:contactapp/class/contact_class.dart';
import 'home_page.dart';

class BuildFavWidget extends StatelessWidget {
  final List<ContactModel> callList;
  final List<bool> starredStatus;
  final List<String> starredContactNames;

  const BuildFavWidget({
    Key? key,
    required this.callList,
    required this.starredStatus,
    required this.starredContactNames,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Filter callList based on starredStatus
    List<ContactModel> starredContacts = [];
    for (int i = 0; i < callList.length; i++) {
      if (starredStatus[i]) {
        starredContacts.add(callList[i]);
      }
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xFF191C25), // Background color
        body: Stack(
          children: [
            Column(
              children: [
                // Search bar
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SizedBox(
                    height: 50,
                    width: 400,
                    child: Container(
                      child: TextField(
                        style: TextStyle(color: Colors.blueGrey),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xFF2A2D3C),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(60.0),
                            borderSide: BorderSide.none,
                          ),
                          hintText: "Search contacts",
                          hintStyle: TextStyle(
                            height: 1,
                            color: Color(0xffb2b2b2),
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.5,
                          ),
                          prefixIcon:
                          Icon(Icons.search, color: Color(0xFFA9ACBB)),
                          suffixIcon: Container(
                            width: 80,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.mic_none, color: Color(0xFFA9ACBB)),
                                SizedBox(width: 15),
                                Icon(Icons.more_vert, color: Color(0xFFA9ACBB)),
                                SizedBox(width: 15),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    children: [
                      Text(
                        "Favourites",
                        style: TextStyle(color: Colors.white54, fontSize: 20),
                      ),
                      Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Add",
                          style:
                          TextStyle(color: Color(0xFFB5C5FF), fontSize: 18),
                        ),
                      )
                    ],
                  ),
                ),
                // List of starred contacts
                Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: starredContacts.length,
                    itemBuilder: (context, index) {
                      ContactModel contact = starredContacts[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 16.0),
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 50.0,
                              child: Text(contact.name[0]),
                            ),
                            SizedBox(width: 16.0),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(contact.name,
                                    style: TextStyle(color: Colors.white)),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            // Bottom navigation bar
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 97,
                color: Color(0xFF2A2D3C),
                child: BottomNavigationBar(
                  items: [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.star_border),
                      label: 'Favourites',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.access_time_outlined),
                      label: 'Recent',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.people_alt),
                      label: 'Contacts',
                    ),
                  ],
                  selectedItemColor: Color(0xFFB5C5FF),
                  unselectedItemColor: Colors.grey,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  onTap: (index) {
                    if (index == 2) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Homepage(
                            text: null,
                          ),
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
