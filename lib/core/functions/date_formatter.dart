import 'package:intl/intl.dart';

String formatDate(String iso) {
  // بما أن فيه Z => UTC
  final dtUtc = DateTime.parse(iso);

  // إذا بدك تعرضه بتوقيت الجهاز (local)
  final dtLocal = dtUtc.toLocal();

  // اختر الفورمات اللي بدك إياه
  return DateFormat('dd/MM/yyyy - HH:mm').format(dtLocal);
}
