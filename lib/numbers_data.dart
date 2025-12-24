// lib/numbers_data.dart

class NumberItem {
  final String number;          // الرقم كـ string عشان يتعرض كبير
  final String word;            // الكلمة التمثيلية (مثل "One Finger")
  final String image;           // مسار الصورة
  final String numberSound;     // صوت نطق الرقم (one.mp3, two.mp3 ...)
  final String wordSound;       // صوت نطق الكلمة (finger.mp3 للكل)

  NumberItem({
    required this.number,
    required this.word,
    required this.image,
    required this.numberSound,
    required this.wordSound,
  });
}

final List<NumberItem> numbersData = [
  NumberItem(
    number: "1",
    word: "One Finger",
    image: "images/numbers/one_finger.png",
    numberSound: "sounds/numbers/one.mp3",
    wordSound: "sounds/words/finger.mp3",
  ),
  NumberItem(
    number: "2",
    word: "Two Fingers",
    image: "images/numbers/two_fingers.png",
    numberSound: "sounds/numbers/two.mp3",
    wordSound: "sounds/words/fingers.mp3",
  ),
  NumberItem(
    number: "3",
    word: "Three Fingers",
    image: "images/numbers/three_fingers.png",
    numberSound: "sounds/numbers/three.mp3",
    wordSound: "sounds/words/fingers.mp3",
  ),
  NumberItem(
    number: "4",
    word: "Four Fingers",
    image: "images/numbers/four_fingers.png",
    numberSound: "sounds/numbers/four.mp3",
    wordSound: "sounds/words/fingers.mp3",
  ),
  NumberItem(
    number: "5",
    word: "Five Fingers",
    image: "images/numbers/five_fingers.png",
    numberSound: "sounds/numbers/five.mp3",
    wordSound: "sounds/words/fingers.mp3",
  ),
  NumberItem(
    number: "6",
    word: "Six Fingers",
    image: "images/numbers/six_fingers.png",
    numberSound: "sounds/numbers/six.mp3",
    wordSound: "sounds/words/fingers.mp3",
  ),
  NumberItem(
    number: "7",
    word: "Seven Fingers",
    image: "images/numbers/seven_fingers.png",
    numberSound: "sounds/numbers/seven.mp3",
    wordSound: "sounds/words/fingers.mp3",
  ),
  NumberItem(
    number: "8",
    word: "Eight Fingers",
    image: "images/numbers/eight_fingers.png",
    numberSound: "sounds/numbers/eight.mp3",
    wordSound: "sounds/words/fingers.mp3",
  ),
  NumberItem(
    number: "9",
    word: "Nine Fingers",
    image: "images/numbers/nine_fingers.png",
    numberSound: "sounds/numbers/nine.mp3",
    wordSound: "sounds/words/fingers.mp3",
  ),
  NumberItem(
    number: "10",
    word: "Ten Fingers",
    image: "images/numbers/ten_fingers.png",
    numberSound: "sounds/numbers/ten.mp3",
    wordSound: "sounds/words/fingers.mp3",
  ),
];