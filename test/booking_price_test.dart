import 'package:flutter_test/flutter_test.dart';
import 'package:anna_salon_mobile/screens/calendar_screen.dart';

void main() {
  test('booking detail shows the price the client really pays', () {
    expect(bookingPriceLabel('33.00', '34.00', false),
        '34.00 € (tarifa 33.00 €)');
    expect(bookingPriceLabel('33.00', '33.00', false), '33.00 €');
    expect(bookingPriceLabel('33.00', null, false), '33.00 €');
    expect(bookingPriceLabel(null, null, false), null);
  });
}
