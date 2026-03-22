class Validators {
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email must be provided.';
    }
    final trimmed = value.trim();
    if (trimmed.length > 254) {
      return 'Email address is too long.';
    }

    const pattern =
        r'^(?!.*\.\.)[a-zA-Z0-9._%+\-]+(?<!\.)@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,63}$';
    if (!RegExp(pattern).hasMatch(trimmed)) {
      return 'Please enter a valid email address.';
    }

    final localPart = trimmed.split('@').first;
    if (localPart.startsWith('.') || localPart.endsWith('.')) {
      return 'Please enter a valid email address.';
    }

    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password cannot be empty.';
    }
    if (value.startsWith(' ') || value.endsWith(' ')) {
      return 'Password must not have leading or trailing spaces.';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters long.';
    }
    if (value.length > 128) {
      return 'Password must not exceed 128 characters.';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter.';
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain at least one lowercase letter.';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain at least one digit.';
    }
    if (!RegExp(
      r'''[!@#$%^&*(),.?":{}|<>_\-\+=\[\]\\;'`~/]''',
    ).hasMatch(value)) {
      return 'Password must contain at least one special character.';
    }

    const commonPasswords = [
      'Password1!',
      'Password123!',
      'Passw0rd!',
      'Qwerty123!',
      'Admin123!',
    ];
    if (commonPasswords.contains(value)) {
      return 'This password is too common. Please choose a stronger one.';
    }

    return null;
  }

  static String? confirmPassword(
    String? confirmValue,
    String? originalPassword,
  ) {
    if (confirmValue == null || confirmValue.isEmpty) {
      return 'Please confirm your password.';
    }
    if (confirmValue != originalPassword) {
      return 'Passwords do not match.';
    }
    return null;
  }

  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name cannot be empty.';
    }
    final trimmed = value.trim();

    if (trimmed.length < 2) {
      return 'Name must be at least 2 characters long.';
    }
    if (trimmed.length > 100) {
      return 'Name must not exceed 100 characters.';
    }
    if (!RegExp(r"^[\p{L}\s'\-]+$", unicode: true).hasMatch(trimmed)) {
      return 'Name can only contain letters, spaces, hyphens, and apostrophes.';
    }
    if (RegExp(r'^(.)\1+$').hasMatch(trimmed.replaceAll(' ', ''))) {
      return 'Please enter a valid name.';
    }
    return null;
  }

  static String? username(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Username cannot be empty.';
    }
    final trimmed = value.trim();

    if (trimmed.length < 3) {
      return 'Username must be at least 3 characters long.';
    }
    if (trimmed.length > 20) {
      return 'Username must not exceed 20 characters.';
    }
    if (!RegExp(r'^[a-zA-Z0-9]').hasMatch(trimmed) ||
        !RegExp(r'[a-zA-Z0-9]$').hasMatch(trimmed)) {
      return 'Username must start and end with a letter or digit.';
    }
    if (!RegExp(r'^[a-zA-Z0-9_\-]+$').hasMatch(trimmed)) {
      return 'Username can only contain letters, numbers, underscores, and hyphens.';
    }
    if (RegExp(r'[_\-]{2,}').hasMatch(trimmed)) {
      return 'Username cannot contain consecutive underscores or hyphens.';
    }
    return null;
  }

  static String? otp(String? value, {int expectedLength = 6}) {
    if (value == null || value.trim().isEmpty) {
      return 'Verification code cannot be empty.';
    }
    final cleaned = value.replaceAll(RegExp(r'\s+'), '');

    if (cleaned.length != expectedLength) {
      return 'Please enter a valid $expectedLength-digit verification code.';
    }
    if (!RegExp(r'^\d+$').hasMatch(cleaned)) {
      return 'Verification code must contain digits only.';
    }
    if (RegExp(r'^(.)\1+$').hasMatch(cleaned)) {
      return 'Verification code is invalid.';
    }
    return null;
  }

  static String? urlValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'URL cannot be empty.';
    }
    final trimmed = value.trim();

    if (trimmed.length > 2083) {
      return 'URL is too long.';
    }
    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.isAbsolute) {
      return 'Please enter a valid URL.';
    }
    if (!['http', 'https'].contains(uri.scheme.toLowerCase())) {
      return 'URL must start with http:// or https://.';
    }
    if (uri.host.isEmpty) {
      return 'URL must include a valid domain.';
    }
    if (!RegExp(r'^[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$').hasMatch(uri.host)) {
      return 'URL must include a valid domain.';
    }
    return null;
  }
}
