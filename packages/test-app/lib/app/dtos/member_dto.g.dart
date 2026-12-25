// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [MemberDto].
const DtoSchema<MemberDto> $MemberDtoDto = _$MemberDtoDto();

class _$MemberDtoDto extends DtoSchema<MemberDto>
    implements JsonObjectWriter, JsonObjectReader {
  const _$MemberDtoDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['name', 'email']);
  static final JsonRun _nameKey = JsonRun('{"name":');
  static final JsonRun _emailKey = JsonRun(',"email":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => MemberDto;

  @override
  String get name => 'MemberDto';

  @override
  bool get usesRequiredWhen => false;

  @override
  bool get isAsync => true;

  @override
  MemberDto? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // name: String
    Object? name = state.string(
      state.read(input, 'name'),
      path,
      'name',
      _messages,
    );
    if (name == null || name is Undefined)
      state.required(path, 'name', _messages);
    // email: String?
    Object? email = state.string(
      state.read(input, 'email'),
      path,
      'email',
      _messages,
      trim: true,
    );
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (name is String) {
      if (!(name.runes.length >= 3)) {
        state.fail(
          path,
          'name',
          IssueCodes.minLength,
          DefaultMessages.minLength,
          name,
          params: const <String, Object?>{'min': 3},
          message: 'The name is too short',
          messages: _messages,
        );
      }
    }
    if (email is String) {
      if (!(email.runes.length >= 5)) {
        state.fail(
          path,
          'email',
          IssueCodes.minLength,
          DefaultMessages.minLength,
          email,
          params: const <String, Object?>{'min': 5},
          message: 'The email is too short',
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return MemberDto(
      name: name as String,
      email: email is Undefined ? null : email as String?,
    );
  }

  @override
  MemberDto? readObject(JsonBodyReader $reader, DtoState state) {
    String? name;
    Object? email = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x203a22656d616e22) {
        $p += 8;
      } else if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22656d616e22) {
        $p += 7;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        name = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        name = _read0($reader, state);
        $p = $reader.here;
      }
      $last = 1;
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x226c69616d65222c &&
            $reader.wordAt($p + 1) == 0x3a226c69616d6522) {
          $p += 9;
        } else if ($reader.wordAt($p) == 0x6c69616d6522202c &&
            $reader.wordAt($p + 3) == 0x203a226c69616d65) {
          $p += 11;
        }
        if ($p != $key) {
          $reader.here = $p;
          email = _read1($reader, state);
          $p = $reader.here;
          $last = 2;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, name, email);
    }
    return _readRest($reader, state, $last, $p, name, email);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static MemberDto? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? name,
    Object? email,
  ) {
    _$MemberDtoDraft $o = _$MemberDtoDraft()
      ..name = name
      ..email = email;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22656d616e22) {
            int $at = $reader.spaceAt($p + 7);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.name = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 1;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x3a226c69616d6522) {
            int $at = $reader.spaceAt($p + 8);
            $reader.here = $at;
            $o.email = _read1($reader, state);
            $p = $reader.here;
            $last = 2;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.name = _read0($reader, state);
        case 1:
          $o.email = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.name, $o.email);
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? name;
    name = state.string($reader.string(), path, 'name', _messages);
    if (name == null || name is Undefined) $reader.giveUp();

    return name as String;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? email;
    email = state.string(
      $reader.string(),
      path,
      'email',
      _messages,
      trim: true,
    );

    return email;
  }

  @pragma('vm:prefer-inline')
  static MemberDto? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? name,
    Object? email,
  ) {
    const List<Object> path = <Object>[];
    if (name == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
    if (name is String) {
      if (!(name.runes.length >= 3)) {
        state.fail(
          path,
          'name',
          IssueCodes.minLength,
          DefaultMessages.minLength,
          name,
          params: const <String, Object?>{'min': 3},
          message: 'The name is too short',
          messages: _messages,
        );
      }
    }
    if (email is String) {
      if (!(email.runes.length >= 5)) {
        state.fail(
          path,
          'email',
          IssueCodes.minLength,
          DefaultMessages.minLength,
          email,
          params: const <String, Object?>{'min': 5},
          message: 'The email is too short',
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return MemberDto(
      name: name as String,
      email: email is Undefined ? null : email as String?,
    );
  }

  @override
  Future<void> checkAsync(
    MemberDto dto,
    DtoState state,
    List<Object> path,
  ) async {
    {
      String value = dto.name;
      await state.asyncRule(
        const Unique('members', column: 'name', message: 'The name is taken'),
        value,
        path,
        'name',
        _messages,
      );
    }
  }

  @override
  MemberDto fromMap(Map<String, dynamic> map) {
    return MemberDto(
      name: map['name'] as String,
      email: map['email'] == null ? null : (map['email'] as String),
    );
  }

  @override
  Map<String, dynamic> toMap(MemberDto dto) {
    return <String, dynamic>{'name': dto.name, 'email': dto.email};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeMemberDto(object as MemberDto, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'MemberDto',
      'properties': <String, dynamic>{
        'name': <String, dynamic>{'type': 'string', 'minLength': 3},
        'email': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'minLength': 5,
        },
      },
      'required': <dynamic>['name'],
    };
    JsonSchemaTools.merge(
      schema,
      <String>['properties', 'name'],
      const Unique(
        'members',
        column: 'name',
        message: 'The name is taken',
      ).toJsonSchema(),
    );
    return schema;
  }
}

/// Writes the JSON of [MemberDto], as `toMap()` gives it.
void $writeMemberDto(MemberDto dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a22656d616e227b);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, dto.name);
    writer.word(at, 0x6c69616d65222c22);
    writer.word(at + 8, 0x3a22);
    at += 10;
    writer.end(at);
    writer.string(dto.email);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$MemberDtoDto._nameKey);
  writer.string(dto.name);
  writer.run(_$MemberDtoDto._emailKey);
  writer.string(dto.email);
  writer.run(_$MemberDtoDto._end);
}

/// The values of a [MemberDto] while its JSON is read.
final class _$MemberDtoDraft {
  String? name;
  Object? email = undefined;
}
