class MyProduct {
  final int id;
  final String name;
  final String desc;
  final String image;
  final String category;
  final double price;
  MyProduct({
    required this.id,
    required this.name,
    required this.desc,
    required this.image,
    required this.category,
    required this.price,
  });

}

class Product {
  static List<MyProduct> allProduct = [
    MyProduct(
      id: 1,
      name: 'IPhone 13 Pro',
      desc: 'One of the best mobile that i have used it for so many years.',
      image: 'assets/images/Mb1.jpg',
      category: 'Trending Now',
      price: 1500,
    ),
    MyProduct(
      id: 1,
      name: 'IPhone 13 Pro Max',
      desc: 'One of the best mobile that i have used it for so many years.',
      image: 'assets/images/Mb2.jpg',
      category: 'Trending Now',
      price: 1500,
    ),
    MyProduct(
      id: 1,
      name: 'Speaker Pro',
      desc: 'One of the best mobile that i have used it for so many years.',
      image: 'assets/images/SP1.jpg',
      category: 'Trending Now',
      price: 1500,
    ),
    MyProduct(
      id: 1,
      name: 'Speaker',
      desc: 'One of the best Speaker that i have used it for so many years.',
      image: 'assets/images/SP1.jpg',
      category: 'Trending Now',
      price: 1500,
    ),
    MyProduct(
      id: 1,
      name: 'Speaker Pro',
      desc: 'One of the best mobile that i have used it for so many years.',
      image: 'assets/images/charger1.jpg',
      category: 'Trending Now',
      price: 100,
    ),
    MyProduct(
      id: 1,
      name: 'Speaker',
      desc: 'One of the best Speaker that i have used it for so many years.',
      image: 'assets/images/charger2.jpg',
      category: 'Trending Now',
      price: 900,
    ),
  ];
  static List<MyProduct> mobilePhones = [
    MyProduct(
      id: 1,
      name: 'IPhone 13 Pro',
      desc: 'One of the best mobile that i have used it for so many years.',
      image: 'assets/images/Mb1.jpg',
      category: 'Trending Now',
      price: 1500,
    ),
    MyProduct(
      id: 1,
      name: 'IPhone 13 Pro Max',
      desc: 'One of the best mobile that i have used it for so many years.',
      image: 'assets/images/Mb2.jpg',
      category: 'Trending Now',
      price: 1500,
    ),
  ];
  static List<MyProduct> speakers = [
    MyProduct(
      id: 1,
      name: 'speaker Pro',
      desc: 'One of the best mobile that i have used it for so many years.',
      image: 'assets/images/SP1.jpg',
      category: 'Trending Now',
      price: 1500,
    ),
    MyProduct(
      id: 2,
      name: 'Speaker',
      desc: 'One of the best Speaker that i have used it for so many years.',
      image: 'assets/images/SP2.jpg',
      category: 'Trending Now',
      price: 1500,
    ),MyProduct(
      id: 3,
      name: 'Speaker Pro',
      desc: 'One of the best mobile that i have used it for so many years.',
      image: 'assets/images/SP2.jpg',
      category: 'Trending Now',
      price: 1500,
    ),
    MyProduct(
      id: 4,
      name: 'Speaker',
      desc: 'One of the best Speaker that i have used it for so many years.',
      image: 'assets/images/SP1.jpg',
      category: 'Trending Now',
      price: 1500,
    ),
  ];
  static List<MyProduct> chargers = [
    MyProduct(
      id: 1,
      name: 'Charger',
      desc: 'One of the best Charger that i have used it for so many years.',
      image: 'assets/images/charger1.jpg',
      category: 'Trending Now',
      price: 100,
    ),
    MyProduct(
      id: 2,
      name: 'Charger',
      desc: 'One of the best Charger that i have used it for so many years.',
      image: 'assets/images/charger2.jpg',
      category: 'Trending Now',
      price: 100,
    ),
    MyProduct(
      id: 3,
      name: 'Charger',
      desc: 'One of the best Charger that i have used it for so many years.',
      image: 'assets/images/charger3.jpg',
      category: 'Trending Now',
      price: 100,
    ),
    MyProduct(
      id: 4,
      name: 'Charger',
      desc: 'One of the best Charger that i have used it for so many years.',
      image: 'assets/images/charger5.jpg',
      category: 'Trending Now',
      price: 100,
    ),
  ];

  num get totalPrice=>allProduct.fold(0, (total,current)=>total+current.price);

}

List<MyProduct>cartItems= [];



