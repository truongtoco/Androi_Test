void baiTap1(){
  List<String> students = ["Minh", "Lan", "Hoa", "Nam"];

  students.add("An");
  students.add("Bình");
  print("Danh sách học sinh ban đầu: $students");
  print("Số lượng học sinh: ${students.length}");

  if (students.contains("An")) {
    print("An có trong danh sách.");
  } else {
    print("An không có trong danh sách.");
  }

  students.removeAt(0);

  print("Danh sách sau khi xóa: $students");
}
void baiTap2(){
  String text = "học dart rất thú vị dart giúp phát triển ứng dụng mobile";
  print("Câu gốc: $text");
  List<String> words = text.split(" ");
  print("Các từ: $words");
  Set<String> uniqWord = words.toSet();
  print("Các từ duy nhất: $uniqWord");
  print("Số lượng từ duy nhất: ${uniqWord.length}");

  Set<String> upperWord = uniqWord.map((word) => word.toUpperCase()).toSet();
  print("Chuỗi sau viết hoa: ${upperWord.join("-")}");
}
void baiTap3(){
  List<Map<String, dynamic>> products = [
    {"ten": "Laptop", "gia": 15000000, "soLuong": 5},
    {"ten": "Dien thoai", "gia": 8000000, "soLuong": 15},
    {"ten": "Tai nghe", "gia": 500000, "soLuong": 30},
    {"ten": "Chuot", "gia": 200000, "soLuong": 8},
  ];
  print("Danh sách sản phẩm:");
  for(var item in products){
    print("${item["ten"]} - ${item["gia"]} - ${item["soLuong"]}");
  }
  num toTal = 0;
  for (var p in products) {
    toTal += p["gia"] * p["soLuong"];
  }
  print("Tổng giá trị kho : $toTalđ");
  var maxPrice = products.reduce((a, b) => a["gia"] > b["gia"] ? a : b);
  print("Sản phẩm có giá cao nhất: ${maxPrice["ten"]} - ${maxPrice["gia"]}đ");
  var pGreater = products.where((p) => p["soLuong"] > 10).toList();
  print("Sản phẩm có số lượng > 10:");
  for(var p in pGreater){
    print("${p["ten"]}:${p["gia"]} cái");
  }
  Set<String> nameP = products.map((p) => p["ten"].toString()).toSet();
  print("Set tên sản phẩm: $nameP");
}
void main() {
  print("=== BÀI TẬP 1: QUẢN LÝ DANH SÁCH HỌC SINH ===\n");
  baiTap1();

  print("\n=== BÀI TẬP 2: XỬ LÝ CHUỖI VÀ SET ===\n");
  baiTap2();

  print("\n=== BÀI TẬP 3: QUẢN LÝ SẢN PHẨM ===\n");
  baiTap3();

  print("\n=== HOÀN THÀNH TẤT CẢ BÀI TẬP ===");
}