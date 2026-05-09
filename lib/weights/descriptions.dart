import 'package:flutter/material.dart';
import 'package:movi_app_tmdb_api/utiles/text_font.dart';
class Descriptions extends StatelessWidget {
  final String name, description, bannerurl, posterurl,  lunch_on;
  final double vote;

  const Descriptions
      ({super.key, required this.name,
    required this.description, required this.bannerurl, required this.posterurl,
    required this.vote, required this.lunch_on});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        child: ListView(
          children: [
            Container(
              height: 250,
              child: Stack(
                children: [
                  Positioned(child: Container(
                    height: 250,
                    width: MediaQuery.of(context).size.width,
                    child: Image.network(bannerurl, fit: BoxFit.cover,),
                  )),
                  Positioned(
                    bottom: 10,

                      child: modifird_text(text: 'Average Rating-'+vote.toString(), color: Colors.white, size: 24))
                ],
              ),

            ),
            SizedBox(height: 10,),
            Container(
              padding: EdgeInsets.all(10),
              child: modifird_text(text: name!=null? name:'Not loading', color: Colors.white, size: 24),
            ),
            Container(
              padding: EdgeInsets.only(left: 10),
              child: modifird_text(text: 'Releasing on-'+lunch_on, color: Colors.white, size: 18),
            ),
            Row(
              children: [
                Container(
                  height: 200,
                  width: 200,
                  child: Image.network(posterurl),
                ),
                Flexible(
                  child: Container(
                    child: modifird_text(text: description, color: Colors.white, size: 16),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
