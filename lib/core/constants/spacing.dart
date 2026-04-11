enum Spacing {
  thin,
  mid,
  large,
}

extension SpacingExtension on Spacing {
  double get value {
    switch (this) {
      case Spacing.thin:
        return 8.0;
      case Spacing.mid:
        return 16.0;
      case Spacing.large:
        return 24.0;
    }
  }
}
