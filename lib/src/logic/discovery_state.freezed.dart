// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discovery_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiscoveryState {

 bool get isLoading; bool get isLoadingMore; String? get error; List<SwipeProfile> get allProfiles; Set<String> get swipedIds; Set<String> get likedIds; Set<String> get passedIds; Set<String> get matchedIds; bool get onlyOnline; double get maxDistanceKm; DiscoverFilter get filter; int get teachStep; String get profileNote; int get page; bool get canUndo;
/// Create a copy of DiscoveryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoveryStateCopyWith<DiscoveryState> get copyWith => _$DiscoveryStateCopyWithImpl<DiscoveryState>(this as DiscoveryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoveryState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.allProfiles, allProfiles)&&const DeepCollectionEquality().equals(other.swipedIds, swipedIds)&&const DeepCollectionEquality().equals(other.likedIds, likedIds)&&const DeepCollectionEquality().equals(other.passedIds, passedIds)&&const DeepCollectionEquality().equals(other.matchedIds, matchedIds)&&(identical(other.onlyOnline, onlyOnline) || other.onlyOnline == onlyOnline)&&(identical(other.maxDistanceKm, maxDistanceKm) || other.maxDistanceKm == maxDistanceKm)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.teachStep, teachStep) || other.teachStep == teachStep)&&(identical(other.profileNote, profileNote) || other.profileNote == profileNote)&&(identical(other.page, page) || other.page == page)&&(identical(other.canUndo, canUndo) || other.canUndo == canUndo));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isLoadingMore,error,const DeepCollectionEquality().hash(allProfiles),const DeepCollectionEquality().hash(swipedIds),const DeepCollectionEquality().hash(likedIds),const DeepCollectionEquality().hash(passedIds),const DeepCollectionEquality().hash(matchedIds),onlyOnline,maxDistanceKm,filter,teachStep,profileNote,page,canUndo);

@override
String toString() {
  return 'DiscoveryState(isLoading: $isLoading, isLoadingMore: $isLoadingMore, error: $error, allProfiles: $allProfiles, swipedIds: $swipedIds, likedIds: $likedIds, passedIds: $passedIds, matchedIds: $matchedIds, onlyOnline: $onlyOnline, maxDistanceKm: $maxDistanceKm, filter: $filter, teachStep: $teachStep, profileNote: $profileNote, page: $page, canUndo: $canUndo)';
}


}

