import 'package:flutter_test/flutter_test.dart';

import 'package:curaa_app/core/utils/validators.dart';

void main() {
  group('Validators.email', () {
    test('accepts common addresses', () {
      expect(Validators.email('user@example.com'), isNull);
      expect(Validators.email(' first.last+tag@sub.domain.co.in '), isNull);
    });

    test('rejects empty and malformed addresses', () {
      expect(Validators.email(''), 'Please enter your email');
      expect(Validators.email('   '), 'Please enter your email');
      expect(Validators.email('user@'), isNotNull);
      expect(Validators.email('user@example'), isNotNull);
      expect(Validators.email('user name@example.com'), isNotNull);
    });
  });

  group('Validators.password', () {
    test('enforces the minimum length', () {
      expect(Validators.password('secret'), isNull);
      expect(Validators.password('12345'), 'Password must be at least 6 characters');
      expect(Validators.password('', minLength: 8), 'Please enter your password');
    });

    test('confirmPassword requires an exact match', () {
      expect(Validators.confirmPassword('secret', 'secret'), isNull);
      expect(Validators.confirmPassword('secret', 'other'), 'Passwords do not match');
      expect(Validators.confirmPassword('', 'secret'), 'Please confirm your password');
    });
  });

  group('Validators.name', () {
    test('accepts names with spaces and punctuation', () {
      expect(Validators.name('Akshar Nath Gorain'), isNull);
      expect(Validators.name("O'Brien-Smith"), isNull);
    });

    test('rejects empty, short and digit-leading names', () {
      expect(Validators.name(''), 'Please enter your name');
      expect(Validators.name('A'), isNotNull);
      expect(Validators.name('A1'), isNotNull);
    });
  });

  group('Validators.phone', () {
    test('empty is allowed because the field is optional', () {
      expect(Validators.phone(''), isNull);
      expect(Validators.phone(null), isNull);
    });

    test('accepts Indian mobile numbers with or without +91', () {
      expect(Validators.phone('9876543210'), isNull);
      expect(Validators.phone('+91 98765 43210'), isNull);
      expect(Validators.phone('91-9876543210'), isNull);
    });

    test('rejects malformed numbers', () {
      expect(Validators.phone('12345'), isNotNull);
      expect(Validators.phone('5876543210'), isNotNull);
      expect(Validators.phone('+1 9876543210'), isNotNull);
    });

    test('normalisePhone strips the country code and separators', () {
      expect(Validators.normalisePhone('+91 98765 43210'), '9876543210');
      expect(Validators.normalisePhone('91-9876543210'), '9876543210');
      expect(Validators.normalisePhone(''), isNull);
    });
  });

  group('Validators.required', () {
    test('trims before checking', () {
      expect(Validators.required('  ', 'email'), 'Please enter your email');
      expect(Validators.required('ok', 'email'), isNull);
    });
  });
}
