import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_pokedex/models/pokemon_model.dart';

class PokeApi {
  static const String _url =
      "https://raw.githubusercontent.com/biuni/pokemonGo-pokedex/master/pokedex.json";
  static Future<List<PokemonModel>> getPokemonData() async {
    // ignore: no_leading_underscores_for_local_identifiers
    List<PokemonModel> _list = [];
    var result = await Dio().get(_url);
    var pokelist = jsonDecode(result.data)["pokemon"];
    if (pokelist is List) {
      _list = pokelist.map((e) => PokemonModel.fromJson(e)).toList();
    } else {
      return [];
    }
    return _list;
  }
}
