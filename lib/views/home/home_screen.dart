import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final TextEditingController nameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  // CREATE
  Future<void> saveData(BuildContext context) async {
    if (nameController.text.isEmpty || emailController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    await FirebaseFirestore.instance.collection('users').add({
      'name': nameController.text.trim(),
      'email': emailController.text.trim(),
    });

    nameController.clear();
    emailController.clear();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('User Saved Successfully')));
  }

  // UPDATE
  Future<void> updateUser(String docId, String name, String email) async {
    await FirebaseFirestore.instance.collection('users').doc(docId).update({
      'name': name,
      'email': email,
    });
  }

  //DELETE
  Future<void> deleteUser(String docID) async {
    await FirebaseFirestore.instance.collection('users').doc(docID).delete();
  }

  // EDIT DIALOG
  void showEditDialog(
    BuildContext context,
    String docId,
    String currentName,
    String currentEmail,
  ) {
    final TextEditingController editNameController = TextEditingController(
      text: currentName,
    );

    final TextEditingController editEmailController = TextEditingController(
      text: currentEmail,
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit User'),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: editNameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: editEmailController,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () async {
                await updateUser(
                  docId,
                  editNameController.text.trim(),
                  editEmailController.text.trim(),
                );

                Navigator.pop(context);
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }

  void showDeleteDialog(BuildContext context, String docID) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Delete User'),
          content: Text('Are you sure you want to delete this user?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () async {
                await deleteUser(docID);
                Navigator.pop(context);
              },
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade300,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Center(
          child: const Text(
            'FairShare',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
           Card(
             elevation: 8,
             shape: RoundedRectangleBorder(
               borderRadius: BorderRadius.circular(15),
             ),
             child: Padding(
                 padding: EdgeInsets.all(20),

               child: Column(
                 children: [
                   TextField(
                     controller: nameController,
                     decoration: InputDecoration(
                       labelText:'Name',
                       border: OutlineInputBorder(),
                     ),
                   ),
                   SizedBox(height: 15),

                   TextField(
                     controller: emailController,
                     decoration: InputDecoration(
                       labelText: 'Email',
                       border: OutlineInputBorder(),
                     ),
                   ),

                   SizedBox(height: 15),

                   SizedBox(width: double.infinity,
                     height: 50,
                     child: ElevatedButton (onPressed: () => saveData(context),
                         style: ElevatedButton.styleFrom(
                           backgroundColor: Colors.teal.shade400,
                           foregroundColor: Colors.white,
                         ),
                         child: Text('Save User')),
                   )
                 ],
               ),
             ),
           ),


            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .snapshots(),

                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text('No Users Found'));
                  }

                  final users = snapshot.data!.docs;

                  return ListView.builder(
                    itemCount: users.length,

                    itemBuilder: (context, index) {
                      final user = users[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 5),

                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(
                              user['name'].toString().isNotEmpty
                                  ? user['name'][0].toUpperCase()
                                  : '?',
                            ),
                          ),

                          title: Text(user['name']),
                          subtitle: Text(user['email']),

                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  showEditDialog(
                                    context,
                                    user.id,
                                    user['name'],
                                    user['email'],
                                  );
                                },
                                icon: Icon(Icons.edit, color: Colors.blue),
                              ),
                              IconButton(
                                onPressed: () {
                                  showDeleteDialog(context, user.id);
                                },
                                icon: Icon(Icons.delete, color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
