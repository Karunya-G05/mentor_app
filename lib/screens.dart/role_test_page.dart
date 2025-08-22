import 'package:flutter/material.dart';

class RoleTestPage extends StatefulWidget {
  final String courseName;
  const RoleTestPage({super.key, required this.courseName});

  @override
  State<RoleTestPage> createState() => _RoleTestPageState();
}

class _RoleTestPageState extends State<RoleTestPage> {
  int currentQuestionIndex = 0;
  int score = 0; 
  int? selectedOption;

  final List<Map<String, dynamic>> frontendDeveloperQuestions = [
    {
      "question": "Which language is mainly used to structure web pages?",
      "options": ["a) CSS", "b) HTML", "c) JavaScript", "d) Python"],
      "answer": 1
    },
    {
      "question": "Which language is used to style a web page?",
      "options": ["a) JavaScript", "b) CSS", "c) HTML", "d) SQL"],
      "answer": 1
    },
    {
      "question": "Which JavaScript framework is most popular for building UIs?",
      "options": ["a) Django", "b) React", "c) Flask", "d) Spring Boot"],
      "answer": 1
    },
    {
      "question": "What does DOM stand for?",
      "options": [
        "a) Document Object Model",
        "b) Data Object Management",
        "c) Digital Order Model",
        "d) Document Oriented Module"
      ],
      "answer": 0
    },
    {
      "question": "Which HTML tag is used to insert an image?",
      "options": ["a) <img>", "b) <image>", "c) <src>", "d) <picture>"],
      "answer": 0
    },
    {
      "question": "What is the correct CSS syntax to change text color to red?",
      "options": [
        "a) text-color=red;",
        "b) color:red;",
        "c) font-color:red;",
        "d) text:red;"
      ],
      "answer": 1
    },
    {
      "question": "Which tool is used to manage JavaScript dependencies?",
      "options": ["a) pip", "b) npm", "c) composer", "d) maven"],
      "answer": 1
    },
    {
      "question": "Which of the following is NOT a frontend framework?",
      "options": ["a) Angular", "b) Vue.js", "c) Laravel", "d) Svelte"],
      "answer": 2
    },
    {
      "question": "What does responsive design mean?",
      "options": [
        "a) Websites adjust to different screen sizes",
        "b) Websites load faster",
        "c) Websites have animations",
        "d) Websites use AI"
      ],
      "answer": 0
    },
    {
      "question": "Which tag is used for the largest heading in HTML?",
      "options": ["a) <h1>", "b) <heading>", "c) <h6>", "d) <title>"],
      "answer": 0
    },
  ];
  List<Map<String, Object>> backendDeveloperQuestions = [
  {
    "question": "Which of the following best describes a backend developer?",
    "options": [
      "a) Developer who designs the user interface",
      "b) Developer who manages server-side logic and databases",
      "c) Developer who creates mobile apps",
      "d) Developer who works only with design tools"
    ],
    "answer": 1
  },
  {
    "question": "Which of these is commonly used as a backend programming language?",
    "options": [
      "a) HTML",
      "b) CSS",
      "c) Python",
      "d) Photoshop"
    ],
    "answer": 2
  },
  {
    "question": "What is the primary role of an API in backend development?",
    "options": [
      "a) To style the frontend",
      "b) To handle server-side logic",
      "c) To enable communication between applications",
      "d) To store images"
    ],
    "answer": 2
  },
  {
    "question": "Which database is an example of a NoSQL database?",
    "options": [
      "a) MySQL",
      "b) PostgreSQL",
      "c) MongoDB",
      "d) SQLite"
    ],
    "answer": 2
  },
  {
    "question": "What does REST stand for in REST API?",
    "options": [
      "a) Random Endpoint Secure Transfer",
      "b) Representational State Transfer",
      "c) Reliable Server Technology",
      "d) Remote Execution System Transfer"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is used for authentication in backend systems?",
    "options": [
      "a) JSON Web Token (JWT)",
      "b) CSS classes",
      "c) HTML forms",
      "d) Color schemes"
    ],
    "answer": 0
  },
  {
    "question": "Which backend framework is written in JavaScript?",
    "options": [
      "a) Django",
      "b) Laravel",
      "c) Node.js (Express)",
      "d) Spring Boot"
    ],
    "answer": 2
  },
  {
    "question": "In backend development, what does CRUD stand for?",
    "options": [
      "a) Create, Read, Update, Delete",
      "b) Copy, Run, Update, Deploy",
      "c) Cache, Retrieve, Upload, Debug",
      "d) Create, Run, Undo, Deploy"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following improves backend performance?",
    "options": [
      "a) Database indexing",
      "b) Using CSS animations",
      "c) Adding more images",
      "d) Writing long queries"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is NOT typically part of backend development?",
    "options": [
      "a) Database management",
      "b) Server-side scripting",
      "c) User interface styling",
      "d) API design"
    ],
    "answer": 2
  },
];
List<Map<String, Object>> devopsBeginnerQuestions = [
  {
    "question": "What is the main goal of DevOps?",
    "options": [
      "a) To create user interfaces",
      "b) To improve collaboration between development and operations",
      "c) To replace programming languages",
      "d) To design logos"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is a popular DevOps CI/CD tool?",
    "options": [
      "a) Photoshop",
      "b) Jenkins",
      "c) Figma",
      "d) Canva"
    ],
    "answer": 1
  },
  {
    "question": "What does CI/CD stand for?",
    "options": [
      "a) Continuous Integration / Continuous Deployment",
      "b) Code Implementation / Code Debugging",
      "c) Create Images / Create Designs",
      "d) Central Input / Central Database"
    ],
    "answer": 0
  },
  {
    "question": "Which tool is commonly used for containerization in DevOps?",
    "options": [
      "a) CSS",
      "b) HTML",
      "c) Docker",
      "d) Photoshop"
    ],
    "answer": 2
  },
  {
    "question": "Which cloud platform is widely used in DevOps?",
    "options": [
      "a) AWS",
      "b) CorelDraw",
      "c) Canva",
      "d) VS Code"
    ],
    "answer": 0
  },
  {
    "question": "What is Infrastructure as Code (IaC)?",
    "options": [
      "a) Writing HTML pages",
      "b) Managing infrastructure through code instead of manual setup",
      "c) Drawing system diagrams",
      "d) Copying code for testing"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is an example of a configuration management tool?",
    "options": [
      "a) Ansible",
      "b) MS Paint",
      "c) Excel",
      "d) Notepad"
    ],
    "answer": 0
  },
  {
    "question": "What does 'Monitoring' in DevOps help with?",
    "options": [
      "a) Styling web pages",
      "b) Checking system health and performance",
      "c) Editing photos",
      "d) Writing essays"
    ],
    "answer": 1
  },
  {
    "question": "Which of these practices is common in DevOps?",
    "options": [
      "a) Waterfall model",
      "b) Continuous feedback and improvement",
      "c) Working without testing",
      "d) Deploying once a year"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is NOT related to DevOps?",
    "options": [
      "a) Continuous Delivery",
      "b) Collaboration",
      "c) Containerization",
      "d) Logo Designing"
    ],
    "answer": 3
  },
];
List<Map<String, Object>> fullStackDeveloperQuestions = [
  {
    "question": "What does a Full Stack Developer work on?",
    "options": [
      "a) Only frontend design",
      "b) Both frontend and backend development",
      "c) Only databases",
      "d) Only mobile apps"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is a frontend technology?",
    "options": [
      "a) React",
      "b) Node.js",
      "c) MongoDB",
      "d) Express.js"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is a backend framework?",
    "options": [
      "a) Angular",
      "b) Vue.js",
      "c) Django",
      "d) Bootstrap"
    ],
    "answer": 2
  },
  {
    "question": "What does CRUD stand for in backend development?",
    "options": [
      "a) Create, Read, Update, Delete",
      "b) Copy, Run, Update, Download",
      "c) Create, Render, Upload, Design",
      "d) Code, Review, Update, Debug"
    ],
    "answer": 0
  },
  {
    "question": "Which database is commonly used in full stack apps?",
    "options": [
      "a) Photoshop",
      "b) MongoDB",
      "c) Figma",
      "d) Canva"
    ],
    "answer": 1
  },
  {
    "question": "Which language is most commonly used for backend development?",
    "options": [
      "a) JavaScript",
      "b) HTML",
      "c) CSS",
      "d) Photoshop"
    ],
    "answer": 0
  },
  {
    "question": "Which HTTP method is used to update data?",
    "options": [
      "a) GET",
      "b) POST",
      "c) PUT",
      "d) DELETE"
    ],
    "answer": 2
  },
  {
    "question": "What is the role of REST APIs in full stack development?",
    "options": [
      "a) To design user interfaces",
      "b) To connect frontend with backend",
      "c) To edit images",
      "d) To compile code"
    ],
    "answer": 1
  },
  {
    "question": "Which stack is also known as MERN?",
    "options": [
      "a) MongoDB, Express, React, Node.js",
      "b) MySQL, Ember, Ruby, Nginx",
      "c) MongoDB, Elixir, React Native, Next.js",
      "d) MariaDB, Express, React, .NET"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is NOT a full stack responsibility?",
    "options": [
      "a) Handling databases",
      "b) Creating UI",
      "c) Building backend APIs",
      "d) Drawing animations in Photoshop"
    ],
    "answer": 3
  },
];
List<Map<String, Object>> apiDesignQuestions = [
  {
    "question": "What does API stand for?",
    "options": [
      "a) Application Programming Interface",
      "b) Advanced Program Integration",
      "c) Application Protocol Instruction",
      "d) Automated Processing Interface"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is a common architecture style for APIs?",
    "options": [
      "a) Photoshop",
      "b) HTML",
      "c) CSS",
      "d) REST"
    ],
    "answer": 3
  },
  {
    "question": "What is the primary purpose of an API?",
    "options": [
      "a) To connect different software systems",
      "b) To design user interfaces",
      "c) To edit images",
      "d) To create animations"
    ],
    "answer": 0
  },
  {
    "question": "Which HTTP method is generally used to retrieve data?",
    "options": [
      "a) POST",
      "b) GET",
      "c) PUT",
      "d) DELETE"
    ],
    "answer": 1
  },
  {
    "question": "Which HTTP status code means 'Resource Not Found'?",
    "options": [
      "a) 200",
      "b) 201",
      "c) 404",
      "d) 500"
    ],
    "answer": 2
  },
  {
    "question": "In REST API design, what is an endpoint?",
    "options": [
      "a) A database schema",
      "b) A URL that represents a resource",
      "c) A frontend component",
      "d) A type of cloud service"
    ],
    "answer": 1
  },
  {
    "question": "Which format is most commonly used for API data exchange?",
    "options": [
      "a) XML",
      "b) JSON",
      "c) CSV",
      "d) TXT"
    ],
    "answer": 1
  },
  {
    "question": "Which principle is important in good API design?",
    "options": [
      "a) Consistency",
      "b) Random naming",
      "c) Hidden endpoints",
      "d) Avoiding documentation"
    ],
    "answer": 0
  },
  {
    "question": "What is versioning in API design?",
    "options": [
      "a) Using multiple programming languages",
      "b) Managing different releases of an API",
      "c) Optimizing database queries",
      "d) Designing UI with different themes"
    ],
    "answer": 1
  },
  {
    "question": "Which tool is commonly used for testing APIs?",
    "options": [
      "a) Photoshop",
      "b) Figma",
      "c) Canva",
      "d)  Postman"
    ],
    "answer": 3
  },
];
List<Map<String, Object>> qaTestEngineerQuestions = [
  {
    "question": "What does QA stand for?",
    "options": [
      "a) Quality Assurance",
      "b) Quick Analysis",
      "c) Query Access",
      "d) Quality Alignment"
    ],
    "answer": 0
  },
  {
    "question": "Which type of testing ensures new changes don’t break existing functionality?",
    "options": [
      "a) Unit Testing",
      "b) Regression Testing",
      "c) Smoke Testing",
      "d) Load Testing"
    ],
    "answer": 1
  },
  {
    "question": "What is the purpose of unit testing?",
    "options": [
      "a) To test individual components of code",
      "b) To test the whole application",
      "c) To test performance under load",
      "d) To test user interfaces"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is a black-box testing technique?",
    "options": [
      "a) Equivalence Partitioning",
      "b) Code Review",
      "c) Static Analysis",
      "d) Debugging"
    ],
    "answer": 0
  },
  {
    "question": "Which tool is commonly used for automated testing?",
    "options": [
      "a) Photoshop",
      "b) Selenium",
      "c) Figma",
      "d) Blender"
    ],
    "answer": 1
  },
  {
    "question": "What does CI/CD help with in QA?",
    "options": [
      "a) Continuous Integration and Continuous Deployment",
      "b) Code Inspection and Code Debugging",
      "c) Continuous Improvement of Code Design",
      "d) Component Integration and Component Design"
    ],
    "answer": 0
  },
  {
    "question": "Which testing verifies that the software meets customer requirements?",
    "options": [
      "a) Unit Testing",
      "b) Acceptance Testing",
      "c) Smoke Testing",
      "d) Stress Testing"
    ],
    "answer": 1
  },
  {
    "question": "Which type of testing focuses on system performance under heavy load?",
    "options": [
      "a) Regression Testing",
      "b) Functional Testing",
      "c) Load Testing",
      "d) Unit Testing"
    ],
    "answer": 2
  },
  {
    "question": "Which document contains detailed test scenarios and steps?",
    "options": [
      "a) Test Case",
      "b) API Spec",
      "c) Design Doc",
      "d) Wireframe"
    ],
    "answer": 0
  },
  {
    "question": "Which type of testing is done without executing the code?",
    "options": [
      "a) Smoke Testing",
      "b) Static Testing",
      "c) Functional Testing",
      "d) Performance Testing"
    ],
    "answer": 1
  },
];
List<Map<String, Object>> aiEngineerQuestions = [
  {
    "question": "What does AI stand for?",
    "options": [
      "a) Automated Information",
      "b) Advanced Innovation",
      "c) Algorithmic Integration",
      "d)  Artificial Intelligence"
    ],
    "answer": 3
  },
  {
    "question": "Which algorithm is commonly used for classification problems?",
    "options": [
      "a) K-Means",
      "b) DBSCAN",
      "c) Decision Tree",
      "d) Apriori"
    ],
    "answer": 2
  },
  {
    "question": "What does supervised learning require?",
    "options": [
      "a) Unlabeled data",
      "b) Labeled data",
      "c) Random data",
      "d) No data"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is a popular deep learning framework?",
    "options": [
      "a) TensorFlow",
      "b) Docker",
      "c) Kubernetes",
      "d) Hadoop"
    ],
    "answer": 0
  },
  {
    "question": "What is the purpose of an activation function in neural networks?",
    "options": [
      "a) To normalize inputs",
      "b) To introduce non-linearity",
      "c) To speed up training",
      "d) To store weights"
    ],
    "answer": 1
  },
  {
    "question": "Which of these is an example of unsupervised learning?",
    "options": [
      "a) Linear Regression",
      "b) Decision Tree",
      "c) Logistic Regression",
      "d) K-Means Clustering"
    ],
    "answer": 3
  },
  {
    "question": "What does NLP stand for in AI?",
    "options": [
      "a) Neural Language Processing",
      "b) Natural Language Processing",
      "c) Network Learning Program",
      "d) Non-Linear Processing"
    ],
    "answer": 1
  },
  {
    "question": "Which evaluation metric is commonly used for classification?",
    "options": [
      "a) Accuracy",
      "b) Mean Squared Error",
      "c) R² Score",
      "d) Silhouette Score"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is a reinforcement learning concept?",
    "options": [
      "a) Loss Function",
      "b) Backpropagation",
      "c) Reward Signal",
      "d) Activation Function"
    ],
    "answer": 2
  },
  {
    "question": "Which hardware is most commonly used for AI model training?",
    "options": [
      "a) CPU",
      "b) GPU",
      "c) SSD",
      "d) FPGA only"
    ],
    "answer": 1
  },
];
List<Map<String, Object>> dataAnalystQuestions = [
  {
    "question": "Which of the following is the main responsibility of a Data Analyst?",
    "options": [
      "a) Designing AI models",
      "b) Extracting insights from data",
      "c) Managing operating systems",
      "d) Developing mobile apps"
    ],
    "answer": 1
  },
  {
    "question": "Which tool is most commonly used for data analysis?",
    "options": [
      "a) Photoshop",
      "b) Blender",
      "c) Excel",
      "d) AutoCAD"
    ],
    "answer": 1
  },
  {
    "question": "What does SQL stand for?",
    "options": [
      "a) Simple Query List",
      "b) Structured Query Language",
      "c) System Query Logic",
      "d) Standard Queue Line"
    ],
    "answer": 1
  },
  {
    "question": "Which visualization library is commonly used in Python?",
    "options": [
      "a) NumPy",
      "b)TensorFlow",
      "c) Pandas",
      "d) Matplotlib"
    ],
    "answer": 3
  },
  {
    "question": "Which of these is a measure of data central tendency?",
    "options": [
      "a) Variance",
      "b) Median",
      "c) Standard Deviation",
      "d) Correlation"
    ],
    "answer": 1
  },
  {
    "question": "Which database type is most suitable for structured data?",
    "options": [
      "a) Relational Database",
      "b) Graph Database",
      "c) NoSQL Database",
      "d) Key-Value Store"
    ],
    "answer": 0
  },
  {
    "question": "Which file format is commonly used for storing tabular data?",
    "options": [
      "a) .jpg",
      "b) .exe",
      "c) .mp3",
      "d) .csv"
    ],
    "answer": 1
  },
  {
    "question": "Which of these is a key step in data cleaning?",
    "options": [
      "a) Adding noise",
      "b) Handling missing values",
      "c) Randomizing rows",
      "d) Encrypting data"
    ],
    "answer": 1
  },
  {
    "question": "What does 'ETL' stand for in data analysis?",
    "options": [
      "a) Extract, Transform, Load",
      "b) Encode, Transfer, Link",
      "c) Evaluate, Test, Launch",
      "d) Edit, Train, Learn"
    ],
    "answer": 0
  },
  {
    "question": "Which cloud service is widely used for data warehousing?",
    "options": [
      "a) AWS Redshift",
      "b) Google Docs",
      "c) Adobe Illustrator",
      "d) Dropbox"
    ],
    "answer": 0
  },
];
List<Map<String, Object>> androidDeveloperQuestions = [
  {
    "question": "Which programming language is officially supported for Android development?",
    "options": [
      "a) Kotlin",
      "b) Swift",
      "c) Ruby",
      "d) PHP"
    ],
    "answer": 0
  },
  {
    "question": "Which file contains essential information about the Android app such as permissions?",
    "options": [
      "a) build.gradle",
      "b) AndroidManifest.xml",
      "c) MainActivity.kt",
      "d) strings.xml"
    ],
    "answer": 1
  },
  {
    "question": "What is the Android Virtual Device (AVD) used for?",
    "options": [
      "a) Testing apps on a virtual emulator",
      "b) Storing database files",
      "c) Managing Gradle dependencies",
      "d) Uploading apps to Google Play"
    ],
    "answer": 0
  },
  {
    "question": "Which layout arranges elements in a single column or row?",
    "options": [
      "a) RelativeLayout",
      "b) LinearLayout",
      "c) ConstraintLayout",
      "d) FrameLayout"
    ],
    "answer": 1
  },
  {
    "question": "Which database is commonly used locally in Android apps?",
    "options": [
      "a) MongoDB",
      "b) MySQL",
      "c) SQLite",
      "d) PostgreSQL"
    ],
    "answer": 2
  },
  {
    "question": "Which Android component is used to display a single screen with a user interface?",
    "options": [
      "a) Service",
      "b) Activity",
      "c) BroadcastReceiver",
      "d) ContentProvider"
    ],
    "answer": 1
  },
  {
    "question": "What is the Gradle file mainly responsible for?",
    "options": [
      "a) Managing project dependencies and build settings",
      "b) Storing user preferences",
      "c) Handling network requests",
      "d) Designing UI components"
    ],
    "answer": 0
  },
  {
    "question": "Which Android component runs in the background without UI?",
    "options": [
      "a) Fragment",
      "b) Activity",
      "c) Intent",
      "d) Service"
    ],
    "answer": 3
  },
  {
    "question": "What does APK stand for?",
    "options": [
      "a) Android Package Kit",
      "b) Android Programming Key",
      "c) Application Programming Kit",
      "d) App Portable Kernel"
    ],
    "answer": 0
  },
  {
    "question": "Which library is widely used for image loading in Android?",
    "options": [
      "a) OkHttp",
      "b) Dagger",
      "c) Retrofit",
      "d) Picasso"
    ],
    "answer": 0
  },
];
List<Map<String, Object>> iosDeveloperQuestions = [
  {
    "question": "Which programming language is primarily used for iOS app development?",
    "options": [
      "a) Java",
      "b) Kotlin",
      "c) Swift",
      "d) Ruby"
    ],
    "answer": 2
  },
  {
    "question": "Which IDE is officially used for iOS development?",
    "options": [
      "a) Visual Studio Code",
      "b) Android Studio",
      "c) Xcode",
      "d) Eclipse"
    ],
    "answer": 2
  },
  {
    "question": "Which file format is used to package iOS applications?",
    "options": [
      "a) APK",
      "b) IPA",
      "c) EXE",
      "d) DMG"
    ],
    "answer": 1
  },
  {
    "question": "What is Auto Layout used for in iOS development?",
    "options": [
      "a) Managing app permissions",
      "b) Designing responsive UIs",
      "c) Debugging code",
      "d) Handling database queries"
    ],
    "answer": 1
  },
  {
    "question": "Which database is commonly used locally in iOS apps?",
    "options": [
      "a) SQLite",
      "b) MongoDB",
      "c) PostgreSQL",
      "d) Oracle"
    ],
    "answer": 0
  },
  {
    "question": "What is UIKit in iOS development?",
    "options": [
      "a) A database system",
      "b) A testing framework",
      "c) A networking library",
      "d) A library for UI design"
    ],
    "answer": 3
  },
  {
    "question": "Which file stores app configuration and metadata in an iOS project?",
    "options": [
      "a) Info.plist",
      "b) Main.swift",
      "c) Podfile",
      "d) Assets.xcassets"
    ],
    "answer": 0
  },
  {
    "question": "Which tool is used for dependency management in iOS?",
    "options": [
      "a) NPM",
      "b) CocoaPods",
      "c) Gradle",
      "d) Composer"
    ],
    "answer": 1
  },
  {
    "question": "What is the App Store used for in iOS development?",
    "options": [
      "a) Hosting iOS apps for users to download",
      "b) Managing iOS device storage",
      "c) Debugging iOS apps",
      "d) Building iOS projects"
    ],
    "answer": 0
  },
  {
    "question": "Which UI framework is used for building declarative UIs in iOS?",
    "options": [
      "a) UIKit",
      "b) SwiftUI",
      "c) React Native",
      "d) Flutter"
    ],
    "answer": 1
  },
];
List<Map<String, Object>> postgreSqlQuestions = [
  {
    "question": "What is PostgreSQL primarily used for?",
    "options": [
      "a) Operating System",
      "b) Database Management System",
      "c) Programming Language",
      "d) Cloud Service"
    ],
    "answer": 1
  },
  {
    "question": "Which type of database is PostgreSQL?",
    "options": [
      "a) NoSQL",
      "b) Relational Database",
      "c) Graph Database",
      "d) Key-Value Store"
    ],
    "answer": 1
  },
  {
    "question": "Which command is used to create a new database in PostgreSQL?",
    "options": [
      "a) CREATE DATABASE",
      "b) NEW DATABASE",
      "c) INIT DATABASE",
      "d) ADD DATABASE"
    ],
    "answer": 0
  },
  {
    "question": "Which PostgreSQL feature ensures data integrity?",
    "options": [
      "a) Constraints",
      "b) Logs",
      "c) Views",
      "d) Indexes"
    ],
    "answer": 0
  },
  {
    "question": "What does the VACUUM command do in PostgreSQL?",
    "options": [
      "a) Deletes the database",
      "b) Cleans up dead tuples",
      "c) Restarts the server",
      "d) Creates a new schema"
    ],
    "answer": 1
  },
  {
    "question": "Which data type is used for auto-incrementing primary keys?",
    "options": [
      "a) CHAR",
      "b) DATE",
      "c) TEXT",
      "d) SERIAL"
    ],
    "answer": 3
  },
  {
    "question": "Which keyword is used to limit the number of rows in a query?",
    "options": [
      "a) STOP",
      "b) LIMIT",
      "c) BREAK",
      "d) END"
    ],
    "answer": 1
  },
  {
    "question": "Which command shows all tables in PostgreSQL?",
    "options": [
      "a) SHOW TABLES;",
      "b) LIST TABLES;",
      "c)  \\\\dt",
      "d) TABLES;"
    ],
    "answer": 2
  },
  {
    "question": "Which PostgreSQL feature allows running multiple versions of a row without locking?",
    "options": [
      "a) Transactions",
      "b) MVCC (Multi-Version Concurrency Control)",
      "c) Indexing",
      "d) Sharding"
    ],
    "answer": 1
  },
  {
    "question": "What is the default port number for PostgreSQL?",
    "options": [
      "a) 1521",
      "b) 1433",
      "c) 3306",
      "d) 5432"
    ],
    "answer": 3
  },
];
List<Map<String, Object>> blockchainDeveloperQuestions = [
  {
    "question": "What is a blockchain?",
    "options": [
      "a) A type of cryptocurrency",
      "b) A distributed and immutable ledger",
      "c) A programming language",
      "d) A centralized database"
    ],
    "answer": 1
  },
  {
    "question": "Which is the first widely adopted blockchain?",
    "options": [
      "a) Ethereum",
      "b) Hyperledger",
      "c) Solana",
      "d) Bitcoin"
    ],
    "answer": 3
  },
  {
    "question": "What does a smart contract do?",
    "options": [
      "a) Creates new cryptocurrency",
      "b) Automates transactions based on conditions",
      "c) Manages network bandwidth",
      "d) Stores mining rewards"
    ],
    "answer": 1
  },
  {
    "question": "Which blockchain introduced smart contracts?",
    "options": [
      "a) Bitcoin",
      "b) Ripple",
      "c) Ethereum",
      "d) Polkadot"
    ],
    "answer": 2
  },
  {
    "question": "What is the consensus mechanism used by Bitcoin?",
    "options": [
      "a) Proof of Stake",
      "b) Proof of Work",
      "c) Delegated Proof of Stake",
      "d) Byzantine Fault Tolerance"
    ],
    "answer": 1
  },
  {
    "question": "In blockchain, what does 'immutability' mean?",
    "options": [
      "a) Transactions cannot be changed once recorded",
      "b) Transactions can be modified anytime",
      "c) Data can be encrypted and removed",
      "d) Blocks are deleted after 10 years"
    ],
    "answer": 0
  },
  {
    "question": "Which language is most commonly used for Ethereum smart contracts?",
    "options": [
      "a) Python",
      "b) Go",
      "c) Java",
      "d) Solidity"
    ],
    "answer": 3
  },
  {
    "question": "What is a blockchain node?",
    "options": [
      "a) A cryptocurrency wallet",
      "b) A server that maintains the blockchain ledger",
      "c) A programming library",
      "d) A miner’s reward"
    ],
    "answer": 1
  },
  {
    "question": "Which blockchain feature prevents double spending?",
    "options": [
      "a) Digital Signatures",
      "b) Consensus Mechanisms",
      "c) Peer-to-Peer Network",
      "d) Encryption"
    ],
    "answer": 1
  },
  {
    "question": "Which popular framework is used for private blockchain development?",
    "options": [
      "a) Django",
      "b)React",
      "c) Hyperledger Fabric",
      "d) TensorFlow"
    ],
    "answer": 1
  },
];
List<Map<String, Object>> cyberSecuritySpecialistQuestions = [
  {
    "question": "What is the primary purpose of a firewall?",
    "options": [
      "b) To block unauthorized access",
      "a) To speed up internet connection",
      "d) To store passwords",
      "c) To encrypt data automatically"
    ],
    "answer": 0
  },
  {
    "question": "Which attack involves overwhelming a system with traffic?",
    "options": [
      "d) Man-in-the-middle attack",
      "a) Phishing",
      "b) Denial of Service (DoS)",
      "c) SQL Injection"
    ],
    "answer": 2
  },
  {
    "question": "What does 'phishing' typically aim to steal?",
    "options": [
      "c) Usernames, passwords, and financial details",
      "a) Server hardware",
      "b) Encryption keys from CPU",
      "d) Cloud storage space"
    ],
    "answer": 0
  },
  {
    "question": "Which is the strongest form of authentication?",
    "options": [
      "c) Multi-factor authentication (MFA)",
      "a) Single password only",
      "d) PIN code",
      "b) Security question"
    ],
    "answer": 0
  },
  {
    "question": "What does SSL/TLS provide for websites?",
    "options": [
      "d) Increases bandwidth",
      "a) Data encryption and secure communication",
      "c) Prevents spam emails",
      "b) Creates backup files"
    ],
    "answer": 1
  },
  {
    "question": "What is a zero-day vulnerability?",
    "options": [
      "d) A virus created for 24 hours",
      "b) A flaw unknown to vendors and unpatched",
      "a) A weakness in old operating systems only",
      "c) A new antivirus update"
    ],
    "answer": 1
  },
  {
    "question": "Which tool is commonly used for network security monitoring?",
    "options": [
      "c) Wireshark",
      "b) Adobe XD",
      "a) Blender",
      "d) Photoshop"
    ],
    "answer": 0
  },
  {
    "question": "Ransomware typically does what?",
    "options": [
      "b) Encrypts files and demands payment",
      "a) Deletes system software permanently",
      "d) Installs free antivirus",
      "c) Speeds up your computer"
    ],
    "answer": 0
  },
  {
    "question": "Which protocol is secure for transferring files?",
    "options": [
      "b) FTP",
      "c) HTTP",
      "a) SFTP",
      "d) Telnet"
    ],
    "answer": 2
  },
  {
    "question": "What does 2FA stand for?",
    "options": [
      "b) Two-Factor Authentication",
      "d) Two File Access",
      "c) Two Firewall Actions",
      "a) Two Functional Algorithms"
    ],
    "answer": 0
  },
];
List<Map<String, Object>> softwareArchitectQuestions = [
  {
    "question": "What is the primary responsibility of a software architect?",
    "options": [
      "c) Designing the high-level structure of software systems",
      "b) Writing only unit test cases",
      "d) Handling customer support tickets",
      "a) Installing operating systems"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is an architectural style?",
    "options": [
      "b) CSS",
      "c) JSON",
      "a) Microservices",
      "d) HTML"
    ],
    "answer": 2
  },
  {
    "question": "What is scalability in system design?",
    "options": [
      "b) Reducing hardware cost",
      "a) Ability to support more load without performance loss",
      "c) Making UI look modern",
      "d) Fixing code bugs quickly"
    ],
    "answer": 1
  },
  {
    "question": "Which diagram shows the interactions between system components?",
    "options": [
      "d) Flowchart",
      "c) ER Diagram",
      "b) Class Diagram",
      "a) Sequence Diagram"
    ],
    "answer": 3
  },
  {
    "question": "What does SOLID stand for in software design?",
    "options": [
      "a) A set of principles for object-oriented design",
      "c) A type of database schema",
      "d) A frontend framework",
      "b) A testing tool"
    ],
    "answer": 0
  },
  {
    "question": "Which layer is responsible for business logic in layered architecture?",
    "options": [
      "c) Application/Business Layer",
      "a) Data Layer",
      "b) Presentation Layer",
      "d) Network Layer"
    ],
    "answer": 0
  },
  {
    "question": "What is a trade-off software architects often deal with?",
    "options": [
      "b) Fonts vs Colors",
      "d)  Performance vs Maintainability",
      "c) Music vs Sound Effects",
      "a) Speed vs Internet Bill"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following improves fault tolerance?",
    "options": [
      "d) Debugging often",
      "b) Using a bigger monitor",
      "c) Adding comments in code",
      "a) Redundancy"
    ],
    "answer": 3
  },
  {
    "question": "What is the purpose of a design pattern?",
    "options": [
      "c) To provide reusable solutions for common problems",
      "a) To store source code",
      "b) To design only UI layouts",
      "d) To replace frameworks"
    ],
    "answer": 0
  },
  {
    "question": "Which architectural principle ensures system can evolve with minimal changes?",
    "options": [
      "b) Testing",
      "a) Debugging",
      "d) Modularity",
      "c) Logging"
    ],
    "answer": 2
  },
];
List<Map<String, Object>> uxDesignerQuestions = [
  {
    "question": "What is the main goal of UX design?",
    "options": [
      "d) Improving the overall user experience",
      "c) Adding more animations",
      "a) Increasing server speed",
      "b) Writing backend APIs"
    ],
    "answer": 0
  },
  {
    "question": "Which tool is commonly used for UI/UX design?",
    "options": [
      "b) Figma",
      "c) MongoDB",
      "a) Docker",
      "d) Kubernetes"
    ],
    "answer": 0
  },
  {
    "question": "What does wireframing represent?",
    "options": [
      "a)Backend logic",
      "d) A low-fidelity layout of the design",
      "b) Database schema",
      "c) Network diagram"
    ],
    "answer": 1
  },
  {
    "question": "Which principle ensures interfaces are easy to use?",
    "options": [
      "c) Usability",
      "d) Modularity",
      "a) Encryption",
      "b) Load balancing"
    ],
    "answer": 0
  },
  {
    "question": "What is a user persona in UX design?",
    "options": [
      "d) A mobile device",
      "a) A real-time server process",
      "c) A code snippet",
      "b) A fictional character representing a target user"
    ],
    "answer": 3
  },
  {
    "question": "Which color scheme is best for accessibility?",
    "options": [
      "b) Invisible colors",
      "c)  High contrast",
      "a) Dark green on dark blue",
      "d) Flashy neon mix"
    ],
    "answer": 2
  },
  {
    "question": "What is the purpose of prototyping?",
    "options": [
      "a) To test ideas before final development",
      "d) To increase database size",
      "b) To optimize server speed",
      "c) To create test cases"
    ],
    "answer": 0
  },
  {
    "question": "What does responsive design ensure?",
    "options": [
      "c) The design loads faster",
      "d) The design has more colors",
      "b) The design adapts to different screen sizes",
      "a) The design uses AI"
    ],
    "answer": 1
  },
  {
    "question": "Which UX law says users spend most time on other sites and expect similar design patterns?",
    "options": [
      "b) Moore’s Law",
      "c) Newton’s Law",
      "a) Murphy’s Law",
      "d) Jakob’s Laww"
    ],
    "answer": 3
  },
  {
    "question": "What does A/B testing help in?",
    "options": [
      "d) Comparing two versions of a design to see which performs better",
      "a) Debugging code",
      "b) Writing SQL queries",
      "c) Designing databases"
    ],
    "answer": 0
  },
];
final List<Map<String, dynamic>> gameDeveloperQuestions = [
  {
    "question": "Which engine is most commonly used for cross-platform game development?",
    "options": [
      "a) TensorFlow",
      "b) Spring Boot",
      "c) Unity",
      "d) Hadoop"
    ],
    "answer": 2
  },
  {
    "question": "What programming language is primarily used with the Unreal Engine?",
    "options": [
      "a) Java",
      "b) C++",
      "c) Python",
      "d) C#"
    ],
    "answer": 1
  },
  {
    "question": "In 3D games, what does FPS usually stand for?",
    "options": [
      "a) File Processing System",
      "b) Frames Per Second",
      "c) First Person Shooter",
      "d) Fast Processing Speed"
    ],
    "answer": 2
  },
  {
    "question": "Which of the following is a common game loop function?",
    "options": [
      "a) import()",
      "b) render()",
      "c) compile()",
      "d) execute()"
    ],
    "answer": 1
  },
  {
    "question": "What is the purpose of a physics engine in games?",
    "options": [
      "a) Handling sound",
      "b) Rendering graphics",
      "c) Optimizing code",
      "d) Simulating real-world interactions"
    ],
    "answer": 3
  },
  {
    "question": "Which file format is often used for 3D models in game development?",
    "options": [
      "a) .fbx",
      "b) .txt",
      "c) .mp3",
      "d) .png"
    ],
    "answer": 0
  },
  {
    "question": "What does NPC stand for in gaming?",
    "options": [
      "a) Network Protocol Code",
      "b) Next Player Control",
      "c) Node Program Compiler",
      "d) Non-Playable Character"
    ],
    "answer": 3
  },
  {
    "question": "Which of the following best describes 'ray tracing'?",
    "options": [
      "a) A rendering technique for realistic lighting",
      "b) A way to optimize AI behavior",
      "c) A way to speed up physics calculations",
      "d) A method of debugging"
    ],
    "answer": 0
  },
  {
    "question": "Which tool is widely used for version control in game development?",
    "options": [
      "a) Kubernetes",
      "b) Docker",
      "c) Git",
      "d) AWS"
    ],
    "answer": 2
  },
  {
    "question": "What is a 'sprite' in 2D games?",
    "options": [
      "a) A type of shader",
      "b) A physics effect",
      "c) A 2D image or animation",
      "d) Background music"
    ],
    "answer": 2
  },
];
final List<Map<String, dynamic>> technicalWriterQuestions = [
  {
    "question": "What is the primary goal of technical writing?",
    "options": [
      "a) To entertain readers",
      "b) To confuse users",
      "c) To clearly explain complex information",
      "d) To promote products"
    ],
    "answer": 2
  },
  {
    "question": "Which of these is an example of technical documentation?",
    "options": [
      "a) A product user manual",
      "b) A fantasy novel",
      "c) A poem",
      "d) A movie script"
    ],
    "answer": 0
  },
  {
    "question": "What tool is commonly used for version control in documentation?",
    "options": [
      "a) Photoshop",
      "b) Git",
      "c) Blender",
      "d) Premiere Pro"
    ],
    "answer": 1
  },
  {
    "question": "Which format is widely used for API documentation?",
    "options": [
      "a) Swagger/OpenAPI",
      "b) HTML5 Game",
      "c) JPEG",
      "d) MP4"
    ],
    "answer": 0
  },
  {
    "question": "What does the principle KISS stand for in writing?",
    "options": [
      "a) Keep It Smart and Strong",
      "b) Keep It Slow and Steady",
      "c) Keep It Secure and Safe",
      "d) Keep It Short and Simple"
    ],
    "answer": 3
  },
  {
    "question": "What is the purpose of a style guide in technical writing?",
    "options": [
      "a) To define consistent formatting and terminology",
      "b) To increase document size",
      "c) To store source code",
      "d) To create images"
    ],
    "answer": 0
  },
  {
    "question": "Which software is commonly used to create structured documentation?",
    "options": [
      "a) Adobe Illustrator",
      "b) MadCap Flare",
      "c) Unity",
      "d) Maya"
    ],
    "answer": 1
  },
  {
    "question": "What should a good technical writer always consider?",
    "options": [
      "a) The target audience",
      "b) The background music",
      "c) The movie reviews",
      "d) The fashion trends"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is an important skill for technical writers?",
    "options": [
      "a) Clear communication",
      "b) Singing",
      "c) Dancing",
      "d) Acting"
    ],
    "answer": 0
  },
  {
    "question": "What is a common format for online documentation?",
    "options": [
      "a) PDF",
      "b) Markdown (MD)",
      "c) EXE",
      "d) MP3"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> developerRelationsEngineerQuestions = [
  {
    "question": "What is the main role of a Developer Relations Engineer?",
    "options": [
      "d) To manage payroll",
      "b) To design 3D games",
      "a) To build bridges between developers and a company",
      "c) To write novels"
    ],
    "answer": 2
  },
  {
    "question": "Which of these tasks is commonly part of DevRel work?",
    "options": [
      "d) Designing clothes",
      "b) Acting in movies",
      "c) Editing music",
      "a) Writing technical blogs and tutorials"
    ],
    "answer": 3
  },
  {
    "question": "What does 'community building' mean in DevRel?",
    "options": [
      "c) Fixing network cables",
      "d) Managing bank accounts",
      "a) Encouraging and supporting developer communities",
      "b) Constructing houses"
    ],
    "answer": 2
  },
  {
    "question": "Which platform is widely used by DevRel engineers to connect with developers?",
    "options": [
      "d) Offline Newspapers",
      "b) Instagram Reels",
      "c) TikTok Dances",
      "a) Twitter/X"
    ],
    "answer": 3
  },
  {
    "question": "Why do DevRel Engineers create sample applications?",
    "options": [
      "d) To decorate websites",
      "c) To test video editing",
      "a) To demonstrate best practices with company tools",
      "b) To play games"
    ],
    "answer": 2
  },
  {
    "question": "Which skill is most important for DevRel Engineers?",
    "options": [
      "c) Painting and drawing",
      "b) Singing and dancing",
      "d) Cooking and baking",
      "a) Communication and coding"
    ],
    "answer": 3
  },
  {
    "question": "What is the purpose of technical talks at conferences for DevRel?",
    "options": [
      "a) To share knowledge and promote tools",
      "c) To sell food",
      "b) To sing songs",
      "d) To advertise movies"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is a DevRel activity?",
    "options": [
      "b) Writing poetry",
      "d) Fixing electricity",
      "a) Answering developer questions on forums",
      "c) Designing furniture"
    ],
    "answer": 2
  },
  {
    "question": "What kind of documentation do DevRel engineers usually create?",
    "options": [
      "b) Comic books",
      "c) Sports magazines",
      "a) Tutorials and API docs",
      "d) Short stories"
    ],
    "answer": 2
  },
  {
    "question": "What is the ultimate goal of Developer Relations?",
    "options": [
      "b) To build shopping malls",
      "c) To organize music festivals",
      "a) To improve developer experience and adoption",
      "d) To run political campaigns"
    ],
    "answer": 2
  },
];
final List<Map<String, dynamic>> mlOpsEngineerQuestions = [
  {
    "question": "What is the primary goal of MLOps?",
    "options": [
      "a) To design front-end websites",
      "b) To paint pictures",
      "c) To integrate machine learning models into production efficiently",
      "d) To cook recipes"
    ],
    "answer": 2
  },
  {
    "question": "Which tool is commonly used for ML model versioning?",
    "options": [
      "a) Photoshop",
      "b) MS Word",
      "c) Canva",
      "d) DVC (Data Version Control)"
    ],
    "answer": 3
  },
  {
    "question": "What does CI/CD stand for in MLOps?",
    "options": [
      "a) Continuous Integration / Continuous Deployment",
      "b) Central Intelligence / Cyber Defense",
      "c) Copy Input / Code Delivery",
      "d) Cloud Interface / Data"
    ],
    "answer": 0
  },
  {
    "question": "Which platform is widely used for orchestrating ML workflows?",
    "options": [
      "a) TikTok",
      "b) Airflow",
      "c) Instagram",
      "d) WhatsApp"
    ],
    "answer": 1
  },
  {
    "question": "Why is monitoring important in MLOps?",
    "options": [
      "a) To design logos",
      "b) To track model performance and detect drift",
      "c) To schedule meetings",
      "d) To play music"
    ],
    "answer": 1
  },
  {
    "question": "Which containerization tool is often used in MLOps?",
    "options": [
      "a) Photoshop",
      "b) Docker",
      "c) CorelDraw",
      "d) Blender"
    ],
    "answer": 1
  },
  {
    "question": "What is 'model drift'?",
    "options": [
      "a) A change in model performance due to new data patterns",
      "b) A type of car racing",
      "c) A video game strategy",
      "d) A method for swimming"
    ],
    "answer": 0
  },
  {
    "question": "Which cloud service is commonly used for MLOps pipelines?",
    "options": [
      "a) Snapchat",
      "b) Facebook",
      "c) Google Vertex AI",
      "d) WhatsApp"
    ],
    "answer": 2
  },
  {
    "question": "What is feature store in MLOps?",
    "options": [
      "a) A centralized repository for storing and sharing ML features",
      "b) A grocery store",
      "c) A clothing mall",
      "d) A mobile phone shop"
    ],
    "answer": 0
  },
  {
    "question": "Which practice ensures models can be reproduced with same results?",
    "options": [
      "a) Storytelling",
      "b) Reproducibility",
      "c) Photography",
      "d) Dancing"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> productManagerQuestions = [
  {
    "question": "What is the primary responsibility of a Product Manager?",
    "options": [
      "a) Writing backend code",
      "b) Designing office layouts",
      "c) Defining product vision and strategy",
      "d) Managing company accounts"
    ],
    "answer": 2
  },
  {
    "question": "Which document defines the high-level plan for a product?",
    "options": [
      "a) Roadmap",
      "b) Recipe book",
      "c) Blueprint for buildings",
      "d) Photo album"
    ],
    "answer": 0
  },
  {
    "question": "Which methodology is commonly used by Product Managers for iterative development?",
    "options": [
      "a) Waterfall",
      "b) Agile",
      "c) Origami",
      "d) Knitting"
    ],
    "answer": 1
  },
  {
    "question": "What does MVP stand for in product development?",
    "options": [
      "a) Minimum Viable Product",
      "b) Most Valuable Player",
      "c) Maximum Value Plan",
      "d) Main Visual Poster"
    ],
    "answer": 0
  },
  {
    "question": "Which framework is often used to prioritize features?",
    "options": [
      "a) SWOT analysis",
      "b) RICE (Reach, Impact, Confidence, Effort)",
      "c) DNA sequencing",
      "d) BMI calculation"
    ],
    "answer": 1
  },
  {
    "question": "Which skill is most important for a Product Manager?",
    "options": [
      "a) Stakeholder communication",
      "b) Swimming fast",
      "c) Playing chess",
      "d) Painting walls"
    ],
    "answer": 0
  },
  {
    "question": "Which tool is commonly used for product roadmapping?",
    "options": [
      "a) Aha!",
      "b) Hammer",
      "c) Paint brush",
      "d) Football"
    ],
    "answer": 0
  },
  {
    "question": "What does user persona represent?",
    "options": [
      "a) A fictional representation of target users",
      "b) A celebrity biography",
      "c) A company CEO",
      "d) A robot identity"
    ],
    "answer": 0
  },
  {
    "question": "Which metric measures how many users stop using the product?",
    "options": [
      "a) Retention rate",
      "b) Conversion rate",
      "c) Churn rate",
      "d) Growth rate"
    ],
    "answer": 2
  },
  {
    "question": "Which activity helps Product Managers gather customer feedback?",
    "options": [
      "a) User interviews",
      "b) Playing cricket",
      "c) Watching movies",
      "d) Running a marathon"
    ],
    "answer": 0
  },
];
final List<Map<String, dynamic>> engineeringManagerQuestions = [
  {
    "question": "What is the primary role of an Engineering Manager?",
    "options": [
      "a) Writing novels",
      "b) Managing and leading engineering teams",
      "c) Designing fashion clothes",
      "d) Driving delivery vans"
    ],
    "answer": 1
  },
  {
    "question": "Which skill is most critical for an Engineering Manager?",
    "options": [
      "a) Team leadership",
      "b) Basket weaving",
      "c) Cooking recipes",
      "d) Horse riding"
    ],
    "answer": 0
  },
  {
    "question": "Which responsibility involves aligning technical goals with company strategy?",
    "options": [
      "a) Playing chess",
      "b) Strategic planning",
      "c) Gardening",
      "d) Painting walls"
    ],
    "answer": 1
  },
  {
    "question": "How do Engineering Managers typically measure team success?",
    "options": [
      "a) Speed of typing",
      "b) Number of selfies taken",
      "c) Code quality and delivery outcomes",
      "d) Hours spent gaming"
    ],
    "answer": 2
  },
  {
    "question": "Which process helps in regular feedback between manager and employee?",
    "options": [
      "a) One-on-one meetings",
      "b) Watching movies",
      "c) Jogging in the park",
      "d) Karaoke singing"
    ],
    "answer": 0
  },
  {
    "question": "What is an Engineering Manager’s role during project planning?",
    "options": [
      "a) Estimating timelines and assigning resources",
      "b) Cleaning the office",
      "c) Painting posters",
      "d) Taking lunch orders"
    ],
    "answer": 0
  },
  {
    "question": "Which approach is best to resolve conflicts within a team?",
    "options": [
      "a) Cancelling meetings",
      "b) Ignoring everyone",
      "c) Shouting louder",
      "d) Active listening and mediation"
    ],
    "answer": 3
  },
  {
    "question": "Which tool is often used to track team progress?",
    "options": [
      "a) Hammer",
      "b) Jira",
      "c) Telescope",
      "d) Paintbrush"
    ],
    "answer": 1
  },
  {
    "question": "What does delegation mean for an Engineering Manager?",
    "options": [
      "a) Writing poems",
      "b) Running for elections",
      "c) Assigning tasks to team members appropriately",
      "d) Taking selfies"
    ],
    "answer": 2
  },
  {
    "question": "Why is mentorship important for an Engineering Manager?",
    "options": [
      "a) To grow and develop engineers’ careers",
      "b) To win cooking contests",
      "c) To decorate the office",
      "d) To play online games"
    ],
    "answer": 0
  },
];

  
  late List<Map<String, dynamic>> activeQuestions;
  @override
  void initState() {
    super.initState();

    if (widget.courseName == "Frontend Developer") {
      activeQuestions = frontendDeveloperQuestions;
    }else if (widget.courseName == "Backend Developer") {
    activeQuestions =backendDeveloperQuestions;
    }else if (widget.courseName == "Full Stack Developer") {
    activeQuestions =fullStackDeveloperQuestions;
    }else if (widget.courseName == "API Design") {
    activeQuestions =apiDesignQuestions;
    }else if (widget.courseName == "QA/Test Engineer") {
    activeQuestions =qaTestEngineerQuestions;
    }else if (widget.courseName == "AI Engineer") {
    activeQuestions =aiEngineerQuestions;
    }else if (widget.courseName == "Data Analyst") {
    activeQuestions =dataAnalystQuestions;
    }else if (widget.courseName == "Android Developer") {
    activeQuestions =androidDeveloperQuestions;
    } else if (widget.courseName == "iOS Developer") {
    activeQuestions = iosDeveloperQuestions;
    }else if (widget.courseName == "PostgreSQL Specialist") {
    activeQuestions = postgreSqlQuestions;
    } else if (widget.courseName == "Blockchain Developer") {
    activeQuestions = blockchainDeveloperQuestions;
    }else if (widget.courseName == "Cyber Security Specialist") {
    activeQuestions = cyberSecuritySpecialistQuestions;
    }else if (widget.courseName == "Software Architect") {
    activeQuestions = softwareArchitectQuestions;
    }else if (widget.courseName == "UX(UI/UX) Designer") {
    activeQuestions = uxDesignerQuestions;
    }else if (widget.courseName == "Game Developr") {
    activeQuestions = gameDeveloperQuestions;
    }else if (widget.courseName == "Technical Writer") {
    activeQuestions = technicalWriterQuestions;
    }else if (widget.courseName == "Developer Relations Engineer") {
    activeQuestions = developerRelationsEngineerQuestions;
    }else if (widget.courseName == "MLOps Engineer") {
    activeQuestions = developerRelationsEngineerQuestions;
    }else if (widget.courseName == "Product Manager") {
    activeQuestions = productManagerQuestions;
    }else if (widget.courseName == "Engineering Manager") {
    activeQuestions =engineeringManagerQuestions;
    }else {
      activeQuestions = frontendDeveloperQuestions; 
    }
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = activeQuestions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.blueGrey.shade700,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Course name
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                  ),
                  child: Text(
                    widget.courseName,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 20),

                // Question text
                Text(
                  "${currentQuestionIndex + 1}. ${currentQ["question"]}",
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 20),

                // Options
                ...List.generate(currentQ["options"].length, (index) {
                  bool isSelected = selectedOption == index;

                  Color optionColor = Colors.grey.shade600;
                  if (selectedOption != null) {
                    if (index == currentQ["answer"] && selectedOption == index) {
                      optionColor = Colors.green; 
                    } else if (index == selectedOption &&
                        selectedOption != currentQ["answer"]) {
                      optionColor = Colors.red; 
                    } else if (index == currentQ["answer"]) {
                      optionColor = Colors.green; 
                    }
                  } else if (isSelected) {
                    optionColor = Colors.lightBlueAccent;
                  }

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedOption = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: optionColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        currentQ["options"][index],
                        style:
                            const TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ),
                  );
                }),

                const Spacer(),

                // Next button
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      if (selectedOption == null) return;

                      if (selectedOption == currentQ["answer"]) {
                        score++;
                      }

                      if (currentQuestionIndex < activeQuestions.length - 1) {
                        setState(() {
                          currentQuestionIndex++;
                          selectedOption = null;
                        });
                      } else {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("Completed!"),
                            content: Text(
                              "🎉 You finished the ${widget.courseName} Role Based Test!\n\n"
                              "Your Score: $score / ${activeQuestions.length}"
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                },
                                child: const Text("Close"),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                    child: const Text("Next",
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
