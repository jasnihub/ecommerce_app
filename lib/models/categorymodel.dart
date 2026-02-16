class availablemodel {
  String? title;

  String? images;
   late  int price;
  late String? description;
  late int quantity;

  availablemodel({
    required this.title,
    required this.images,
    required this.price,
    required this.description,
     this.quantity=1,
  });
}

final List<availablemodel> featured = [
  availablemodel(
    title: "Blazer",
    images:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQd4OYUfRreufpgIpwE51NVo4dbal1CGFETOw&s",
    price: 3000,
    description:
        "Blazer with soft material ,comfortable, available in all sizes. Suitable as casual wear at parties an office ",
  ),

  availablemodel(
    title: "Casual v-neck t-shirt",
    images:
        "https://static.vecteezy.com/system/resources/thumbnails/047/065/968/small/a-woman-in-a-red-v-neck-t-shirt-poses-against-a-concrete-wall-photo.jpeg",

    price: 1200,
    description:
        "T-shirts are typically made of cotton textile in a stockinette or jersey knit, which has a distinctively pliable texture compared to shirts made of woven cloth.",
  ),
  availablemodel(
    title: "loose fit jeans",
    images:
        "https://images.squarespace-cdn.com/content/v1/5d07b55d9941ab00011059ee/de616234-0aeb-4dc6-bc33-ef56a39f28eb/Best+Women%E2%80%99s+Baggy+Jeans+for+Daily+Style+_+Sabrina+Endsley+_+2.png",

    price: 1750,
    description:
        "We craft our loose fit jeans with extra material at the seat, thighs and through the leg so they hang off your frame for an easy, breezy silhouette that gives any outfit an effortless edge.",
  ),

  availablemodel(
    title: "linen pants",
    images:
        "https://media.istockphoto.com/id/1620620996/photo/outdoor-portrait-of-stylish-fashionable-woman-in-white-linen-outfit-in-tropical-resort.jpg?s=612x612&w=0&k=20&c=PMdxlb_PJDSPVw3yq9MgUhR9rdgrsGB8MalclG13evA=",
    price: 1200,
    description:
        "With a natural texture that whispers elegance and a relaxed silhouette that feels like second skin, linen pants are redefining smart-casual wear across cities.",
  ),
];
