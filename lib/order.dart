import 'package:hive/hive.dart';
import 'cart_item.dart';

part 'order.g.dart';

@HiveType(typeId: 2)
class Order extends HiveObject {
  @HiveField(0)
  final String orderId;

  @HiveField(1)
  final String customerName;

  @HiveField(2)
  final String address;

  @HiveField(3)
  final List<CartItem> items;

  @HiveField(4)
  final double totalAmount;

  Order({
    required this.orderId,
    required this.customerName,
    required this.address,
    required this.items,
    required this.totalAmount,
  });
}