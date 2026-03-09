import 'package:e_vidhya/cubit/states.dart';
import 'package:e_vidhya/cubit/working.dart';
import 'package:e_vidhya/services/student_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ManageStudents extends StatefulWidget {
  const ManageStudents({super.key});

  @override
  State<ManageStudents> createState() => _ManageStudentsState();
}

class _ManageStudentsState extends State<ManageStudents> {
  final StudentService _studentService = StudentService();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneNoController = TextEditingController();
  final TextEditingController courseController = TextEditingController();
  final TextEditingController classController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  bool isLoading = true;
  bool _enabled = true;

  List<Student> students = [];

  @override
  void initState() {
    super.initState();
    loadStudents();
    BlocProvider.of<CubitWorking>(context).getData();
  }

  Future<void> loadStudents() async {
    final data = await _studentService.getStudents();
    setState(() {
      students = data;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneNoController.dispose();
    courseController.dispose();
    classController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: BlocBuilder<CubitWorking, AllSatates>(
          builder: (context, state) {
            if (state is LoadedState) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Card(
                      color: Colors.grey.shade200,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: IconButton(
                                  onPressed: () {
                                    Future<void> loadStudents({
                                      bool sort = false,
                                    }) async {
                                      final data = await _studentService
                                          .getStudents(sortByName: sort);
                                      setState(() {
                                        students = data;
                                      });
                                    }

                                    loadStudents(sort: true);
                                  },
                                  icon: Row(
                                    children: [
                                      Icon(Icons.sort_outlined),
                                      Text(
                                        "(A-Z)",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Expanded(child: Container()),
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: IconButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (contextDialog) => AlertDialog(
                                        title: Text("Add Your Student"),
                                        content: SizedBox(
                                          height: size.height * 0.5,
                                          width: size.width * 0.9,
                                          child: ListView(
                                            children: [
                                              TextFormField(
                                                keyboardType:
                                                    TextInputType.text,
                                                controller: nameController,
                                                decoration: InputDecoration(
                                                  labelText: "Name of Student",
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                  prefixIcon: Icon(
                                                    Icons.person,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 20),
                                              TextFormField(
                                                keyboardType:
                                                    TextInputType.text,
                                                controller: phoneNoController,
                                                decoration: InputDecoration(
                                                  labelText:
                                                      "Contact number of Student",
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                  prefixIcon: Icon(Icons.phone),
                                                ),
                                              ),
                                              SizedBox(height: 20),
                                              TextFormField(
                                                keyboardType:
                                                    TextInputType.text,
                                                controller: courseController,
                                                decoration: InputDecoration(
                                                  labelText: "Class of Student",
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                  prefixIcon: Icon(Icons.edit),
                                                ),
                                              ),
                                              SizedBox(height: 20),
                                              TextFormField(
                                                keyboardType:
                                                    TextInputType.text,
                                                controller: classController,
                                                decoration: InputDecoration(
                                                  labelText: "Class of Student",
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                  prefixIcon: Icon(
                                                    Icons.class_,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 20),
                                              TextFormField(
                                                keyboardType:
                                                    TextInputType.text,
                                                controller: emailController,
                                                decoration: InputDecoration(
                                                  labelText: "Email of Student",
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                  prefixIcon: Icon(Icons.email),
                                                ),
                                              ),
                                              SizedBox(
                                                height: size.height * 0.03,
                                              ),
                                              ElevatedButton(
                                                onPressed: () async {
                                                  final name = nameController
                                                      .text
                                                      .trim();
                                                  final phone = int.tryParse(
                                                    phoneNoController.text
                                                        .trim(),
                                                  );
                                                  final course =
                                                      courseController.text
                                                          .trim();
                                                  final classValue =
                                                      int.tryParse(
                                                        classController.text
                                                            .trim(),
                                                      );
                                                  final email = emailController
                                                      .text
                                                      .trim();
                                                  if (name.isEmpty ||
                                                      phone == null ||
                                                      classValue == null ||
                                                      course.isEmpty ||
                                                      email.isEmpty) {
                                                    ScaffoldMessenger.of(
                                                      this.context,
                                                    ).showSnackBar(
                                                      const SnackBar(
                                                        content: Text(
                                                          "Please enter valid details",
                                                        ),
                                                      ),
                                                    );
                                                    return;
                                                  }

                                                  final newStudent = Student(
                                                    id: "",
                                                    name: name,
                                                    phoneNo: phone,
                                                    enrolledDate:
                                                        DateTime.now(),
                                                    // or keep old
                                                    email: email,
                                                    studentClass: classValue,
                                                    course: course,
                                                    fee: 0,
                                                  );
                                                  await _studentService
                                                      .addStudent(newStudent);
                                                  if (!context.mounted) return;
                                                  Navigator.pop(context);
                                                  await loadStudents();
                                                },
                                                child: Text("Submit details"),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                  icon: Row(
                                    children: [
                                      Icon(CupertinoIcons.person),
                                      Text(
                                        "add",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Expanded(child: Container()),
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: IconButton(
                                  onPressed: () {
                                    Future<void> loadStudentsByCourse() async {
                                      final data = await _studentService
                                          .getStudentsSortedByCourse(
                                            ascending: true,
                                          );

                                      setState(() {
                                        students = data;
                                      });
                                    }

                                    loadStudentsByCourse();
                                  },
                                  icon: Row(
                                    children: [
                                      Icon(Icons.sort_outlined),
                                      Text(
                                        "course",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Expanded(child: Container()),
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: IconButton(
                                  onPressed: () {
                                    Future<void> loadStudentsByClass() async {
                                      final data = await _studentService
                                          .getStudentsSortedByClass(
                                            highestFirst: true,
                                          );
                                      setState(() {
                                        students = data;
                                      });
                                    }

                                    loadStudentsByClass();
                                  },
                                  icon: Row(
                                    children: [
                                      Icon(Icons.sort_outlined),
                                      Text(
                                        "class",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyMedium,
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
                    Expanded(
                      child: ListView.separated(
                        separatorBuilder: (context, _) {
                          return SizedBox(height: 5);
                        },
                        itemCount: students.length,
                        itemBuilder: (context, index) {
                          final student = students[index];
                          return GestureDetector(
                            onLongPress: () {
                              showDialog(
                                context: context,
                                builder: (context) => SizedBox(
                                  width: size.width * 0.9,
                                  child: Container(
                                    child: AlertDialog(
                                      title: Text("Details of ${student.name}"),
                                      content: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Row(
                                            children: [
                                              Text("Name"),
                                              Expanded(child: Container()),
                                              Text(student.name),
                                            ],
                                          ),
                                          SizedBox(height: size.height * 0.01),
                                          Row(
                                            children: [
                                              Text("Class"),
                                              Expanded(child: Container()),
                                              Text(
                                                student.studentClass.toString(),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: size.height * 0.01),
                                          Row(
                                            children: [
                                              Text("Course"),
                                              Expanded(child: Container()),
                                              Text(student.course),
                                            ],
                                          ),
                                          SizedBox(height: size.height * 0.01),
                                          Row(
                                            children: [
                                              Text("Phone Number"),
                                              Expanded(child: Container()),
                                              Text(student.phoneNo.toString()),
                                            ],
                                          ),
                                          SizedBox(height: size.height * 0.01),
                                          Row(
                                            children: [
                                              Text("Email"),
                                              Expanded(child: Container()),
                                              Text(student.email),
                                            ],
                                          ),
                                          SizedBox(height: size.height * 0.01),
                                          Row(
                                            children: [
                                              Text("Fee"),
                                              Expanded(child: Container()),
                                              Text(student.fee.toString()),
                                            ],
                                          ),
                                          SizedBox(height: size.height * 0.01),
                                          Row(
                                            children: [
                                              Text("Enrolled Date"),
                                              Expanded(
                                                child: SizedBox(
                                                  width: size.width * 0.03,
                                                ),
                                              ),
                                              Text(
                                                student.enrolledDate.toString(),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: size.height * 0.02),
                                          Center(
                                            child: ElevatedButton(
                                              onPressed: () =>
                                                  Navigator.pop(context),
                                              child: Text("close"),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                            child: Slidable(
                              endActionPane: ActionPane(
                                motion: const ScrollMotion(),
                                children: [
                                  SlidableAction(
                                    onPressed: (context) async {
                                      showDialog(
                                        context: context,
                                        builder: (dialogContext) => AlertDialog(
                                          title: Text(
                                            "Alert",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyLarge,
                                          ),
                                          content: SizedBox(
                                            height: size.height * 0.13,
                                            width: size.width * 0.5,
                                            child: Column(
                                              children: [
                                                Text(
                                                  "Are You Sure to delete the details of ${student.name}?",
                                                ),
                                                SizedBox(height: 30),
                                                Row(
                                                  children: [
                                                    ElevatedButton(
                                                      onPressed: () async {
                                                        await _studentService
                                                            .deleteStudent(
                                                              student.id,
                                                            );
                                                        loadStudents();
                                                        Navigator.pop(
                                                          dialogContext,
                                                        );
                                                      },
                                                      child: Text("yes"),
                                                    ),
                                                    Expanded(
                                                      child: Container(),
                                                    ),
                                                    ElevatedButton(
                                                      onPressed: () {
                                                        Navigator.pop(
                                                          dialogContext,
                                                        );
                                                      },
                                                      child: Text("no"),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                    backgroundColor: Colors.red,
                                    foregroundColor: Colors.white,
                                    icon: CupertinoIcons.delete,
                                    label: "delete",
                                  ),
                                  SlidableAction(
                                    onPressed: (context) {
                                      showDialog(
                                        context: context,
                                        builder: (dialogContext) => AlertDialog(
                                          elevation: 4,
                                          shadowColor: Colors.red,
                                          title: Text(
                                            "Edit ${student.name} details",
                                          ),
                                          content: SizedBox(
                                            width: size.width * 0.9,
                                            height: size.height * 0.6,
                                            child: Column(
                                              children: [
                                                TextFormField(
                                                  keyboardType:
                                                      TextInputType.text,
                                                  controller: nameController,
                                                  decoration: InputDecoration(
                                                    labelText:
                                                        "Name of Student",
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                        ),
                                                    prefixIcon: Icon(
                                                      Icons.person,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: 20),
                                                TextFormField(
                                                  keyboardType:
                                                      TextInputType.text,
                                                  controller: phoneNoController,
                                                  decoration: InputDecoration(
                                                    labelText:
                                                        "Contact number of Student",
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                        ),
                                                    prefixIcon: Icon(
                                                      Icons.phone,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: 20),
                                                TextFormField(
                                                  keyboardType:
                                                      TextInputType.text,
                                                  controller: courseController,
                                                  decoration: InputDecoration(
                                                    labelText:
                                                        "Course of Student",
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                        ),
                                                    prefixIcon: Icon(
                                                      Icons.edit,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: 20),
                                                TextFormField(
                                                  keyboardType:
                                                      TextInputType.text,
                                                  controller: classController,
                                                  decoration: InputDecoration(
                                                    labelText:
                                                        "Class of Student",
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                        ),
                                                    prefixIcon: Icon(
                                                      Icons.class_,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: 20),
                                                TextFormField(
                                                  keyboardType:
                                                      TextInputType.text,
                                                  controller: emailController,
                                                  decoration: InputDecoration(
                                                    labelText:
                                                        "Email of Student",
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                        ),
                                                    prefixIcon: Icon(
                                                      Icons.email,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: 30),
                                                ElevatedButton(
                                                  onPressed: () async {
                                                    final name = nameController
                                                        .text
                                                        .trim();
                                                    final phone = int.tryParse(
                                                      phoneNoController.text
                                                          .trim(),
                                                    );
                                                    final course =
                                                        courseController.text
                                                            .trim();
                                                    final classValue =
                                                        int.tryParse(
                                                          classController.text
                                                              .trim(),
                                                        );
                                                    final email =
                                                        emailController.text
                                                            .trim();

                                                    if (name.isEmpty ||
                                                        phone == null ||
                                                        classValue == null ||
                                                        course.isEmpty ||
                                                        email.isEmpty) {
                                                      ScaffoldMessenger.of(
                                                        this.context,
                                                      ).showSnackBar(
                                                        const SnackBar(
                                                          content: Text(
                                                            "Please enter valid details",
                                                          ),
                                                        ),
                                                      );
                                                      return;
                                                    }

                                                    final updateStudent = Student(
                                                      id: student.id,
                                                      // keep same id if editing
                                                      name: name,
                                                      phoneNo: phone,
                                                      enrolledDate:
                                                          student.enrolledDate,
                                                      // or keep old
                                                      email: email,
                                                      studentClass: classValue,
                                                      course: course,
                                                      fee: student.fee,
                                                    );
                                                    await _studentService
                                                        .updateStudent(
                                                          updateStudent,
                                                        );
                                                    if (!dialogContext.mounted)
                                                      return;
                                                    Navigator.pop(
                                                      dialogContext,
                                                    );
                                                    await loadStudents();
                                                  },
                                                  child: Text("Submit Details"),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                    backgroundColor: Colors.blue,
                                    foregroundColor: Colors.white,
                                    icon: Icons.edit,
                                    label: 'Edit',
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(3.0),
                                child: Card(
                                  elevation: 4,
                                  shadowColor: Colors.red,
                                  child: ListTile(
                                    tileColor: Colors.blue.shade100,
                                    title: Text(
                                      student.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w300,
                                          ),
                                    ),
                                    subtitle: Text(
                                      "Course : ${student.course} | Class : ${student.studentClass} | Course : ${student.course}",
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            }
            ;
            if (state is DataLoading) {
              return Skeletonizer(
                enabled: true,
                child: ListView.separated(
                  separatorBuilder: (context, _) {
                    return SizedBox(height: 5);
                  },
                  itemCount: 7,
                  itemBuilder: (context, index) {
                    return Card(
                      elevation: 4,
                      shadowColor: Colors.red,
                      child: ListTile(
                        tileColor: Colors.blue.shade100,
                        title: Text("Student Name"),
                        subtitle: const Text("Course : course | Class : class"),
                      ),
                    );
                  },
                ),
              );
            }
            if (state is ErrorState) {
              return Center(
                child: Card(
                  child: AlertDialog(
                    title: Text("Error"),
                    surfaceTintColor: Colors.red,
                    elevation: 4,
                    content: Row(
                      children: [
                        Text("An Error has occurred -> ${state.error} "),
                      ],
                    ),
                  ),
                ),
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
