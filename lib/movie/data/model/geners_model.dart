import 'package:movie_app/movie/domain/entity/geners.dart';

class GenersModel extends Geners {
  const GenersModel({required super.name, required super.id});
  factory GenersModel.fromJson(Map<String, dynamic> json) {
    return GenersModel(name: json['name'], id: json['id']);
  }
}