/// @nodoc
abstract mixin class $DiscoveryStateCopyWith<$Res>  {
  factory $DiscoveryStateCopyWith(DiscoveryState value, $Res Function(DiscoveryState) _then) = _$DiscoveryStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isLoadingMore, String? error, List<SwipeProfile> allProfiles, Set<String> swipedIds, Set<String> likedIds, Set<String> passedIds, Set<String> matchedIds, bool onlyOnline, double maxDistanceKm, DiscoverFilter filter, int teachStep, String profileNote, int page, bool canUndo
});




}
/// @nodoc
class _$DiscoveryStateCopyWithImpl<$Res>
    implements $DiscoveryStateCopyWith<$Res> {
  _$DiscoveryStateCopyWithImpl(this._self, this._then);

  final DiscoveryState _self;
  final $Res Function(DiscoveryState) _then;

/// Create a copy of DiscoveryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isLoadingMore = null,Object? error = freezed,Object? allProfiles = null,Object? swipedIds = null,Object? likedIds = null,Object? passedIds = null,Object? matchedIds = null,Object? onlyOnline = null,Object? maxDistanceKm = null,Object? filter = null,Object? teachStep = null,Object? profileNote = null,Object? page = null,Object? canUndo = null,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,allProfiles: null == allProfiles ? _self.allProfiles : allProfiles // ignore: cast_nullable_to_non_nullable
as List<SwipeProfile>,swipedIds: null == swipedIds ? _self.swipedIds : swipedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,likedIds: null == likedIds ? _self.likedIds : likedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,passedIds: null == passedIds ? _self.passedIds : passedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,matchedIds: null == matchedIds ? _self.matchedIds : matchedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,onlyOnline: null == onlyOnline ? _self.onlyOnline : onlyOnline // ignore: cast_nullable_to_non_nullable
as bool,maxDistanceKm: null == maxDistanceKm ? _self.maxDistanceKm : maxDistanceKm // ignore: cast_nullable_to_non_nullable
as double,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as DiscoverFilter,teachStep: null == teachStep ? _self.teachStep : teachStep // ignore: cast_nullable_to_non_nullable
as int,profileNote: null == profileNote ? _self.profileNote : profileNote // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,canUndo: null == canUndo ? _self.canUndo : canUndo // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DiscoveryState].
extension DiscoveryStatePatterns on DiscoveryState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscoveryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscoveryState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscoveryState value)  $default,){
final _that = this;
switch (_that) {
case _DiscoveryState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscoveryState value)?  $default,){
final _that = this;
switch (_that) {
case _DiscoveryState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isLoadingMore,  String? error,  List<SwipeProfile> allProfiles,  Set<String> swipedIds,  Set<String> likedIds,  Set<String> passedIds,  Set<String> matchedIds,  bool onlyOnline,  double maxDistanceKm,  DiscoverFilter filter,  int teachStep,  String profileNote,  int page,  bool canUndo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiscoveryState() when $default != null:
return $default(_that.isLoading,_that.isLoadingMore,_that.error,_that.allProfiles,_that.swipedIds,_that.likedIds,_that.passedIds,_that.matchedIds,_that.onlyOnline,_that.maxDistanceKm,_that.filter,_that.teachStep,_that.profileNote,_that.page,_that.canUndo);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isLoadingMore,  String? error,  List<SwipeProfile> allProfiles,  Set<String> swipedIds,  Set<String> likedIds,  Set<String> passedIds,  Set<String> matchedIds,  bool onlyOnline,  double maxDistanceKm,  DiscoverFilter filter,  int teachStep,  String profileNote,  int page,  bool canUndo)  $default,) {final _that = this;
switch (_that) {
case _DiscoveryState():
return $default(_that.isLoading,_that.isLoadingMore,_that.error,_that.allProfiles,_that.swipedIds,_that.likedIds,_that.passedIds,_that.matchedIds,_that.onlyOnline,_that.maxDistanceKm,_that.filter,_that.teachStep,_that.profileNote,_that.page,_that.canUndo);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isLoadingMore,  String? error,  List<SwipeProfile> allProfiles,  Set<String> swipedIds,  Set<String> likedIds,  Set<String> passedIds,  Set<String> matchedIds,  bool onlyOnline,  double maxDistanceKm,  DiscoverFilter filter,  int teachStep,  String profileNote,  int page,  bool canUndo)?  $default,) {final _that = this;
switch (_that) {
case _DiscoveryState() when $default != null:
return $default(_that.isLoading,_that.isLoadingMore,_that.error,_that.allProfiles,_that.swipedIds,_that.likedIds,_that.passedIds,_that.matchedIds,_that.onlyOnline,_that.maxDistanceKm,_that.filter,_that.teachStep,_that.profileNote,_that.page,_that.canUndo);case _:
  return null;

}
}

}

/// @nodoc


class _DiscoveryState extends DiscoveryState {
  const _DiscoveryState({this.isLoading = true, this.isLoadingMore = false, this.error, final  List<SwipeProfile> allProfiles = const <SwipeProfile>[], final  Set<String> swipedIds = const <String>{}, final  Set<String> likedIds = const <String>{}, final  Set<String> passedIds = const <String>{}, final  Set<String> matchedIds = const <String>{}, this.onlyOnline = false, this.maxDistanceKm = 25, this.filter = DiscoverFilter.all, this.teachStep = 0, this.profileNote = '', this.page = 0, this.canUndo = false}): _allProfiles = allProfiles,_swipedIds = swipedIds,_likedIds = likedIds,_passedIds = passedIds,_matchedIds = matchedIds,super._();
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override final  String? error;
 final  List<SwipeProfile> _allProfiles;
@override@JsonKey() List<SwipeProfile> get allProfiles {
  if (_allProfiles is EqualUnmodifiableListView) return _allProfiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allProfiles);
}

 final  Set<String> _swipedIds;
@override@JsonKey() Set<String> get swipedIds {
  if (_swipedIds is EqualUnmodifiableSetView) return _swipedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_swipedIds);
}

 final  Set<String> _likedIds;
@override@JsonKey() Set<String> get likedIds {
  if (_likedIds is EqualUnmodifiableSetView) return _likedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_likedIds);
}

 final  Set<String> _passedIds;
@override@JsonKey() Set<String> get passedIds {
  if (_passedIds is EqualUnmodifiableSetView) return _passedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_passedIds);
}

 final  Set<String> _matchedIds;
@override@JsonKey() Set<String> get matchedIds {
  if (_matchedIds is EqualUnmodifiableSetView) return _matchedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_matchedIds);
}

