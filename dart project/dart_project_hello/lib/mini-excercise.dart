double averageAge = 29.5;
const double actualllyDouble = 3; 
class Num {
  var num;
  Num(this.num){
    print("The number is $num");
  }
  static String? world(){
    print("The World is bery cruel! ");
    return null;
  }
  dynamic (int number){
      
  }
  
}
String  test([double? value]){// Its means the value is optional not required
  final pi = value;
  print("The value of pi is $pi");
  return pi.toString();
}

int integerTest(){
  print("This is integer test");
  return 0;
}

String isAdult(int age,{required int year , String country = "Unknown"}){/// for the purporse of named paramters . We use reuqired for the purpose of getting 
  print("Checking adult status for age $age in year $year for country $country");
  if(age >= 18){
    return "true";
  } else {
    return "false";
  }
}
void main(){
      const lion = "King of Jungle";
      print(lion);
      test();
      averageAge += 1.0;
      var number = Num(10);
      var value = number.num;
      if (value is int) {
        value = value.toDouble();
      }
      print("Lion is a string with value: $lion");
          print("Constant double value is $value");
      print("The average age is $averageAge years.");

      while (averageAge < 35) {
        averageAge += 1.0;
        print("Increasing average age to $averageAge");
      }
      var data = integerTest();
      print("Integer test returned: $data");

      justtest();
      test();
      isAdult(20, year:2024,country:  "USA");
}

String justtest(){
  const name = "Dart Language";
  print("The name is $name");
  Num.world();
  return name;
}
// we cannot run 