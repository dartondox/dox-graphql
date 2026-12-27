// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [NoteDto].
const DtoSchema<NoteDto> $NoteDtoDto = _$NoteDtoDto();

class _$NoteDtoDto extends DtoSchema<NoteDto>
    implements JsonObjectWriter, JsonObjectReader {
  const _$NoteDtoDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['title']);
  static final JsonRun _titleKey = JsonRun('{"title":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => NoteDto;

  @override
  String get name => 'NoteDto';

  @override
  bool get usesRequiredWhen => false;

  @override
  NoteDto? convert(Object? input, DtoState state, List<Object> path) {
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
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (state.issues.length != issuesBefore) return null;
    return NoteDto(title: title as String);
  }

  @override
  NoteDto? readObject(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? title = undefined;
    for (
      int $at = $reader.firstKey(_jsonKeys);
      $at != JsonKeys.end;
      $at = $reader.nextKey(_jsonKeys, $at)
    ) {
      switch ($at) {
        case 0:
          title = state.string($reader.string(), path, 'title', _messages);
        default:
          $reader.skip();
      }
    }
    if (title == null || title is Undefined) $reader.giveUp();
    $reader.end();
    return NoteDto(title: title as String);
  }

  @override
  NoteDto fromMap(Map<String, dynamic> map) {
    return NoteDto(title: map['title'] as String);
  }

  @override
  Map<String, dynamic> toMap(NoteDto dto) {
    return <String, dynamic>{'title': dto.title};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeNoteDto(object as NoteDto, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'NoteDto',
      'properties': <String, dynamic>{
        'title': <String, dynamic>{'type': 'string'},
      },
      'required': <dynamic>['title'],
    };
  }
}

/// Writes the JSON of [NoteDto], as `toMap()` gives it.
void $writeNoteDto(NoteDto dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x22656c746974227b);
    writer.word(at + 8, 0x223a);
    at += 10;
    at = writer.putText(at, dto.title);
    writer.word(at, 0x7d22);
    at += 2;
    writer.end(at);
    return;
  }
  writer.run(_$NoteDtoDto._titleKey);
  writer.string(dto.title);
  writer.run(_$NoteDtoDto._end);
}
