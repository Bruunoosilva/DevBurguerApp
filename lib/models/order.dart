import 'package:hive/hive.dart';

part 'order.g.dart';

@HiveType(typeId: 0)
class Order extends HiveObject {
  @HiveField(0)
  String customer;

  @HiveField(1)
  String item;

  @HiveField(2)
  double price;

  Order({
    required this.customer,
    required this.item,
    required this.price,
  });
}
