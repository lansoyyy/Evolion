abstract final class Breakpoints {
  static const double mobile = 768;
  static const double tablet = 1024;
  static const double desktop = 1440;
  static const double maxContentWidth = 1440;

  static bool isMobile(double width) => width < mobile;
  static bool isTablet(double width) => width >= mobile && width < tablet;
  static bool isDesktop(double width) => width >= tablet;
}
