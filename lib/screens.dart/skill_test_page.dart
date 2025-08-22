import 'package:flutter/material.dart';

class SkillTestPage extends StatefulWidget {
  final String courseName;
  const SkillTestPage({super.key, required this.courseName});

  @override
  State<SkillTestPage> createState() => _SkillTestPageState();
}

class _SkillTestPageState extends State<SkillTestPage> {
  int currentQuestionIndex = 0;
  int score = 0; // ✅ track score
  int? selectedOption;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "What is JavaScript mainly used for?",
      "options": [
        "a) To make websites look pretty",
        "b) To add interactivity to web pages",
        "c) To store data in databases",
        "d) To edit photos"
      ],
      "answer": 1
    },
    {
      "question": "Which symbol is used to end a JavaScript statement?",
      "options": ["a) ,", "b) .", "c) ;", "d) :"],
      "answer": 2
    },
    {
      "question": "How do you write a single-line comment in JavaScript?",
      "options": [
        "a) <!-- comment -->",
        "b) // comment",
        "c) /* comment */",
        "d) ## comment"
      ],
      "answer": 1
    },
    {
      "question": "Which of these is the correct way to display 'Hello World' in the browser console?",
      "options": [
        "a) print('Hello World')",
        "b) echo('Hello World')",
        "c) console.log('Hello World')",
        "d) alert('Hello World')"
      ],
      "answer": 2
    },
     {
    "question": "Which company developed JavaScript?",
    "options": [
      "a) Microsoft",
      "b) Netscape",
      "c) Google",
      "d) Oracle"
    ],
    "answer": 1
  },
  {
    "question": "Which symbol is used for single-line comments in JavaScript?",
    "options": [
      "a) //",
      "b) /*",
      "c) #",
      "d) <!--"
    ],
    "answer": 0
  },
  {
    "question": "How do you declare a variable in JavaScript?",
    "options": [
      "a) int num = 5;",
      "b) let num = 5;",
      "c) num := 5;",
      "d) dim num = 5;"
    ],
    "answer": 1
  },
  {
    "question": "What will typeof null return in JavaScript?",
    "options": [
      "a) null",
      "b) undefined",
      "c) object",
      "d) boolean"
    ],
    "answer": 2
  },
  {
    "question": "Which of the following is NOT a JavaScript data type?",
    "options": [
      "a) Number",
      "b) String",
      "c) Boolean",
      "d) Character"
    ],
    "answer": 3
  },
  {
    "question": "Which method is used to print something in the browser console?",
    "options": [
      "a) print()",
      "b) console.log()",
      "c) log()",
      "d) document.write()"
    ],
    "answer": 1
  },
  ];
  final List<Map<String, dynamic>> typeScriptQuestions = [
  {
    "question": "Which of the following is a valid TypeScript file extension?",
    "options": [
      "a) .js",
      "b) .ts",
      "c) .tsx",
      "d) .typ"
    ],
    "answer": 1
  },
  {
    "question": "Which keyword is used to define a variable in TypeScript with type safety?",
    "options": [
      "a) var",
      "b) let",
      "c) const",
      "d) All of the above"
    ],
    "answer": 3
  },
  {
    "question": "What does the '?' symbol mean in a TypeScript property?",
    "options": [
      "a) It makes the property required",
      "b) It makes the property optional",
      "c) It indicates a number type",
      "d) It indicates an error"
    ],
    "answer": 1
  },
  {
    "question": "Which of these is not a TypeScript data type?",
    "options": [
      "a) number",
      "b) boolean",
      "c) string",
      "d) character"
    ],
    "answer": 3
  },
  {
    "question": "Which of the following is used for defining custom types in TypeScript?",
    "options": [
      "a) type",
      "b) interface",
      "c) both a and b",
      "d) class"
    ],
    "answer": 2
  },
  {
    "question": "What is the default scope of variables in TypeScript?",
    "options": [
      "a) Global",
      "b) Function",
      "c) Block",
      "d) Module"
    ],
    "answer": 1
  },
  {
  "question": "What is TypeScript?",
  "options": [
    "a) A database system",
    "b) A superset of JavaScript that adds static typing",
    "c) A backend framework",
    "d) A CSS preprocessor"
  ],
  "answer": 1
},
{
  "question": "Which file extension is commonly used for TypeScript files?",
  "options": [
    "a) .js",
    "b) .ts",
    "c) .java",
    "d) .tsx only"
  ],
  "answer": 1
},
{
  "question": "Which command is used to compile TypeScript into JavaScript?",
  "options": [
    "a) node file.ts",
    "b) tsc file.ts",
    "c) ts-run file.ts",
    "d) compile file.ts"
  ],
  "answer": 1
},
{
  "question": "Which of the following is a valid TypeScript type?",
  "options": [
    "a) number",
    "b) string",
    "c) boolean",
    "d) All of the above"
  ],
  "answer": 3
}
];
List<Map<String, dynamic>> nodeJsQuestions = [
  {
    "question": "What is Node.js?",
    "options": [
      "a) A JavaScript runtime built on Chrome's V8 engine",
      "b) A programming language",
      "c) A database system",
      "d) A frontend framework"
    ],
    "answer": 0
  },
  {
    "question": "Which command is used to initialize a new Node.js project?",
    "options": [
      "a) npm init",
      "b) node start",
      "c) npm install",
      "d) init node"
    ],
    "answer": 0
  },
  {
    "question": "Which file is usually the entry point of a Node.js application?",
    "options": [
      "a) index.js",
      "b) app.html",
      "c) main.css",
      "d) server.json"
    ],
    "answer": 0
  },
  {
    "question": "Which of these is a built-in Node.js module?",
    "options": [
      "a) express",
      "b) http",
      "c) react",
      "d) mongoose"
    ],
    "answer": 1
  },
  {
    "question": "What is Node.js mainly used for?",
    "options": [
      "a) Building mobile apps",
      "b) Server-side JavaScript execution",
      "c) Designing databases",
      "d) Styling web pages"
    ],
    "answer": 1
  },
  {
    "question": "Which command is used to check the Node.js version?",
    "options": [
      "a) node -v",
      "b) npm -v",
      "c) node --check",
      "d) version node"
    ],
    "answer": 0
  },
  {
    "question": "Which package manager comes by default with Node.js?",
    "options": [
      "a) Yarn",
      "b) Maven",
      "c) npm",
      "d) pip"
    ],
    "answer": 2
  },
  {
    "question": "Which file is required to define project metadata in Node.js?",
    "options": [
      "a) server.js",
      "b) package.json",
      "c) app.js",
      "d) config.js"
    ],
    "answer": 1
  },
  {
    "question": "Which method is used to include a module in Node.js?",
    "options": [
      "a) include()",
      "b) import()",
      "c) require()",
      "d) load()"
    ],
    "answer": 2
  },
  {
    "question": "Which of these is an asynchronous function in Node.js?",
    "options": [
      "a) fs.readFile()",
      "b) fs.readFileSync()",
      "c) JSON.parse()",
      "d) path.join()"
    ],
    "answer": 0
  },
];
final List<Map<String, dynamic>> reactQuestions = [
  {
    "question": "What is React primarily used for?",
    "options": [
      "a) Managing databases",
      "b) Building user interfaces",
      "c) Server-side scripting",
      "d) Creating operating systems"
    ],
    "answer": 1
  },
  {
    "question": "What is JSX in React?",
    "options": [
      "a) A syntax extension for JavaScript",
      "b) A JSON file",
      "c) A database query language",
      "d) A CSS preprocessor"
    ],
    "answer": 0
  },
  {
    "question": "Which method is used internally to create React elements?",
    "options": [
      "a) React.makeElement()",
      "b) React.createElement()",
      "c) React.newComponent()",
      "d) create.Component()"
    ],
    "answer": 1
  },
  {
    "question": "What is the purpose of useState in React?",
    "options": [
      "a) To store data permanently",
      "b) To create CSS styles",
      "c) To manage state in functional components",
      "d) To call APIs"
    ],
    "answer": 2
  },
  {
    "question": "What is a React Hook?",
    "options": [
      "a) A database connection",
      "b) A function that lets you use state and lifecycle features",
      "c) A CSS utility",
      "d) A type of React component"
    ],
    "answer": 1
  },
  {
    "question": "Which command is used to create a new React app?",
    "options": [
      "a) npm init react-app myApp",
      "b) npx create-react-app myApp",
      "c) react start myApp",
      "d) node create-react myApp"
    ],
    "answer": 1
  },
  {
    "question": "In React, what is a component?",
    "options": [
      "a) A reusable piece of UI",
      "b) A server function",
      "c) A database query",
      "d) A CSS framework"
    ],
    "answer": 0
  },
  {
    "question": "Which React Hook is used to perform side effects (like fetching data)?",
    "options": [
      "a) useEffect",
      "b) useFetch",
      "c) useData",
      "d) useState"
    ],
    "answer": 0
  },
  {
    "question": "What is the virtual DOM in React?",
    "options": [
      "a) A copy of the real DOM kept in memory",
      "b) A database model",
      "c) A browser cache",
      "d) A CSS styling engine"
    ],
    "answer": 0
  },
  {
    "question": "What is the correct way to pass data from parent to child in React?",
    "options": [
      "a) Using functions",
      "b) Using props",
      "c) Using hooks",
      "d) Using state directly"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> vueQuestions = [
  {
    "question": "What is Vue.js mainly used for?",
    "options": [
      "a) Backend development",
      "b) Building user interfaces",
      "c) Mobile operating systems",
      "d) Database management"
    ],
    "answer": 1
  },
  {
    "question": "Which directive is used for conditional rendering in Vue.js?",
    "options": [
      "a) v-if",
      "b) v-show",
      "c) v-else",
      "d) v-for"
    ],
    "answer": 0
  },
  {
    "question": "What is the correct way to bind an HTML attribute in Vue?",
    "options": [
      "a) {attribute}",
      "b) :attribute",
      "c) bind(attribute)",
      "d) {{attribute}}"
    ],
    "answer": 1
  },
  {
    "question": "Which Vue directive is used for looping over items?",
    "options": [
      "a) v-for",
      "b) v-while",
      "c) v-loop",
      "d) v-each"
    ],
    "answer": 0
  },
  {
    "question": "In Vue, what are components?",
    "options": [
      "a) CSS classes",
      "b) Reusable pieces of UI",
      "c) Server APIs",
      "d) Vuex stores"
    ],
    "answer": 1
  },
  {
    "question": "Which command is used to create a new Vue project with Vue CLI?",
    "options": [
      "a) vue start myApp",
      "b) npm init vue",
      "c) vue create myApp",
      "d) npx vue-app myApp"
    ],
    "answer": 2
  },
  {
    "question": "What is Vuex used for in Vue.js?",
    "options": [
      "a) Routing",
      "b) State management",
      "c) Styling components",
      "d) Server communication"
    ],
    "answer": 1
  },
  {
    "question": "Which Vue directive is used to listen for events like clicks?",
    "options": [
      "a) v-click",
      "b) v-bind",
      "c) v-on",
      "d) v-event"
    ],
    "answer": 2
  },
  {
    "question": "What is the virtual DOM in Vue.js?",
    "options": [
      "a) A database engine",
      "b) A lightweight copy of the real DOM in memory",
      "c) A CSS styling method",
      "d) A Vuex plugin"
    ],
    "answer": 1
  },
  {
    "question": "How do you pass data from a parent to a child component in Vue?",
    "options": [
      "a) Using props",
      "b) Using Vuex",
      "c) Using data()",
      "d) Using watchers"
    ],
    "answer": 0
  },
];
final List<Map<String, dynamic>> angularQuestions = [
  {
    "question": "What is Angular primarily used for?",
    "options": [
      "a)Building dynamic web applications",
      "b)Creating operating systems",
      "c)Designing graphics",
      "d)Managing databases"
    ],
    "answer": 0
  },
  {
    "question": "Which language is Angular written in?",
    "options": [
      "a)C++",
      "b)Java",
      "c)TypeScript",
      "d)Python"
    ],
    "answer": 2
  },
  {
    "question": "What is the role of Components in Angular?",
    "options": [
      "a)They act as a database connector",
      "b)They define the UI and logic of a part of the application",
      "c)They are used to create CSS styles",
      "d)They store application logs"
    ],
    "answer": 1
  },
  {
    "question": "Which directive is used for conditional rendering in Angular?",
    "options": [
      "a)*ngIf",
      "b)*ngFor",
      "c)v-if",
      "d)*ngSwitch"
    ],
    "answer": 0
  },
  {
    "question": "What is Angular CLI used for?",
    "options": [
      "a)To debug Java applications",
      "b)To connect Angular with databases",
      "c)To design HTML templates",
      "d)To create, build, and maintain Angular projects"
    ],
    "answer": 3
  },
  {
    "question": "Which file is the entry point of an Angular application?",
    "options": [
      "a)main.ts",
      "b)app.module.ts",
      "c)index.html",
      "d)style.css"
    ],
    "answer": 0
  },
   {
    "question": "Which decorator is used to define a service in Angular?",
    "options": [
      "a)@Injectable",
      "b)@NgModule",
      "c)@Component",
      "d)@Service"
    ],
    "answer": 0
  },
  {
    "question": "What does the *ngFor directive do in Angular?",
    "options": [
      "a)Displays content conditionally",
      "b)Applies styles to elements",
      "c)Iterates over a list and renders elements",
      "d)Validates form inputs"
    ],
    "answer": 2
  },
  {
    "question": "What is Angular's default architecture style?",
    "options": [
      "Component-based architecture",
      "Model-View-Controller (MVC)",
      "Object-Oriented",
      "Service-Oriented"
    ],
    "answer": 0
  },
  {
    "question": "Which command is used to create a new Angular project using CLI?",
    "options": [
      "a)angular start project-name",
      "b)npm create angular-app",
      "c)ng new project-name",
      "d)tsc init project-name"
    ],
    "answer": 2
  },
];
final List<Map<String, dynamic>> graphQlQuestions = [
  {
    "question": "What is GraphQL primarily used for?",
    "options": [
      "a) Styling web pages",
      "b) Querying and manipulating data",
      "c) Building mobile apps",
      "d) Managing databases"
    ],
    "answer": 1
  },
  {
    "question": "In GraphQL, what keyword is used to fetch data?",
    "options": [
      "a) FETCH",
      "b) QUERY",
      "c) GET",
      "d) SELECT"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is a key advantage of GraphQL?",
    "options": [
      "a) Fetches only the required data",
      "b) Always faster than REST",
      "c) No need for backend server",
      "d) Works only with SQL databases"
    ],
    "answer": 0
  },
  {
    "question": "What is a GraphQL mutation used for?",
    "options": [
      "a) To delete data only",
      "b) To modify server-side data",
      "c) To fetch multiple queries",
      "d) To cache API responses"
    ],
    "answer": 1
  },
  {
    "question": "In GraphQL, what is a resolver?",
    "options": [
      "a) A function that returns data for a field",
      "b) A database query engine",
      "c) A client-side cache",
      "d) A schema validator"
    ],
    "answer": 0
  },
  {
    "question": "What is the GraphQL schema?",
    "options": [
      "a) A JSON response structure",
      "b) A description of types and operations",
      "c) A SQL table definition",
      "d) A REST API endpoint"
    ],
    "answer": 1
  },
  {
  "question": "Which company created GraphQL?",
  "options": [
    "a) Google",
    "b) Facebook",
    "c) Microsoft",
    "d) Amazon"
  ],
  "answer": 1
},
{
  "question": "In GraphQL, what does a non-null type (!) indicate?",
  "options": [
    "a) The field can be optional",
    "b) The field must always return a value",
    "c) The field is deprecated",
    "d) The field is an array"
  ],
  "answer": 1
},
{
  "question": "Which transport protocol is most commonly used with GraphQL?",
  "options": [
    "a) FTP",
    "b) SMTP",
    "c) HTTP",
    "d) SSH"
  ],
  "answer": 2
},
{
  "question": "What is Apollo in the GraphQL ecosystem?",
  "options": [
    "a) A GraphQL database",
    "b) A GraphQL client and server framework",
    "c) A GraphQL schema language",
    "d) A GraphQL testing tool"
  ],
  "answer": 1
},
];
final List<Map<String, dynamic>> phpQuestions = [
  {
    "question": "What does PHP stand for?",
    "options": [
      "a) Personal Hypertext Processor",
      "b) PHP: Hypertext Preprocessor",
      "c) Private Home Page",
      "d) Programming Hypertext Pages"
    ],
    "answer": 1
  },
  {
    "question": "Which function is used to output text in PHP?",
    "options": [
      "a) console.log()",
      "b) echo",
      "c) printText()",
      "d) display()"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is the correct way to start a PHP block?",
    "options": [
      "a) <php>",
      "b) <?php",
      "c) <?",
      "d) <script>"
    ],
    "answer": 1
  },
  {
    "question": "Which of these is a PHP superglobal variable?",
    "options": [
      "a) \$_POST",
      "b) \$_REQUEST",
      "c) \$_SESSION",
      "d) All of the above"
    ],
    "answer": 3
  },
  {
    "question": "Which function is used to connect to a MySQL database in PHP?",
    "options": [
      "a) mysql_connect()",
      "b) connect_db()",
      "c) db.open()",
      "d) open_mysql()"
    ],
    "answer": 0
  },
  {
  "question": "Which tag is used to close a PHP statement?",
  "options": [
    "a) ; (semicolon)",
    "b) . (dot)",
    "c) : (colon)",
    "d) , (comma)"
  ],
  "answer": 0
},
{
  "question": "What is the correct way to write a single-line comment in PHP?",
  "options": [
    "a) <!-- comment -->",
    "b) // comment",
    "c) /* comment */",
    "d) ** comment **"
  ],
  "answer": 1
},
{
  "question": "Which of these data types is NOT supported in PHP?",
  "options": [
    "a) String",
    "b) Integer",
    "c) Float",
    "d) Character"
  ],
  "answer": 3
},
{
  "question": "What is the default file extension for PHP files?",
  "options": [
    "a) .ph",
    "b) .php",
    "c) .html",
    "d) .phtml"
  ],
  "answer": 1
},
];
final List<Map<String, dynamic>> pythonQuestions = [
  {
    "question": "Which keyword is used to define a function in Python?",
    "options": [
      "a) function",
      "b) def",
      "c) func",
      "d) define"
    ],
    "answer": 1
  },
  {
    "question": "How do you print 'Hello World' in Python?",
    "options": [
      "a) print('Hello World')",
      "b) echo('Hello World')",
      "c) console.log('Hello World')",
      "d) printf('Hello World')"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is a valid variable name in Python?",
    "options": [
      "a) 2name",
      "b) name_2",
      "c) name-2",
      "d) @name"
    ],
    "answer": 1
  },
  {
    "question": "What is the correct file extension for Python files?",
    "options": [
      "a) .pt",
      "b) .py",
      "c) .pyt",
      "d) .p"
    ],
    "answer": 1
  },
  {
    "question": "Which operator is used for exponentiation in Python?",
    "options": [
      "a) ^",
      "b) pow ",
      "c) ^^",
      "d) **"
    ],
    "answer": 3
  },
  {
    "question": "What is the output of: len('Python')?",
    "options": [
      "a) 7",
      "b) 5",
      "c) 6",
      "d) 8"
    ],
    "answer": 2
  },
  {
    "question": "How do you insert comments in Python?",
    "options": [
      "a) <!-- comment -->",
      "b) # comment",
      "c) // comment",
      "d) ** comment **"
    ],
    "answer": 1
  },
  {
    "question": "Which data type is immutable in Python?",
    "options": [
      "a) List",
      "b) Set",
      "c) Tuple",
      "d) Dictionary"
    ],
    "answer": 2
  },
  {
    "question": "Which keyword is used to create a class in Python?",
    "options": [
      "a) function",
      "b) object",
      "c) class",
      "d) def"
    ],
    "answer": 2
  },
  {
    "question": "What does the 'break' statement do in Python?",
    "options": [
      "a) Skips current iteration",
      "b) Exits the loop completely",
      "c) Stops the program",
      "d) Restarts the loop"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> javaQuestions = [
  {
    "question": "Which keyword is used to define a class in Java?",
    "options": [
      "a) def",
      "b) class",
      "c) function",
      "d) struct"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is the correct way to start the main method in Java?",
    "options": [
      "a) public void main(String[] args)",
      "b) static void main(String args)",
      "c) public static void main(String[] args)",
      "d) main(String args[])"
    ],
    "answer": 2
  },
  {
    "question": "Which symbol is used to end a statement in Java?",
    "options": [
      "a) . (dot)",
      "b) , (comma)",
      "c) ; (semicolon)",
      "d) : (colon)"
    ],
    "answer": 2
  },
  {
    "question": "Which data type is used to store decimal numbers in Java?",
    "options": [
      "a) int",
      "b) double",
      "c) char",
      "d) boolean"
    ],
    "answer": 1
  },
  {
    "question": "What is the size of an int variable in Java?",
    "options": [
      "a) 8 bits",
      "b) 16 bits",
      "c) 32 bits",
      "d) 64 bits"
    ],
    "answer": 2
  },
  {
    "question": "Which keyword is used to inherit a class in Java?",
    "options": [
      "a) implements",
      "b) extends",
      "c) inherits",
      "d) super"
    ],
    "answer": 1
  },
  {
    "question": "Which of these is not a Java access modifier?",
    "options": [
      "a) private",
      "b) protected",
      "c) public",
      "d) secured"
    ],
    "answer": 3
  },
  {
    "question": "Which of the following is used to handle exceptions in Java?",
    "options": [
      "a) try-catch",
      "b) throw-catch",
      "c) error-check",
      "d) do-catch"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is not a primitive data type in Java?",
    "options": [
      "a) int",
      "b) float",
      "c) String",
      "d) char"
    ],
    "answer": 2
  },
  {
    "question": "Which company originally developed Java?",
    "options": [
      "a) Microsoft",
      "b) Sun Microsystems",
      "c) Google",
      "d) Oracle"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> cppQuestions = [
  {
    "question": "Which of the following is used to output data in C++?",
    "options": [
      "a) printf",
      "b) cout",
      "c) echo",
      "d) Console.WriteLine"
    ],
    "answer": 1
  },
  {
    "question": "Which symbol is used to end a statement in C++?",
    "options": [
      "a) . (dot)",
      "b) , (comma)",
      "c) ; (semicolon)",
      "d) : (colon)"
    ],
    "answer": 2
  },
  {
    "question": "Which of these is the correct way to include a header file in C++?",
    "options": [
      "a) #include <filename>",
      "b) include filename",
      "c) import filename",
      "d) using filename"
    ],
    "answer": 0
  },
  {
    "question": "Which keyword is used to create an object in C++?",
    "options": [
      "a) this",
      "b) new",
      "c) malloc",
      "d) create"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is not a C++ data type?",
    "options": [
      "a) int",
      "b) float",
      "c) string",
      "d) real"
    ],
    "answer": 3
  },
  {
    "question": "Which operator is used for scope resolution in C++?",
    "options": [
      "a) ::",
      "b) ->",
      "c) .",
      "d) :"
    ],
    "answer": 0
  },
  {
    "question": "Which concept allows C++ to reuse the code of a base class?",
    "options": [
      "a) Polymorphism",
      "b) Encapsulation",
      "c) Inheritance",
      "d) Abstraction"
    ],
    "answer": 2
  },
  {
    "question": "Which function is the entry point of a C++ program?",
    "options": [
      "a) start()",
      "b) begin()",
      "c) main()",
      "d) init()"
    ],
    "answer": 2
  },
  {
    "question": "Which of the following is used to allocate memory dynamically in C++?",
    "options": [
      "a) malloc",
      "b) calloc",
      "c) new",
      "d) alloc"
    ],
    "answer": 2
  },
  {
    "question": "Who developed the C++ programming language?",
    "options": [
      "a) James Gosling",
      "b) Bjarne Stroustrup",
      "c) Dennis Ritchie",
      "d) Guido van Rossum"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> goQuestions = [
  {
    "question": "Who developed the Go programming language?",
    "options": [
      "a) Microsoft",
      "b) Google",
      "c) Apple",
      "d) IBM"
    ],
    "answer": 1
  },
  {
    "question": "Which file extension is used for Go source code files?",
    "options": [
      "a) .go",
      "b) .golang",
      "c) .g",
      "d) .gol"
    ],
    "answer": 0
  },
  {
    "question": "Which keyword is used to define a function in Go?",
    "options": [
      "a) function",
      "b) def",
      "c) func",
      "d) fn"
    ],
    "answer": 2
  },
  {
    "question": "Which data type is used to represent true/false values in Go?",
    "options": [
      "a) bool",
      "b) boolean",
      "c) bit",
      "d) flag"
    ],
    "answer": 0
  },
  {
    "question": "What is the default value of an int variable in Go?",
    "options": [
      "a) null",
      "b) undefined",
      "c) 0",
      "d) garbage value"
    ],
    "answer": 2
  },
  {
    "question": "Which package is used for formatted I/O in Go?",
    "options": [
      "a) os",
      "b) io",
      "c) fmt",
      "d) input"
    ],
    "answer": 2
  },
  {
    "question": "Which of the following is a correct way to declare a variable in Go?",
    "options": [
      "a) var x int",
      "b) int x",
      "c) x int",
      "d) declare int x"
    ],
    "answer": 0
  },
  {
    "question": "Which keyword is used to start a goroutine in Go?",
    "options": [
      "a) start",
      "b) go",
      "c) thread",
      "d) run"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is used for error handling in Go?",
    "options": [
      "a) try-catch",
      "b) throw",
      "c) panic and recover",
      "d) exception"
    ],
    "answer": 2
  },
  {
    "question": "Which command is used to run a Go program?",
    "options": [
      "a) go build",
      "b) go run",
      "c) go compile",
      "d) go execute"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> rustQuestions = [
  {
    "question": "Who developed the Rust programming language?",
    "options": [
      "a) Microsoft",
      "b) Mozilla",
      "c) Google",
      "d) IBM"
    ],
    "answer": 1
  },
  {
    "question": "What is the file extension for Rust source files?",
    "options": [
      "a) .rs",
      "b) .rust",
      "c) .rt",
      "d) .r"
    ],
    "answer": 0
  },
  {
    "question": "Which keyword is used to define a function in Rust?",
    "options": [
      "a) def",
      "b) func",
      "c) fn",
      "d) function"
    ],
    "answer": 2
  },
  {
    "question": "What does Cargo do in Rust?",
    "options": [
      "a) Memory management",
      "b) Package manager and build system",
      "c) Debugger",
      "d) Garbage collector"
    ],
    "answer": 1
  },
  {
    "question": "What is Rust’s default memory management approach?",
    "options": [
      "a) Garbage collection",
      "b) Manual memory allocation",
      "c) Ownership with borrowing",
      "d) Reference counting only"
    ],
    "answer": 2
  },
  {
    "question": "Which macro is used for printing output in Rust?",
    "options": [
      "a) println!",
      "b) print()",
      "c) echo()",
      "d) console.log()"
    ],
    "answer": 0
  },
  {
    "question": "Which keyword is used to define a constant in Rust?",
    "options": [
      "a) let",
      "b) const",
      "c) var",
      "d) static"
    ],
    "answer": 1
  },
  {
    "question": "What does the `mut` keyword indicate in Rust?",
    "options": [
      "a) Immutable variable",
      "b) Mutable variable",
      "c) Constant",
      "d) Static variable"
    ],
    "answer": 1
  },
  {
    "question": "Which keyword is used for error handling in Rust?",
    "options": [
      "a) try-catch",
      "b) throw",
      "c) match with Result",
      "d) panic only"
    ],
    "answer": 2
  },
  {
    "question": "Which command is used to create a new Rust project?",
    "options": [
      "a) cargo run",
      "b) cargo build",
      "c) cargo new",
      "d) rustc main.rs"
    ],
    "answer": 2
  },
];
final List<Map<String, dynamic>> sqlQuestions = [
  {
    "question": "What does SQL stand for?",
    "options": [
      "a) Structured Query Language",
      "b) Simple Query Language",
      "c) Sequential Query Logic",
      "d) Standard Question Language"
    ],
    "answer": 0
  },
  {
    "question": "Which SQL command is used to retrieve data from a database?",
    "options": [
      "a) GET",
      "b) SELECT",
      "c) EXTRACT",
      "d) FETCH"
    ],
    "answer": 1
  },
  {
    "question": "Which SQL statement is used to add new data into a table?",
    "options": [
      "a) ADD",
      "b) UPDATE",
      "c) INSERT INTO",
      "d) APPEND"
    ],
    "answer": 2
  },
  {
    "question": "Which SQL clause is used to filter results?",
    "options": [
      "a) ORDER BY",
      "b) WHERE",
      "c) GROUP BY",
      "d) HAVING"
    ],
    "answer": 1
  },
  {
    "question": "Which SQL function is used to count the number of rows?",
    "options": [
      "a) SUM()",
      "b) COUNT()",
      "c) TOTAL()",
      "d) ROWS()"
    ],
    "answer": 1
  },
  {
    "question": "Which SQL statement is used to remove a table from the database?",
    "options": [
      "a) DELETE TABLE",
      "b) DROP TABLE",
      "c) REMOVE TABLE",
      "d) CLEAR TABLE"
    ],
    "answer": 1
  },
  {
    "question": "Which SQL keyword is used to sort results?",
    "options": [
      "a) SORT BY",
      "b) ORDER BY",
      "c) GROUP BY",
      "d) ARRANGE"
    ],
    "answer": 1
  },
  {
    "question": "Which command is used to change data in a table?",
    "options": [
      "a) CHANGE",
      "b) MODIFY",
      "c) UPDATE",
      "d) ALTER"
    ],
    "answer": 2
  },
  {
    "question": "Which SQL constraint ensures unique values in a column?",
    "options": [
      "a) NOT NULL",
      "b) UNIQUE",
      "c) PRIMARY KEY",
      "d) CHECK"
    ],
    "answer": 1
  },
  {
    "question": "Which SQL command is used to combine rows from two or more tables?",
    "options": [
      "a) MERGE",
      "b) COMBINE",
      "c) JOIN",
      "d) UNION"
    ],
    "answer": 2
  },
];
final List<Map<String, dynamic>> mongoDbQuestions = [
  {
    "question": "What type of database is MongoDB?",
    "options": [
      "a) Relational Database",
      "b) Document-Oriented NoSQL Database",
      "c) Key-Value Store",
      "d) Graph Database"
    ],
    "answer": 1
  },
  {
    "question": "Which format does MongoDB use to store data?",
    "options": [
      "a) JSON",
      "b) BSON",
      "c) XML",
      "d) CSV"
    ],
    "answer": 1
  },
  {
    "question": "In MongoDB, what is a 'collection'?",
    "options": [
      "a) A group of databases",
      "b) A group of tables",
      "c) A group of documents",
      "d) A group of schemas"
    ],
    "answer": 2
  },
  {
    "question": "What is the default port for MongoDB?",
    "options": [
      "a) 1433",
      "b) 1521",
      "c) 27017",
      "d) 3306"
    ],
    "answer": 2
  },
  {
    "question": "Which command is used to display all databases in MongoDB?",
    "options": [
      "a) show dbs",
      "b) list databases",
      "c) get databases",
      "d) show databases"
    ],
    "answer": 0
  },
  {
    "question": "Which method is used to insert one document into a collection?",
    "options": [
      "a) insertOne()",
      "b) insert()",
      "c) addDocument()",
      "d) insertDoc()"
    ],
    "answer": 0
  },
  {
    "question": "Which MongoDB method is used to update a document?",
    "options": [
      "a) updateOne()",
      "b) modify()",
      "c) alter()",
      "d) updateDoc()"
    ],
    "answer": 0
  },
  {
    "question": "Which command is used to remove a document?",
    "options": [
      "a) delete()",
      "b) removeOne()",
      "c) deleteOne()",
      "d) dropOne()"
    ],
    "answer": 2
  },
  {
    "question": "Which MongoDB command is used to create an index?",
    "options": [
      "a) makeIndex()",
      "b) createIndex()",
      "c) addIndex()",
      "d) index()"
    ],
    "answer": 1
  },
  {
    "question": "What is the equivalent of a table in MongoDB?",
    "options": [
      "a) Schema",
      "b) Collection",
      "c) Document",
      "d) Row"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> redisQuestions = [
  {
    "question": "What type of database is Redis?",
    "options": [
      "a) Relational Database",
      "b) In-Memory Key-Value Store",
      "c) Document-Oriented Database",
      "d) Graph Database"
    ],
    "answer": 1
  },
  {
    "question": "What is the default port for Redis?",
    "options": [
      "a) 3306",
      "b) 27017",
      "c) 6379",
      "d) 5432"
    ],
    "answer": 2
  },
  {
    "question": "Which data structure is NOT supported by Redis?",
    "options": [
      "a) Strings",
      "b) Hashes",
      "c) Arrays",
      "d) Sets"
    ],
    "answer": 2
  },
  {
    "question": "Which Redis command is used to set a value for a key?",
    "options": [
      "a) SET",
      "b) ADD",
      "c) PUT",
      "d) INSERT"
    ],
    "answer": 0
  },
  {
    "question": "Which Redis command retrieves the value of a key?",
    "options": [
      "a) FETCH",
      "b) GET",
      "c) SELECT",
      "d) RETRIEVE"
    ],
    "answer": 1
  },
  {
    "question": "Which Redis command deletes a key?",
    "options": [
      "a) DELETE",
      "b) REMOVE",
      "c) DEL",
      "d) DROP"
    ],
    "answer": 2
  },
  {
    "question": "Redis primarily stores data in?",
    "options": [
      "a) Disk",
      "b) Memory (RAM)",
      "c) Cloud",
      "d) Flash Drive"
    ],
    "answer": 1
  },
  {
    "question": "Which command is used to check if a key exists in Redis?",
    "options": [
      "a) EXISTS",
      "b) FIND",
      "c) CHECK",
      "d) LOOKUP"
    ],
    "answer": 0
  },
  {
    "question": "What is Redis commonly used for?",
    "options": [
      "a) Caching",
      "b) Messaging (Pub/Sub)",
      "c) Session Management",
      "d) All of the above"
    ],
    "answer": 3
  },
  {
    "question": "Which persistence option does Redis support?",
    "options": [
      "a) RDB snapshots",
      "b) AOF (Append Only File)",
      "c) Both A and B",
      "d) None"
    ],
    "answer": 2
  },
];
final List<Map<String, dynamic>> dockerQuestions = [
  {
    "question": "What is Docker primarily used for?",
    "options": [
      "a) Virtual Machines",
      "b) Application Containerization",
      "c) File Storage",
      "d) Database Management"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is the default command to run a container in Docker?",
    "options": [
      "a) docker run",
      "b) docker start",
      "c) docker exec",
      "d) docker init"
    ],
    "answer": 0
  },
  {
    "question": "What is the default public registry for Docker images?",
    "options": [
      "a) GitHub",
      "b) Docker Hub",
      "c) AWS ECR",
      "d) Google Container Registry"
    ],
    "answer": 1
  },
  {
    "question": "Which file is used to define instructions to build a Docker image?",
    "options": [
      "a) dockerfile.txt",
      "b) Dockerfile",
      "c) container.yml",
      "d) docker-compose.yml"
    ],
    "answer": 1
  },
  {
    "question": "Which Docker command lists all running containers?",
    "options": [
      "a) docker list",
      "b) docker ps",
      "c) docker show",
      "d) docker containers"
    ],
    "answer": 1
  },
  {
    "question": "Which Docker command is used to build an image?",
    "options": [
      "a) docker create",
      "b) docker build",
      "c) docker compile",
      "d) docker image"
    ],
    "answer": 1
  },
  {
    "question": "What does the `docker-compose.yml` file do?",
    "options": [
      "a) Stores container logs",
      "b) Defines multi-container applications",
      "c) Creates Dockerfiles automatically",
      "d) Connects Docker to Kubernetes"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following best describes a Docker container?",
    "options": [
      "a) A lightweight VM",
      "b) An isolated process running on the host OS",
      "c) A cloud storage system",
      "d) A database engine"
    ],
    "answer": 1
  },
  {
    "question": "Which Docker command is used to remove a container?",
    "options": [
      "a) docker remove",
      "b) docker delete",
      "c) docker rm",
      "d) docker clean"
    ],
    "answer": 2
  },
  {
    "question": "Which networking mode is default for Docker containers?",
    "options": [
      "a) None",
      "b) Bridge",
      "c) Host",
      "d) Overlay"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> kubernetesQuestions = [
  {
    "question": "What is Kubernetes primarily used for?",
    "options": [
      "a) Operating system management",
      "b) Container orchestration",
      "c) Database scaling",
      "d) File sharing"
    ],
    "answer": 1
  },
  {
    "question": "What is a Pod in Kubernetes?",
    "options": [
      "a) A group of containers",
      "b) A single database instance",
      "c) A storage volume",
      "d) A virtual machine"
    ],
    "answer": 0
  },
  {
    "question": "Which component is the control plane of Kubernetes?",
    "options": [
      "a) kube-scheduler",
      "b) etcd",
      "c) kubelet",
      "d) kube-apiserver"
    ],
    "answer": 3
  },
  {
    "question": "What is the role of kubelet in Kubernetes?",
    "options": [
      "a) Stores cluster configuration",
      "b) Manages containers on a node",
      "c) Balances network traffic",
      "d) Provides user authentication"
    ],
    "answer": 1
  },
  {
    "question": "What is a Kubernetes Service used for?",
    "options": [
      "a) Storing secrets",
      "b) Exposing Pods to the network",
      "c) Managing persistent volumes",
      "d) Monitoring logs"
    ],
    "answer": 1
  },
  {
    "question": "Which YAML object defines the desired state of a Pod?",
    "options": [
      "a) Deployment",
      "b) Service",
      "c) ConfigMap",
      "d) Namespace"
    ],
    "answer": 0
  },
  {
    "question": "What does etcd store in Kubernetes?",
    "options": [
      "a) Container images",
      "b) Cluster state and configuration",
      "c) Pod logs",
      "d) User credentials only"
    ],
    "answer": 1
  },
  {
    "question": "Which command is used to check running Pods?",
    "options": [
      "a) kubectl list pods",
      "b) kubectl get pods",
      "c) kubectl pods",
      "d) kubectl show pods"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following best describes a Deployment?",
    "options": [
      "a) Defines container storage",
      "b) Defines user access policies",
      "c) Defines replica Pods and updates",
      "d) Defines Pod networking"
    ],
    "answer": 2
  },
  {
    "question": "What is the default namespace in Kubernetes?",
    "options": [
      "a) system",
      "b) root",
      "c) kube-public",
      "d) default"
    ],
    "answer": 3
  },
];
final List<Map<String, dynamic>> linuxQuestions = [
  {
    "question": "Which command is used to list files in a directory in Linux?",
    "options": [
      "a) ls",
      "b) dir",
      "c) list",
      "d) show"
    ],
    "answer": 0
  },
  {
    "question": "What does the 'cd' command do in Linux?",
    "options": [
      "a) Creates a directory",
      "b) Changes the current directory",
      "c) Copies files",
      "d) Deletes files"
    ],
    "answer": 1
  },
  {
    "question": "Which command is used to display the current working directory?",
    "options": [
      "a) pwd",
      "b) cwd",
      "c) dir",
      "d) where"
    ],
    "answer": 0
  },
  {
    "question": "What is the root user in Linux?",
    "options": [
      "a) A guest account",
      "b) A standard user",
      "c) The superuser with all permissions",
      "d) An admin group"
    ],
    "answer": 2
  },
  {
    "question": "Which command is used to change file permissions?",
    "options": [
      "a) chmod",
      "b) chperm",
      "c) perm",
      "d) access"
    ],
    "answer": 0
  },
  {
    "question": "What does the 'grep' command do?",
    "options": [
      "a) Searches text in files",
      "b) Deletes files",
      "c) Moves files",
      "d) Displays disk usage"
    ],
    "answer": 0
  },
  {
    "question": "Which symbol is used for redirecting output to a file?",
    "options": [
      "a) |",
      "b) >",
      "c) &",
      "d) *"
    ],
    "answer": 1
  },
  {
    "question": "What does the 'top' command show?",
    "options": [
      "a) Top-level directories",
      "b) Running processes and system usage",
      "c) Only logged-in users",
      "d) File permissions"
    ],
    "answer": 1
  },
  {
    "question": "Which command is used to compress files in Linux?",
    "options": [
      "a) compress",
      "b) zip",
      "c) tar",
      "d) Both b and c"
    ],
    "answer": 3
  },
  {
    "question": "Which directory contains configuration files in Linux?",
    "options": [
      "a) /bin",
      "b) /etc",
      "c) /home",
      "d) /usr"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> awsQuestions = [
  {
    "question": "What does AWS stand for?",
    "options": [
      "a) Amazon Web Service",
      "b) Advanced Web Server",
      "c) Amazon Web Services",
      "d) Automated Web Solutions"
    ],
    "answer": 2
  },
  {
    "question": "Which AWS service is used for object storage?",
    "options": [
      "a) EC2",
      "b) S3",
      "c) RDS",
      "d) Lambda"
    ],
    "answer": 1
  },
  {
    "question": "Which AWS service provides virtual servers in the cloud?",
    "options": [
      "a) S3",
      "b) Lambda",
      "c) EC2",
      "d) CloudFront"
    ],
    "answer": 2
  },
  {
    "question": "What does AWS Lambda provide?",
    "options": [
      "a) Serverless compute",
      "b) Object storage",
      "c) Database hosting",
      "d) File system management"
    ],
    "answer": 0
  },
  {
    "question": "Which AWS service is a managed relational database?",
    "options": [
      "a) S3",
      "b) RDS",
      "c) DynamoDB",
      "d) Redshift"
    ],
    "answer": 1
  },
  {
    "question": "Which AWS service is used for NoSQL databases?",
    "options": [
      "a) RDS",
      "b) DynamoDB",
      "c) S3",
      "d) Aurora"
    ],
    "answer": 1
  },
  {
    "question": "Which AWS service distributes content globally with low latency?",
    "options": [
      "a) CloudTrail",
      "b) CloudWatch",
      "c) CloudFront",
      "d) S3"
    ],
    "answer": 2
  },
  {
    "question": "Which AWS service is used for monitoring resources?",
    "options": [
      "a) CloudTrail",
      "b) CloudWatch",
      "c) Inspector",
      "d) GuardDuty"
    ],
    "answer": 1
  },
  {
    "question": "Which AWS service is primarily for Infrastructure as Code (IaC)?",
    "options": [
      "a) CloudFormation",
      "b) CloudFront",
      "c) CloudWatch",
      "d) ECS"
    ],
    "answer": 0
  },
  {
    "question": "Which AWS service lets you run containers?",
    "options": [
      "a) EC2",
      "b) ECS",
      "c) S3",
      "d) CloudFront"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> cloudflareQuestions = [
  {
    "question": "What is Cloudflare primarily known for?",
    "options": [
      "a) Domain registration",
      "b) Content Delivery Network (CDN) and security services",
      "c) Cloud storage",
      "d) Virtual servers"
    ],
    "answer": 1
  },
  {
    "question": "Which Cloudflare service helps protect websites from DDoS attacks?",
    "options": [
      "a) Cloudflare Pages",
      "b) Cloudflare Workers",
      "c) Cloudflare DDoS Protection",
      "d) Cloudflare DNS"
    ],
    "answer": 2
  },
  {
    "question": "Which Cloudflare service provides serverless functions?",
    "options": [
      "a) Cloudflare Pages",
      "b) Cloudflare Workers",
      "c) Cloudflare CDN",
      "d) Cloudflare DNS"
    ],
    "answer": 1
  },
  {
    "question": "Cloudflare DNS is known for being fast and secure. What is its public DNS IP?",
    "options": [
      "a) 1.1.1.1",
      "b) 8.8.8.8",
      "c) 4.4.4.4",
      "d) 9.9.9.9"
    ],
    "answer": 0
  },
  {
    "question": "Which Cloudflare product helps cache content closer to users?",
    "options": [
      "a) Cloudflare CDN",
      "b) Cloudflare Workers",
      "c) Cloudflare Pages",
      "d) Cloudflare Tunnel"
    ],
    "answer": 0
  },
  {
    "question": "What does Cloudflare Pages provide?",
    "options": [
      "a) Static site hosting",
      "b) Database management",
      "c) File storage",
      "d) Virtual machines"
    ],
    "answer": 0
  },
  {
    "question": "Cloudflare Zero Trust provides security for?",
    "options": [
      "a) Websites only",
      "b) Internal applications and users",
      "c) DNS servers",
      "d) Email hosting"
    ],
    "answer": 1
  },
  {
    "question": "Which protocol does Cloudflare support to improve website performance?",
    "options": [
      "a) HTTP/1.1",
      "b) HTTP/2 and HTTP/3",
      "c) FTP",
      "d) SMTP"
    ],
    "answer": 1
  },
  {
    "question": "Cloudflare Argo is used for?",
    "options": [
      "a) Faster, more reliable routing",
      "b) Static file storage",
      "c) Web design templates",
      "d) DNS filtering"
    ],
    "answer": 0
  },
  {
    "question": "Which Cloudflare service provides encrypted tunnels to protect apps?",
    "options": [
      "a) Cloudflare Tunnel",
      "b) Cloudflare CDN",
      "c) Cloudflare R2",
      "d) Cloudflare Pages"
    ],
    "answer": 0
  },
];
final List<Map<String, dynamic>> terraformQuestions = [
  {
    "question": "What is Terraform primarily used for?",
    "options": [
      "a) Application development",
      "b) Infrastructure as Code (IaC)",
      "c) Database management",
      "d) Continuous Integration"
    ],
    "answer": 1
  },
  {
    "question": "Which language is used to write Terraform configuration files?",
    "options": [
      "a) YAML",
      "b) JSON",
      "c) HCL (HashiCorp Configuration Language)",
      "d) XML"
    ],
    "answer": 2
  },
  {
    "question": "Which command is used to initialize a Terraform working directory?",
    "options": [
      "a) terraform apply",
      "b) terraform plan",
      "c) terraform init",
      "d) terraform validate"
    ],
    "answer": 2
  },
  {
    "question": "What does 'terraform plan' do?",
    "options": [
      "a) Creates infrastructure immediately",
      "b) Shows execution plan without making changes",
      "c) Deletes existing infrastructure",
      "d) Validates HCL syntax only"
    ],
    "answer": 1
  },
  {
    "question": "Which file stores the Terraform state?",
    "options": [
      "a) terraform.tfvars",
      "b) terraform.tfstate",
      "c) main.tf",
      "d) variables.tf"
    ],
    "answer": 1
  },
  {
    "question": "What is the purpose of Terraform providers?",
    "options": [
      "a) To connect Terraform with different cloud platforms",
      "b) To run Terraform faster",
      "c) To secure Terraform files",
      "d) To format code automatically"
    ],
    "answer": 0
  },
  {
    "question": "Which command is used to apply infrastructure changes?",
    "options": [
      "a) terraform build",
      "b) terraform run",
      "c) terraform apply",
      "d) terraform execute"
    ],
    "answer": 2
  },
  {
    "question": "What is the use of 'terraform destroy'?",
    "options": [
      "a) Remove all infrastructure managed by Terraform",
      "b) Delete only unused resources",
      "c) Destroy Terraform configuration files",
      "d) Reset Terraform state file"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following can be defined in Terraform configuration files?",
    "options": [
      "a) Resources",
      "b) Variables",
      "c) Providers",
      "d) All of the above"
    ],
    "answer": 3
  },
  {
    "question": "What is Terraform Cloud used for?",
    "options": [
      "a) Storing Docker images",
      "b) Managing remote state and team collaboration",
      "c) Running virtual machines",
      "d) Hosting websites"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> springBootQuestions = [
  {
    "question": "What is Spring Boot primarily used for?",
    "options": [
      "a) Building stand-alone, production-ready Spring applications",
      "b) Front-end UI development",
      "c) Game development",
      "d) Mobile app testing"
    ],
    "answer": 0
  },
  {
    "question": "Which annotation is used to mark a class as a Spring Boot application?",
    "options": [
      "a) @SpringApp",
      "b) @SpringBootApplication",
      "c) @EnableSpring",
      "d) @SpringMain"
    ],
    "answer": 1
  },
  {
    "question": "Which file is commonly used to configure Spring Boot applications?",
    "options": [
      "a) config.xml",
      "b) settings.json",
      "c) application.properties or application.yml",
      "d) bootstrap.ini"
    ],
    "answer": 2
  },
  {
    "question": "What does the @RestController annotation do?",
    "options": [
      "a) Defines a data entity",
      "b) Creates RESTful web services",
      "c) Configures database connection",
      "d) Handles application security"
    ],
    "answer": 1
  },
  {
    "question": "Which embedded server is used by default in Spring Boot?",
    "options": [
      "a) Apache Tomcat",
      "b) Jetty",
      "c) Undertow",
      "d) GlassFish"
    ],
    "answer": 0
  },
  {
    "question": "Which dependency manager is commonly used with Spring Boot?",
    "options": [
      "a) Maven or Gradle",
      "b) npm",
      "c) pip",
      "d) composer"
    ],
    "answer": 0
  },
  {
    "question": "Which annotation is used to inject a dependency in Spring Boot?",
    "options": [
      "a) @Autowired",
      "b) @InjectHere",
      "c) @Dependency",
      "d) @BeanInject"
    ],
    "answer": 0
  },
  {
    "question": "What does Spring Boot Starter provide?",
    "options": [
      "a) A set of convenient dependency descriptors",
      "b) A code editor",
      "c) A testing framework",
      "d) A database engine"
    ],
    "answer": 0
  },
  {
    "question": "Which command is used to run a Spring Boot application?",
    "options": [
      "a) java -run",
      "b) mvn spring-boot:run",
      "c) spring start",
      "d) boot:run"
    ],
    "answer": 1
  },
  {
    "question": "What is the use of application.properties in Spring Boot?",
    "options": [
      "a) Define build scripts",
      "b) Configure application settings like server port and DB connection",
      "c) Store frontend code",
      "d) Manage test cases"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> systemDesignQuestions = [
  {
    "question": "What is the main goal of System Design?",
    "options": [
      "a) To define how data is stored and accessed",
      "b) To design scalable, efficient, and maintainable systems",
      "c) To write frontend code",
      "d) To create UML diagrams only"
    ],
    "answer": 1
  },
  {
    "question": "What does 'Scalability' in system design mean?",
    "options": [
      "a) Ability to handle increasing load by adding resources",
      "b) Making UI responsive",
      "c) Reducing code duplication",
      "d) Adding more databases"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is an example of horizontal scaling?",
    "options": [
      "a) Adding more RAM to a server",
      "b) Upgrading CPU in a machine",
      "c) Adding more servers to distribute the load",
      "d) Replacing HDD with SSD"
    ],
    "answer": 2
  },
  {
    "question": "What is a Load Balancer used for?",
    "options": [
      "a) Distribute network traffic across multiple servers",
      "b) Store user passwords",
      "c) Compile source code",
      "d) Manage caching strategies"
    ],
    "answer": 0
  },
  {
    "question": "What is a CDN (Content Delivery Network) mainly used for?",
    "options": [
      "a) Storing databases",
      "b) Delivering content to users from servers closer to them",
      "c) Handling authentication",
      "d) Encrypting data at rest"
    ],
    "answer": 1
  },
  {
    "question": "Which database is more suitable for handling unstructured data?",
    "options": [
      "a) Relational Database (SQL)",
      "b) NoSQL Database",
      "c) Graph Database",
      "d) Time-series Database"
    ],
    "answer": 1
  },
  {
    "question": "What is the CAP theorem in system design?",
    "options": [
      "a) Consistency, Availability, Partition Tolerance",
      "b) Cache, API, Performance",
      "c) Code, Access, Persistence",
      "d) Connection, Authentication, Processing"
    ],
    "answer": 0
  },
  {
    "question": "What does caching improve in a system?",
    "options": [
      "a) Security",
      "b) Performance and speed of data retrieval",
      "c) Data normalization",
      "d) Code readability"
    ],
    "answer": 1
  },
  {
    "question": "Which architecture style is most common for large-scale systems?",
    "options": [
      "a) Monolithic Architecture",
      "b) Desktop Application Architecture",
      "c) File-based Architecture",
      "d) Microservices Architecture"
    ],
    "answer": 3
  },
  {
    "question": "What is a Message Queue used for in system design?",
    "options": [
      "a) To order log messages",
      "b) To replace databases",
      "c) To enable asynchronous communication between services",
      "d) To encrypt network traffic"
    ],
    "answer": 2
  },
];
final List<Map<String, dynamic>> computerScienceQuestions = [
  {
    "question": "What does CPU stand for?",
    "options": [
      "a) Central Process Unit",
      "b) Central Processing Unit",
      "c) Computer Personal Unit",
      "d) Control Processing Unit"
    ],
    "answer": 1
  },
  {
    "question": "Which data structure uses FIFO (First In First Out)?",
    "options": [
      "a) Stack",
      "b) Tree",
      "c) Linked List",
      "d) Queue"
    ],
    "answer": 3
  },
  {
    "question": "What is the time complexity of binary search?",
    "options": [
      "a) O(n)",
      "b) O(log n)",
      "c) O(n^2)",
      "d) O(1)"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is an example of an operating system?",
    "options": [
      "a) Java",
      "b) Python",
      "c) Linux",
      "d) HTML"
    ],
    "answer": 2
  },
  {
    "question": "In computer networks, what does IP stand for?",
    "options": [
      "a) Internet Protocol",
      "b) Internal Protocol",
      "c) Internet Provider",
      "d) Interface Program"
    ],
    "answer": 0
  },
  {
    "question": "Which data structure is used in recursion?",
    "options": [
      "a) Queue",
      "b) Array",
      "c) Stack",
      "d) Graph"
    ],
    "answer": 2
  },
  {
    "question": "Which sorting algorithm has the best average time complexity?",
    "options": [
      "a) Bubble Sort",
      "b) Merge Sort",
      "c) Insertion Sort",
      "d) Selection Sort"
    ],
    "answer": 1
  },
  {
    "question": "What is the smallest unit of data in a computer?",
    "options": [
      "a) Byte",
      "b) Nibble",
      "c) Word",
      "d) Bit"
    ],
    "answer": 3
  },
  {
    "question": "Which of the following is a relational database?",
    "options": [
      "a) MongoDB",
      "b) MySQL",
      "c) Cassandra",
      "d) Redis"
    ],
    "answer": 1
  },
  {
    "question": "What does DNS stand for in networking?",
    "options": [
      "a) Domain Name System",
      "b) Digital Network Server",
      "c) Data Number Service",
      "d) Domain Network Setup"
    ],
    "answer": 0
  },
];
final List<Map<String, dynamic>> dsaQuestions = [
  {
    "question": "Which data structure uses LIFO (Last In First Out)?",
    "options": [
      "a) Queue",
      "b) Stack",
      "c) Linked List",
      "d) Tree"
    ],
    "answer": 1
  },
  {
    "question": "What is the time complexity of linear search in the worst case?",
    "options": [
      "a) O(n)",
      "b) O(log n)",
      "c) O(n^2)",
      "d) O(1)"
    ],
    "answer": 0
  },
  {
    "question": "Which data structure is used to implement BFS (Breadth-First Search)?",
    "options": [
      "a) Stack",
      "b) Queue",
      "c) Linked List",
      "d) Heap"
    ],
    "answer": 1
  },
  {
    "question": "Which sorting algorithm has the best average time complexity?",
    "options": [
      "a) Bubble Sort",
      "b) Selection Sort",
      "c) Insertion Sort",
      "d) Merge Sort"
    ],
    "answer": 3
  },
  {
    "question": "Which data structure is best suited for implementing recursion?",
    "options": [
      "a) Queue",
      "b) Stack",
      "c) Heap",
      "d) Graph"
    ],
    "answer": 1
  },
  {
    "question": "What is the space complexity of QuickSort?",
    "options": [
      "a) O(n)",
      "b) O(1)",
      "c) O(log n)",
      "d) O(n log n)"
    ],
    "answer": 2
  },
  {
    "question": "Which data structure is used for priority scheduling?",
    "options": [
      "a) Stack",
      "b) Queue",
      "c) Heap",
      "d) Graph"
    ],
    "answer": 2
  },
  {
    "question": "In a binary search tree (BST), the left child is always:",
    "options": [
      "a) Greater than the root",
      "b) Smaller than the root",
      "c) Equal to the root",
      "d) Random value"
    ],
    "answer": 1
  },
  {
    "question": "What is the time complexity of searching in a balanced binary search tree?",
    "options": [
      "a) O(n)",
      "b) O(log n)",
      "c) O(n^2)",
      "d) O(1)"
    ],
    "answer": 1
  },
  {
    "question": "Which algorithm is used to find the shortest path in a weighted graph?",
    "options": [
      "a) DFS",
      "b) BFS",
      "c) Dijkstra’s Algorithm",
      "d) Kruskal’s Algorithm"
    ],
    "answer": 2
  },
];
final List<Map<String, dynamic>> designSystemQuestions = [
  {
    "question": "What is a Design System?",
    "options": [
      "a) A collection of UI components, guidelines, and patterns for building products",
      "b) A backend framework",
      "c) A database management tool",
      "d) A mobile OS"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is NOT a component of a Design System?",
    "options": [
      "a) UI Components",
      "b) Design Tokens",
      "c) APIs",
      "d) Typography Guidelines"
    ],
    "answer": 2
  },
  {
    "question": "What are Design Tokens used for?",
    "options": [
      "a) Secure user authentication",
      "b) Store design values like colors, spacing, and typography",
      "c) Manage cloud servers",
      "d) Handle user input validation"
    ],
    "answer": 1
  },
  {
    "question": "Which popular tool is often used to create and manage Design Systems?",
    "options": [
      "a) Photoshop",
      "b) Figma",
      "c) Eclipse",
      "d) IntelliJ IDEA"
    ],
    "answer": 1
  },
  {
    "question": "What is the main benefit of using a Design System?",
    "options": [
      "a) Increases code complexity",
      "b) Improves design consistency and reusability",
      "c) Reduces collaboration",
      "d) Slows down development"
    ],
    "answer": 1
  },
  {
    "question": "Which company created the Material Design System?",
    "options": [
      "a) Apple",
      "b) Microsoft",
      "c) Google",
      "d) Adobe"
    ],
    "answer": 2
  },
  {
    "question": "What is the atomic design methodology based on?",
    "options": [
      "a) Atoms, Molecules, Organisms, Templates, Pages",
      "b) Classes, Objects, Inheritance",
      "c) Tables, Rows, Columns",
      "d) APIs, Endpoints, Databases"
    ],
    "answer": 0
  },
  {
    "question": "In a Design System, typography guidelines usually include:",
    "options": [
      "a) Database schemas",
      "b) Font families, sizes, weights, and spacing",
      "c) API endpoints",
      "d) Cloud storage policies"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is an example of a Design System?",
    "options": [
      "a) Bootstrap",
      "b) Material Design",
      "c) Fluent Design",
      "d) All of the above"
    ],
    "answer": 3
  },
  {
    "question": "What role does accessibility play in a Design System?",
    "options": [
      "a) It ensures designs are usable by everyone, including people with disabilities",
      "b) It improves database performance",
      "c) It speeds up server response time",
      "d) It reduces memory usage"
    ],
    "answer": 0
  },
];
final List<Map<String, dynamic>> softwareDesignArchitectureQuestions = [
  {
    "question": "What is the main goal of software architecture?",
    "options": [
      "a) To define coding standards",
      "b) To provide a high-level structure and organization of a system",
      "c) To manage developer teams",
      "d) To create UI components"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is an architectural pattern?",
    "options": [
      "a) Bubble Sort",
      "b) DFS Algorithm",
      "c) MVC (Model-View-Controller)",
      "d) Hashing"
    ],
    "answer": 2
  },
  {
    "question": "What does SOLID in software design represent?",
    "options": [
      "a) Five principles of object-oriented design",
      "b) A type of database",
      "c) A network protocol",
      "d) A testing framework"
    ],
    "answer": 0
  },
  {
    "question": "Which architecture is most suitable for large, scalable systems?",
    "options": [
      "a) Monolithic Architecture",
      "b) Microservices Architecture",
      "c) File-based Architecture",
      "d) Procedural Architecture"
    ],
    "answer": 1
  },
  {
    "question": "What is the main role of design patterns in software engineering?",
    "options": [
      "a) To solve common design problems with reusable solutions",
      "b) To improve hardware performance",
      "c) To reduce data storage",
      "d) To enhance network security"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is a creational design pattern?",
    "options": [
      "a) Singleton",
      "b) Observer",
      "c) Strategy",
      "d) Adapter"
    ],
    "answer": 0
  },
  {
    "question": "In layered architecture, which layer typically handles business rules?",
    "options": [
      "a) Presentation Layer",
      "b) Business Logic Layer",
      "c) Data Access Layer",
      "d) Infrastructure Layer"
    ],
    "answer": 1
  },
  {
    "question": "What is the main drawback of Monolithic Architecture?",
    "options": [
      "a) Hard to scale and maintain as the system grows",
      "b) Easy debugging",
      "c) Simple deployment",
      "d) High modularity"
    ],
    "answer": 0
  },
  {
    "question": "Which design principle promotes 'programming to an interface, not an implementation'?",
    "options": [
      "a) Liskov Substitution Principle",
      "b) Open/Closed Principle",
      "c) Single Responsibility Principle",
      "d) Dependency Inversion Principle"
    ],
    "answer": 3
  },
  {
    "question": "What does UML stand for in software design?",
    "options": [
      "a) Unified Modeling Language",
      "b) Universal Machine Learning",
      "c) User Management Layer",
      "d) Unified Method Library"
    ],
    "answer": 0
  },
];
final List<Map<String, dynamic>> codeReviewQuestions = [
  {
    "question": "What is the main purpose of a code review?",
    "options": [
      "a) To find bugs and improve code quality",
      "b) To increase server speed",
      "c) To replace testing",
      "d) To write documentation only"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is a benefit of code reviews?",
    "options": [
      "a) Knowledge sharing among team members",
      "b) Improved code readability",
      "c) Early detection of defects",
      "d) All of the above"
    ],
    "answer": 3
  },
  {
    "question": "What should a reviewer focus on during a code review?",
    "options": [
      "a) Variable naming and readability",
      "b) Code correctness and logic",
      "c) Performance and security issues",
      "d) All of the above"
    ],
    "answer": 3
  },
  {
    "question": "Which tool is commonly used for code reviews in Git-based projects?",
    "options": [
      "a) GitHub Pull Requests",
      "b) Google Docs",
      "c) Photoshop",
      "d) Excel"
    ],
    "answer": 0
  },
  {
    "question": "What is a good practice when giving feedback in code reviews?",
    "options": [
      "a) Be constructive and polite",
      "b) Focus only on negative points",
      "c) Avoid explaining suggestions",
      "d) Criticize the developer personally"
    ],
    "answer": 0
  },
  {
    "question": "Which metric is often improved through regular code reviews?",
    "options": [
      "a) Code Maintainability",
      "b) Hardware Speed",
      "c) Network Bandwidth",
      "d) Memory Size"
    ],
    "answer": 0
  },
  {
    "question": "When should code reviews ideally be performed?",
    "options": [
      "a) After deployment",
      "b) Before merging code into the main branch",
      "c) Only during testing phase",
      "d) After release to production"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is NOT a focus of code review?",
    "options": [
      "a) Code style and readability",
      "b) Algorithm correctness",
      "c) Business marketing strategy",
      "d) Security considerations"
    ],
    "answer": 2
  },
  {
    "question": "What type of code review is done by using automated tools?",
    "options": [
      "a) Manual Review",
      "b) Pair Programming",
      "c) Static Code Analysis",
      "d) Walkthrough"
    ],
    "answer": 2
  },
  {
    "question": "What is the main advantage of peer code review?",
    "options": [
      "a) Encourages collaboration and learning",
      "b) Replaces all testing",
      "c) Reduces project documentation",
      "d) Eliminates the need for version control"
    ],
    "answer": 0
  },
];
final List<Map<String, dynamic>> apiSecurityQuestions = [
  {
    "question": "What is the main goal of API security?",
    "options": [
      "a) To speed up API response time",
      "b) To protect APIs from unauthorized access and abuse",
      "c) To reduce API documentation size",
      "d) To make APIs look user-friendly"
    ],
    "answer": 1
  },
  {
    "question": "Which protocol is commonly used to secure API communication?",
    "options": [
      "a) HTTP",
      "b) HTTPS",
      "c) FTP",
      "d) SMTP"
    ],
    "answer": 1
  },
  {
    "question": "What does API key authentication provide?",
    "options": [
      "a) A way to uniquely identify the calling application",
      "b) A guarantee of encrypted communication",
      "c) Prevention of SQL injection",
      "d) Automatic rate limiting"
    ],
    "answer": 0
  },
  {
    "question": "Which of the following is stronger than API keys for authentication?",
    "options": [
      "a) OAuth 2.0",
      "b) Plain text passwords",
      "c) Session cookies",
      "d) None of the above"
    ],
    "answer": 0
  },
  {
    "question": "What is the purpose of rate limiting in APIs?",
    "options": [
      "a) To improve UI design",
      "b) To prevent denial-of-service (DoS) attacks",
      "c) To encrypt API responses",
      "d) To increase storage capacity"
    ],
    "answer": 1
  },
  {
    "question": "Which attack involves sending malicious input through an API?",
    "options": [
      "a) SQL Injection",
      "b) Cross-Site Scripting (XSS)",
      "c) Command Injection",
      "d) All of the above"
    ],
    "answer": 3
  },
  {
    "question": "What does JSON Web Token (JWT) help with in API security?",
    "options": [
      "a) Securing front-end design",
      "b) Stateless authentication between client and server",
      "c) Reducing API response size",
      "d) Encrypting database tables"
    ],
    "answer": 1
  },
  {
    "question": "Which header is commonly used to prevent CSRF attacks in APIs?",
    "options": [
      "a) X-CSRF-Token",
      "b) X-Content-Type-Options",
      "c) Cache-Control",
      "d) Accept-Language"
    ],
    "answer": 0
  },
  {
    "question": "Why should APIs avoid exposing detailed error messages?",
    "options": [
      "a) To make the UI cleaner",
      "b) To prevent attackers from learning system details",
      "c) To reduce server load",
      "d) To improve user experience"
    ],
    "answer": 1
  },
  {
    "question": "What is the best practice for storing API keys?",
    "options": [
      "a) Hardcode them in the app",
      "b) Store them in plain text files",
      "c) Use environment variables or secure vaults",
      "d) Share them in public GitHub repos"
    ],
    "answer": 2
  },
];
final List<Map<String, dynamic>> promptEngineeringQuestions = [
  {
    "question": "What is prompt engineering?",
    "options": [
      "a) Writing code for APIs",
      "b) Optimizing database queries",
      "c) Building machine learning pipelines",
      "d) Designing effective inputs for AI models"
    ],
    "answer": 1
  },
  {
    "question": "Which of the following is a key goal of prompt engineering?",
    "options": [
      "a) To reduce API latency",
      "b) To get accurate and useful responses from AI models",
      "c) To secure user authentication",
      "d) To build web applications"
    ],
    "answer": 1
  },
  {
    "question": "What is 'few-shot prompting'?",
    "options": [
      "a) Providing the model with zero input",
      "b) Giving multiple examples within the prompt",
      "c) Providing one or two examples to guide the model",
      "d) Running the model multiple times"
    ],
    "answer": 2
  },
  {
    "question": "Which type of prompting gives NO examples to the model?",
    "options": [
      "a) Zero-shot prompting",
      "b) Few-shot prompting",
      "c) Chain-of-thought prompting",
      "d) Multi-shot prompting"
    ],
    "answer": 0
  },
  {
    "question": "What is chain-of-thought prompting mainly used for?",
    "options": [
      "a) Generating UI layouts",
      "b) Improving logical reasoning and step-by-step answers",
      "c) Reducing memory usage",
      "d) Encrypting outputs"
    ],
    "answer": 1
  },
  {
    "question": "Which technique helps the AI break down complex problems?",
    "options": [
      "a) Zero-shot prompting",
      "b) Chain-of-thought prompting",
      "c) Few-shot prompting",
      "d) Direct prompting"
    ],
    "answer": 1
  },
  {
    "question": "What is the role of context in prompt engineering?",
    "options": [
      "a) To confuse the model",
      "b) To speed up database queries",
      "c) To reduce training data size",
      "d) To give the model relevant background information"
    ],
    "answer": 3
  },
  {
    "question": "Which of these is a best practice in prompt engineering?",
    "options": [
      "a) Keep prompts vague and short",
      "b) Use clear, structured, and specific instructions",
      "c) Avoid examples at all costs",
      "d) Always use random wording"
    ],
    "answer": 1
  },
  {
    "question": "What does 'instruction tuning' in models refer to?",
    "options": [
      "a) Training models to follow human-written instructions better",
      "b) Reducing token size in prompts",
      "c) Optimizing system hardware",
      "d) Encrypting data before sending"
    ],
    "answer": 0
  },
  {
    "question": "Which future skill is closely linked with prompt engineering?",
    "options": [
      "a) UI design",
      "b) Data entry",
      "c) Human-AI collaboration",
      "d) Hardware maintenance"
    ],
    "answer": 2
  },
];
final List<Map<String, dynamic>> aiAgentsQuestions = [
  {
    "question": "What is an AI agent?",
    "options": [
      "a) A program that perceives its environment and takes actions",
      "b) A database query system",
      "c) A web server application",
      "d) A programming language"
    ],
    "answer": 0
  },
  {
    "question": "Which component allows an AI agent to sense its environment?",
    "options": [
      "a) Actuators",
      "b) Sensors",
      "c) Memory",
      "d) Compiler"
    ],
    "answer": 1
  },
  {
    "question": "What do actuators in an AI agent do?",
    "options": [
      "a) Store knowledge",
      "b) Process data",
      "c) Take actions in the environment",
      "d) Provide inputs to the agent"
    ],
    "answer": 2
  },
  {
    "question": "Which type of AI agent uses condition-action rules (if-then)?",
    "options": [
      "a) Model-based agent",
      "b) Reflex agent",
      "c) Learning agent",
      "d) Utility-based agent"
    ],
    "answer": 1
  },
  {
    "question": "Which AI agent maintains an internal model of the world?",
    "options": [
      "a) Reflex agent",
      "b) Utility-based agent",
      "c) Goal-based agent",
      "d) Model-based agent"
    ],
    "answer": 3
  },
  {
    "question": "Which AI agent selects actions based on goals?",
    "options": [
      "a) Goal-based agent",
      "b) Reflex agent",
      "c) Model-based agent",
      "d) Database agent"
    ],
    "answer": 0
  },
  {
    "question": "Which AI agent chooses actions to maximize happiness or performance?",
    "options": [
      "a) Utility-based agent",
      "b) Reflex agent",
      "c) Goal-based agent",
      "d) Scripted agent"
    ],
    "answer": 0
  },
  {
    "question": "Which of these is an example of a learning agent?",
    "options": [
      "a) A static rule-based chatbot",
      "b) A thermostat with fixed rules",
      "c) A self-driving car improving over time",
      "d) A web server responding to requests"
    ],
    "answer": 2
  },
  {
    "question": "What is the main advantage of learning agents?",
    "options": [
      "a) They adapt and improve from experience",
      "b) They always use static knowledge",
      "c) They only work in fixed environments",
      "d) They don’t need feedback"
    ],
    "answer": 0
  },
  {
    "question": "Which concept is central to multi-agent systems?",
    "options": [
      "a) Agents working in complete isolation",
      "b) Agents competing or cooperating with each other",
      "c) Agents ignoring their environment",
      "d) Agents only using reflex actions"
    ],
    "answer": 1
  },
];
final List<Map<String, dynamic>> aiRedTeamQuestions = [
  {
    "question": "What is AI Red Teaming?",
    "options": [
      "a) Building AI models",
      "b) Testing AI systems for vulnerabilities",
      "c) Deploying AI to production",
      "d) Training AI datasets"
    ],
    "answer": 1
  },
  {
    "question": "What is the main goal of AI Red Teaming?",
    "options": [
      "a) To maximize model accuracy",
      "b) To improve software UI",
      "c) To replace human testers",
      "d) To identify risks and weaknesses in AI systems"
    ],
    "answer": 3
  },
  {
    "question": "Which of the following is an example of an AI Red Teaming task?",
    "options": [
      "a) Writing unit tests for code",
      "b) Prompt injection testing in LLMs",
      "c) Designing model architecture",
      "d) Collecting training data"
    ],
    "answer": 1
  },
  {
    "question": "AI Red Teaming is similar to which security practice?",
    "options": [
      "a) Penetration testing",
      "b) Code refactoring",
      "c) Software debugging",
      "d) Model compression"
    ],
    "answer": 0
  },
  {
    "question": "Which risk does AI Red Teaming help uncover?",
    "options": [
      "a) Bias in models",
      "b) Adversarial attacks",
      "c) Data leakage",
      "d) All of the above"
    ],
    "answer": 3
  },
  {
    "question": "What is a prompt injection attack?",
    "options": [
      "a) Modifying the AI training dataset",
      "b) Tricking AI with malicious inputs in prompts",
      "c) Increasing model parameters",
      "d) Compressing input tokens"
    ],
    "answer": 1
  },
  {
    "question": "Which AI system type requires Red Teaming?",
    "options": [
      "a) Only chatbots",
      "b) Only vision models",
      "c) Any AI model deployed to users",
      "d) Only small models"
    ],
    "answer": 2
  },
  {
    "question": "Who usually performs AI Red Teaming?",
    "options": [
      "a) Only AI researchers",
      "b) Security experts and adversarial ML specialists",
      "c) UI designers",
      "d) End users"
    ],
    "answer": 1
  },
  {
    "question": "Why is continuous AI Red Teaming important?",
    "options": [
      "a) AI models remain static forever",
      "b) Threats and attacks evolve over time",
      "c) It reduces training costs",
      "d) It makes models smaller"
    ],
    "answer": 1
  },
  {
    "question": "Which industry uses AI Red Teaming most?",
    "options": [
      "a) Banking and Finance",
      "b) Healthcare",
      "c) Government and Defense",
      "d) All of the above"
    ],
    "answer": 3
  },
];

late List<Map<String, dynamic>> activeQuestions; 
 @override
  void initState() {
    super.initState();
    if (widget.courseName == "TypeScript") {
      activeQuestions = typeScriptQuestions;
    }else if (widget.courseName == "Node.js") {
    activeQuestions = nodeJsQuestions;
    }else if (widget.courseName == "React") {
    activeQuestions = reactQuestions;
    }else if (widget.courseName == "Vue.js") {
    activeQuestions = vueQuestions;
    }else if (widget.courseName == "Angular") {
    activeQuestions = angularQuestions;
    }else if (widget.courseName == "GraphQL") {
    activeQuestions = graphQlQuestions;
    }else if (widget.courseName == "PHP") {
    activeQuestions = phpQuestions;
    }else if (widget.courseName == "Python") {
    activeQuestions = pythonQuestions;
    }else if (widget.courseName == "Java") {
    activeQuestions = javaQuestions;
    }else if (widget.courseName == "C++") {
    activeQuestions = cppQuestions;
    }else if (widget.courseName == "Go") {
    activeQuestions = goQuestions;
    }else if (widget.courseName == "Rust") {
    activeQuestions = rustQuestions;
    }else if (widget.courseName == "SQL") {
    activeQuestions = sqlQuestions;
    }else if (widget.courseName == "MongoDB") {
    activeQuestions = mongoDbQuestions;
    }else if (widget.courseName == "Redis") {
    activeQuestions = redisQuestions;
    }else if (widget.courseName == "Docker") {
    activeQuestions = dockerQuestions;
    }else if (widget.courseName == "Kubernetes") {
    activeQuestions = kubernetesQuestions;
    }else if (widget.courseName == "Linux") {
    activeQuestions = linuxQuestions;
    }else if (widget.courseName == "AWS") {
    activeQuestions = awsQuestions;
    }else if (widget.courseName == "Cloudflare") {
    activeQuestions = cloudflareQuestions;
    }else if (widget.courseName == "Terraform") {
    activeQuestions = terraformQuestions;
    }else if (widget.courseName == "Spring Boot") {
    activeQuestions = springBootQuestions;
    }else if (widget.courseName == "Systen Design") {
    activeQuestions = systemDesignQuestions;
    }else if (widget.courseName == "Computer Science") {
    activeQuestions = computerScienceQuestions;
    }else if (widget.courseName == "Fundamentals of DSA") {
    activeQuestions = dsaQuestions;
    }else if (widget.courseName == "Design System") {
    activeQuestions = designSystemQuestions;
    }else if (widget.courseName == "Software Design & Architecture") {
    activeQuestions = softwareDesignArchitectureQuestions;
    }else if (widget.courseName == "Code Review") {
    activeQuestions = codeReviewQuestions;
    }else if (widget.courseName == "API Security") {
    activeQuestions = apiSecurityQuestions;
    }else if (widget.courseName == "Prompt Engineering") {
    activeQuestions = promptEngineeringQuestions;
    }else if (widget.courseName == "AI Agents") {
    activeQuestions = aiAgentsQuestions;
    }else if (widget.courseName == "AI Red Teaming") {
    activeQuestions = aiRedTeamQuestions;
    }else {
      activeQuestions = questions; // default JavaScript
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

                  // ✅ Highlight correct & wrong answers
                  Color optionColor = Colors.grey.shade600;
                  if (selectedOption != null) {
                    if (index == currentQ["answer"] && selectedOption == index) {
                      optionColor = Colors.green; // Correct answer chosen
                    } else if (index == selectedOption &&
                        selectedOption != currentQ["answer"]) {
                      optionColor = Colors.red; // Wrong answer chosen
                    } else if (index == currentQ["answer"]) {
                      optionColor = Colors.green; // Highlight correct one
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
                  "🎉 You finished the ${widget.courseName} Skill Test!\n\n"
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
        child: const Text("Next", style: TextStyle(color: Colors.white)),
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