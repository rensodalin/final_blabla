/// BLA-202
import '../../../../data/repositories/location/location_repository.dart';
import '../../../../model/ride/locations.dart';

class BlaLocationViewModel {
  final LocationRepository repository;

  BlaLocationViewModel(this.repository);

  List<Location> getFilteredLocations(String searchText) {
    if (searchText.length < 2) {
      return [];
    }
    return repository
        .getLocations()
        .where(
          (location) => location.name.toUpperCase().contains(
            searchText.toUpperCase(),
          ),
        )
        .toList();
  }
}
