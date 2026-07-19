import 'package:get/get.dart';
import 'package:wekala_vendor/api/api_client.dart';
import 'package:wekala_vendor/features/reels/domain/models/reel_model.dart';
import 'package:wekala_vendor/features/store/domain/models/item_model.dart';
import 'package:wekala_vendor/interface/repository_interface.dart';

abstract class ReelRepositoryInterface implements RepositoryInterface {
  Future<ReelsModel?> getReelsList(
    String offset,
    String status,
    String sortBy, {
    String? search,
  });
  Future<Reel?> getReelDetails(int reelId);
  Future<Response> storeReel(
    Map<String, String> body,
    List<MultipartBody> files,
  );
  Future<Response> updateReel(
    Map<String, String> body,
    List<MultipartBody> files,
  );
  Future<Response> deleteReel(int reelId);
  Future<Response> changeReelStatus(int reelId, int status);
  Future<ItemModel?> getReelAssignableItems();
}
