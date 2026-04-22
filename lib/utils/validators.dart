  class Validators {
  static String? email(String? v) {
    if (v == null || !v.contains('@')) return "Invalid Email";
    return null;
  }

  static String? password(String? v) {
    if (v == null || v.length < 6) return "Min 6 chars";
    return null;
  }
}