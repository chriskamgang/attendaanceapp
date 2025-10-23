import 'package:cnfaceattendance/data/local/db/face_id_db.dart';
import 'package:cnfaceattendance/data/local/preferences.dart';
import 'package:cnfaceattendance/data/remote/dio_client/dio_client.dart';
import 'package:cnfaceattendance/data/remote/network_url/network_url.dart';
import 'package:cnfaceattendance/data/remote/response/face_id_response.dart';
import 'package:cnfaceattendance/model/isarmodel/face_id_model.dart';
import 'package:cnfaceattendance/utils/exceptionhandler.dart';
import 'package:dio/dio.dart';

class FaceIdRepository {
  final DioClient dioClient = DioClient();
  final prefernces = Preferences();

  final faceIDdb = FaceIdDb();

  Future<void> addFaceId(FaceIdModel faceIdModel) async {
    faceIDdb.createFaceId(faceIdModel);
  }

  Future<FaceIdResponse?> faceIdApi(int userid, String faceId) async {
    final token = await prefernces.getToken();
    try {
      var response = await dioClient.post(
          savefaceidurl,
          {'user_id': userid, 'data': faceId},
          {},
          {'Authorization': 'Bearer $token'});
      return FaceIdResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw exceptionHandler(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<FaceIdModel>> getAllFaceIdsFromApi() async {
    final token = await prefernces.getToken();
    try {
      print('🌐 API: Requête vers $getallFaceIdUrl');
      var response = await dioClient.get(
          getallFaceIdUrl, {}, {'Authorization': 'Bearer $token'});

      print('📦 API Response status: ${response.data?['status']}');
      print('📦 API Response message: ${response.data?['message']}');

      final List<FaceIdModel> faceIds = [];
      if (response.data != null && response.data['data'] != null) {
        print('📊 Nombre de Face IDs dans la réponse: ${response.data['data'].length}');

        for (int i = 0; i < response.data['data'].length; i++) {
          var item = response.data['data'][i];
          print('  Parsing Face ID #${i + 1}:');
          print('    → Raw user_id: ${item['user_id']} (type: ${item['user_id'].runtimeType})');
          print('    → Raw data: ${item['data']?.substring(0, item['data']?.length > 50 ? 50 : item['data']?.length ?? 0)}...');

          faceIds.add(FaceIdModel(item['user_id'], item['data']));
        }
        print('✅ Parsing terminé: ${faceIds.length} Face IDs créés');
      } else {
        print('⚠️ Aucune donnée dans la réponse API');
      }
      return faceIds;
    } on DioException catch (e) {
      print('❌ DioException: ${e.message}');
      throw exceptionHandler(e);
    } catch (e, stackTrace) {
      print('❌ Exception inattendue: $e');
      print('Stack trace: $stackTrace');
      rethrow;
    }
  }

  Future<void> createAllFaceIds(List<FaceIdModel> faceIds) async {
    await faceIDdb.createAllFaceId(faceIds);
  }

  Future<List<FaceIdModel>> getAllFaceIds() async {
    return await faceIDdb.getAllFaceId();
  }
}
