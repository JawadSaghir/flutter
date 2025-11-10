void main(){
  final user = User.anonymous()
  ..name =  "jawad"
  ..id = "s30220";
  print(user.toString());
}

class User {
  String name = "du";
  String id = "dum";

  // User(this.name, this.id);
  User.anonymous(){
    id = "";
    name= "king";
  }
  // @override
  String toString(){
    return 'User(id: $id, name: $name )';
  
  }
}