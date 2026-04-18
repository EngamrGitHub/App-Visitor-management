🔹 الأول يعني ايه OOP؟



OOP = Object Oriented Programming

يعني بدل ما تكتب كود عشوائي، بتقسم البرنامج لـ Objects (كائنات) كل واحد ليه:



صفات (Data)

أفعال (Functions)



زي الإنسان 👇



صفاته: الاسم، السن

أفعاله: بيأكل، بيشرب، بيجري
--------------------------------------------------------
🔹 يعني ايه Class؟



الـ Class هو القالب أو التصميم (Template)



💡 مثال:

تخيل إنك بتعمل "تصميم عربية"

ده اسمه Class

لكن العربية الحقيقية اللي تمشي في الشارع → دي Object



🔹 شكل الـ Class في C#

class Car

{

&#x20;   // صفات (Properties)

&#x20;   public string Color;

&#x20;   public int Speed;



&#x20;   // Function (Action)

&#x20;   public void Move()

&#x20;   {

&#x20;       Console.WriteLine("Car is moving");

&#x20;   }

}

🔹 هنا ايه اللي حصل؟

1\. الصفات (Properties)

public string Color;

public int Speed;



دي بيانات الكائن

يعني العربية لونها ايه وسرعتها كام



2\. الفنكشن (Function / Method)

public void Move()



ده الفعل اللي العربية بتعمله

زي: تتحرك، تقف، تفرمل



🔹 طيب فين الـ Object؟



الـ Class لوحده ملوش لازمة 😅

لازم نعمل منه Object



Car myCar = new Car();



💡 كده انت خلقت عربية حقيقية من التصميم



🔹 ازاي نستخدم الـ Object؟

نديها قيم:

myCar.Color = "Red";

myCar.Speed = 120;
===========================================================================
🔹 الصورة الكاملة

class Car

{

&#x20;   public string Color;

&#x20;   public int Speed;



&#x20;   public void Move()

&#x20;   {

&#x20;       Console.WriteLine("Car is moving");

&#x20;   }

}



class Program

{

&#x20;   static void Main()

&#x20;   {

&#x20;       Car myCar = new Car();



&#x20;       myCar.Color = "Red";

&#x20;       myCar.Speed = 120;



&#x20;       myCar.Move();

&#x20;   }

}
===============================================================================
🔹 يعني ايه Encapsulation؟



ببساطة:



إنك تغلف البيانات (Data) + الدوال (Functions) جوه كلاس واحد، ومتخليش أي حد يوصل للبيانات دي بشكل مباشر.



يعني تحمي الداتا بتاعتك وتتحكم مين يقدر يعدل عليها
----------------------------------------------------------------------------------
🔹 مثال من الحياة 🧠



تخيل عندك ماكينة ATM:



إنت بتتعامل مع أزرار بس (Withdraw / Deposit)

لكن مش شايف جواها الفلوس بتتحرك إزاي



ده بالظبط Encapsulation:

👉 إنت بتستخدم "واجهة"

👉 ومش شايف التفاصيل الداخلية



🔹 مثال في C# 💻

class BankAccount

{

&#x20;   private double balance; // دي مخفية



&#x20;   public void Deposit(double amount)

&#x20;   {

&#x20;       if (amount > 0)

&#x20;       {

&#x20;           balance += amount;

&#x20;       }

&#x20;   }



&#x20;   public double GetBalance()

&#x20;   {

&#x20;       return balance;

&#x20;   }

}

🔍 نشرح الكود:

balance عملناها private 👉 محدش يقدر يعدل عليها مباشرة

عملنا دوال:

Deposit() 👉 عشان نضيف فلوس

GetBalance() 👉 عشان نقرأ القيمة

❌ الغلط:

account.balance = -1000; // كارثة 😅

✅ الصح:

account.Deposit(1000);

🔹 ليه Encapsulation مهم؟

يحمي الداتا من اللعب فيها

يخليك تتحكم في التعديل (Validation)

يخلي الكود أنضف وأسهل في الصيانة
----------------------------------------------------------------------------------
🔹 أنواع الـ Access Modifier في C#

1️⃣ public



👉 مفتوح لأي حد في البرنامج كله



public string Name;



💡 أي كلاس يقدر يوصل لـ Name



2️⃣ private



👉 ده سري 😎

محدش يشوفه غير نفس الكلاس بس



private int salary;



💡 حتى لو عملت object → مش هتعرف توصله



3️⃣ protected



👉 ده نص نص



يظهر جوه الكلاس

ويظهر للكلاسات اللي وارثة منه

4️⃣ internal



👉 يظهر جوه نفس المشروع بس

(لو عندك كذا Project)



5️⃣ protected internal



👉 مزيج:



جوه المشروع

أو الكلاسات الوراثة

🔹 مثال عملي 👇

class Person

{

&#x20;   public string Name;      // أي حد يشوفه

&#x20;   private int Age;         // الكلاس بس

&#x20;   protected string Address; // الكلاس + الوراثة



&#x20;   public void SetAge(int a)

&#x20;   {

&#x20;       Age = a;

&#x20;   }



&#x20;   public int GetAge()

&#x20;   {

&#x20;       return Age;

&#x20;   }

}
=========================================================================================
Value Types

بتُخزن في Stack (مباشرة)، وبتحتفظ بنسختها الخاصة من البيانات.



// Examples:

int x = 10;           // struct

double y = 3.14;      // struct  

bool flag = true;     // struct

DateTime now;         // struct

enum Status { Active } // enum

لما تعمل assignment، بيتم نسخ القيمة:



int a = 5;

int b = a;  // b = 5 (نسخة منفصلة)

b = 10;     // a لسه 5
-----------------------------------------------
Reference Types

بتُخزن الـ reference في Stack لكن الـ object نفسه في Heap. متغيرات بتشاور على نفس المكان في الذاكرة.



// Examples:

class Person { }       // class

string name = "Ali";   // class (immutable)

int\[] numbers;         // array

object obj;            // object

delegate void MyDel(); // delegate

Person p1 = new Person();

Person p2 = p1;  // p2 بتشاور على نفس الـ object

// تغيير p2 هيغير p1
---------------------------------------------

