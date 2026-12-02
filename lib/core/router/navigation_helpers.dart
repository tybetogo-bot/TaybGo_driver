import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../constants/route_constants.dart';

/// Pops the current route when possible, otherwise returns to the Home tab
/// (for example after opening a detail screen directly from a push deep link).
void safePopOrGoHome(BuildContext context) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go(RouteConstants.home);
  }
}
