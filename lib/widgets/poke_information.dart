import 'package:flutter/material.dart';
import 'package:flutter_pokedex/constants/constants.dart';
import 'package:flutter_pokedex/constants/ui_helper.dart';
import 'package:flutter_pokedex/models/pokemon_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PokeInfo extends StatelessWidget {
  final PokemonModel pokemon;
  const PokeInfo({required this.pokemon, super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Expanded(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(10.w)),
          ),
          child: Padding(
            padding: UIHelper.getDefaultPadding(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildInfoRow("name", pokemon.name),
                _buildInfoRow("Height", pokemon.height),
                _buildInfoRow("Weight", pokemon.weight),
                _buildInfoRow("Spawn Time", pokemon.spawnTime),
                _buildInfoRow("Weaknesses", pokemon.weaknesses.toString()),
                _buildInfoRow(
                  "Pre Evolution",
                  pokemon.prevEvolution.toString(),
                ),
                _buildInfoRow(
                  "Next Evolution",
                  pokemon.nextEvolution.toString(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Row _buildInfoRow(String label, dynamic value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 3,
          child: Text(label, style: Constants.getPokeInfoLabelTextStyle()),
        ),
        SizedBox(
          width: ScreenUtil().orientation == Orientation.portrait ? 200 : 50,
        ),
        if (value is List && value.isNotEmpty)
          Text(value.join(" , "), style: Constants.getPokeInfoTextStyle())
        else if (value == null)
          Text("Bu bilgi yok", style: Constants.getPokeInfoTextStyle())
        else
          Expanded(
            flex: 7,
            child: Text(value, style: Constants.getPokeInfoTextStyle()),
          ),
      ],
    );
  }
}
