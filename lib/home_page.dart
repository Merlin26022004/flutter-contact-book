import 'package:contactapp/widgets/build_create_cont_widget.dart';
import 'package:contactapp/widgets/build_dial_pad_widget.dart';
import 'package:contactapp/widgets/build_search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:contactapp/class/contact_class.dart';
import 'package:contactapp/view_contact_page.dart';

import 'favourites_page.dart';
import 'new_contact_page.dart'; // Import BuildViewContactWidget

class Homepage extends StatefulWidget {
  const Homepage({Key? key, required this.text}) : super(key: key);

  final String? text;

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<ContactModel> callList = [
    ContactModel(name: "Merlin", num: '9768554774'),
    ContactModel(name: "Merin", num: '54846447544'),
    ContactModel(name: "Merisha", num: '9953784053'),
    ContactModel(name: "Ann", num: '497546589'),
    ContactModel(name: "Luiz", num: '8894671207'),
    ContactModel(name: "Ava", num: '7678660123'),
    ContactModel(name: "Clara", num: '9809754585'),
    ContactModel(name: "Lawrence", num: '9712094385'),
    ContactModel(name: "Theertha", num: '9912094385'),
    ContactModel(name: "Natasha", num: '8912094385'),
    ContactModel(name: "Avin", num: '9912844385'),
    ContactModel(name: "Nora", num: '9012670085'),
  ];

  List<bool> starredStatus = List.generate(12, (index) => false);

  late List<String> starredContactNames;

  int _selectedIndex = 2; // Default to the Contacts tab

  @override
  void initState() {
    super.initState();
    starredContactNames = [];
    for (int i = 0; i < callList.length; i++) {
      if (starredStatus[i]) {
        starredContactNames.add(callList[i].name);
      }
    }
  }

  void _updateContact(ContactModel updatedContact) {
    setState(() {
      int index = callList.indexWhere((contact) => contact.name == updatedContact.name);
      if (index != -1) {
        callList[index] = updatedContact;
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 0) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BuildFavWidget(
            callList: callList,
            starredStatus: starredStatus,
            starredContactNames: starredContactNames,
          ),
        ),
      );
    } else if (index == 1) {
      // Handle 'Recent' tab tap
    } else if (index == 2) {
      // Handle 'Contacts' tab tap
    }
  }

  void _deleteContact(ContactModel contact) {
    setState(() {
      int index = callList.indexOf(contact);
      if (index != -1) {
        callList.removeAt(index);
        starredStatus.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    callList.sort((a, b) => a.name.compareTo(b.name));
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xFF191C25),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  // Search bar
                  BuildSearchBarWidget(),
                  // Create new contact button
                  TextButton(
                    onPressed: () async {
                      final newContact = await Navigator.push<ContactModel>(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BuildContactWidget(),
                        ),
                      );
                      if (newContact != null) {
                        setState(() {
                          callList.add(newContact);
                          starredStatus.add(
                              false); // Add a corresponding false value for the new contact
                        });
                      }
                    },
                    style: ButtonStyle(
                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0),
                        ),
                      ),
                    ),
                    child: BuildCreateContactWidget(),
                  ),
                  // Contacts list
                  ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: callList.length,
                    itemBuilder: (context, index) {
                      String contactName = callList[index].name;
                      return InkWell(
                        onTap: () async {
                          final updatedContact = await Navigator.push<ContactModel>(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BuildViewContactWidget(
                                contact: callList[index],
                                isStarred: starredStatus[index],
                                onStarChanged: (bool isStarred) {
                                  setState(() {
                                    starredStatus[index] = isStarred;
                                  });
                                },
                                onDelete: () {
                                  _deleteContact(callList[index]);
                                  Navigator.pop(context); // Return to previous screen after deletion
                                },
                                onUpdateContact: _updateContact, // Pass the update function here
                              ),
                            ),
                          );
                          if (updatedContact != null) {
                            _updateContact(updatedContact);
                          }
                        },
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(contactName[0]),
                          ),
                          title: Text(
                            contactName,
                            style: TextStyle(color: Colors.white54),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 100), // Extra space at the bottom
                ],
              ),
            ),
            // Dial pad button
            Positioned(
              right: 16,
              bottom: 16,
              child: BuildTextButtonWidget(),
            ),
          ],
        ),
        bottomNavigationBar: Container(
          height: 97,
          color: Color(0xFF2A2D3C),
          child: BottomNavigationBar(
            items: const [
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
            currentIndex: _selectedIndex,
            selectedItemColor: Color(0xFFB5C5FF),
            unselectedItemColor: Colors.grey,
            backgroundColor: Colors.transparent,
            elevation: 0,
            onTap: _onItemTapped,
          ),
        ),
      ),
    );
  }
}
