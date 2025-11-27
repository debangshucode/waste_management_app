import 'package:flutter/material.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/transaction_history_screen/transaction_history_screen.dart';
import '../presentation/money_withdrawal_screen/money_withdrawal_screen.dart';
import '../presentation/profile_screen/profile_screen.dart';
import '../presentation/camera_capture_screen/camera_capture_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String splash = '/splash-screen';
  static const String transactionHistory = '/transaction-history-screen';
  static const String moneyWithdrawal = '/money-withdrawal-screen';
  static const String profile = '/profile-screen';
  static const String cameraCapture = '/camera-capture-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splash: (context) => const SplashScreen(),
    transactionHistory: (context) => const TransactionHistoryScreen(),
    moneyWithdrawal: (context) => const MoneyWithdrawalScreen(),
    profile: (context) => const ProfileScreen(),
    cameraCapture: (context) => const CameraCaptureScreen(),
    // TODO: Add your other routes here
  };
}