@override@JsonKey() final  bool onlyOnline;
@override@JsonKey() final  double maxDistanceKm;
@override@JsonKey() final  DiscoverFilter filter;
@override@JsonKey() final  int teachStep;
@override@JsonKey() final  String profileNote;
@override@JsonKey() final  int page;
@override@JsonKey() final  bool canUndo;

/// Create a copy of DiscoveryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscoveryStateCopyWith<_DiscoveryState> get copyWith => __$DiscoveryStateCopyWithImpl<_DiscoveryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscoveryState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._allProfiles, _allProfiles)&&const DeepCollectionEquality().equals(other._swipedIds, _swipedIds)&&const DeepCollectionEquality().equals(other._likedIds, _likedIds)&&const DeepCollectionEquality().equals(other._passedIds, _passedIds)&&const DeepCollectionEquality().equals(other._matchedIds, _matchedIds)&&(identical(other.onlyOnline, onlyOnline) || other.onlyOnline == onlyOnline)&&(identical(other.maxDistanceKm, maxDistanceKm) || other.maxDistanceKm == maxDistanceKm)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.teachStep, teachStep) || other.teachStep == teachStep)&&(identical(other.profileNote, profileNote) || other.profileNote == profileNote)&&(identical(other.page, page) || other.page == page)&&(identical(other.canUndo, canUndo) || other.canUndo == canUndo));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isLoadingMore,error,const DeepCollectionEquality().hash(_allProfiles),const DeepCollectionEquality().hash(_swipedIds),const DeepCollectionEquality().hash(_likedIds),const DeepCollectionEquality().hash(_passedIds),const DeepCollectionEquality().hash(_matchedIds),onlyOnline,maxDistanceKm,filter,teachStep,profileNote,page,canUndo);

@override
String toString() {
  return 'DiscoveryState(isLoading: $isLoading, isLoadingMore: $isLoadingMore, error: $error, allProfiles: $allProfiles, swipedIds: $swipedIds, likedIds: $likedIds, passedIds: $passedIds, matchedIds: $matchedIds, onlyOnline: $onlyOnline, maxDistanceKm: $maxDistanceKm, filter: $filter, teachStep: $teachStep, profileNote: $profileNote, page: $page, canUndo: $canUndo)';
}


}

/// @nodoc
abstract mixin class _$DiscoveryStateCopyWith<$Res> implements $DiscoveryStateCopyWith<$Res> {
  factory _$DiscoveryStateCopyWith(_DiscoveryState value, $Res Function(_DiscoveryState) _then) = __$DiscoveryStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isLoadingMore, String? error, List<SwipeProfile> allProfiles, Set<String> swipedIds, Set<String> likedIds, Set<String> passedIds, Set<String> matchedIds, bool onlyOnline, double maxDistanceKm, DiscoverFilter filter, int teachStep, String profileNote, int page, bool canUndo
});




}
/// @nodoc
class __$DiscoveryStateCopyWithImpl<$Res>
    implements _$DiscoveryStateCopyWith<$Res> {
  __$DiscoveryStateCopyWithImpl(this._self, this._then);

  final _DiscoveryState _self;
  final $Res Function(_DiscoveryState) _then;

/// Create a copy of DiscoveryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isLoadingMore = null,Object? error = freezed,Object? allProfiles = null,Object? swipedIds = null,Object? likedIds = null,Object? passedIds = null,Object? matchedIds = null,Object? onlyOnline = null,Object? maxDistanceKm = null,Object? filter = null,Object? teachStep = null,Object? profileNote = null,Object? page = null,Object? canUndo = null,}) {
  return _then(_DiscoveryState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,allProfiles: null == allProfiles ? _self._allProfiles : allProfiles // ignore: cast_nullable_to_non_nullable
as List<SwipeProfile>,swipedIds: null == swipedIds ? _self._swipedIds : swipedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,likedIds: null == likedIds ? _self._likedIds : likedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,passedIds: null == passedIds ? _self._passedIds : passedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,matchedIds: null == matchedIds ? _self._matchedIds : matchedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,onlyOnline: null == onlyOnline ? _self.onlyOnline : onlyOnline // ignore: cast_nullable_to_non_nullable
as bool,maxDistanceKm: null == maxDistanceKm ? _self.maxDistanceKm : maxDistanceKm // ignore: cast_nullable_to_non_nullable
as double,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as DiscoverFilter,teachStep: null == teachStep ? _self.teachStep : teachStep // ignore: cast_nullable_to_non_nullable
as int,profileNote: null == profileNote ? _self.profileNote : profileNote // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,canUndo: null == canUndo ? _self.canUndo : canUndo // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
