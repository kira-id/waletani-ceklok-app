// import 'package:internet_connection_checker/internet_connection_checker.dart';

class WifiService {
  // Check if the current wifi name has a prefix or matches the stored router name.
  Future<bool> checkWifiConnection(String storedRouterName) async {
    // bool isConnected = await InternetConnectionChecker.instance.hasConnection;
    // if (isConnected) {
    //   // For wifi name checking, we might need additional package
    //   // since internet_connection_checker doesn't provide wifi info
    //   String currentWifiName = await getCurrentWifiName();
    //   if (currentWifiName.startsWith('Ceklok_SMK_') ||
    //       currentWifiName == storedRouterName) {
    //     return true;
    //   }
    // }
    return false;
  }

  Future<String> getCurrentWifiName() async {
    // You'll still need a way to get the wifi name
    // Consider using wifi_info_flutter or network_info_plus for this
    return 'Ceklok_SMK_Example';
  }
}