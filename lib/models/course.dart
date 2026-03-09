class Course {
  late String thumbnail;
  late String name;
  late int noOfUnit;

  Course({required this.name, required this.noOfUnit, required this.thumbnail});
}
List<Course>courseList=[
  Course(name: "Physics", noOfUnit: 5, thumbnail: "assets/physics/physics_logo.png"),
  Course(name: "Mathematics", noOfUnit: 5, thumbnail: "assets/mathematics/math_logo.png"),
  Course(name: "Chemistry", noOfUnit: 5, thumbnail: "assets/chemistry/chemistry_logo.png"),
  Course(name: "Biology", noOfUnit: 5, thumbnail: "assets/biology/bio_logo.png"),
];
