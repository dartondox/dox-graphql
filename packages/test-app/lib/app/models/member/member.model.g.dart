// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class MemberGenerator extends Model<Member>
    implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': 'created_at',
    'updated_at': 'updated_at',
  };

  @override
  String get tableName => 'members';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  Member query() => Member();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'name',
    'email',
    'secret',
    'created_at',
    'updated_at',
  ];

  @override
  List<String> get preloadList => const <String>[];

  @override
  Map<String, Function> get relationsResultMatcher => const <String, Function>{
    'profile': getProfile,
  };

  @override
  Map<String, Function> get relationsQueryMatcher => const <String, Function>{
    'profile': queryProfile,
  };

  static Future<void> getProfile(List<Model<Member>> list) async {
    var result = await getHasOne<Member, Profile>(queryProfile(list), list);
    for (dynamic i in list) {
      i.profile = result[i.tempIdValue.toString()];
    }
  }

  static Profile? queryProfile(List<Model<Member>> list) {
    return hasOne<Member, Profile>(
      list,
      () => Profile(),
      foreignKey: 'member_id',
    );
  }

  @override
  Member fromMap(Map<String, dynamic> m) => Member()
    ..id = m['id'] as int?
    ..name = switch (m['name']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..email = switch (m['email']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..secret = switch (m['secret']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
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
    Member instance = this as Member;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'secret': instance.secret,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    Member instance = this as Member;
    switch (column) {
      case 'id':
        return instance.id;
      case 'name':
        return instance.name;
      case 'email':
        return instance.email;
      case 'secret':
        return instance.secret;
      case 'created_at':
        return instance.createdAt?.toIso8601String();
      case 'updated_at':
        return instance.updatedAt?.toIso8601String();
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    Member instance = i as Member;
    Map<String, dynamic> map = instance.columnsToMap();

    List<String> preload = getPreload();
    if (preload.contains('profile')) {
      map['profile'] = toMap(instance.profile);
    }

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{
    'name': String,
    'email': String,
    'secret': String,
  };

  @override
  bool setColumnValue(String column, dynamic value) {
    Member instance = this as Member;
    switch (column) {
      case 'id':
        if (value is! int?) return false;
        instance.id = value;
        return true;
      case 'name':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.name = value;
        return true;
      case 'email':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.email = value;
        return true;
      case 'secret':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.secret = value;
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
  bool $copyColumnsFrom(Model<Member> other) {
    Member o = other as Member;
    (this as Member)
      ..id = o.id
      ..name = o.name
      ..email = o.email
      ..secret = o.secret
      ..createdAt = o.createdAt
      ..updatedAt = o.updatedAt;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != Member) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    Member instance = this as Member;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('name')) {
      w.key('name');
      w.string(instance.name);
    }
    if (all || !hide.contains('email')) {
      w.key('email');
      w.string(instance.email);
    }
    if (all || !hide.contains('secret')) {
      w.key('secret');
      w.string(instance.secret);
    }
    if (all || !hide.contains('created_at')) {
      w.key('created_at');
      w.dateTime(instance.createdAt);
    }
    if (all || !hide.contains('updated_at')) {
      w.key('updated_at');
      w.dateTime(instance.updatedAt);
    }
    List<String> preload = getPreload();
    if (preload.contains('profile') && (all || !hide.contains('profile'))) {
      w.key('profile');
      w.value(instance.profile);
    }
    w.endObject();
  }

  @override
  Object? readJson(String key, Object? missing) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != Member || hide.contains(key)) {
      return missing;
    }
    Member instance = this as Member;
    switch (key) {
      case 'id':
        return instance.id;
      case 'name':
        return instance.name;
      case 'email':
        return instance.email;
      case 'secret':
        return instance.secret;
      case 'created_at':
        return instance.createdAt?.toIso8601String();
      case 'updated_at':
        return instance.updatedAt?.toIso8601String();
    }
    return missing;
  }
}
