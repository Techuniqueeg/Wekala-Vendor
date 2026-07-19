import 'package:image_picker/image_picker.dart';
import 'package:wekala_vendor/features/category/domain/models/assignable_food_model.dart';
import 'package:wekala_vendor/features/category/domain/models/category_model.dart';
import 'package:wekala_vendor/features/store/domain/models/item_model.dart';
import 'package:wekala_vendor/interface/repository_interface.dart';

abstract class CategoryRepositoryInterface implements RepositoryInterface {
  Future<dynamic> getCategoryList({
    bool isRestaurantWise = false,
    String? search,
  });
  Future<dynamic> getSubCategoryList(
    int? parentID, {
    bool isRestaurantWise = false,
  });
  Future<ItemModel?> getCategoryItemList({
    required String offset,
    required int id,
    required int isSubCategory,
  });
  Future<List<CategoryModel>?> getMyCategoryList({String search = ''});
  Future<CategoryModel?> getStoreCategoryDetails(int id);
  Future<CategoryModel?> addStoreCategory(
    List<Translation> translations,
    String priority,
    XFile? image,
  );
  Future<bool> updateStoreCategory(
    int id,
    List<Translation> translations,
    String priority,
    XFile? image,
  );
  Future<bool> deleteStoreCategory(int id);
  Future<bool> updateCategoryStatus(int id, int status);
  Future<ItemModel?> getStoreCategoryItems(int id, {required String offset});
  Future<AssignableFoodModel?> getAssignableFoods(
    int categoryId, {
    required String offset,
    String search = '',
  });
  Future<bool> assignFoodsToCategory(int categoryId, List<int> foodIds);
}
