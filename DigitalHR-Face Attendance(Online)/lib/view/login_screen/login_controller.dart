import 'package:cnfaceattendance/repository/loginrepository.dart';
import 'package:cnfaceattendance/utils/alertbox.dart';
import 'package:cnfaceattendance/view/home_screen/home_screen.dart';
import 'package:cnfaceattendance/view/employeeregisterscreen/employeeregistercontroller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final LoginRepository repository = LoginRepository();

  void loginClicked(String email, String password) {
    if (!formKey.currentState!.validate()) {
      return;
    }
    loginApi(email, password);
  }

  void loginApi(String email, String password) async {
    try {
      customLoader();
      var response = await repository.loginApi(email, password);
      Get.back();

      // Sauvegarder le token et ATTENDRE que l'écriture soit complète
      await repository.saveLoginDetails(response!.data.token,response.data.appPassword);
      // Navigation vers HomeScreen
      Get.offAll( const HomeScreen());
      // Déclencher la synchronisation des données APRÈS la navigation et la sauvegarde du token
      Future.delayed(const Duration(milliseconds: 1000), () {
        // Créer ou trouver le EmployeeRegisterController et déclencher la synchronisation
        try {
          final employeeController = Get.put(EmployeeRegisterController());
          employeeController.getUserListFromApi();
        } catch (e) {
          print('Erreur lors de la synchronisation des employés: $e');
        }
      });
      showAlert("Login Successful");
    } catch (e) {
      Get.back();
      showAlert(e.toString());
    }
  }
}
