import 'package:midterm_app/models/bill.dart';

class BillController {
  double sumOwe(List<Bill> bills) {
    double s = 0.0;
    for (final b in bills) {
      if (b.ownerIsYou) continue;
      if (b.paidByYou) continue;
      s += b.yourOweDisplay();
    }
    return s;
  }
}
