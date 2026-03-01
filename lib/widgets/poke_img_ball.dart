// ignore: unused_import
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pokedex/constants/constants.dart';
import 'package:flutter_pokedex/constants/ui_helper.dart';
import 'package:flutter_pokedex/models/pokemon_model.dart';

class PokeImgAndBall extends StatelessWidget {
  final PokemonModel pokemon;
  const PokeImgAndBall({required this.pokemon, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Expanded(
          child: Align(
            alignment: AlignmentGeometry.bottomRight,

            child: Image.asset(
              Constants.pokemonImageUrl,
              width: UIHelper.calculatePokeImageImgAndBallSize(),
              height: UIHelper.calculatePokeImageImgAndBallSize(),
              fit: BoxFit.fitHeight,
            ),
          ),
        ),
        Expanded(
          child: Align(
            alignment: AlignmentGeometry.bottomRight,
            child: Hero(
              tag: pokemon.id!,
              child: CachedNetworkImage(
                width: UIHelper.calculatePokeImageImgAndBallSize(),
                height: UIHelper.calculatePokeImageImgAndBallSize(),
                fit: BoxFit.fitHeight,

                imageUrl:
                    pokemon.img ??
                    "https://banffventureforum.com/wp-content/uploads/2019/08/no-photo-icon-22.png",
                placeholder: (context, url) =>
                    const CircularProgressIndicator(color: Colors.red),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
