import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rehlet_umrah/core/networking/failures.dart';

part 'base_state.freezed.dart';

@freezed
sealed class BaseState<T> with _$BaseState<T> {
  const factory BaseState.initial() = Initial;
  const factory BaseState.loading() = Loading;
  const factory BaseState.success(T data) = Success;
  const factory BaseState.failure(Failure error) = Error;
  const factory BaseState.empty() = Empty;
}
