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
    const List<Object> path = <Object>[];
    Object? name = undefined;
    Object? email = undefined;
    for (
      int $at = $reader.firstKey(_jsonKeys);
      $at != JsonKeys.end;
      $at = $reader.nextKey(_jsonKeys, $at)
    ) {
      switch ($at) {
        case 0:
          name = state.string($reader.string(), path, 'name', _messages);
        case 1:
          email = state.string(
            $reader.string(),
            path,
            'email',
            _messages,
            trim: true,
          );
        default:
          $reader.skip();
      }
    }
    if (name == null || name is Undefined) $reader.giveUp();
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
