import 'package:cnfaceattendance/model/isarmodel/usermodel.dart';
import 'package:cnfaceattendance/repository/delete_face_id_repository.dart';
import 'package:cnfaceattendance/repository/deleteuserrepository.dart';
import 'package:cnfaceattendance/repository/faceidrepository.dart';
import 'package:cnfaceattendance/repository/getuserrepository.dart';
import 'package:cnfaceattendance/utils/alertbox.dart';
import 'package:cnfaceattendance/view/employeeregisterscreen/editemployeescreen/editemployeescreen.dart';
import 'package:cnfaceattendance/view/scanscreen/scanscreen.dart';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'newemployeescreen/newemployeeregisterscreen.dart';

class EmployeeRegisterController extends GetxController {
  final repositiory = GetUserRepositiory();
  final deleteUserrepository = DeleteUserRepository();
  final deleteFaceIDrepository = DeleteFaceIDRepository();
  final faceIdRepository = FaceIdRepository();
  RxString image = ''.obs;

  final picker = ImagePicker();
  final userlist = <User>[].obs;

  void goToEditEmployee(int userId) {
    Get.to(const EditEmployeeScreen(), arguments: {"userId": userId});
  }

  Future<int> getFaceIdCountUser(int userId) async {
    return await repositiory.getAllFaceIdByUserId(userId);
  }

  void goToNewEmployee() {
    Get.to(NewEmployeeRegisterScreen());
  }

  void scanFaceId(int id, String name) async {
    Get.to(const ScanScreen(), arguments: {"userId": id, "username": name});
  }

  @override
  void onInit() {
    // NE PAS appeler getUserListFromApi() ici car le token n'est pas encore disponible
    // Cette méthode sera appelée manuellement depuis LoginController après la sauvegarde du token
    queryForAllUser();
    super.onInit();
  }

  void queryForAllUser() {
    final queryForAlluser = repositiory.queryForAlluser();
    Stream<List<User>> queryChanged =
        queryForAlluser.watch(fireImmediately: true);

    queryChanged.listen((users) {
      userlist.value = users;
    });
  }

  Future<void> getUserListFromApi() async {
    try {
      userlist.clear();
      userlist.addAll(await repositiory.getAlluser());

      final users = <User>[];
      var response = await repositiory.getUserListFromApi();
      for (var data in response!.data) {
        final user =
            userlist.where((element) => element.userId == data.id).firstOrNull;
        if (user != null) {
          user.userId = data.id;
          user.address = data.address;
          user.name = data.name;
          user.dob = data.dob;
          user.email = data.email;
          user.mobile = data.mobile;
          user.image = data.image;
          user.shiftId = int.parse(data.shiftId);
          user.shifttype = data.shifttype;
          user.departmentId = int.parse(data.departmentId);
          users.add(user);
        } else {
          final newuser = User(
              data.id,
              data.name,
              data.dob,
              data.email,
              data.mobile,
              data.address,
              data.image,
              int.parse(data.shiftId),
              int.parse(data.departmentId));
          users.add(
            newuser,
          );
        }
      }
      deleteUserrepository.deleteAlluser();
      deleteFaceIDrepository.deleteAllFaceIds();
      repositiory.createAlluser(users);

      // Télécharger et sauvegarder tous les Face IDs depuis le serveur
      try {
        print('========================================');
        print('📥 DÉBUT: Téléchargement des Face IDs depuis l\'API');
        final faceIds = await faceIdRepository.getAllFaceIdsFromApi();
        print('✅ Téléchargés: ${faceIds.length} Face IDs depuis le serveur');

        // Afficher les détails de chaque Face ID téléchargé
        for (int i = 0; i < faceIds.length; i++) {
          print('  Face ID #${i + 1}:');
          print('    → User ID: ${faceIds[i].userId} (type: ${faceIds[i].userId.runtimeType})');
          print('    → Data length: ${faceIds[i].faceId.length} caractères');
          print('    → Data preview: ${faceIds[i].faceId.substring(0, faceIds[i].faceId.length > 50 ? 50 : faceIds[i].faceId.length)}...');
        }

        print('💾 DÉBUT: Sauvegarde dans la base de données locale Isar');
        await faceIdRepository.createAllFaceIds(faceIds);
        print('✅ Sauvegarde terminée');

        // Vérifier ce qui a été sauvegardé
        final savedFaceIds = await faceIdRepository.getAllFaceIds();
        print('✅ Vérification: ${savedFaceIds.length} Face IDs trouvés dans la base locale');

        // Vérifier pour chaque utilisateur
        for (var user in users) {
          final userFaceCount = await repositiory.getAllFaceIdByUserId(user.userId);
          print('  → User ID ${user.userId} (${user.name}): $userFaceCount Face IDs');
        }
        print('========================================');
      } catch (e, stackTrace) {
        print('❌ ERREUR lors du téléchargement des Face IDs: $e');
        print('Stack trace: $stackTrace');
      }
    } catch (e) {
      showAlert(e.toString());
    }
  }

  Future<void> deleteUserFromApi(int userid) async {
    try {
      customLoader();
      await deleteUserrepository.deleteUserFromApi(userid);
      await deleteUserrepository.deleteUserFromDbbyId(userid);
       deleteFaceIDrepository.deleteFaceIdByID(userid);
      Get.back();
      showAlert('User Deleted');
    } catch (e) {
      Get.back();
      showAlert(e.toString());
    }
  }

  Future<void> deleteFaceIDFromApi(int userid) async {
    try {
      customLoader();
      await deleteFaceIDrepository.deleteUserFromApi(userid);
      deleteFaceIDrepository.deleteFaceIdByID(userid);
      Get.back();
      showAlert(' User FaceIds Deleted');
    } catch (e) {
      Get.back();
      showAlert(e.toString());
    }
  }
}
