import 'package:flutter/material.dart';
import 'package:student_list/details.dart';
import 'package:student_list/student.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Home());
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Student> students = [
    Student(
      id: 1,
      name: "Akshay",
      course: "Flutter",
      email: "avs@gmail.com",
      profile_pic: "male_student.png",
    ),
    Student(
      id: 2,
      name: "Sameer",
      course: "Java",
      email: "sam@gmail.com",
      profile_pic: "male_student.png",
    ),
    Student(
      id: 3,
      name: "Pratiksha",
      course: "UI/UX design",
      email: "pratiksha@gmail.com",
      profile_pic: "female_student.png",
    ),
    Student(
      id: 4,
      name: "Meera",
      course: "C++",
      email: "meera@gmail.com",
      profile_pic: "female_student.png",
    ),
    Student(
      id: 5,
      name: "Pooja",
      course: "Javascript",
      email: "pooja@gmail.com",
      profile_pic: "female_student.png",
    ),
    Student(
      id: 6,
      name: "Latika",
      course: "React",
      email: "latika@gmail.com",
      profile_pic: "female_student.png",
    ),
    Student(
      id: 7,
      name: "Ankita",
      course: "Flutter",
      email: "ankita@gmail.com",
      profile_pic: "female_student.png",
    ),
    Student(
      id: 8,
      name: "Ashraf",
      course: "Flutter",
      email: "ashraf@gmail.com",
      profile_pic: "male_student.png",
    ),
    Student(
      id: 9,
      name: "Mahesh",
      course: "Javascript",
      email: "mahesh@gmail.com",
      profile_pic: "male_student.png",
    ),
    Student(
      id: 10,
      name: "Poonam",
      course: "Java",
      email: "poonam@gmail.com",
      profile_pic: "female_student.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student List", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          return Card(
            clipBehavior: Clip.hardEdge,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: ListTile(
              leading: Image.asset(
                "assets/images/${students[index].profile_pic}",
              ),
              title: Text(students[index].name.toString()),
              subtitle: Text(students[index].course.toString()),
              onTap: () async {
                dynamic result = await Navigator.push(context, MaterialPageRoute(builder: (context)=> Details(student: students[index])));
                if(result != null){
                  setState(() {
                    students.remove(result["id"]);
                  });
                }
                print("${students[index].id} : ${students[index].name}");
              },
            ),
          );
        },
      ),
    );
  }
}
