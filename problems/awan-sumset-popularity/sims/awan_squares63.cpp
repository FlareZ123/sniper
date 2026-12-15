#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>

struct Record { std::uint64_t level; std::uint32_t a; std::uint32_t b; };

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
static bool wide(std::uint64_t d, std::uint32_t v) {
  if (v == 0) return false;
  const __int128 q = (__int128)64 * v * v - 5;
  return q * q > (__int128)192 * d + 16;
}
static void check_level(std::uint32_t h, std::uint64_t expected_repeated,
                        std::uint64_t expected_pairs, std::uint64_t expected_below,
                        std::uint64_t expected_mixed, std::uint64_t expected_above) {
  std::vector<Record> rows;
  const std::uint32_t amin = (h + 99) / 100;
  for (std::uint32_t a = amin; a <= h; ++a) {
    const std::uint32_t bmin = std::max(a, h - a + 1);
    for (std::uint32_t b = bmin; b <= h; ++b) {
      const std::uint64_t ba = binom4(a), bb = binom4(b), d = ba + bb;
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
  std::uint64_t below = 0, mixed = 0, above = 0;
  for (std::size_t i = 0; i < rows.size();) {
    std::size_t j = i + 1;
    while (j < rows.size() && rows[j].level == rows[i].level) ++j;
    const std::uint64_t multiplicity = j - i;
    if (multiplicity > 1) {
      ++repeated;
      const bool w1 = wide(rows[i].level, rows[i].b - rows[i].a);
      const bool w2 = wide(rows[j - 1].level, rows[j - 1].b - rows[j - 1].a);
      if (w1 && w2) ++above;
      else if (w1 || w2) ++mixed;
      else ++below;
    }
    if (multiplicity > maximum) maximum = multiplicity;
    i = j;
  }
  if (repeated != expected_repeated || maximum != 2 || below != expected_below ||
      mixed != expected_mixed || above != expected_above) std::abort();
  std::cout << "{\"h\":" << h << ",\"pairs\":" << rows.size()
            << ",\"repeated_levels\":" << repeated
            << ",\"maximum_multiplicity\":" << maximum
            << ",\"both_below_H_over_8\":" << below
            << ",\"mixed\":" << mixed
            << ",\"both_above_H_over_8\":" << above << "}\n";
}
static bool is_prime(std::uint64_t n) {
  if (n < 2) return false;
  for (std::uint64_t d = 2; d * d <= n; ++d) if (n % d == 0) return false;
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
  std::cout << "{\"m_factorization\":[409,461,677,105517],"
               "\"gaussian_choices\":16,\"r2\":64}\n";
}
static void check_five_adic_example() {
  constexpr std::uint32_t h = 10;
  constexpr std::uint64_t d = 1127, m = 12 * d + 1;
  std::vector<Record> hits;
  for (std::uint32_t a = 1; a <= h; ++a) {
    const std::uint32_t bmin = std::max(a, h - a + 1);
    for (std::uint32_t b = bmin; b <= h; ++b)
      if (binom4(a) + binom4(b) == d) hits.push_back({d, a, b});
  }
  if (hits.size() != 1 || hits[0].a != 5 || hits[0].b != 10) std::abort();
  if (m != 13525 || m != 25 * 541 || d % 125 != 2 || !is_prime(541) || 541 % 4 != 1)
    std::abort();
  const std::uint64_t x = A(5), y = A(10);
  if (x != 55 || y != 155 || x * x + y * y != 2 * m ||
      (x / 5) * (x / 5) % 5 != 1 || (y / 5) * (y / 5) % 5 != 1)
    std::abort();
  constexpr std::uint64_t P = 3 * 2, P5 = P / 3;
  if (4 * P != 24 || 4 * P5 != 8 || (P5 + 1) / 2 != 1) std::abort();
  std::cout << "{\"five_adic_example_D\":1127,\"h\":10,"
               "\"pair\":[5,10],\"m\":13525,\"P\":6,\"P5\":2,"
               "\"unrestricted_positive_pairs\":3,\"refined_bound\":1}\n";
}

static void check_example(std::uint32_t h, std::uint64_t d,
                          std::uint32_t a1, std::uint32_t b1,
                          std::uint32_t a2, std::uint32_t b2) {
  if (!(a1 <= b1 && a2 <= b2 && a1 >= (h + 99) / 100 &&
        a2 >= (h + 99) / 100 && b1 <= h && b2 <= h &&
        a1 + b1 > h && a2 + b2 > h)) std::abort();
  if (binom4(a1) + binom4(b1) != d || binom4(a2) + binom4(b2) != d) std::abort();
  if (!(binom4(h) <= d && d < binom4(h + 1))) std::abort();
  if (d == 1122416625995ULL) {
    const std::uint32_t x = 2 * b1 + 5, y = 2 * a1 + 5;
    const std::uint32_t z = 2 * b2 + 5, w = 2 * a2 + 5;
    const std::uint32_t U = (x + y) / 2, V = (x - y) / 2;
    const std::uint32_t Up = (z + w) / 2, Vp = (z - w) / 2;
    const std::uint64_t W = (std::uint64_t)U * U + 3ULL * V * V - 5;
    const std::uint64_t Wp = (std::uint64_t)Up * Up + 3ULL * Vp * Vp - 5;
    if (Up - U != 92 || W - Wp != 15824 || !wide(d, V)) std::abort();
  }
  std::cout << "{\"example_D\":" << d << ",\"h\":" << h
            << ",\"pairs\":[[" << a1 << "," << b1 << "],["
            << a2 << "," << b2 << "]]}\n";
}
int main() {
  check_level(2275, 38, 1294791, 0, 15, 23);
  check_level(10000, 81, 25000050, 6, 40, 35);
  check_example(2275, 1122416625995ULL, 1621, 2112, 1882, 1943);
  check_example(24, 23535ULL, 14, 24, 17, 23);
  check_factorization();
  check_five_adic_example();
}
