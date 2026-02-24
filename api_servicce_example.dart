class ApiService {
  void fetchData() {
    print("Fetching data...");
  }
}

class UserViewModel  {
  final ApiService apiService; // UserViewModel HAS an ApiService

  UserViewModel(this.apiService);

  void loadUser() {
    apiService.fetchData();
  }
}

void main() {
  ApiService apiService = ApiService();
  UserViewModel userViewModel = UserViewModel(apiService);
  userViewModel.loadUser(); // Output: Fetching data...
}
