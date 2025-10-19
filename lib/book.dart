class BookModel {
  String? imageAsset;
  String? bookname;
  String? bookrating;
  String? year;
  final List<Map>? cast;
  final List<Map>? comment;
  BookModel(
      {this.imageAsset,
      this.bookname,
      this.bookrating,
      this.year,
      this.cast,
      this.comment});
}

final forYouImages = [
  BookModel(imageAsset: 'assets/images/foryou1.jpg'),
  BookModel(imageAsset: 'assets/images/foryou2.jpg'),
  BookModel(imageAsset: 'assets/images/foryou3.jpg'),
  BookModel(imageAsset: 'assets/images/foryou4.jpg'),
];

final popularImages = [
  BookModel(
    imageAsset: '',
    bookname: '',
    cast: [
      {
        'name': "heart lock",
        "role": "pp",
        "image": ""
      }
    ])
];
