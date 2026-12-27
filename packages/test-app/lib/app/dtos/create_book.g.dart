// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_book.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateBook].
const DtoSchema<CreateBook> $CreateBookDto = _$CreateBookDto();

class _$CreateBookDto extends DtoSchema<CreateBook>
    implements JsonObjectWriter, JsonObjectReader {
  const _$CreateBookDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'title',
    'author_id',
    'genre',
  ]);
  static final JsonRun _titleKey = JsonRun('{"title":');
  static final JsonRun _authorIdKey = JsonRun(',"author_id":');
  static final JsonRun _genreKey = JsonRun(',"genre":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => CreateBook;

  @override
  String get name => 'CreateBook';

  @override
  bool get usesRequiredWhen => false;

  @override
  CreateBook? convert(Object? input, DtoState state, List<Object> path) {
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
    // authorId: int
    Object? authorId = state.integer(
      state.read(input, 'author_id'),
      path,
      'author_id',
      _messages,
    );
    if (authorId == null || authorId is Undefined)
      state.required(path, 'author_id', _messages);
    // genre: Genre?
    Object? genre = state.enumName(
      state.read(input, 'genre'),
      path,
      'genre',
      _messages,
      const <String>['novel', 'poetry'],
    );
    if (genre is String) {
      genre = switch (genre) {
        'novel' => Genre.novel,
        _ => Genre.poetry,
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
    return CreateBook(
      title: title as String,
      authorId: authorId as int,
      genre: genre is Undefined ? null : genre as Genre?,
    );
  }

  @override
  CreateBook? readObject(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? title = undefined;
    Object? authorId = undefined;
    Object? genre = undefined;
    for (
      int $at = $reader.firstKey(_jsonKeys);
      $at != JsonKeys.end;
      $at = $reader.nextKey(_jsonKeys, $at)
    ) {
      switch ($at) {
        case 0:
          title = state.string($reader.string(), path, 'title', _messages);
        case 1:
          authorId = state.integer(
            $reader.integer(),
            path,
            'author_id',
            _messages,
          );
        case 2:
          genre = state.enumName(
            $reader.string(),
            path,
            'genre',
            _messages,
            const <String>['novel', 'poetry'],
          );
          if (genre is String) {
            genre = switch (genre) {
              'novel' => Genre.novel,
              _ => Genre.poetry,
            };
          }
          if (genre is Invalid) $reader.giveUp();
        default:
          $reader.skip();
      }
    }
    if (title == null || title is Undefined) $reader.giveUp();
    if (authorId == null || authorId is Undefined) $reader.giveUp();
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
    return CreateBook(
      title: title as String,
      authorId: authorId as int,
      genre: genre is Undefined ? null : genre as Genre?,
    );
  }

  @override
  CreateBook fromMap(Map<String, dynamic> map) {
    return CreateBook(
      title: map['title'] as String,
      authorId: (map['author_id'] as num).toInt(),
      genre: map['genre'] == null
          ? null
          : (Genre.values.byName(map['genre'] as String)),
    );
  }

  @override
  Map<String, dynamic> toMap(CreateBook dto) {
    Genre? genre = dto.genre;
    return <String, dynamic>{
      'title': dto.title,
      'author_id': dto.authorId,
      'genre': genre == null ? null : genre.name,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCreateBook(object as CreateBook, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'CreateBook',
      'properties': <String, dynamic>{
        'title': <String, dynamic>{'type': 'string', 'minLength': 3},
        'author_id': <String, dynamic>{'type': 'integer'},
        'genre': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'enum': <dynamic>['novel', 'poetry'],
        },
      },
      'required': <dynamic>['title', 'author_id'],
    };
  }
}

/// Writes the JSON of [CreateBook], as `toMap()` gives it.
void $writeCreateBook(CreateBook dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x22656c746974227b);
    writer.word(at + 8, 0x223a);
    at += 10;
    at = writer.putText(at, dto.title);
    writer.word(at, 0x6f68747561222c22);
    writer.word(at + 8, 0x3a2264695f72);
    at += 14;
    at = writer.putInt(at, dto.authorId);
    writer.word(at, 0x2265726e6567222c);
    writer.word(at + 8, 0x3a);
    at += 9;
    writer.end(at);
    writer.string(dto.genre?.name);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$CreateBookDto._titleKey);
  writer.string(dto.title);
  writer.run(_$CreateBookDto._authorIdKey);
  writer.integer(dto.authorId);
  writer.run(_$CreateBookDto._genreKey);
  writer.string(dto.genre?.name);
  writer.run(_$CreateBookDto._end);
}
