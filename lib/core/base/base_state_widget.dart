import 'package:flutter/material.dart';
import 'package:rehlet_umrah/core/base/base_state.dart';
import 'package:rehlet_umrah/core/networking/failures.dart';
import 'package:rehlet_umrah/core/widget/no_connection_screen.dart';
import 'package:rehlet_umrah/core/widget/unified_state_widgets.dart';

class BaseStateWidget<T> extends StatelessWidget {
  const BaseStateWidget({
    required this.state,
    required this.loadedWidget,
    required this.retryPressed,
    this.initial,
    this.loading,
    this.empty,
    this.shimmerType = ShimmerType.horizontal,
    this.shimmerHeight = 120,
    this.compactError = false,
    super.key,
  });

  final BaseState<T> state;
  final Widget Function(T v) loadedWidget;
  final VoidCallback retryPressed;
  final Widget? empty;
  final Widget? initial;
  final Widget? loading;
  final ShimmerType shimmerType;
  final double shimmerHeight;
  final bool compactError;

  @override
  Widget build(BuildContext context) {
    return state.when(
      initial: () =>
          initial ?? UnifiedShimmer(type: shimmerType, height: shimmerHeight),
      loading: () =>
          loading ?? UnifiedShimmer(type: shimmerType, height: shimmerHeight),
      empty: () => empty ?? const SizedBox.shrink(),
      success: loadedWidget,
      failure: (failure) {
        if (failure is ConnectionErrorFailure) {
          return NoConnectionScreen(onRetry: retryPressed);
        }
        return UnifiedError(onRetry: retryPressed, compact: compactError);
      },
    );
  }
}
