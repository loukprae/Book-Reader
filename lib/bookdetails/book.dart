class BookModel {
  String? imageAsset;
  String? bookname;
  String? bookname2;
  String? bookrating;
  String? year;
  String? year2;
  String? year3;
  final List<Map>? cast;
  final List<Map>? comment;
  BookModel(
      {this.imageAsset,
      this.bookname,
      this.bookname2,
      this.bookrating,
      this.year,
      this.year2,
      this.cast,
      this.comment});
}

final forYouImages = [
  BookModel(imageAsset: 'assets/images/foryou12.png'),
  BookModel(imageAsset: 'assets/images/foryou2.jpg'),
  BookModel(imageAsset: 'assets/images/foryou3.jpg'),
  BookModel(imageAsset: 'assets/images/foryou4.jpg'),
  BookModel(imageAsset: 'assets/images/foryou5.jpg'),
  BookModel(imageAsset: 'assets/images/computer1.jpg'),
  BookModel(imageAsset: 'assets/images/foryou7.jpg'),
  BookModel(imageAsset: 'assets/images/foryou8.jpg'),
  BookModel(imageAsset: 'assets/images/foryou9.jpg'),
  BookModel(imageAsset: 'assets/images/foryou10.jpg'),
];

final popularImages= [
  BookModel(
      bookname: "Getting Started With Python"),
  BookModel(
      bookname: "ขันทีเคียงบัลลังก์"),
  BookModel(
      bookname: "My First Love"),
  BookModel(
      bookname: "King of Engineer"),
  BookModel(
      bookname: "หนังสือที่ไม่มีเรื่องราว"),
  BookModel(
      bookname: "เด็กไทยใจเป็นหนึ่ง"),
  BookModel(
      bookname: "นิทานเวตาล"),
  BookModel(
      bookname: "msn รุ่นพี่คนโปรด"),
  BookModel(
      bookname: "ไม่รักก็ไม่รัก"),
  BookModel(
      bookname: "ล่ามรักอาจารย์หมอ"),

];

final authorImage =[
  BookModel(year: "Thomas Theis"),
  BookModel(year: "มิมิน"),
  BookModel(year: "แยมขนมปัง"),
  BookModel(year: "Nanstory"),
  BookModel(year: "Carolina Rabei"),
  BookModel(year: "สำนักงานเขตพื้นที่การศึกษามัธยมศึกษา"),
  BookModel(year: "น.ม.ส."),
  BookModel(year: "mntlism"),
  BookModel(year: "คันฉ่องส่องจันทร์"),
  BookModel(year: "โนเนจัง"),
  BookModel(year: "Arina"),
];

final booknamesImages= [
  BookModel(
      bookname: "HTML5 JavaScript +CSS"),
  BookModel(
      bookname: "Flutter&Dart"),
  BookModel(
      bookname: "SQL Server2019"),
  BookModel(
      bookname: "Visual C# 2010"),
  BookModel(
      bookname: "ภาษา C"),
  BookModel(
      bookname: "ภาษา C++"),
  BookModel(
      bookname: "Network Security"),
  BookModel(
      bookname: "Computer Network"),
  BookModel(
      bookname: "ปัญญาประดิษฐ์"),
  BookModel(
      bookname: "Data Science form Scrath"),

];

final author =[
  BookModel(year: "จีราวุธ วารินทร์"),
  BookModel(year: "ผศ.เอกรินทร์ วทัญญูเลิศสกุล"),
  BookModel(year: "กองบรรณาธิการ ซิมพลิฟาย"),
  BookModel(year: "ธีระพล ลิ้มศรัทธา"),
  BookModel(year: "ธีรวัฒน์ ประกอบผล"),
  BookModel(year: "สุพจน์ สง่ากอง"),
  BookModel(year: "เพชร อิ่มทองคำ,รศ. ดร. จักรชัย โสอินทร์"),
  BookModel(year: "จักรชัย โสอินทร์ และคณะ"),
  BookModel(year: "รศ.ดร.เดชฤทธิ์ มณีธรรม"),
  BookModel(year: "Joel Grus"),
  BookModel(year: "Arina"),
];

final charecterImage =[
  BookModel(year: "เพ้นท์"),
  BookModel(year: "ลมหนาว"),
];

final ratingImage = [
  BookModel(bookrating: "8.3"),
  BookModel(bookrating: "8.3"),
  BookModel(bookrating: "8.3"),
  BookModel(bookrating: "8.3"),
  BookModel(bookrating: "8.3"),
  BookModel(bookrating: "8.3"),
  BookModel(bookrating: "8.3"),
  BookModel(bookrating: "8.3"),
  BookModel(bookrating: "8.3"),
  BookModel(bookrating: "8.3"),


];



