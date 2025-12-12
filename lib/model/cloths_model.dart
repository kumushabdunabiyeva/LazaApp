
class ClothsModel {
    List<Cloth> cloths;

    ClothsModel({
        required this.cloths,
    });

    factory ClothsModel.fromJson(Map<String, dynamic> json) => ClothsModel(
        cloths: List<Cloth>.from(json["cloths"].map((x) => Cloth.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "cloths": List<dynamic>.from(cloths.map((x) => x.toJson())),
    };
}

class Cloth {
    String name;
    double rating;
    String image;
    String description;
    String location;
    String phoneNumber;
    List<Catigory>? catigories;
    List<Catigory>? menu;

    Cloth({
        required this.name,
        required this.rating,
        required this.image,
        required this.description,
        required this.location,
        required this.phoneNumber,
        this.catigories,
        this.menu,
    });

    factory Cloth.fromJson(Map<String, dynamic> json) => Cloth(
        name: json["name"],
        rating: json["rating"]?.toDouble(),
        image: json["image"],
        description: json["description"],
        location: json["location"],
        phoneNumber: json["phone_number"],
        catigories: json["catigories"] == null ? [] : List<Catigory>.from(json["catigories"]!.map((x) => Catigory.fromJson(x))),
        menu: json["menu"] == null ? [] : List<Catigory>.from(json["menu"]!.map((x) => Catigory.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "rating": rating,
        "image": image,
        "description": description,
        "location": location,
        "phone_number": phoneNumber,
        "catigories": catigories == null ? [] : List<dynamic>.from(catigories!.map((x) => x.toJson())),
        "menu": menu == null ? [] : List<dynamic>.from(menu!.map((x) => x.toJson())),
    };
}

class Catigory {
    String name;
    String price;
    String image;
    String description;
    String size;

    Catigory({
        required this.name,
        required this.price,
        required this.image,
        required this.description,
        required this.size,
    });

    factory Catigory.fromJson(Map<String, dynamic> json) => Catigory(
        name: json["name"],
        price: json["price"],
        image: json["image"],
        description: json["description"],
        size: json["size"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "price": price,
        "image": image,
        "description": description,
        "size": size,
    };
}
