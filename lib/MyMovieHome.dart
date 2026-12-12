import 'package:flutter/material.dart';
import 'package:moviesappapi/Movies_Sectoin.dart';
import 'package:tmdb_api/tmdb_api.dart';

class MyMovieHome extends StatefulWidget {
  MyMovieHome({super.key});

  @override
  State<MyMovieHome> createState() => _MyMovieHomeState();
}

class _MyMovieHomeState extends State<MyMovieHome> {
  var trending_movie = [];
  var popular_movies = [];
  var height_rated = [];
  // Pass your TMDB credentials at build/run time:
  //   flutter run --dart-define=TMDB_API_KEY=... --dart-define=TMDB_ACCESS_TOKEN=...
  final api_key = const String.fromEnvironment('TMDB_API_KEY');
  final access_token = const String.fromEnvironment('TMDB_ACCESS_TOKEN');

  @override
  void initState() {
    super.initState();
    loadmovie();
  }

  loadmovie() async {
    TMDB tmdbwithcontonlogs = TMDB(
      ApiKeys(api_key, access_token),
      logConfig: ConfigLogger(
        showLogs: true,
        showErrorLogs: true,
      ),
    );
    Map trendingresult = await tmdbwithcontonlogs.v3.trending.getTrending();
    Map topratting = await tmdbwithcontonlogs.v3.movies.getTopRated();
    Map popular = await tmdbwithcontonlogs.v3.movies.getPopular();
    setState(() {
      trending_movie = trendingresult['results'];
      height_rated = topratting['results'];
      popular_movies = popular['results'];
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Material(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Welcome to Movie mania',
            style: TextStyle(
                fontFamily: 'Schyler',
                fontWeight: FontWeight.bold,
                fontSize: 25,
                shadows: [
                  Shadow(
                    color: Colors.white,
                    blurRadius: 5.2,
                    offset: Offset(1, 1),
                  ),
                ]),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                  width: width,
                  height: height * 0.4,
                  child: movies_section(
                    trendingList: trending_movie,
                    bar_of_indi: 'Trending Movies',
                  )),
              Container(
                  width: width,
                  height: height * 0.4,
                  child: movies_section(
                    trendingList: popular_movies,
                    bar_of_indi: 'Popular Movies',
                  )),
              Container(
                  width: width,
                  height: height * 0.4,
                  child: movies_section(
                    trendingList: height_rated,
                    bar_of_indi: 'Height Rated',
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
