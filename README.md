📚 e_Vidhya

e_Vidhya is a Flutter-based educational mobile application built using the Flavour architecture concept. The project demonstrates how a single codebase can generate multiple apps with different functionalities for different users.

In this project, two separate applications are created:

Teacher App – Teachers can upload learning materials and monitor student status.

Student App – Students can access the uploaded resources and track their progress.

This architecture helps maintain one codebase while delivering different experiences for different user roles.

🚀 Features
👨‍🏫 Teacher Application

Upload educational content and resources

Monitor student activity and status

Manage learning materials efficiently

👨‍🎓 Student Application

Access study materials uploaded by teachers

View academic updates

Track learning progress

🔀 Flavour-Based Architecture

Separate builds for Teacher and Student apps

Single codebase with multiple configurations

Easy management of environment-specific features

🔐 Authentication

Secure login and user authentication using Firebase Authentication

☁️ Cloud Storage

Learning materials and data stored using Supabase Storage

🛠 Tech Stack

Flutter – Cross-platform mobile app development

Dart – Programming language

Firebase Authentication – User authentication

Supabase – Cloud storage and backend services

Flutter Flavours – Multi-environment app configuration

📱 App Architecture

The application uses Flutter Flavours to generate two apps from the same project:

Teacher App (Teacher Flavour)
        │
        │ Upload Content
        ▼
     Supabase Storage
        ▲
        │ Fetch Data
        │
Student App (Student Flavour)

This approach improves scalability, maintainability, and development efficiency.

⚙️ Installation

Clone the repository:

git clone https://github.com/Jayeshkashyap2201/e_vidhya.git

Go to the project directory:

cd e_vidhya

Install dependencies:

flutter pub get

Run the application:

flutter run
🔮 Future Improvements

Real-time chat between teacher and students

Assignment submission system

Push notifications for updates

Video lecture integration

Progress analytics dashboard
