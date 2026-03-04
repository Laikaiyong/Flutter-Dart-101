// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'swipe_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SwipeProfile {

 String get id; String get name; int get age; int get distanceKm; String get bio; List<String> get vibes; String get avatarEmoji; bool get isOnline;
/// Create a copy of SwipeProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SwipeProfileCopyWith<SwipeProfile> get copyWith => _$SwipeProfileCopyWithImpl<SwipeProfile>(this as SwipeProfile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SwipeProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.age, age) || other.age == age)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.bio, bio) || other.bio == bio)&&const DeepCollectionEquality().equals(other.vibes, vibes)&&(identical(other.avatarEmoji, avatarEmoji) || other.avatarEmoji == avatarEmoji)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,age,distanceKm,bio,const DeepCollectionEquality().hash(vibes),avatarEmoji,isOnline);

@override
String toString() {
  return 'SwipeProfile(id: $id, name: $name, age: $age, distanceKm: $distanceKm, bio: $bio, vibes: $vibes, avatarEmoji: $avatarEmoji, isOnline: $isOnline)';
}


}

/// @nodoc
abstract mixin class $SwipeProfileCopyWith<$Res>  {
  factory $SwipeProfileCopyWith(SwipeProfile value, $Res Function(SwipeProfile) _then) = _$SwipeProfileCopyWithImpl;
@useResult
$Res call({
 String id, String name, int age, int distanceKm, String bio, List<String> vibes, String avatarEmoji, bool isOnline
});




}
/// @nodoc
class _$SwipeProfileCopyWithImpl<$Res>
    implements $SwipeProfileCopyWith<$Res> {
  _$SwipeProfileCopyWithImpl(this._self, this._then);

  final SwipeProfile _self;
  final $Res Function(SwipeProfile) _then;

/// Create a copy of SwipeProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? age = null,Object? distanceKm = null,Object? bio = null,Object? vibes = null,Object? avatarEmoji = null,Object? isOnline = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as int,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,vibes: null == vibes ? _self.vibes : vibes // ignore: cast_nullable_to_non_nullable
as List<String>,avatarEmoji: null == avatarEmoji ? _self.avatarEmoji : avatarEmoji // ignore: cast_nullable_to_non_nullable
as String,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SwipeProfile].
extension SwipeProfilePatterns on SwipeProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SwipeProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SwipeProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SwipeProfile value)  $default,){
final _that = this;
switch (_that) {
case _SwipeProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SwipeProfile value)?  $default,){
final _that = this;
switch (_that) {
case _SwipeProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int age,  int distanceKm,  String bio,  List<String> vibes,  String avatarEmoji,  bool isOnline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SwipeProfile() when $default != null:
return $default(_that.id,_that.name,_that.age,_that.distanceKm,_that.bio,_that.vibes,_that.avatarEmoji,_that.isOnline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int age,  int distanceKm,  String bio,  List<String> vibes,  String avatarEmoji,  bool isOnline)  $default,) {final _that = this;
switch (_that) {
case _SwipeProfile():
return $default(_that.id,_that.name,_that.age,_that.distanceKm,_that.bio,_that.vibes,_that.avatarEmoji,_that.isOnline);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int age,  int distanceKm,  String bio,  List<String> vibes,  String avatarEmoji,  bool isOnline)?  $default,) {final _that = this;
switch (_that) {
case _SwipeProfile() when $default != null:
return $default(_that.id,_that.name,_that.age,_that.distanceKm,_that.bio,_that.vibes,_that.avatarEmoji,_that.isOnline);case _:
  return null;

}
}

}

/// @nodoc


class _SwipeProfile extends SwipeProfile {
  const _SwipeProfile({required this.id, required this.name, required this.age, required this.distanceKm, required this.bio, required final  List<String> vibes, required this.avatarEmoji, required this.isOnline}): _vibes = vibes,super._();
  

@override final  String id;
@override final  String name;
@override final  int age;
@override final  int distanceKm;
@override final  String bio;
 final  List<String> _vibes;
@override List<String> get vibes {
  if (_vibes is EqualUnmodifiableListView) return _vibes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vibes);
}

@override final  String avatarEmoji;
@override final  bool isOnline;

/// Create a copy of SwipeProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SwipeProfileCopyWith<_SwipeProfile> get copyWith => __$SwipeProfileCopyWithImpl<_SwipeProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SwipeProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.age, age) || other.age == age)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.bio, bio) || other.bio == bio)&&const DeepCollectionEquality().equals(other._vibes, _vibes)&&(identical(other.avatarEmoji, avatarEmoji) || other.avatarEmoji == avatarEmoji)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,age,distanceKm,bio,const DeepCollectionEquality().hash(_vibes),avatarEmoji,isOnline);

@override
String toString() {
  return 'SwipeProfile(id: $id, name: $name, age: $age, distanceKm: $distanceKm, bio: $bio, vibes: $vibes, avatarEmoji: $avatarEmoji, isOnline: $isOnline)';
}


}

/// @nodoc
abstract mixin class _$SwipeProfileCopyWith<$Res> implements $SwipeProfileCopyWith<$Res> {
  factory _$SwipeProfileCopyWith(_SwipeProfile value, $Res Function(_SwipeProfile) _then) = __$SwipeProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int age, int distanceKm, String bio, List<String> vibes, String avatarEmoji, bool isOnline
});




}
/// @nodoc
class __$SwipeProfileCopyWithImpl<$Res>
    implements _$SwipeProfileCopyWith<$Res> {
  __$SwipeProfileCopyWithImpl(this._self, this._then);

  final _SwipeProfile _self;
  final $Res Function(_SwipeProfile) _then;

/// Create a copy of SwipeProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? age = null,Object? distanceKm = null,Object? bio = null,Object? vibes = null,Object? avatarEmoji = null,Object? isOnline = null,}) {
  return _then(_SwipeProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as int,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,vibes: null == vibes ? _self._vibes : vibes // ignore: cast_nullable_to_non_nullable
as List<String>,avatarEmoji: null == avatarEmoji ? _self.avatarEmoji : avatarEmoji // ignore: cast_nullable_to_non_nullable
as String,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
