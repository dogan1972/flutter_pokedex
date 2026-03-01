import 'package:flutter/material.dart';
import 'package:flutter_pokedex/models/pokemon_model.dart';
import 'package:flutter_pokedex/services/pokedex_api.dart';
import 'package:flutter_pokedex/widgets/pokelist_items.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PokemonList extends StatefulWidget {
  const PokemonList({super.key});

  @override
  State<PokemonList> createState() => _PokemonListState();
}

class _PokemonListState extends State<PokemonList> {
  late Future<List<PokemonModel>> _pokemonListFuture;
  @override
  void initState() {
    super.initState();
    _pokemonListFuture = PokeApi.getPokemonData();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<PokemonModel>>(
      future: _pokemonListFuture,
      builder: (context, snapshot) {
        // ignore: no_leading_underscores_for_local_identifiers
        List<PokemonModel> _listem = [];
        _listem = snapshot.data ?? [];
        if (snapshot.hasData) {
          return GridView.builder(
            itemCount: _listem.length - 101,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: ScreenUtil().orientation == Orientation.portrait
                  ? 2
                  : 3,
            ),
            itemBuilder: ((context, index) {
              return PokeListItem(pokemon: _listem[index]);
            }),
          );
        } else if (snapshot.hasError) {
          return Center(child: Text("Hata çıktı"));
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
