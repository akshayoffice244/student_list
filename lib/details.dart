import 'package:flutter/material.dart';
import 'package:student_list/student.dart';

class Details extends StatelessWidget {
  final Student? student;

  Details({super.key, this.student});

  void deleteProfile(BuildContext context) {
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text("Are you sure?"),
        content: Text("Do you want to delete this profile?"),
        actions: [
          FilledButton(onPressed: (){
            Navigator.pop(context);
            Navigator.pop(context, {"id": student});
          }, child: Text("Yes")),

          FilledButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text("No")),
        ],

      );


    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Details", style: TextStyle(color: Colors.white)),
        leading: BackButton( color: Colors.white,),
        backgroundColor: Colors.lightBlueAccent,
        actions: [IconButton(onPressed: () {
          deleteProfile(context);
        }, icon: Icon(Icons.delete, color: Colors.grey[300],))],
      ),

      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, 20, 0, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.green,
                  child: CircleAvatar(
                 //   backgroundImage:  ,
                    radius: 47,
                    child: Image.asset("assets/images/${student?.profile_pic}"),
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Column(
                //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                    child: Text(
                      "${student?.name}",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                    child: Text(
                      "Roll no: ${student?.id}",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                    child: Text(
                      "Email: ${student?.email}",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
