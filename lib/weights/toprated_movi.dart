import 'package:flutter/material.dart';

import '../utiles/text_font.dart';
import 'descriptions.dart';
class topratedMovies extends StatelessWidget {

  final List toprated;

  const topratedMovies({super.key, required this.toprated});



  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          modifird_text(text: "Top RatedMovies", color: Colors.white, size: 24),
          SizedBox(height: 10,),

             Container(
              height: 270,
              child: ListView.builder(itemCount: toprated.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index)
                  {
                    return InkWell(
                      onTap: (){
                        Navigator.push(context,
                            MaterialPageRoute(builder:
                                (context)=>Descriptions(name: toprated[index]['title'] ??toprated[index]['name'] ??"no Title",
                                description: toprated[index]['overview'],
                                bannerurl: 'https://image.tmdb.org/t/p/w500${toprated[index]['backdrop_path']}',
                                posterurl: 'https://image.tmdb.org/t/p/w500${toprated[index]['poster_path']}',
                                vote: toprated[index]['vote_average'], lunch_on: toprated[index]['release_date'])));



                      },

                        child: toprated[index]['title']!=null?Container(
                          width: 140,
                          child: Column(
                            children: [
                              Container(
                                    
                                    
                                height: 200,
                                decoration: BoxDecoration(
                                  image: toprated[index]['poster_path'] != null
                                      ? DecorationImage(
                                    image: NetworkImage(
                                      'https://image.tmdb.org/t/p/w500${toprated[index]['poster_path']}',
                                    ),
                                    fit: BoxFit.cover,
                                  )
                                      : null,
                                  color: Colors.grey,
                                ),
                              ),
                                    
                              Flexible(
                                child: Container(child: modifird_text(text: toprated[index]['title'] ??toprated[index]['name'] ??"no Title",
                                    color: Colors.white, size: 18),),
                              )
                            ],
                          ),
                        ):Container(),

                    );
                  }
              ),
            ),

        ],
      ),
    );



  }
}