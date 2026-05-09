import 'package:flutter/material.dart';
import 'package:movi_app_tmdb_api/utiles/text_font.dart';
import 'package:movi_app_tmdb_api/weights/descriptions.dart';

class trandingmovies extends StatelessWidget {

 final List tranding;

  const trandingmovies({super.key, required this.tranding});



  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          modifird_text(text: "trandingMovies", color: Colors.white, size: 24),
          SizedBox(height: 10,),
          Container(
            height: 270,
            child: ListView.builder(itemCount: tranding.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index)
            {
              return InkWell(
                onTap: (){
                  Navigator.push(context,
                      MaterialPageRoute(builder:
                          (context)=>Descriptions(name: tranding[index]['title'] ??tranding[index]['name'] ??"no Title",
                              description: tranding[index]['overview'],
                              bannerurl: 'https://image.tmdb.org/t/p/w500${tranding[index]['backdrop_path']}',
                              posterurl: 'https://image.tmdb.org/t/p/w500${tranding[index]['poster_path']}',
                              vote: tranding[index]['vote_average'], lunch_on: tranding[index]['release_date'])));

                },
                child: tranding[index]['title']!=null?Container(
                  width: 140,
                  child: Column(
                    children: [
                      Container(


                          height: 200,
                          decoration: BoxDecoration(
                            image: tranding[index]['poster_path'] != null
                                ? DecorationImage(
                              image: NetworkImage(
                                'https://image.tmdb.org/t/p/w500${tranding[index]['poster_path']}',
                              ),
                              fit: BoxFit.cover,
                            )
                                : null,
                            color: Colors.grey,
                          ),
                        ),

                      Flexible(
                        child: Container(child: modifird_text(text: tranding[index]['title'] ??tranding[index]['name'] ??"no Title",
                            color: Colors.white, size: 18),),
                      )
                    ],
                  ),
                ):Container(),
              );
            }
            ),
          )
        ],
      ),
    );



  }
}
