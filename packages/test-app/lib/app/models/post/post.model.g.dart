// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class PostGenerator extends Model<Post> implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': 'created_at',
    'updated_at': 'updated_at',
  };

  @override
  String get tableName => 'posts';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  Post query() => Post();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'title',
    'body',
    'user_id',
    'status',
    'internal_note',
    'created_at',
    'updated_at',
  ];

  @override
  List<String> get preloadList => const <String>[];

  @override
  Map<String, Function> get relationsResultMatcher => const <String, Function>{
    'user': getUser,
    'comments': getComments,
    'tags': getTags,
    'images': getImages,
  };

  @override
  Map<String, Function> get relationsQueryMatcher => const <String, Function>{
    'user': queryUser,
    'comments': queryComments,
    'tags': queryTags,
    'images': queryImages,
  };

  static Future<void> getUser(List<Model<Post>> list) async {
    var result = await getBelongsTo<Post, User>(queryUser(list), list);
    for (dynamic i in list) {
      i.user = result[i.tempIdValue.toString()];
    }
  }

  static User? queryUser(List<Model<Post>> list) {
    return belongsTo<Post, User>(list, () => User(), relation: 'user');
  }

  static Future<void> getComments(List<Model<Post>> list) async {
    var result = await getHasMany<Post, Comment>(queryComments(list), list);
    for (dynamic i in list) {
      i.comments = result[i.tempIdValue.toString()] ?? <Comment>[];
    }
  }

  static Comment? queryComments(List<Model<Post>> list) {
    return hasMany<Post, Comment>(list, () => Comment());
  }

  static Future<void> getTags(List<Model<Post>> list) async {
    var result = await getManyToMany<Post, Tag>(queryTags(list), list);
    for (dynamic i in list) {
      i.tags = result[i.tempIdValue.toString()] ?? <Tag>[];
    }
  }

  static Tag? queryTags(List<Model<Post>> list) {
    return manyToMany<Post, Tag>(list, () => Tag(), pivotTable: 'post_tag');
  }

  static Future<void> getImages(List<Model<Post>> list) async {
    var result = await getMorphMany<Post, Image>(queryImages(list), list);
    for (dynamic i in list) {
      i.images = result[i.tempIdValue.toString()] ?? <Image>[];
    }
  }

  static Image? queryImages(List<Model<Post>> list) {
    return morphMany<Post, Image>(list, () => Image(), name: 'imageable');
  }

  static const _statusCast = EnumCast(PostStatus.values);

  @override
  Post fromMap(Map<String, dynamic> m) => Post()
    ..id = m['id'] as int?
    ..title = switch (m['title']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..body = switch (m['body']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..userId = m['user_id'] as int?
    ..status = _statusCast.get(m['status'])
    ..internalNote = switch (m['internal_note']) {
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
    Post instance = this as Post;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'user_id': instance.userId,
      'status': _statusCast.set(instance.status),
      'internal_note': instance.internalNote,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    Post instance = this as Post;
    switch (column) {
      case 'id':
        return instance.id;
      case 'title':
        return instance.title;
      case 'body':
        return instance.body;
      case 'user_id':
        return instance.userId;
      case 'status':
        return _statusCast.set(instance.status);
      case 'internal_note':
        return instance.internalNote;
      case 'created_at':
        return instance.createdAt?.toIso8601String();
      case 'updated_at':
        return instance.updatedAt?.toIso8601String();
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    Post instance = i as Post;
    Map<String, dynamic> map = instance.columnsToMap();

    List<String> preload = getPreload();
    if (preload.contains('user')) {
      map['user'] = toMap(instance.user);
    }
    if (preload.contains('comments')) {
      map['comments'] = toMap(instance.comments);
    }
    if (preload.contains('tags')) {
      map['tags'] = toMap(instance.tags);
    }
    if (preload.contains('images')) {
      map['images'] = toMap(instance.images);
    }

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{
    'title': String,
    'body': String,
    'internal_note': String,
  };

  @override
  bool setColumnValue(String column, dynamic value) {
    Post instance = this as Post;
    switch (column) {
      case 'id':
        if (value is! int?) return false;
        instance.id = value;
        return true;
      case 'title':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.title = value;
        return true;
      case 'body':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.body = value;
        return true;
      case 'user_id':
        if (value is! int?) return false;
        instance.userId = value;
        return true;
      case 'status':
        if (value is! PostStatus?) return false;
        instance.status = value;
        return true;
      case 'internal_note':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.internalNote = value;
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
  bool $copyColumnsFrom(Model<Post> other) {
    Post o = other as Post;
    (this as Post)
      ..id = o.id
      ..title = o.title
      ..body = o.body
      ..userId = o.userId
      ..status = o.status
      ..internalNote = o.internalNote
      ..createdAt = o.createdAt
      ..updatedAt = o.updatedAt;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != Post) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    Post instance = this as Post;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('title')) {
      w.key('title');
      w.string(instance.title);
    }
    if (all || !hide.contains('body')) {
      w.key('body');
      w.string(instance.body);
    }
    if (all || !hide.contains('user_id')) {
      w.key('user_id');
      w.integer(instance.userId);
    }
    if (all || !hide.contains('status')) {
      w.key('status');
      w.value(_statusCast.set(instance.status));
    }
    if (all || !hide.contains('internal_note')) {
      w.key('internal_note');
      w.string(instance.internalNote);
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
    if (preload.contains('user') && (all || !hide.contains('user'))) {
      w.key('user');
      w.value(instance.user);
    }
    if (preload.contains('comments') && (all || !hide.contains('comments'))) {
      w.key('comments');
      w.value(instance.comments);
    }
    if (preload.contains('tags') && (all || !hide.contains('tags'))) {
      w.key('tags');
      w.value(instance.tags);
    }
    if (preload.contains('images') && (all || !hide.contains('images'))) {
      w.key('images');
      w.value(instance.images);
    }
    w.endObject();
  }

  @override
  Object? readJson(String key, Object? missing) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != Post || hide.contains(key)) {
      return missing;
    }
    Post instance = this as Post;
    switch (key) {
      case 'id':
        return instance.id;
      case 'title':
        return instance.title;
      case 'body':
        return instance.body;
      case 'user_id':
        return instance.userId;
      case 'status':
        return _statusCast.set(instance.status);
      case 'internal_note':
        return instance.internalNote;
      case 'created_at':
        return instance.createdAt?.toIso8601String();
      case 'updated_at':
        return instance.updatedAt?.toIso8601String();
    }
    return missing;
  }
}
