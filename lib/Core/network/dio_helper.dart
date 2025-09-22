import 'package:dio/dio.dart';
class DioHelper
{
  static Dio? dio;
  static const String _baseUrl = 'https://api.themoviedb.org/3/';
  static const String _apiKey = '96e05129eab6ebf5947b010475b6326c';
  static void init()
  {
    dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        receiveDataWhenStatusError: true,
      ),
    );
  }
  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
  }) async
  {
    final fullQuery =
    {
      'api_key': _apiKey,
      if (query != null) ...query,
    };
    return await dio!.get(url, queryParameters: fullQuery);
  }
  static Future<Response> getVideos({
    required String mediaType,
    required int mediaId,
  }) async
  {
    return await dio!.get(
      '$mediaType/$mediaId/videos',
      queryParameters: {'api_key': _apiKey},
    );
  }
}