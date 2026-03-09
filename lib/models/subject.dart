class Subject{
  late String subjectName;
  late String className;
  late String thumbnail;

  Subject({required this.className, required this.thumbnail, required this.subjectName});
}

List<Subject>subjectName =[
  Subject(className: "12", thumbnail: "assets/physics12.png", subjectName: "Physics"),
  Subject(className: "11", thumbnail: "assets/physics11.png", subjectName: "Physics"),
  Subject(className: "12", thumbnail: "assets/chemistry12.png", subjectName: "Chemistry"),
  Subject(className: "11", thumbnail: "assets/chemistry11.png", subjectName: "Chemistry"),
  Subject(className: "12", thumbnail: "assets/math12.png", subjectName: "Mathematics"),
  Subject(className: "11", thumbnail: "assets/math11.png", subjectName: "Mathematics"),
  Subject(className: "12", thumbnail: "assets/bio12.png", subjectName: "Biology"),
  Subject(className: "11", thumbnail: "assets/bio11.png", subjectName: "Biology"),

];