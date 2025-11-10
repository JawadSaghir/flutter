// void main(){
//   print("hello dart");
//   int number = 21;
//   print(number);
//   dynamic name = "Dart";
//   print(name);
//   name = 3.14;
//   print(name);
//   name= 2;
//   print(name);
//   var data = "Dart Language";
//   data = "Flutter Framework";
//   print(data);
//   const myconst =2;
//   print(myconst);
//   const date = DateTime.now().hour; // const is for compile time value You cannot define on the runtime.
//   // to fix this issue we need a datatype that is defined on the runtime. Like inputing a value from user.

// }


// void main(){
//   print(" hello wolrd");
//   const bool yes= true;
//   const bool no = false;
//   const DoesOneEqualTwo = 1==2;
//   print(DoesOneEqualTwo);


//   const andtrue = 1<2 && 2>1;
//   print(andtrue);
//   const andflase = 1>2 && 2<1;
//   print(andflase);

//   if ( 2 > 1){
//     print("You're right!");
//     const insideif = "okay";
//   }
  
//   // print(insideif);
// }
void main(){
    const score =  83;
    const result = score >= 60 ? "You have Passed" : "Failed";
    print(result);
    const number =3;
    switch(number){
      case 1:
          print("One");
          break;
      case 2:
          print("Two");
          break;
      case 3:
          print("Three");
          break;
      case 4:
          print("Four");
          break;
      default:
        print("I'm not familiar.");

    }
  const str = "King";
  switch (str) {
    case "lion":
      print("Lion is Lion");
    case "monkey":
      print("You are monkey");
    case "king":
      print("You are a king");
    default:
      print("You are not among the animals");
  }
}
