// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article_dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [ArticleDto].
const DtoSchema<ArticleDto> $ArticleDtoDto = _$ArticleDtoDto();

class _$ArticleDtoDto extends DtoSchema<ArticleDto>
    implements JsonObjectWriter, JsonObjectReader {
  const _$ArticleDtoDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['title']);
  static final JsonRun _titleKey = JsonRun('{"title":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => ArticleDto;

  @override
  String get name => 'ArticleDto';

  @override
  bool get usesRequiredWhen => false;

  @override
  ArticleDto? convert(Object? input, DtoState state, List<Object> path) {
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
    return ArticleDto(title: title as String);
  }

  @override
  ArticleDto? readObject(JsonBodyReader $reader, DtoState state) {
    String? title;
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
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, title);
    }
    return _readRest($reader, state, $last, $p, title);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static ArticleDto? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? title,
  ) {
    _$ArticleDtoDraft $o = _$ArticleDtoDraft()..title = title;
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
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.title = _read0($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.title);
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? title;
    title = state.string($reader.string(), path, 'title', _messages);
    if (title == null || title is Undefined) $reader.giveUp();

    return title as String;
  }

  @pragma('vm:prefer-inline')
  static ArticleDto? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? title,
  ) {
    if (title == null) $reader.giveUp();
    $reader.end();
    return ArticleDto(title: title as String);
  }

  @override
  ArticleDto fromMap(Map<String, dynamic> map) {
    return ArticleDto(title: map['title'] as String);
  }

  @override
  Map<String, dynamic> toMap(ArticleDto dto) {
    return <String, dynamic>{'title': dto.title};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeArticleDto(object as ArticleDto, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'ArticleDto',
      'properties': <String, dynamic>{
        'title': <String, dynamic>{'type': 'string'},
      },
      'required': <dynamic>['title'],
    };
  }
}

/// Writes the JSON of [ArticleDto], as `toMap()` gives it.
void $writeArticleDto(ArticleDto dto, JsonWriter writer) {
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
  writer.run(_$ArticleDtoDto._titleKey);
  writer.string(dto.title);
  writer.run(_$ArticleDtoDto._end);
}

/// The values of a [ArticleDto] while its JSON is read.
final class _$ArticleDtoDraft {
  String? title;
}
