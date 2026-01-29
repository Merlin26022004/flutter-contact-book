import 'package:flutter/material.dart';
import 'class/contact_class.dart';
import 'update_contact_page.dart';

class BuildViewContactWidget extends StatefulWidget {
  final ContactModel contact;
  final bool isStarred;
  final Function(bool) onStarChanged;
  final Function() onDelete;
  final Function(ContactModel) onUpdateContact;

  const BuildViewContactWidget({
    Key? key,
    required this.contact,
    required this.isStarred,
    required this.onStarChanged,
    required this.onDelete,
    required this.onUpdateContact,
  }) : super(key: key);

  @override
  _BuildViewContactWidgetState createState() => _BuildViewContactWidgetState();
}

class _BuildViewContactWidgetState extends State<BuildViewContactWidget> {
  late ContactModel contact;

  @override
  void initState() {
    super.initState();
    contact = widget.contact;
  }

  void _updateContact(ContactModel updatedContact) {
    setState(() {
      contact = updatedContact;
    });
    widget.onUpdateContact(updatedContact);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xFF10121E),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white54),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Spacer(),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.white54),
                      onPressed: () {
                        showDialog<String>(
                          context: context,
                          builder: (BuildContext context) => AlertDialog(
                            backgroundColor: Color(0xFF262A36),
                            title: const Text('Delete contact?',
                                style: TextStyle(color: Colors.white)),
                            content: const Text(
                                'Are you sure you want to delete this contact? Contacts will be moved to the Bin.',
                                style: TextStyle(color: Colors.white)),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () => Navigator.pop(context, 'Cancel'),
                                child: const Text('Cancel',
                                    style: TextStyle(color: Color(0xFFBEC8EC))),
                              ),
                              TextButton(
                                onPressed: () {
                                  widget.onDelete();
                                  Navigator.pop(context, 'OK');
                                },
                                child: const Text('OK',
                                    style: TextStyle(color: Color(0xFFBEC8EC))),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.edit_outlined, color: Colors.white54),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BuildUpdateContact(
                              contact: contact,
                              onUpdateContact: _updateContact,
                            ),
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: Icon(
                        widget.isStarred ? Icons.star : Icons.star_border,
                        color: Colors.white54,
                      ),
                      onPressed: () {
                        widget.onStarChanged(!widget.isStarred);
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.more_vert, color: Colors.white54),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: CircleAvatar(
                  radius: 90,
                  backgroundColor: Colors.teal,
                  child: CircleAvatar(
                    radius: 100,
                    child: Text(
                      contact.name[0],
                      style: TextStyle(fontSize: 100, color: Colors.white),
                    ),
                  ),
                ),
              ),
              Text(
                contact.name,
                style: TextStyle(color: Colors.white, fontSize: 30),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFF444363),
                    child: Icon(Icons.call_outlined,
                        size: 30, color: Colors.white),
                  ),
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFF444363),
                    child: Icon(Icons.message_outlined,
                        size: 30, color: Colors.white),
                  ),
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFF444363),
                    child: Icon(Icons.videocam_outlined,
                        size: 30, color: Colors.white),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height / 4.5,
                  decoration: BoxDecoration(
                    color: Color(0xFF181A27),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Contacts info",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.call_outlined,
                                color: Colors.white, size: 25),
                            SizedBox(width: 10),
                            Text(
                              contact.num,
                              style: TextStyle(color: Colors.white, fontSize: 18),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
