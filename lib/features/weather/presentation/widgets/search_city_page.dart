import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/weather/presentation/bloc/weather_bloc.dart';

class SearchCityPage extends StatefulWidget{
  const SearchCityPage({super.key});

  @override
  State<SearchCityPage> createState() => _SearchCityPageState();
}

class _SearchCityPageState extends State<SearchCityPage> {
  
  late TextEditingController searchController = TextEditingController();
  late TextEditingController descriptionController = TextEditingController();

  String? selectedLocationKey;
  String? selectedCityName;
  String _currentSearch = '';
  Timer? _searchDebounce;

  bool get canSave {
    return selectedLocationKey != null && descriptionController.text.trim().isNotEmpty;
  }

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    descriptionController = TextEditingController();
    descriptionController.addListener((){setState(() {});});
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    searchController.dispose();
    descriptionController.dispose();

    super.dispose();
  }

  void _onCityChanged(String value) {
    final query = value.trim();
    _searchDebounce?.cancel();
    setState(() {
      _currentSearch = query;
      selectedLocationKey = null;
      selectedCityName = null;
    });

    if (query.isEmpty) {
      context.read<WeatherBloc>().add(const SearchCityEvent(''));
      return;
    }

    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        context.read<WeatherBloc>().add(SearchCityEvent(query));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left:24,
        right: 24,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60,
            height: 6,
            decoration: BoxDecoration(
              color: Colors.grey.shade400,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 30),
          TextField(
            controller: searchController,
            onChanged: _onCityChanged,
            decoration: InputDecoration(
              labelText: 'Add City',
              border: OutlineInputBorder(),
              suffixIcon: searchController.text.isNotEmpty
              ? IconButton( 
                icon: Icon(Icons.close),
                onPressed: () {
                  searchController.clear();
                  _onCityChanged('');
                },
              )
              : null,
            ),
          ),
          const SizedBox(height: 10),
          BlocBuilder<WeatherBloc, WeatherState>(
            builder: (context, state) {
              if (state is Weatherloading) {
                return const Center( child: CircularProgressIndicator(),);
              }
              if (state is SearchResultLoaded &&
                  state.query == _currentSearch &&
                  selectedLocationKey == null) {
                return SizedBox(
                  height: 200,
                  child: ListView.builder(
                    itemCount: state.cities.length,
                    itemBuilder: (context, index) {
                      final city = state.cities[index];
                      return ListTile(
                        dense: true,
                        visualDensity: const VisualDensity(vertical: -2),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                        title: Text(city.cityName),
                        onTap: () {
                          setState(() {
                            selectedLocationKey = city.key;
                            selectedCityName = city.cityName;
                            searchController.text = city.cityName;
                            _currentSearch = state.query;
                          });
                        },

                      );
                    },
                  ),
                );
              }
              if (state is WeatherError) {
                return Text(
                  state.message,
                );
              }
              return const SizedBox.shrink();
            },
          ),
          if (selectedLocationKey != null || _currentSearch.isEmpty) ...[
            const SizedBox(height: 16),
            TextField(
              maxLines: 4,
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Add Description',
                border: OutlineInputBorder(),
              ),
            ),
          ],
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedLocationKey != null
                  ? Colors.blue
                  :Colors.grey,
                disabledBackgroundColor: selectedLocationKey != null
                  ? Colors.blue
                  : Colors.grey,
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: canSave ? () {
                context.read<WeatherBloc>().add(AddCityEvent(
                  
                  cityName: selectedCityName!, 
                  locationKey: selectedLocationKey!, 
                  description: descriptionController.text
                  )
                );
                Navigator.pop(context);
              } : null,
              child: const Text('Save City'),
            ),
          )
        ]
      ),
    );
  }
}