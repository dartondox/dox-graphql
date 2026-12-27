// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_post.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreatePostDto].
const DtoSchema<CreatePostDto> $CreatePostDtoDto = _$CreatePostDtoDto();

class _$CreatePostDtoDto extends DtoSchema<CreatePostDto>
    implements JsonObjectWriter, JsonObjectReader {
  const _$CreatePostDtoDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'title',
    'body',
    'status',
  ]);
  static final JsonRun _titleKey = JsonRun('{"title":');
  static final JsonRun _bodyKey = JsonRun(',"body":');
  static final JsonRun _statusKey = JsonRun(',"status":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => CreatePostDto;

  @override
  String get name => 'CreatePostDto';

  @override
  bool get usesRequiredWhen => false;

  @override
  CreatePostDto? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // title: String
    Object? title = state.string(
      state.read(input, 'title'),
      path,
      'title',
      _messages,
    );
    if (title == null || title is Undefined)
      state.required(path, 'title', _messages);
    // body: String?
    Object? body = state.string(
      state.read(input, 'body'),
      path,
      'body',
      _messages,
    );
    // status: PostStatus?
    Object? status = state.enumName(
      state.read(input, 'status'),
      path,
      'status',
      _messages,
      const <String>['draft', 'published'],
    );
    if (status is String) {
      status = switch (status) {
        'draft' => PostStatus.draft,
        _ => PostStatus.published,
      };
    }
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (title is String) {
      if (!(title.runes.length >= 3)) {
        state.fail(
          path,
          'title',
          IssueCodes.minLength,
          DefaultMessages.minLength,
          title,
          params: const <String, Object?>{'min': 3},
          message: 'The title is too short',
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return CreatePostDto(
      title: title as String,
      body: body is Undefined ? null : body as String?,
      status: status is Undefined ? null : status as PostStatus?,
    );
  }

  @override
  CreatePostDto? readObject(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? title = undefined;
    Object? body = undefined;
    Object? status = undefined;
    for (
      int $at = $reader.firstKey(_jsonKeys);
      $at != JsonKeys.end;
      $at = $reader.nextKey(_jsonKeys, $at)
    ) {
      switch ($at) {
        case 0:
          title = state.string($reader.string(), path, 'title', _messages);
        case 1:
          body = state.string($reader.string(), path, 'body', _messages);
        case 2:
          status = state.enumName(
            $reader.string(),
            path,
            'status',
            _messages,
            const <String>['draft', 'published'],
          );
          if (status is String) {
            status = switch (status) {
              'draft' => PostStatus.draft,
              _ => PostStatus.published,
            };
          }
          if (status is Invalid) $reader.giveUp();
        default:
          $reader.skip();
      }
    }
    if (title == null || title is Undefined) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
    if (title is String) {
      if (!(title.runes.length >= 3)) {
        state.fail(
          path,
          'title',
          IssueCodes.minLength,
          DefaultMessages.minLength,
          title,
          params: const <String, Object?>{'min': 3},
          message: 'The title is too short',
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return CreatePostDto(
      title: title as String,
      body: body is Undefined ? null : body as String?,
      status: status is Undefined ? null : status as PostStatus?,
    );
  }

  @override
  CreatePostDto fromMap(Map<String, dynamic> map) {
    return CreatePostDto(
      title: map['title'] as String,
      body: map['body'] == null ? null : (map['body'] as String),
      status: map['status'] == null
          ? null
          : (PostStatus.values.byName(map['status'] as String)),
    );
  }

  @override
  Map<String, dynamic> toMap(CreatePostDto dto) {
    PostStatus? status = dto.status;
    return <String, dynamic>{
      'title': dto.title,
      'body': dto.body,
      'status': status == null ? null : status.name,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCreatePostDto(object as CreatePostDto, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'CreatePostDto',
      'properties': <String, dynamic>{
        'title': <String, dynamic>{'type': 'string', 'minLength': 3},
        'body': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
        },
        'status': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'enum': <dynamic>['draft', 'published'],
        },
      },
      'required': <dynamic>['title'],
    };
  }
}

/// Writes the JSON of [CreatePostDto], as `toMap()` gives it.
void $writeCreatePostDto(CreatePostDto dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x22656c746974227b);
    writer.word(at + 8, 0x223a);
    at += 10;
    at = writer.putText(at, dto.title);
    writer.word(at, 0x2279646f62222c22);
    writer.word(at + 8, 0x3a);
    at += 9;
    writer.end(at);
    writer.string(dto.body);
    at = writer.begin();
    writer.word(at, 0x737574617473222c);
    writer.word(at + 8, 0x3a22);
    at += 10;
    writer.end(at);
    writer.string(dto.status?.name);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$CreatePostDtoDto._titleKey);
  writer.string(dto.title);
  writer.run(_$CreatePostDtoDto._bodyKey);
  writer.string(dto.body);
  writer.run(_$CreatePostDtoDto._statusKey);
  writer.string(dto.status?.name);
  writer.run(_$CreatePostDtoDto._end);
}
