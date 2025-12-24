// lib/shapes_data.dart

class ShapeItem {
  final String shapeName;       // "Circle"
  final String displayName;     // "Circle"
  final String image;           // مسار الصورة
  final String shapeSound;      // صوت نطق الشكل

  ShapeItem({
    required this.shapeName,
    required this.displayName,
    required this.image,
    required this.shapeSound,
  });
}

final List<ShapeItem> shapesData = [
  ShapeItem(
    shapeName: "Circle",
    displayName: "Circle",
    image: "images/shapes/circle.png",
    shapeSound: "sounds/shapes/circle.mp3",
  ),
  ShapeItem(
    shapeName: "Square",
    displayName: "Square",
    image: "images/shapes/square.png",
    shapeSound: "sounds/shapes/square.mp3",
  ),
  ShapeItem(
    shapeName: "Triangle",
    displayName: "Triangle",
    image: "images/shapes/triangle.png",
    shapeSound: "sounds/shapes/triangle.mp3",
  ),
  ShapeItem(
    shapeName: "Rectangle",
    displayName: "Rectangle",
    image: "images/shapes/rectangle.png",
    shapeSound: "sounds/shapes/rectangle.mp3",
  ),
  ShapeItem(
    shapeName: "Star",
    displayName: "Star",
    image: "images/shapes/star.png",
    shapeSound: "sounds/shapes/star.mp3",
  ),
  ShapeItem(
    shapeName: "Heart",
    displayName: "Heart",
    image: "images/shapes/heart.png",
    shapeSound: "sounds/shapes/heart.mp3",
  ),
  ShapeItem(
    shapeName: "Oval",
    displayName: "Oval",
    image: "images/shapes/oval.png",
    shapeSound: "sounds/shapes/oval.mp3",
  ),
  ShapeItem(
    shapeName: "Diamond",
    displayName: "Diamond",
    image: "images/shapes/diamond.png",
    shapeSound: "sounds/shapes/diamond.mp3",
  ),
];