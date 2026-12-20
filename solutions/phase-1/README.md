Saaket R Katti 
261IT038

Video Drive LINK : https://drive.google.com/file/d/1uSll3gcLIKB0QHGB42tX2ko6f2nQpmKi/view?usp=drive_link

IRIS App Team Phase 1

My Project submission consists of part1_fundamentals.dart which covers the tasks required to do for part 1 and it also consists of a folder named iris_phase1 which consists of all code required to run the app as mentioned in part 3 

Main Dart code of iris_phase1 mobile application is inside iris_phase1\lib\main.dart
Local image's path is iris_phase1\assets\images\local.png

#1 Dart Fundamentals:
This task consists of three sub parts:

Part 1:Variables
age, marks, name, isActive, college, department, pi are the variables used with suitable datatypes. Var, Final and const keywords are also used. All these variables have been used to print the value

Part 2:Arithmetic operations
Basic arithmetic operations have been performed using arithmetic operators and their output has been printed

Part 3: OOP
Parent Class is Student
All Fundamentals of OOP are covered i.e.

1.Encapsulation : Declared name as private(_name), getters and setters are also used 
2.Inheritance : Class Dog and Class Cat inherits Class Animal 
3.Polymorphism : The method sound() is overriden in class Dog and Cat
4.Abstraction : Class Vehicle is made as an abstract class

#2 Installation of required dependecies

Install Dart
Install Flutter SDK along with Android Studio for android emulator
Android Emulator : Create a pixel virtual device in android studio
Also run flutter pub get and flutter pub add shared_preferences
After installing everything run flutter doctor in terminal and check whether everything is ticked 

#3 Flutter features

I used the Material App Widget to define my app. The MyApp class extends Stateless widget as the root configuration does not need to manage changing screen data. While the homescreen uses Statefull Widget as its contents changes when user submits texts or saves names. 

I used TextField Widget to accept input and TextEditingController objects to read the entered values.To re-draw parts of my app when data is modified, I called setState().

Both local and remote images were used. The local image is defined in the ‘assets’ part of the pubspec.yaml file. For remote images, a spinner is shown whilst they are downloaded and an error message is shown if they fail to download.

For name storage, I used the shared_preferences package. The app stores the names as a list of strings, loads the saved list when the screen starts, and updates the stored list when a name is added or deleted. This data is kept in the app's local preferences, so it can remain available after the app is closed and reopened.

To run the app run the following command in terminal under iris_phase1 directory

flutter run

#4 Challenges Faced

The tricky parts were pick a real one: the YAML indentation for assets, enabling Developer Mode on Windows, or the asset path and the downloading of ndk from android studio.

