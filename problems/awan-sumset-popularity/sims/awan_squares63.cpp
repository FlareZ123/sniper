#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>

struct Record {
  std::uint64_t level;
  std::uint32_t a;
  std::uint32_t b;
};

static std::uint64_t binom4(std::uint32_t n) {
  __uint128_t v = 1;
  for (std::uint32_t j = 1; j <= 4; ++j) v *= (std::uint64_t)n + j;
  v /= 24;
  if (v > std::numeric_limits<std::uint64_t>::max()) std::abort();
  return (std::uint64_t)v;
}

static std::uint64_t A(std::uint32_t n) {
  return (std::uint64_t)n * n + 5ULL * n + 5ULL;
}

static void check_level(std::uint32_t h, std::uint64_t expected_repeated,
                        std::uint64_t expected_pairs) {
  std::vector<Record> rows;
  const std::uint32_t amin = (h + 99) / 100;
  for (std::uint32_t a = amin; a <= h; ++a) {
    const std::uint32_t bmin = std::max(a, h - a + 1);
    for (std::uint32_t b = bmin; b <= h; ++b) {
      const std::uint64_t ba = binom4(a), bb = binom4(b);
      const std::uint64_t d = ba + bb;
      const __uint128_t lhs = (__uint128_t)A(a) * A(a) + (__uint128_t)A(b) * A(b);
      const __uint128_t rhs = (__uint128_t)24 * d + 2;
      if (lhs != rhs) std::abort();
      rows.push_back({d, a, b});
    }
  }
  if (rows.size() != expected_pairs) std::abort();
  std::sort(rows.begin(), rows.end(), [](const Record& x, const Record& y) {
    if (x.level != y.level) return x.level < y.level;
    if (x.a != y.a) return x.a < y.a;
    return x.b < y.b;
  });
  std::uint64_t repeated = 0, maximum = 0;
  for (std::size_t i = 0; i < rows.size();) {
    std::size_t j = i + 1;
    while (j < rows.size() && rows[j].level == rows[i].level) ++j;
    const std::uint64_t multiplicity = j - i;
    if (multiplicity > 1) ++repeated;
    if (multiplicity > maximum) maximum = multiplicity;
    i = j;
  }
  if (repeated != expected_repeated || maximum != 2) std::abort();
  std::cout << "{\"h\":" << h << ",\"pairs\":" << rows.size()
            << ",\"repeated_levels\":" << repeated
            << ",\"maximum_multiplicity\":" << maximum << "}\n";
}

static bool is_prime(std::uint64_t n) {
  if (n < 2) return false;
  for (std::uint64_t d = 2; d * d <= n; ++d)
    if (n % d == 0) return false;
  return true;
}

static void check_factorization() {
  constexpr std::uint64_t m = 13468999511941ULL;
  constexpr std::uint64_t ps[] = {409, 461, 677, 105517};
  __uint128_t product = 1;
  for (std::uint64_t p : ps) {
    if (!is_prime(p) || p % 4 != 1) std::abort();
    product *= p;
  }
  if (product != m) std::abort();
  constexpr std::uint64_t gaussian_choices = 2 * 2 * 2 * 2;
  constexpr std::uint64_t r2 = 4 * gaussian_choices;
  if (r2 != 64) std::abort();
  std::cout << "{\"m_factorization\":[409,461,677,105517],"
               "\"gaussian_choices\":16,\"r2\":64}\n";
}

static void check_example(std::uint32_t h, std::uint64_t d,
                          std::uint32_t a1, std::uint32_t b1,
                          std::uint32_t a2, std::uint32_t b2) {
  if (!(a1 <= b1 && a2 <= b2 && a1 >= (h + 99) / 100 &&
        a2 >= (h + 99) / 100 && b1 <= h && b2 <= h &&
        a1 + b1 > h && a2 + b2 > h)) std::abort();
  if (binom4(a1) + binom4(b1) != d || binom4(a2) + binom4(b2) != d)
    std::abort();
  const std::uint64_t hval = binom4(h), hnext = binom4(h + 1);
  if (!(hval <= d && d < hnext)) std::abort();
  std::cout << "{\"example_D\":" << d << ",\"h\":" << h
            << ",\"pairs\":[[" << a1 << "," << b1 << "],["
            << a2 << "," << b2 << "]]}\n";
}

int main() {
  check_level(2275, 38, 1294791);
  check_level(10000, 81, 25000050);
  check_example(2275, 1122416625995ULL, 1621, 2112, 1882, 1943);
  check_example(24, 23535ULL, 14, 24, 17, 23);
  check_factorization();
}
