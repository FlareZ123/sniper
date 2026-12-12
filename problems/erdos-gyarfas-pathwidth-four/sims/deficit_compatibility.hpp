#pragma once
#include <array>
#include <cstdint>

namespace frontier_deficit {

constexpr std::uint8_t popcount6(std::uint8_t mask) {
  std::uint8_t count = 0;
  for (int i = 0; i < 6; ++i) count += (mask >> i) & 1u;
  return count;
}

constexpr std::uint8_t endpoint_eligible_mask(
    const std::array<std::uint8_t, 6>& deficit) {
  std::uint8_t mask = 0;
  for (int i = 0; i < 6; ++i) if (deficit[i] <= 2) mask |= 1u << i;
  return mask;
}

constexpr std::uint8_t internal_eligible_mask(
    const std::array<std::uint8_t, 6>& deficit) {
  std::uint8_t mask = 0;
  for (int i = 0; i < 6; ++i) if (deficit[i] <= 1) mask |= 1u << i;
  return mask;
}

/*
  Necessary compatibility filter for a path-forest signature:
  - every live endpoint has at least one processed incident edge (deficit <= 2);
  - every live internal path vertex has at least two (deficit <= 1);
  - endpoint and internal roles are disjoint.

  Passing this filter does not assert that the required paths exist.
*/
constexpr bool signature_degree_compatible(
    std::uint8_t endpoints, std::uint8_t internal,
    const std::array<std::uint8_t, 6>& deficit) {
  return (endpoints & internal) == 0 &&
         (endpoints & ~endpoint_eligible_mask(deficit)) == 0 &&
         (internal & ~internal_eligible_mask(deficit)) == 0;
}

/* At most floor(number of endpoint-eligible labels / 2) components fit. */
constexpr std::uint8_t maximum_components(
    const std::array<std::uint8_t, 6>& deficit) {
  const auto eligible = popcount6(endpoint_eligible_mask(deficit));
  const auto bound = static_cast<std::uint8_t>(eligible / 2);
  return bound < 3 ? bound : 3;
}

}  // namespace frontier_deficit
