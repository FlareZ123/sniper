#include "deficit_compatibility.hpp"

#include <algorithm>

#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>

int main() {
  using namespace frontier_deficit;
  unsigned total = 0;
  unsigned one_or_more = 0, two_or_more = 0, three = 0;

  for (std::uint8_t a = 0; a <= 3; ++a)
    for (std::uint8_t b = a; b <= 3; ++b)
      for (std::uint8_t c = b; c <= 3; ++c)
        for (std::uint8_t d = c; d <= 3; ++d)
          for (std::uint8_t e = d; e <= 3; ++e)
            for (std::uint8_t f = e; f <= 3; ++f) {
              const std::array<std::uint8_t, 6> deficit{a, b, c, d, e, f};
              const auto endpoints = endpoint_eligible_mask(deficit);
              const auto internal = internal_eligible_mask(deficit);
              const auto m = maximum_components(deficit);
              ++total;
              if (m >= 1) ++one_or_more;
              if (m >= 2) ++two_or_more;
              if (m >= 3) ++three;

              const auto expectedMax = std::min<std::uint8_t>(3, popcount6(endpoints) / 2);
              assert(m == expectedMax);

              // Exhaustively check every endpoint/internal role-mask pair.
              for (std::uint8_t ep = 0; ep < 64; ++ep)
                for (std::uint8_t in = 0; in < 64; ++in) {
                  const bool expected =
                      (ep & in) == 0 &&
                      (ep & static_cast<std::uint8_t>(~endpoints)) == 0 &&
                      (in & static_cast<std::uint8_t>(~internal)) == 0;
                  assert(signature_degree_compatible(ep, in, deficit) == expected);
                }

              // Three components use all six labels as endpoints.
              assert(signature_degree_compatible(63u, 0u, deficit) == (endpoints == 63u));
            }

  assert(total == 84);
  assert(one_or_more == 80);
  assert(two_or_more == 64);
  assert(three == 28);
  std::cout << "deficit compatibility verified: 84 total, 80/64/28 endpoint-eligible buckets\n";
}
