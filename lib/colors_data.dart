// lib/colors_data.dart

class ColorItem {
  final String colorName;       // "Red"
  final String displayName;     // "Red Apple" أو "Red"
  final String image;           // مسار الصورة
  final String colorSound;      // صوت نطق اللون

  ColorItem({
    required this.colorName,
    required this.displayName,
    required this.image,
    required this.colorSound,
  });
}

final List<ColorItem> colorsData = [
  ColorItem(
    colorName: "Red",
    displayName: "Red Apple",
    image: "images/colors/red_apple.png",
    colorSound: "sounds/colors/red.mp3",
  ),
  ColorItem(
    colorName: "Blue",
    displayName: "Blue Sky",
    image: "images/colors/blue_sky.jpg",
    colorSound: "sounds/colors/blue.mp3",
  ),
  ColorItem(
    colorName: "Green",
    displayName: "Green Tree",
    image: "images/colors/green_tree.jpg",
    colorSound: "sounds/colors/green.mp3",
  ),
  ColorItem(
    colorName: "Yellow",
    displayName: "Yellow Sun",
    image: "images/colors/yellow_sun.jpg",
    colorSound: "sounds/colors/yellow.mp3",
  ),
  ColorItem(
    colorName: "Orange",
    displayName: "Orange Fruit",
    image: "images/colors/orange_fruit.png",
    colorSound: "sounds/colors/orange.mp3",
  ),
  ColorItem(
    colorName: "Purple",
    displayName: "Purple Grapes",
    image: "images/colors/purple_grapes.png",
    colorSound: "sounds/colors/purple.mp3",
  ),
  ColorItem(
    colorName: "Pink",
    displayName: "Pink Flower",
    image: "images/colors/pink_flower.png",
    colorSound: "sounds/colors/pink.mp3",
  ),
  ColorItem(
    colorName: "Brown",
    displayName: "Brown Bear",
    image: "images/colors/brown_bear.jpg",
    colorSound: "sounds/colors/brown.mp3",
  ),
  ColorItem(
    colorName: "Black",
    displayName: "Black Cat",
    image: "images/colors/black_cat.png",
    colorSound: "sounds/colors/black.mp3",
  ),
  ColorItem(
    colorName: "White",
    displayName: "White Cloud",
    image: "images/colors/white_cloud.jpg",
    colorSound: "sounds/colors/white.mp3",
  ),
];