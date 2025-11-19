class Post {
  final int id;
  final String title;
  final String image;
  final double price;

  Post({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
  });

  factory Post.fromJson(Map<String, dynamic> json){
    return Post(
      id: json['id'],
      title: json['title'],
      image: json['image'],
      price: (json['price'] as num),
    );
  }
}