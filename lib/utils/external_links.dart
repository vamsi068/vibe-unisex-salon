import 'package:url_launcher/url_launcher.dart';

class ExternalLinks {
  ExternalLinks._();

  static Future<void> openUrl(String url) async {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return;
    final uri = Uri.tryParse(trimmed);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Future<void> callPhone(String phone) async {
    final digits = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    if (digits.isEmpty) return;
    await launchUrl(Uri(scheme: 'tel', path: digits));
  }

  static Future<void> sendEmail(String email) async {
    if (email.trim().isEmpty) return;
    await launchUrl(Uri(scheme: 'mailto', path: email.trim()));
  }

  static Future<void> openWhatsAppBooking({
    required String whatsappNumber,
    required String brandName,
    required String customerName,
    required String phoneNumber,
    required String serviceName,
    required String date,
    required String time,
    String notes = '',
  }) async {
    final cleanNum = whatsappNumber.replaceAll(RegExp(r'[^0-9]'), '');
    final buffer = StringBuffer()
      ..writeln('Hello $brandName Team! I would like to confirm my appointment:')
      ..writeln('Name: $customerName')
      ..writeln('Phone: $phoneNumber')
      ..writeln('Service: $serviceName')
      ..writeln('Date: $date')
      ..writeln('Time: $time');
    if (notes.trim().isNotEmpty) {
      buffer.writeln('Note: ${notes.trim()}');
    }
    final encoded = Uri.encodeComponent(buffer.toString());
    final uri = Uri.parse('https://wa.me/$cleanNum?text=$encoded');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
