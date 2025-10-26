class product_model {
  String ProductName;
  int ProductCode;
  String img;
  int Qty;
  int UnitPrice;
  int TotalPrice;

  //<editor-fold desc="Data Methods">
  product_model({
    required this.ProductName,
    required this.ProductCode,
    required this.img,
    required this.Qty,
    required this.UnitPrice,
    required this.TotalPrice,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is product_model &&
          runtimeType == other.runtimeType &&
          ProductName == other.ProductName &&
          ProductCode == other.ProductCode &&
          img == other.img &&
          Qty == other.Qty &&
          UnitPrice == other.UnitPrice &&
          TotalPrice == other.TotalPrice);

  @override
  int get hashCode =>
      ProductName.hashCode ^
      ProductCode.hashCode ^
      img.hashCode ^
      Qty.hashCode ^
      UnitPrice.hashCode ^
      TotalPrice.hashCode;

  @override
  String toString() {
    return 'product_model{' +
        ' ProductName: $ProductName,' +
        ' ProductCode: $ProductCode,' +
        ' img: $img,' +
        ' Qty: $Qty,' +
        ' UnitPrice: $UnitPrice,' +
        ' TotalPrice: $TotalPrice,' +
        '}';
  }

  product_model copyWith({
    String? ProductName,
    int? ProductCode,
    String? img,
    int? Qty,
    int? UnitPrice,
    int? TotalPrice,
  }) {
    return product_model(
      ProductName: ProductName ?? this.ProductName,
      ProductCode: ProductCode ?? this.ProductCode,
      img: img ?? this.img,
      Qty: Qty ?? this.Qty,
      UnitPrice: UnitPrice ?? this.UnitPrice,
      TotalPrice: TotalPrice ?? this.TotalPrice,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'ProductName': this.ProductName,
      'ProductCode': this.ProductCode,
      'img': this.img,
      'Qty': this.Qty,
      'UnitPrice': this.UnitPrice,
      'TotalPrice': this.TotalPrice,
    };
  }

  factory product_model.fromMap(Map<String, dynamic> map) {
    return product_model(
      ProductName: map['ProductName'] as String,
      ProductCode: map['ProductCode'] as int,
      img: map['img'] as String,
      Qty: map['Qty'] as int,
      UnitPrice: map['UnitPrice'] as int,
      TotalPrice: map['TotalPrice'] as int,
    );
  }

  //</editor-fold>
}