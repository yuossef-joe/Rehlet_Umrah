import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rehlet_umrah/core/base/base_bloc.dart';
import 'package:rehlet_umrah/core/base/base_state.dart';
import 'package:rehlet_umrah/core/base/base_state_widget.dart';
import 'package:rehlet_umrah/core/widget/unified_state_widgets.dart';

class BaseBuilder<S, T, B extends BaseBloc<S, T>> extends StatelessWidget {
  const BaseBuilder({
    required this.loadedWidget,
    required this.retryPressed,
    this.shimmerType = ShimmerType.horizontal,
    this.shimmerHeight = 120,
    this.compactError = false,
    super.key,
  });

  final Widget Function(S v) loadedWidget;
  final VoidCallback retryPressed;
  final ShimmerType shimmerType;
  final double shimmerHeight;
  final bool compactError;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<B, BaseState<S>>(
      builder: (_, state) {
        return BaseStateWidget(
          state: state,
          loadedWidget: loadedWidget,
          retryPressed: retryPressed,
          shimmerType: shimmerType,
          shimmerHeight: shimmerHeight,
          compactError: compactError,
        );
      },
    );
  }
}
