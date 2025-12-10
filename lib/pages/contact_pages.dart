import 'package:flutter/material.dart';

import 'package:api/services/contact_services.dart';

class ContactPages extends StatefulWidget {
  const ContactPages({super.key});
  @override
  State<ContactPages> createState() => _ContactPagesState();
}

class _ContactPagesState extends State<ContactPages> {
  final api = ApiService();
  
   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Users")),
      body: FutureBuilder(
        future: api.getUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final users = snapshot.data!;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, i) {
              return ListTile(
                title: Text(users[i].name),
                subtitle: Text(users[i].email),
              );
            },
          );
        },
      ),
    );
  }
}
