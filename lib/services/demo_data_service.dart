import 'package:midterm_app/models/bill.dart';

class DemoDataService {
  static Bill ownerBill() {
    return Bill(
      title: 'ปาร์ตี้วันศุกร์',
      date: DateTime.now(),
      ownerName: 'ฉัน',
      ownerIsYou: true,
      participants: [
        Participant(
          name: 'ฉัน',
          baseShare: 220.0,
          items: ['พิซซ่า', 'ค่าน้ำ', 'ค่าบริการ'],
          isYou: true,
        ),
        Participant(
          name: 'โอม',
          baseShare: 340.0,
          items: ['พิซซ่า', 'ค่าน้ำ', 'ค่าบริการ', 'ไก่ทอด'],
        ),
        Participant(
          name: 'แพร',
          baseShare: 300.0,
          items: ['พิซซ่า', 'ค่าน้ำ', 'ค่าบริการ', 'ชีสเค้ก'],
        ),
      ],
    );
  }

  static Bill payerBill() {
    return Bill(
      title: 'ทริปหัวหิน',
      date: DateTime.now().subtract(const Duration(days: 2)),
      ownerName: 'บาส',
      ownerIsYou: false,
      participants: [
        Participant(
          name: 'ฉัน',
          baseShare: 700.0,
          items: ['ที่พัก', 'ค่าน้ำมัน', 'ค่าทางด่วน'],
          isYou: true,
        ),
        Participant(
          name: 'บาส',
          baseShare: 1150.0,
          items: ['ที่พัก', 'ค่าน้ำมัน', 'ค่าทางด่วน', 'อาหารทะเล'],
        ),
        Participant(
          name: 'เมย์',
          baseShare: 1150.0,
          items: ['ที่พัก', 'ค่าน้ำมัน', 'ค่าทางด่วน', 'อาหารทะเล'],
        ),
      ],
    );
  }
}
