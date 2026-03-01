import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pokedex/constants/constants.dart';
import 'package:flutter_pokedex/constants/ui_helper.dart';
import 'package:flutter_pokedex/models/pokemon_model.dart';
import 'package:flutter_pokedex/widgets/poke_information.dart';
import 'package:flutter_pokedex/widgets/poke_type_name.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailPage extends StatelessWidget {
  final PokemonModel pokemon;
  const DetailPage({required this.pokemon, super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtil().orientation == Orientation.portrait
        ? _buildPortraitBody(context)
        : buildLandscapeBody(context);
  }

  Scaffold buildLandscapeBody(BuildContext context) {
    return Scaffold(
      backgroundColor: UIHelper.getColorFromType(pokemon.type![0]),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: UIHelper.getDefaultPadding(),
                child: Stack(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.amber,
                      child: IconButton(
                        style: ButtonStyle(
                          shadowColor: WidgetStateProperty.all(Colors.black),
                        ),
                        color: Colors.black,
                        iconSize: 22.h,
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: Icon(Icons.arrow_back_ios),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          PokeNameType(pokemon: pokemon),
                          Hero(
                            tag: pokemon.id!,
                            child: CachedNetworkImage(
                              imageUrl: pokemon.img ?? "",
                              height: 0.2.sw,
                              // fit: BoxFit.fitHeight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(flex: 3, child: PokeInfo(pokemon: pokemon)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Scaffold _buildPortraitBody(BuildContext context) {
    return Scaffold(
      backgroundColor: UIHelper.getColorFromType(pokemon.type![0]),
      body: Padding(
        padding: EdgeInsets.only(top: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: UIHelper.getDefaultPadding(),
              child: Stack(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.amber,
                    child: IconButton(
                      style: ButtonStyle(
                        shadowColor: WidgetStateProperty.all(Colors.black),
                      ),
                      color: Colors.black,
                      iconSize: 22.w,
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: Icon(Icons.arrow_back_ios),
                    ),
                  ),
                ],
              ),
            ),
            PokeNameType(pokemon: pokemon),
            SizedBox(height: 10.h),
            Expanded(
              child: Stack(
                children: [
                  Expanded(
                    child: Positioned(
                      left: 0,
                      right: 0,
                      top: 45.h,
                      bottom: 0,
                      child: PokeInfo(pokemon: pokemon),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 15,
                    child: Image.asset(Constants.pokemonImageUrl, height: 60),
                  ),
                  Positioned(
                    top: -30,
                    left: 50,
                    right: 50,
                    bottom: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 40),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Hero(
                          tag: pokemon.id!,
                          child: CachedNetworkImage(
                            imageUrl: pokemon.img ?? "",
                            height: 200,
                            // fit: BoxFit.fitHeight,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
