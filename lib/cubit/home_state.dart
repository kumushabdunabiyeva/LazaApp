abstract class HomeState {}

class HomeSuccessState extends HomeState {
  List<Map> icons = [
    {
      "icon" : "assets/icons/adidas.svg",
      "title" : "Adidas"
    },{
      "icon" : "assets/icons/nike.svg",
      "title" : "Nike"
    },{
      "icon" : "assets/icons/fila.svg",
      "title" : "Fila"
    },{
      "icon" : "assets/icons/adidas.svg",
      "title" : "Adidas"
    },{
      "icon" : "assets/icons/nike.svg",
      "title" : "Nike"
    },{
      "icon" : "assets/icons/fila.svg",
      "title" : "Fila"
    },
  ];
}

class HomeLoadingState extends HomeState {
  
}class HomeErrorState extends HomeState {
  
}
