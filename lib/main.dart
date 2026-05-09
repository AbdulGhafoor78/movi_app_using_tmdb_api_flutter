import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:movi_app_tmdb_api/utiles/text_font.dart';
import 'package:movi_app_tmdb_api/weights/Tvshows.dart';
import 'package:movi_app_tmdb_api/weights/toprated_movi.dart';
import 'package:movi_app_tmdb_api/weights/tranding_movi.dart';
import 'package:tmdb_api/tmdb_api.dart';
import 'package:flutter/foundation.dart';

/* api= db40919fe5e3d18c39ab16059672215c
api read access token= eyJhbGciOiJIUzI1NiJ9.
eyJhdWQiOiJkYjQwOTE5ZmU1ZTNkMThjMzlhYjE2MDU5NjcyMjE1YyIsIm5iZiI6MTc3NjY2OTE4Ni45OSwic3ViIjoiNjllNWQyMDJjZmRlZWRiNDY2YzcwOGNmIiwic2NvcGVzIjpbImFwaV9yZWFkIl0sInZlcnNpb24iOjF9.
oIgqaEcGdkfhJAatoc_khSbBWrjqVYm5-BOCT2qwbVU
 */

void main()=>runApp(new MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark,
        primaryColor: Colors.green
      ),
      home: Home(),

    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<dynamic> trendingmovies=[];
  List<dynamic> topratedmovies=[];
  List<dynamic> tvshows=[];
  final String apikey='db40919fe5e3d18c39ab16059672215c';
  final String readaccestoken="eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJkYjQwOTE5ZmU1ZTNkMThjMzlhYjE2MDU5NjcyMjE1YyIsIm5iZiI6MTc3NjY2OTE4Ni45OSwic3ViIjoiNjllNWQyMDJjZmRlZWRiNDY2YzcwOGNmIiwic2NvcGVzIjpbImFwaV9yZWFkIl0sInZlcnNpb24iOjF9.oIgqaEcGdkfhJAatoc_khSbBWrjqVYm5-BOCT2qwbVU";



  @override
  void initState(){
    loadmovies();
    super.initState();
  }
loadmovies()async{
  TMDB tmdbwithCustomLogs=TMDB(ApiKeys(apikey,readaccestoken ),
  logConfig: ConfigLogger(
    showLogs: true,
    showErrorLogs: true
  ));
  Map trandingresult=await tmdbwithCustomLogs.v3.trending.getTrending();
  Map topreatedresult=await tmdbwithCustomLogs.v3.movies.getTopRated();
  Map tvresult=await tmdbwithCustomLogs.v3.tv.getPopular();


  setState(() {
    trendingmovies =trandingresult['results']??[] ;
    topratedmovies=topreatedresult['results']??[];
    tvshows=tvresult['results']??[];
    print(trendingmovies);
    print(topratedmovies);
    print(tvshows);

  });


}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: modifird_text(text: 'Flutter movi app❤️', color: Colors.grey, size: 24,)),
      body: ListView(
        //scrollDirection: Axis.vertical,

        children: [
          TvShows(tv: tvshows),
          trandingmovies(tranding: trendingmovies),
          topratedMovies(toprated: topratedmovies),
        ],
      )



    );
  }
}

