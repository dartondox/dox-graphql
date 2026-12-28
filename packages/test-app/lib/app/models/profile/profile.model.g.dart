// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class ProfileGenerator extends Model<Profile>
    implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': 'created_at',
    'updated_at': 'updated_at',
  };

  @override
  String get tableName => 'profiles';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  Profile query() => Profile();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'bio',
    'user_id',
    'member_id',
    'created_at',
    'updated_at',
  ];

  @override
  List<String> get preloadList => const <String>[];

  @override
  Map<String, Function> get relationsResultMatcher =>
      const <String, Function>{};

  @override
  Map<String, Function> get relationsQueryMatcher => const <String, Function>{};

  @override
  Profile fromMap(Map<String, dynamic> m) => Profile()
    ..id = m['id'] as int?
    ..bio = switch (m['bio']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..userId = m['user_id'] as int?
    ..memberId = m['member_id'] as int?
    ..createdAt = switch (m['created_at']) {
      DateTime? v => v,
      Object? v => DateTime.parse(v as String),
    }
    ..updatedAt = switch (m['updated_at']) {
      DateTime? v => v,
      Object? v => DateTime.parse(v as String),
    };
  @override
  Map<String, dynamic> columnsToMap() {
    Profile instance = this as Profile;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'bio': instance.bio,
      'user_id': instance.userId,
      'member_id': instance.memberId,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    Profile instance = this as Profile;
    switch (column) {
      case 'id':
        return instance.id;
      case 'bio':
        return instance.bio;
      case 'user_id':
        return instance.userId;
      case 'member_id':
        return instance.memberId;
      case 'created_at':
        return instance.createdAt?.toIso8601String();
      case 'updated_at':
        return instance.updatedAt?.toIso8601String();
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    Profile instance = i as Profile;
    Map<String, dynamic> map = instance.columnsToMap();

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{'bio': String};

  @override
  bool setColumnValue(String column, dynamic value) {
    Profile instance = this as Profile;
    switch (column) {
      case 'id':
        if (value is! int?) return false;
        instance.id = value;
        return true;
      case 'bio':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.bio = value;
        return true;
      case 'user_id':
        if (value is! int?) return false;
        instance.userId = value;
        return true;
      case 'member_id':
        if (value is! int?) return false;
        instance.memberId = value;
        return true;
      case 'created_at':
        if (value is! DateTime?) return false;
        instance.createdAt = value;
        return true;
      case 'updated_at':
        if (value is! DateTime?) return false;
        instance.updatedAt = value;
        return true;
    }
    return false;
  }

  @override
  bool $copyColumnsFrom(Model<Profile> other) {
    Profile o = other as Profile;
    (this as Profile)
      ..id = o.id
      ..bio = o.bio
      ..userId = o.userId
      ..memberId = o.memberId
      ..createdAt = o.createdAt
      ..updatedAt = o.updatedAt;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != Profile) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    Profile instance = this as Profile;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('bio')) {
      w.key('bio');
      w.string(instance.bio);
    }
    if (all || !hide.contains('user_id')) {
      w.key('user_id');
      w.integer(instance.userId);
    }
    if (all || !hide.contains('member_id')) {
      w.key('member_id');
      w.integer(instance.memberId);
    }
    if (all || !hide.contains('created_at')) {
      w.key('created_at');
      w.dateTime(instance.createdAt);
    }
    if (all || !hide.contains('updated_at')) {
      w.key('updated_at');
      w.dateTime(instance.updatedAt);
    }
    w.endObject();
  }

  @override
  Object? readJson(String key, Object? missing) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != Profile || hide.contains(key)) {
      return missing;
    }
    Profile instance = this as Profile;
    switch (key) {
      case 'id':
        return instance.id;
      case 'bio':
        return instance.bio;
      case 'user_id':
        return instance.userId;
      case 'member_id':
        return instance.memberId;
      case 'created_at':
        return instance.createdAt?.toIso8601String();
      case 'updated_at':
        return instance.updatedAt?.toIso8601String();
    }
    return missing;
  }
}
