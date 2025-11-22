class Item {
  final String id; // unique ID for each item
  final String name; // name of the item
  final String imagePath; // local path of the image
  final String note; // additional notes about the item
  final String category; // category of the item
  final DateTime dateAdded; // date when the item was added

  Item({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.note,
    required this.category,
    required this.dateAdded,
  });
}
