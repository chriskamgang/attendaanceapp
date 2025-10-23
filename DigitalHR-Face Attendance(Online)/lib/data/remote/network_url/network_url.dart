import 'dart:io' show Platform;

const liveurl = 'http://admin1.estuairevisa.com';
const demourl = 'http://192.168.1.104:8000';

// Backend local - auto-détection iOS/Android
String get localurl {
  // Android émulateur utilise 10.0.2.2 pour accéder à la machine hôte
  // iOS simulateur utilise 127.0.0.1
  if (Platform.isAndroid) {
    return 'http://10.0.2.2:8000';
  } else {
    return 'http://127.0.0.1:8000';
  }
}

// CONFIGURATION: Changer ici pour basculer entre local/prod
// Production: const baseurl = liveurl;
// Local test: final baseurl = localurl;
final baseurl = localurl; // Backend LOCAL pour debug

final loginurl = '$baseurl/api/1.0v/login';
final logouturl = '$baseurl/api/1.0v/logout';
final getallnoticeurl = '$baseurl/api/1.0v/get-all-notice';
final getallholidayurl = '$baseurl/api/1.0v/get-all-holiday';
final getallshifturl = '$baseurl/api/1.0v/get-shift';
final saveUserurl='$baseurl/api/1.0v/save-user';
final getuserListurl='$baseurl/api/1.0v/list-user';
final updateUserurl='$baseurl/api/1.0v/update-user';
final savefaceidurl='$baseurl/api/1.0v/save-face_ids';
final getuserDetailurl='$baseurl/api/1.0v/get-user-detail';
final deleteUserUrl='$baseurl/api/1.0v/delete-user';
final deleteFaceIdUrl='$baseurl/api/1.0v/delete-face_ids';
final saveemployeeattendancedUrl='$baseurl/api/1.0v/save-employee-attendance';
final getallFaceIdUrl='$baseurl/api/1.0v/get-all-faceIds';
final dashBoardUrl='$baseurl/api/1.0v/get-dashboard';
final todayattendanceUrl='$baseurl/api/1.0v/get-today-attendance';
final updatecompanydetailsUrl='$baseurl/api/1.0v/update-company-details';
final getcompanydetaiilsuRL='$baseurl/api/1.0v/get-company-details';
final getdepartmentUrl='$baseurl/api/1.0v/get-department';

