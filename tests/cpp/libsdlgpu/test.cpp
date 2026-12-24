
#include <SDL3/SDL.h>

#include "gtest/gtest.h"

TEST(BasicTest, Basic) {
  EXPECT_EQ(SDL_VERSIONNUM_MAJOR(SDL_GetVersion()), SDL_MAJOR_VERSION);
}
