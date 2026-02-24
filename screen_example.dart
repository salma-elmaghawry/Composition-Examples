class Screen {
  void display() {
    print('Screen is displaying content');
  }
}

class Camera {
  void takePhoto() {
    print('Camera is taking a photo');
  }
}

class Phone  {
  final Screen screen; // Phone HAS a Screen
  final Camera camera; // Phone HAS a Camera

  Phone(this.screen, this.camera);

  void showHomeScreen() {
    screen.display();
  }

  void takePhoto() {
    camera.takePhoto();
  }
}

void main() {
  Screen phoneScreen = Screen();
  Camera phoneCamera = Camera();
  Phone myPhone = Phone(phoneScreen, phoneCamera);
  myPhone.showHomeScreen(); // Output: Screen is displaying content
  myPhone.takePhoto(); // Output: Camera is taking a photo
}
