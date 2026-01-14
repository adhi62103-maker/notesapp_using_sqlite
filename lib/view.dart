import 'package:flutter/material.dart';
import 'package:notesapp_using_srlite/dbhelper.dart';

class Viewnote extends StatefulWidget {
  Viewnote({super.key});

  @override
  State<Viewnote> createState() => _ViewnoteState();
}

class _ViewnoteState extends State<Viewnote> {
  List<Map<String, dynamic>> notes = [];

  TextEditingController textcontroller = TextEditingController();

  TextEditingController descriptioncontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
    loaddata();
  }

  void loaddata() async {
    final data = await DBHelper.instence.getnotes();
    setState(() {
      notes = data;
    });
  }

  void opendialogue({Map<String, dynamic>? note}) {
    if (note != null) {
      textcontroller.text = note['title'];
      descriptioncontroller.text = note['descrption'];
    } else {
      textcontroller.clear();
      descriptioncontroller.clear();
    }
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            note == null ? "Add Note" : "Edit Note",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Divider(color: Colors.grey),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Text",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextField(
                      controller: textcontroller,
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                      autocorrect: false,
                    ),
                    Text(
                      "Description",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextField(
                      controller: descriptioncontroller,
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                      autocorrect: false,
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
              Divider(color: Colors.grey),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Cancel",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(3),
                ),
              ),
              onPressed: () async {
                if (note == null) {
                  await DBHelper.instence.insertnote(
                    textcontroller.text,
                    descriptioncontroller.text,
                  );
                } else {
                  await DBHelper.instence.updatenote(
                    note['id'] as int,
                    textcontroller.text,
                    descriptioncontroller.text,
                  );
                }
                Navigator.pop(context);
                loaddata();
              },
              child: Text(
                "Save",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
        onPressed: () {
          opendialogue();
        },
      ),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: Icon(Icons.menu),
        title: Text(
          "SQLite",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              notes[index]['title'],
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            subtitle: Text(
              notes[index]['descrption'],
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    opendialogue(note: notes[index]);
                  },
                  icon: Icon(Icons.edit, color: Colors.grey),
                ),
                SizedBox(width: 4),
                IconButton(
                  onPressed: () {
                    DBHelper.instence.deletenote(notes[index]['id'] as int);
                    loaddata();
                  },
                  icon: Icon(Icons.delete, color: Colors.grey),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
