
#include "gtest/gtest.h"
#include "mrclib/ApiVersion.h"

TEST(BasicTest, Basic) {
  EXPECT_EQ(MRC_CHECK_API_VERSION(), MRC_STATUS_SUCCESS);
}
