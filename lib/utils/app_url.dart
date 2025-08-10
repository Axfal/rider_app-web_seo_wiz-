class AppUrl{
  static const String baseUrl = 'http://152.53.82.172:4000/api/v1/delivery-riders';


  static const String login = 'http://152.53.82.172:4000/api/v1/users/login';
  static const String currentOrder = '$baseUrl/current-orders';
  static const String onHoldOrder = '$baseUrl/on-hold-orders';
  static const String getCancelOrders = '$baseUrl/cancelled-orders?limit=10&page=1';
  static const String updateOrder = 'http://152.53.82.172:4000/api/v1/orders/';

}