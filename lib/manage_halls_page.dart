import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManageHallsPage extends StatelessWidget {
  const ManageHallsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Halls"), actions: [
        IconButton(icon: const Icon(Icons.add), onPressed: () => _showDialog(context))
      ]),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('halls').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const CircularProgressIndicator();
          return ListView(
            children: snapshot.data!.docs.map((doc) {
              return ListTile(
                title: Text(doc['name']),
                subtitle: Text("RM ${doc['price']}"),
                trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => doc.reference.delete()),
                onTap: () => _showDialog(context, doc: doc),
              );
            }).toList(),
          );
        },
      ),
    );
  }

  void _showDialog(BuildContext context, {DocumentSnapshot? doc}) {
    final name = TextEditingController(text: doc != null ? doc['name'] : "");
    final price = TextEditingController(text: doc != null ? doc['price'].toString() : "");

    showDialog(context: context, builder: (c) => AlertDialog(
      title: Text(doc == null ? "Add Hall" : "Edit Hall"),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: name, decoration: const InputDecoration(labelText: "Name")),
        TextField(controller: price, decoration: const InputDecoration(labelText: "Price")),
      ]),
      actions: [
        ElevatedButton(onPressed: () {
          final data = {'name': name.text, 'price': int.parse(price.text)};
          doc == null
              ? FirebaseFirestore.instance.collection('halls').add(data)
              : doc.reference.update(data);
          Navigator.pop(c);
        }, child: const Text("Save"))
      ],
    ));
  }
}