// =========================
//  Cancelled Orders Model
// =========================
class CancelledOrdersResponse {
  int? statusCode;
  List<Order>? orders;
  String? message;
  bool? success;

  CancelledOrdersResponse({
    this.statusCode,
    this.orders,
    this.message,
    this.success,
  });

  factory CancelledOrdersResponse.fromJson(Map<String, dynamic> json) {
    return CancelledOrdersResponse(
      statusCode: json['statusCode'],
      orders: json['data']?['orders'] != null
          ? List<Order>.from(
        json['data']['orders'].map((x) => Order.fromJson(x)),
      )
          : [],
      message: json['message'],
      success: json['success'],
    );
  }
}

// =========================
//  Current Orders Model
// =========================
class CurrentOrdersResponse {
  int? statusCode;
  Order? startedOrder;
  List<Order>? currentOrders;
  String? message;
  bool? success;

  CurrentOrdersResponse({
    this.statusCode,
    this.startedOrder,
    this.currentOrders,
    this.message,
    this.success,
  });

  factory CurrentOrdersResponse.fromJson(Map<String, dynamic> json) {
    return CurrentOrdersResponse(
      statusCode: json['statusCode'],
      startedOrder: json['data']?['startedOrder'] != null
          ? Order.fromJson(json['data']['startedOrder'])
          : null,
      currentOrders: json['data']?['currentOrders'] != null
          ? List<Order>.from(
        json['data']['currentOrders'].map((x) => Order.fromJson(x)),
      )
          : [],
      message: json['message'],
      success: json['success'],
    );
  }
}

// =========================
//  On-Hold Orders Model
// =========================
class OnHoldOrdersResponse {
  int? statusCode;
  List<Order>? orders;
  String? message;
  bool? success;

  OnHoldOrdersResponse({
    this.statusCode,
    this.orders,
    this.message,
    this.success,
  });

  factory OnHoldOrdersResponse.fromJson(Map<String, dynamic> json) {
    return OnHoldOrdersResponse(
      statusCode: json['statusCode'],
      orders: json['data']?['orders'] != null
          ? List<Order>.from(
        json['data']['orders'].map((x) => Order.fromJson(x)),
      )
          : [],
      message: json['message'],
      success: json['success'],
    );
  }
}

// =========================
//  Shared Models
// =========================
class Order {
  String? id;
  String? duration;
  String? orderNumber;
  Client? client;
  Agent? agent;
  String? admin;
  dynamic commercialist;
  Agent? rider;
  List<ProductItem>? products;
  String? status;
  double? totalAmount;
  String? paymentMethod;
  String? notes;
  String? bookedVia;
  double? distanceInKm;
  double? travelTimeInMinutes;
  String? cancelReason;
  List<StatusHistory>? statusHistory;
  List<dynamic>? returns;
  DateTime? createdAt;
  DateTime? updatedAt;

  Order({
    this.id,
    this.duration,
    this.orderNumber,
    this.client,
    this.agent,
    this.admin,
    this.commercialist,
    this.rider,
    this.products,
    this.status,
    this.totalAmount,
    this.paymentMethod,
    this.notes,
    this.bookedVia,
    this.distanceInKm,
    this.travelTimeInMinutes,
    this.cancelReason,
    this.statusHistory,
    this.returns,
    this.createdAt,
    this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['_id'],
      duration: json['duration'],
      orderNumber: json['orderNumber'],
      client: json['client'] != null ? Client.fromJson(json['client']) : null,
      agent: json['agent'] != null ? Agent.fromJson(json['agent']) : null,
      admin: json['admin'],
      commercialist: json['commercialist'],
      rider: json['rider'] != null ? Agent.fromJson(json['rider']) : null,
      products: json['products'] != null
          ? List<ProductItem>.from(
        json['products'].map((x) => ProductItem.fromJson(x)),
      )
          : [],
      status: json['status'],
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      paymentMethod: json['paymentMethod'],
      notes: json['notes'],
      bookedVia: json['bookedVia'],
      distanceInKm: (json['distanceInKm'] ?? 0).toDouble(),
      travelTimeInMinutes: (json['travelTimeInMinutes'] ?? 0).toDouble(),
      cancelReason: json['cancelReason'],
      statusHistory: json['statusHistory'] != null
          ? List<StatusHistory>.from(
        json['statusHistory'].map((x) => StatusHistory.fromJson(x)),
      )
          : [],
      returns: json['returns'] ?? [],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
    );
  }
}

