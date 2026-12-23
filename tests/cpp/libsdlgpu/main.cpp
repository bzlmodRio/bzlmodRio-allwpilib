
#include <iostream>

#include <SDL3/SDL.h>

int main() {
  int version = SDL_GetVersion();
  std::cout << "SDL version: " << SDL_VERSIONNUM_MAJOR(version) << "."
            << SDL_VERSIONNUM_MINOR(version) << "."
            << SDL_VERSIONNUM_MICRO(version) << std::endl;
  return 0;
}
