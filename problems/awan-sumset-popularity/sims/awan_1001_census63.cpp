#include <algorithm>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>

using u64 = std::uint64_t;
using i128 = __int128_t;

static std::string to_string_i128(i128 value) {
  if (value == 0) return "0";
  bool negative = value < 0;
  if (negative) value = -value;
  std::string out;
  while (value > 0) {
    out.push_back(static_cast<char>('0' + value % 10));
    value /= 10;
  }
  if (negative) out.push_back('-');
  std::reverse(out.begin(), out.end());
  return out;
}

static i128 binomial_four(int n) {
  i128 x = static_cast<i128>(n) + 1;
  return x * (x + 1) * (x + 2) * (x + 3) / 24;
}

int main() {
  const std::vector<int> heights{50000, 100000, 150000, 200000, 250000};
  const std::vector<std::string> expected_repeated_D{
      "223141174815749190", "", "11491171462432636975", "",
      "154698782943019725410"};

  for (std::size_t hi = 0; hi < heights.size(); ++hi) {
    const int h = heights[hi];
    std::vector<int> allowed;
    std::vector<u64> scaled(h + 1, 0);
    for (int n = 0; n <= h; ++n) {
      const i128 value = binomial_four(n);
      if (value % 1001 == 0) {
        allowed.push_back(n);
        scaled[n] = static_cast<u64>(value / 1001);
      }
    }

    // Deliberately omit the original lower cutoff a >= h/100. This is a
    // superset of the target region, so a no-triple result is stronger.
    std::vector<u64> sums;
    sums.reserve(allowed.size() * allowed.size() / 4 + allowed.size());
    for (std::size_t i = 0; i < allowed.size(); ++i) {
      const int a = allowed[i];
      for (std::size_t j = i; j < allowed.size(); ++j) {
        const int b = allowed[j];
        if (a + b > h) sums.push_back(scaled[a] + scaled[b]);
      }
    }

    std::sort(sums.begin(), sums.end());
    u64 repeated_levels = 0;
    u64 triple_levels = 0;
    u64 max_multiplicity = 0;
    std::vector<i128> repeated_D;
    for (std::size_t i = 0; i < sums.size();) {
      std::size_t j = i + 1;
      while (j < sums.size() && sums[j] == sums[i]) ++j;
      const u64 multiplicity = static_cast<u64>(j - i);
      if (multiplicity > 1) {
        ++repeated_levels;
        repeated_D.push_back(static_cast<i128>(sums[i]) * 1001);
      }
      if (multiplicity > 2) ++triple_levels;
      if (multiplicity > max_multiplicity) max_multiplicity = multiplicity;
      i = j;
    }

    if (triple_levels != 0 || max_multiplicity > 2 ||
        repeated_D.size() != (expected_repeated_D[hi].empty() ? 0U : 1U) ||
        (!expected_repeated_D[hi].empty() &&
         to_string_i128(repeated_D.front()) != expected_repeated_D[hi])) {
      std::cerr << "unexpected census at h=" << h << '\n';
      return 1;
    }

    std::cout << "{\"h\":" << h
              << ",\"allowed_indices\":" << allowed.size()
              << ",\"tested_pairs\":" << sums.size()
              << ",\"repeated_levels\":" << repeated_levels
              << ",\"triple_levels\":" << triple_levels
              << ",\"max_multiplicity\":" << max_multiplicity
              << ",\"repeated_D\":[";
    for (std::size_t k = 0; k < repeated_D.size(); ++k) {
      if (k) std::cout << ',';
      std::cout << to_string_i128(repeated_D[k]);
    }
    std::cout << "]}\n";
  }
}
