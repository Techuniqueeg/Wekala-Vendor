import 'package:wekala_vendor/common/models/response_model.dart';
import 'package:wekala_vendor/features/order/domain/models/order_details_model.dart';
import 'package:wekala_vendor/features/order_edit/domain/models/edit_order_body_model.dart';
import 'package:wekala_vendor/features/store/domain/models/item_model.dart';

abstract class OrderEditServiceInterface {
  List<OrderDetailsModel> prepareEditList(List<OrderDetailsModel>? source);
  OrderDetailsModel buildDirectItem(Item item);
  EditOrderBodyModel buildEditBody(int orderId, List<OrderDetailsModel> items);
  Future<ResponseModel> updateOrder(Map<String, dynamic> body);
}
