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
    String? title;
    Object? body = undefined;
    Object? status = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x3a22656c74697422 &&
          $reader.wordAt($p + 1) == 0x203a22656c746974) {
        $p += 9;
      } else if ($reader.wordAt($p) == 0x3a22656c74697422) {
        $p += 8;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        title = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        title = _read0($reader, state);
        $p = $reader.here;
      }
      $last = 1;
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a2279646f62222c) {
          $p += 8;
        } else if ($reader.wordAt($p) == 0x2279646f6222202c &&
            $reader.wordAt($p + 2) == 0x203a2279646f6222) {
          $p += 10;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            body = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            body = _read1($reader, state);
            $p = $reader.here;
          }
          $last = 2;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x737574617473222c &&
            $reader.wordAt($p + 2) == 0x3a22737574617473) {
          $p += 10;
        } else if ($reader.wordAt($p) == 0x757461747322202c &&
            $reader.wordAt($p + 4) == 0x203a227375746174) {
          $p += 12;
        }
        if ($p != $key) {
          $reader.here = $p;
          status = _read2($reader, state);
          $p = $reader.here;
          $last = 3;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, title, body, status);
    }
    return _readRest($reader, state, $last, $p, title, body, status);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static CreatePostDto? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? title,
    Object? body,
    Object? status,
  ) {
    _$CreatePostDtoDraft $o = _$CreatePostDtoDraft()
      ..title = title
      ..body = body
      ..status = status;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x3a22656c74697422) {
            int $at = $reader.spaceAt($p + 8);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.title = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 1;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 1:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a2279646f6222) {
            int $at = $reader.spaceAt($p + 7);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.body = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 2;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.body = _read1($reader, state);
              $p = $reader.here;
              $last = 2;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 2:
          if ($reader.wordAt($p) == 0x2273757461747322 &&
              $reader.wordAt($p + 1) == 0x3a22737574617473) {
            int $at = $reader.spaceAt($p + 9);
            $reader.here = $at;
            $o.status = _read2($reader, state);
            $p = $reader.here;
            $last = 3;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.title = _read0($reader, state);
        case 1:
          $o.body = _read1($reader, state);
        case 2:
          $o.status = _read2($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.title, $o.body, $o.status);
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? title;
    title = state.string($reader.string(), path, 'title', _messages);
    if (title == null || title is Undefined) $reader.giveUp();

    return title as String;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? body;
    body = state.string($reader.string(), path, 'body', _messages);

    return body;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? status;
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

    return status;
  }

  @pragma('vm:prefer-inline')
  static CreatePostDto? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? title,
    Object? body,
    Object? status,
  ) {
    const List<Object> path = <Object>[];
    if (title == null) $reader.giveUp();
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
          'title': 'PostStatus',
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

/// The values of a [CreatePostDto] while its JSON is read.
final class _$CreatePostDtoDraft {
  String? title;
  Object? body = undefined;
  Object? status = undefined;
}
