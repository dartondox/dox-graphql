// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class UserGenerator extends Model<User> implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': 'created_at',
    'updated_at': 'updated_at',
  };

  @override
  String get tableName => 'users';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  User query() => User();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'name',
    'password',
    'created_at',
    'updated_at',
  ];

  @override
  List<String> get preloadList => const <String>[];

  @override
  Map<String, Function> get relationsResultMatcher => const <String, Function>{
    'posts': getPosts,
    'profile': getProfile,
    'articles': getArticles,
  };

  @override
  Map<String, Function> get relationsQueryMatcher => const <String, Function>{
    'posts': queryPosts,
    'profile': queryProfile,
    'articles': queryArticles,
  };

  static Future<void> getPosts(List<Model<User>> list) async {
    var result = await getHasMany<User, Post>(queryPosts(list), list);
    for (dynamic i in list) {
      i.posts = result[i.tempIdValue.toString()] ?? <Post>[];
    }
  }

  static Post? queryPosts(List<Model<User>> list) {
    return hasMany<User, Post>(list, () => Post());
  }

  static Future<void> getProfile(List<Model<User>> list) async {
    var result = await getHasOne<User, Profile>(queryProfile(list), list);
    for (dynamic i in list) {
      i.profile = result[i.tempIdValue.toString()];
    }
  }

  static Profile? queryProfile(List<Model<User>> list) {
    return hasOne<User, Profile>(list, () => Profile());
  }

  static Future<void> getArticles(List<Model<User>> list) async {
    var result = await getHasMany<User, Article>(queryArticles(list), list);
    for (dynamic i in list) {
      i.articles = result[i.tempIdValue.toString()] ?? <Article>[];
    }
  }

  static Article? queryArticles(List<Model<User>> list) {
    return hasMany<User, Article>(list, () => Article());
  }

  @override
  User fromMap(Map<String, dynamic> m) => User()
    ..id = m['id'] as int?
    ..name = switch (m['name']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..password = switch (m['password']) {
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
    User instance = this as User;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'password': instance.password,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    User instance = this as User;
    switch (column) {
      case 'id':
        return instance.id;
      case 'name':
        return instance.name;
      case 'password':
        return instance.password;
      case 'created_at':
        return instance.createdAt?.toIso8601String();
      case 'updated_at':
        return instance.updatedAt?.toIso8601String();
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    User instance = i as User;
    Map<String, dynamic> map = instance.columnsToMap();

    List<String> preload = getPreload();
    if (preload.contains('posts')) {
      map['posts'] = toMap(instance.posts);
    }
    if (preload.contains('profile')) {
      map['profile'] = toMap(instance.profile);
    }
    if (preload.contains('articles')) {
      map['articles'] = toMap(instance.articles);
    }

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{
    'name': String,
    'password': String,
  };

  @override
  bool setColumnValue(String column, dynamic value) {
    User instance = this as User;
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
      case 'password':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.password = value;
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
  bool $copyColumnsFrom(Model<User> other) {
    User o = other as User;
    (this as User)
      ..id = o.id
      ..name = o.name
      ..password = o.password
      ..createdAt = o.createdAt
      ..updatedAt = o.updatedAt;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != User) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    User instance = this as User;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('name')) {
      w.key('name');
      w.string(instance.name);
    }
    if (all || !hide.contains('password')) {
      w.key('password');
      w.string(instance.password);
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
    if (preload.contains('posts') && (all || !hide.contains('posts'))) {
      w.key('posts');
      w.value(instance.posts);
    }
    if (preload.contains('profile') && (all || !hide.contains('profile'))) {
      w.key('profile');
      w.value(instance.profile);
    }
    if (preload.contains('articles') && (all || !hide.contains('articles'))) {
      w.key('articles');
      w.value(instance.articles);
    }
    w.endObject();
  }

  @override
  Object? readJson(String key, Object? missing) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != User || hide.contains(key)) {
      return missing;
    }
    User instance = this as User;
    switch (key) {
      case 'id':
        return instance.id;
      case 'name':
        return instance.name;
      case 'password':
        return instance.password;
      case 'created_at':
        return instance.createdAt?.toIso8601String();
      case 'updated_at':
        return instance.updatedAt?.toIso8601String();
    }
    return missing;
  }
}
