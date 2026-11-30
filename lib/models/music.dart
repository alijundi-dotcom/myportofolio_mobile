import 'package:json_annotation/json_annotation.dart';

part 'music.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Music {
  const Music({
    required this.title,
    required this.description,
    required this.category,
    this.id,
    this.thumbnail = '',
  });

  factory Music.fromJson(Map<String, dynamic> json) => _$MusicFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String title;

  @JsonKey(defaultValue: '')
  final String description;

  @JsonKey(defaultValue: 'keren')
  final String category;

  @JsonKey(defaultValue: '')
  final String thumbnail;

  Map<String, dynamic> toJson() => _$MusicToJson(this);
}
