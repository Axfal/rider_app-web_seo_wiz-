class LoginModel {
  final int? statusCode;
  final Data? data;
  final String? message;
  final bool? success;

  LoginModel({
    this.statusCode,
    this.data,
    this.message,
    this.success,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      statusCode: json['statusCode'] as int?,
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
      message: json['message'] as String?,
      success: json['success'] as bool?,
    );
  }

  Map<String, dynamic> toJson() => {
    'statusCode': statusCode,
    'data': data?.toJson(),
    'message': message,
    'success': success,
  };
}

class Data {
  final User? user;
  final String? accessToken;
  final String? refreshToken;

  Data({
    this.user,
    this.accessToken,
    this.refreshToken,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'user': user?.toJson(),
    'accessToken': accessToken,
    'refreshToken': refreshToken,
  };
}

class User {
  final String? id;
  final String? avatar;
  final String? username;
  final String? email;
  final String? phone;
  final String? city;
  final String? country;
  final String? role;
  final String? dob;
  final bool? isVerified;
  final bool? isActive;
  final String? status;
  final bool? isOnline;
  final bool? twoStepVerification;
  final String? deliveryCompany;
  final DeliveryRiderStock? deliveryRiderStock;
  final String? vehicleDetails;
  final String? createdBy;
  final String? team;
  final int? rating;
  final String? warehouse;
  final bool? forgotPasswordRequest;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  User({
    this.id,
    this.avatar,
    this.username,
    this.email,
    this.phone,
    this.city,
    this.country,
    this.role,
    this.dob,
    this.isVerified,
    this.isActive,
    this.status,
    this.isOnline,
    this.twoStepVerification,
    this.deliveryCompany,
    this.deliveryRiderStock,
    this.vehicleDetails,
    this.createdBy,
    this.team,
    this.rating,
    this.warehouse,
    this.forgotPasswordRequest,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] as String?,
      avatar: json['avatar'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      city: json['city'] as String?,
      country: json['country'] as String?,
      role: json['role'] as String?,
      dob: json['dob'] as String?,
      isVerified: json['isVerified'] as bool?,
      isActive: json['isActive'] as bool?,
      status: json['status'] as String?,
      isOnline: json['isOnline'] as bool?,
      twoStepVerification: json['twoStepVerification'] as bool?,
      deliveryCompany: json['deliveryCompany'] as String?,
      deliveryRiderStock: json['deliveryRiderStock'] != null
          ? DeliveryRiderStock.fromJson(json['deliveryRiderStock'])
          : null,
      vehicleDetails: json['vehicleDetails'] as String?,
      createdBy: json['createdBy'] as String?,
      team: json['team'] as String?,
      rating: json['rating'] as int?,
      warehouse: json['warehouse'] as String?,
      forgotPasswordRequest: json['forgotPasswordRequest'] as bool?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      v: json['__v'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'avatar': avatar,
    'username': username,
    'email': email,
    'phone': phone,
    'city': city,
    'country': country,
    'role': role,
    'dob': dob,
    'isVerified': isVerified,
    'isActive': isActive,
    'status': status,
    'isOnline': isOnline,
    'twoStepVerification': twoStepVerification,
    'deliveryCompany': deliveryCompany,
    'deliveryRiderStock': deliveryRiderStock?.toJson(),
    'vehicleDetails': vehicleDetails,
    'createdBy': createdBy,
    'team': team,
    'rating': rating,
    'warehouse': warehouse,
    'forgotPasswordRequest': forgotPasswordRequest,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    '__v': v,
  };
}

class DeliveryRiderStock {
  final int? filledCylinders;
  final int? emptyCylinders;
  final int? damagedCylinders;
  final int? missingCylinders;
  final String? id;

  DeliveryRiderStock({
    this.filledCylinders,
    this.emptyCylinders,
    this.damagedCylinders,
    this.missingCylinders,
    this.id,
  });

  factory DeliveryRiderStock.fromJson(Map<String, dynamic> json) {
    return DeliveryRiderStock(
      filledCylinders: json['filledCylinders'] as int?,
      emptyCylinders: json['emptyCylinders'] as int?,
      damagedCylinders: json['damagedCylinders'] as int?,
      missingCylinders: json['missingCylinders'] as int?,
      id: json['_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'filledCylinders': filledCylinders,
    'emptyCylinders': emptyCylinders,
    'damagedCylinders': damagedCylinders,
    'missingCylinders': missingCylinders,
    '_id': id,
  };
}
