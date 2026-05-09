import 'package:flutter/material.dart';
import '../utiles/text_font.dart';
import 'descriptions.dart';
class TvShows extends StatelessWidget {

  final List tv;

  const TvShows({super.key, required this.tv});



  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          modifird_text(text: "Popular tv shows", color: Colors.white, size: 24),
          SizedBox(height: 10,),
          Container(
            height: 270,
            child: ListView.builder(itemCount: tv.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index)
                {
                  return InkWell(
                    onTap: (){
                      Navigator.push(context,
                          MaterialPageRoute(builder:
                              (context)=>Descriptions(name: tv[index]['title'] ??tv[index]['name'] ??"no Title",
                              description: tv[index]['overview'],
                              bannerurl: 'https://image.tmdb.org/t/p/w500${tv[index]['backdrop_path']}',
                              posterurl: 'https://image.tmdb.org/t/p/w500${tv[index]['poster_path']}',
                              vote: tv[index]['vote_average'], lunch_on: tv[index]['release_date'])));



                    },
                    child: tv[index]['name']!=null?Container(
                      width: 140,
                      child: Column(
                        children: [
                          Container(


                            height: 200,
                            decoration: BoxDecoration(
                              image: tv[index]['poster_path'] != null
                                  ? DecorationImage(
                                image: NetworkImage(
                                  'https://image.tmdb.org/t/p/w500${tv[index]['poster_path']}',
                                ),
                                fit: BoxFit.cover,
                              )
                                  : null,
                              color: Colors.grey,
                            ),
                          ),

                          Flexible(
                            child: Container(child: modifird_text(text: tv[index]['title'] ??tv[index]['name'] ??"no Title",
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