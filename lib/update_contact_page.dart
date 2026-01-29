import 'package:flutter/material.dart';
import 'class/contact_class.dart';
class BuildUpdateContact extends StatefulWidget {
  final ContactModel contact;
  final Function(ContactModel) onUpdateContact;

  const BuildUpdateContact({
    Key? key,
    required this.contact,
    required this.onUpdateContact,
  }) : super(key: key);

  @override
  _BuildUpdateContactState createState() => _BuildUpdateContactState();
}

class _BuildUpdateContactState extends State<BuildUpdateContact> {
  final _formKey = GlobalKey<FormState>();
  late String editFirstName;
  late String editLastName;
  late String editPhoneNumber;

  @override
  void initState() {
    super.initState();
    final nameParts = widget.contact.name.split(' ');
    editFirstName = nameParts.first;
    editLastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';
    editPhoneNumber = widget.contact.num;
  }

  void _saveContact() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      String fullName = '$editFirstName $editLastName';
      widget.onUpdateContact(ContactModel(name: fullName, num: editPhoneNumber)); // Call the callback function
      Navigator.pop(context, ContactModel(name: fullName, num: editPhoneNumber));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Edit Contact', style: TextStyle(color: Colors.white54)),
          backgroundColor: Color(0xFF191C25),
          leading: IconButton(
            icon: Icon(Icons.close, color: Colors.white),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          actions: [
            TextButton(
              onPressed: _saveContact,
              child: Text("Save Changes", style: TextStyle(color: Colors.black54)),
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(Color(0xFFB5C5FF)),
              ),
            ),
            IconButton(
              icon: Icon(Icons.more_vert),
              onPressed: () {},
            ),
          ],
        ),
        backgroundColor: Color(0xFF191C25),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.person, color: Colors.white54),
                    SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        initialValue: editFirstName,
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'First Name',
                          labelStyle: TextStyle(color: Colors.white60, fontSize: 20.0),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a first name';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          editFirstName = value ?? '';
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Icon(Icons.person, color: Colors.white54),
                    SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        initialValue: editLastName,
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Surname',
                          labelStyle: TextStyle(color: Colors.white60, fontSize: 20.0),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a surname';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          editLastName = value ?? '';
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Icon(Icons.phone, color: Colors.white54),
                    SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        initialValue: editPhoneNumber,
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Phone Number',
                          labelStyle: TextStyle(color: Colors.white60, fontSize: 20.0),
                        ),
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a phone number';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          editPhoneNumber = value ?? '';
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
