void main(List<String> arguments) {
  var firstName = 'To';
  String lastName = 'Minh Truong';
  print('FirstName = $firstName, LastName: $lastName');
  String fullName = firstName + ' ' + lastName;
  print('fullName: $fullName');

  var poem = '''
    In a dark night,
    With anxious love inflamed,
    Forth unobserved I went,
    ''';
  print(poem);
  if(poem.isEmpty){
    print('Empty');
  }else{
    print('Not Empty');
  }
  List<int> num = [1,2,3];
  num.add(4);
}