class Client {
  String? id;
  String? name;
  List<String>? phone;
  String? address;
  String? city;
  String? floor;
  String? neighborhood;
  String? type;
  String? notes;
  Location? location;
  String? createdBy;
  int? missingItems;
  DateTime? createdAt;
  DateTime? updatedAt;

  Client({
    this.id,
    this.name,
    this.phone,
    this.address,
    this.city,
    this.floor,
    this.neighborhood,
    this.type,
    this.notes,
    this.location,
    this.createdBy,
    this.missingItems,
    this.createdAt,
    this.updatedAt,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['_id'],
      name: json['name'],
      phone: json['phone'] != null ? List<String>.from(json['phone']) : [],
      address: json['address'],
      city: json['city'],
      floor: json['floor'],
      neighborhood: json['neighborhood'],
      type: json['type'],
      notes: json['notes'],
      location: json['location'] != null
          ? Location.fromJson(json['location'])
          : null,
      createdBy: json['createdBy'],
      missingItems: json['missingItems'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
    );
  }
}

class Location {
  double? longitude;
  double? latitude;

  Location({this.longitude, this.latitude});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      longitude: (json['longitude'] ?? 0).toDouble(),
      latitude: (json['latitude'] ?? 0).toDouble(),
    );
  }
}

class Agent {
  String? id;
  String? username;

  Agent({this.id, this.username});

  factory Agent.fromJson(Map<String, dynamic> json) {
    return Agent(
      id: json['_id'],
      username: json['username'],
    );
  }
}

class ProductItem {
  String? id;
  Product? product;
  int? quantity;
  double? price;

  ProductItem({this.id, this.product, this.quantity, this.price});

  factory ProductItem.fromJson(Map<String, dynamic> json) {
    return ProductItem(
      id: json['_id'],
      product: json['product'] != null
          ? Product.fromJson(json['product'])
          : null,
      quantity: json['quantity'],
      price: (json['price'] ?? 0).toDouble(),
    );
  }
}

class Product {
  String? id;
  String? name;
  double? price;
  String? category;
  String? sku;
  List<dynamic>? images;
  bool? returnable;
  bool? safetyApproved;
  String? createdBy;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  double? calculatedCurrentPrice;

  Product({
    this.id,
    this.name,
    this.price,
    this.category,
    this.sku,
    this.images,
    this.returnable,
    this.safetyApproved,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.calculatedCurrentPrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'],
      name: json['name'],
      price: (json['price'] ?? 0).toDouble(),
      category: json['category'],
      sku: json['sku'],
      images: json['images'],
      returnable: json['returnable'],
      safetyApproved: json['safetyApproved'],
      createdBy: json['createdBy'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
      v: json['__v'],
      calculatedCurrentPrice: (json['calculatedCurrentPrice'] ?? 0).toDouble(),
    );
  }
}

class StatusHistory {
  String? id;
  String? status;
  DateTime? timestamp;
  Agent? by;
  String? statusHistoryModel;

  StatusHistory({
    this.id,
    this.status,
    this.timestamp,
    this.by,
    this.statusHistoryModel,
  });

  factory StatusHistory.fromJson(Map<String, dynamic> json) {
    return StatusHistory(
      id: json['_id'],
      status: json['status'],
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : null,
      by: json['by'] != null ? Agent.fromJson(json['by']) : null,
      statusHistoryModel: json['statusHistoryModel'],
    );
  }
}
