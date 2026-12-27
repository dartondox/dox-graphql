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
    String? title;
    int? authorId;
    Object? genre = undefined;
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
      if ($reader.wordAt($p) == 0x726f68747561222c &&
          $reader.wordAt($p + 5) == 0x3a2264695f726f68) {
        $p += 13;
      } else if ($reader.wordAt($p) == 0x6f6874756122202c &&
          $reader.wordAt($p + 7) == 0x203a2264695f726f) {
        $p += 15;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          authorId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          authorId = _read1($reader, state);
          $p = $reader.here;
        }
      }
      $last = 2;
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x2265726e6567222c &&
            $reader.wordAt($p + 1) == 0x3a2265726e656722) {
          $p += 9;
        } else if ($reader.wordAt($p) == 0x65726e656722202c &&
            $reader.wordAt($p + 3) == 0x203a2265726e6567) {
          $p += 11;
        }
        if ($p != $key) {
          $reader.here = $p;
          genre = _read2($reader, state);
          $p = $reader.here;
          $last = 3;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, title, authorId, genre);
    }
    return _readRest($reader, state, $last, $p, title, authorId, genre);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static CreateBook? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? title,
    int? authorId,
    Object? genre,
  ) {
    _$CreateBookDraft $o = _$CreateBookDraft()
      ..title = title
      ..authorId = authorId
      ..genre = genre;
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
          if ($reader.wordAt($p) == 0x5f726f6874756122 &&
              $reader.wordAt($p + 4) == 0x3a2264695f726f68) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.authorId = $value;
                $p = $reader.to;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 2:
          if ($reader.wordAt($p) == 0x3a2265726e656722) {
            int $at = $reader.spaceAt($p + 8);
            $reader.here = $at;
            $o.genre = _read2($reader, state);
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
          $o.authorId = _read1($reader, state);
        case 2:
          $o.genre = _read2($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.title, $o.authorId, $o.genre);
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? title;
    title = state.string($reader.string(), path, 'title', _messages);
    if (title == null || title is Undefined) $reader.giveUp();

    return title as String;
  }

  static int _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? authorId;
    authorId = state.integer($reader.integer(), path, 'author_id', _messages);
    if (authorId == null || authorId is Undefined) $reader.giveUp();

    return authorId as int;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? genre;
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

    return genre;
  }

  @pragma('vm:prefer-inline')
  static CreateBook? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? title,
    Object? authorId,
    Object? genre,
  ) {
    const List<Object> path = <Object>[];
    if (title == null) $reader.giveUp();
    if (authorId == null) $reader.giveUp();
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
          'title': 'Genre',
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

/// The values of a [CreateBook] while its JSON is read.
final class _$CreateBookDraft {
  String? title;
  int? authorId;
  Object? genre = undefined;
}
