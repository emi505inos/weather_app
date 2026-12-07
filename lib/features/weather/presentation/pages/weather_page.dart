import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:weather_app/features/weather/presentation/bloc/weather_bloc.dart";
import "package:weather_app/features/weather/presentation/widgets/weather_card.dart";

import "../widgets/search_city_page.dart";

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  int index = 1;

  late Color selectedItem = Colors.blue;
  Color unselectedItem = Colors.grey;

  final TextEditingController searchController = TextEditingController();
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "WeatherForecast",
          style: TextStyle(color: Colors.white),
        ),
        leading: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Image.asset("assets/dia-nublado.png"),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final weatherBloc = context.read<WeatherBloc>();
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              builder: (context) {
                return BlocProvider.value(
                  value: weatherBloc,
                  child: SearchCityPage(),
                );
              },
            );
        },
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        child: Container(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: Colors.black, width: 1.8)),
          ),
          child: BottomNavigationBar(
            onTap: (value) {
              setState(() {
                index = value;
              });
            },
            showSelectedLabels: false,
            showUnselectedLabels: false,
            elevation: 3,
            iconSize: 30,
            items: [
              BottomNavigationBarItem(
                icon: Icon(
                  CupertinoIcons.home,
                  color: index == 0 ? selectedItem : unselectedItem,
                ),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  CupertinoIcons.placemark,
                  color: index == 1 ? selectedItem : unselectedItem,
                ),
                label: "Maps",
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  CupertinoIcons.person,
                  color: index == 2 ? selectedItem : unselectedItem,
                ),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if (state is Weatherloading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is WeatherError) {
            return Center(child: Text(state.message));
          }
          if (state is CurrentWeatherLoaded) {
            if (state.cities.isEmpty) return _buildEmptyState();

            return ListView.separated(
              padding: EdgeInsets.all(16),
              itemCount: state.cities.length,
              itemBuilder: (context, index) {
                final city = state.cities[index];
                return Dismissible(
                  key: ObjectKey(city),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.delete_outline,
                      color: Colors.white,
                    ),
                  ),
                  onDismissed: (_) {
                    context.read<WeatherBloc>().add(RemoveCityEvent(city));
                  },
                  child: WeatherCard(weather: city),
                );
              },
              separatorBuilder: (context, index) => const SizedBox(height: 12),
            );
          }
          return _buildEmptyState();
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/clima_lupa.png', height: 220),
          const SizedBox(height: 20),
          const Text(
            'No Data Found',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            'Please add a city to track it´s weather',
            style: TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }
}
