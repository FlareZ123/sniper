// Differentially check the packed FastLin contraction screen against an
// independently assembled scalar F5 system and the separate Lin<40> solver.
#define BASIS_PAIRS_NO_MAIN
#include "BasisPairs79.cpp"
#include <cstdint>
#include <iostream>

static uint64_t state = 0x9e3779b97f4a7c15ULL;
static uint32_t next_u32() {
  state ^= state >> 12;
  state ^= state << 25;
  state ^= state >> 27;
  return static_cast<uint32_t>((state * 0x2545F4914F6CDD1DULL) >> 32);
}

static bool same_state(const FastLin& fast, const Lin<40>& scalar,
                       uint64_t system, uint64_t step) {
  if (fast.ok != scalar.ok || fast.rank != scalar.rank) {
    std::cerr << "status/rank mismatch at system " << system
              << " step " << step << "\n";
    return false;
  }
  const auto converted = fast.convert();
  if (converted.ok != scalar.ok || converted.rank != scalar.rank) {
    std::cerr << "conversion status/rank mismatch at system " << system
              << " step " << step << "\n";
    return false;
  }
  for (int i = 0; i < 40; ++i) {
    for (int j = 0; j <= 40; ++j) {
      const int packed = fast.p[i][1].get(j);
      if (packed > 4 || packed != scalar.p[i][j] ||
          converted.p[i][j] != scalar.p[i][j]) {
        std::cerr << "pivot mismatch at system " << system << " step "
                  << step << " row " << i << " column " << j
                  << ": packed=" << packed
                  << " scalar=" << static_cast<int>(scalar.p[i][j])
                  << " converted=" << static_cast<int>(converted.p[i][j])
                  << "\n";
        return false;
      }
      // FastLin eliminates with p[i][5-k], not just p[i][1]. Check the
      // complete four-slot multiplication table against scalar F5 scaling.
      for (int m = 1; m < 5; ++m) {
        const int table = fast.p[i][m].get(j);
        const int expected = (m * static_cast<int>(scalar.p[i][j])) % 5;
        if (table != expected) {
          std::cerr << "pivot-table mismatch at system " << system
                    << " step " << step << " row " << i << " slot " << m
                    << " column " << j << ": packed=" << table
                    << " expected=" << expected << "\\n";
          return false;
        }
      }
    }
  }
  return true;
}

static R5 pack(const std::array<uint8_t, 41>& row) {
  R5 out;
  for (int j = 0; j <= 40; ++j) if (row[j]) out.put(j, row[j]);
  return out;
}

static int ell(int d, int k) { return k != 0 && k != d; }
static std::pair<int, int> direct_pair(int d, int s) {
  for (int i = 0; i < 4; ++i)
    if (ell(d, i) == s) return {i, i ^ d};
  std::abort();
}
static Vec direct_label(int n) {
  Vec v{};
  for (int i = 0; i < 4; ++i) { v[i] = n % 5; n /= 5; }
  return v;
}
static Vec direct_unit(int i) {
  Vec v{};
  v[i] = 1;
  return v;
}
static void direct_bilinear(std::array<uint8_t, 41>& row, int offset,
                            const Vec& a, const Vec& b) {
  int slot = 0;
  for (int i = 0; i < 4; ++i) {
    for (int j = i; j < 4; ++j, ++slot) {
      const int value = (a[i] * b[j] + (i == j ? 0 : a[j] * b[i])) % 5;
      row[offset + slot] =
          static_cast<uint8_t>((row[offset + slot] + value) % 5);
    }
  }
}

static std::array<uint8_t, 41> scalar_makerow(
    Equation z, const std::array<int, 4>& B) {
  std::array<uint8_t, 41> row{};
  if (z.kind == 0) {
    direct_bilinear(row, 10 * z.k, direct_unit(z.i), direct_label(B[z.j]));
    row[40] = 1;
  } else if (z.kind == 1) {
    auto [i, j] = direct_pair(z.d, z.s);
    direct_bilinear(row, 10 * z.k, direct_unit(i), direct_unit(j));
    direct_bilinear(row, 10 * (z.k ^ z.d),
                    direct_label(B[z.i]), direct_label(B[z.j]));
    row[40] = 1;
  } else {
    for (int s = 0; s < 4; ++s)
      direct_bilinear(row, 10 * (z.k ^ s),
                      direct_unit(s), direct_label(B[z.j ^ s]));
    row[40] = 2;
  }
  return row;
}

static bool same_equation(const Equation& a, const Equation& b) {
  return a.kind == b.kind && a.i == b.i && a.j == b.j &&
         a.k == b.k && a.d == b.d && a.s == b.s;
}

static std::array<std::vector<Equation>, 4> direct_equations() {
  std::array<std::vector<Equation>, 4> out;
  for (int i = 0; i < 4; ++i)
    for (int j = 0; j < 4; ++j)
      out[j].push_back({0, i, j, i ^ j, 0, 0});
  for (int d = 1; d < 4; ++d) {
    for (int s = 0; s < 2; ++s) {
      for (int k = 0; k < 4; ++k) {
        const auto [i, j] = direct_pair(d, s);
        const auto [ii, jj] = direct_pair(d, 1 ^ s ^ ell(d, k));
        out[std::max(ii, jj)].push_back({1, ii, jj, k, d, s});
      }
    }
  }
  for (int j = 0; j < 4; ++j)
    for (int k = 0; k < 4; ++k)
      out[3].push_back({2, 0, j, k, 0, 0});
  return out;
}

int main() {
  prep();
  init_eq();
  const auto expected_equations = direct_equations();
  for (int group = 0; group < 4; ++group) {
    if (eqs[group].size() != expected_equations[group].size()) return 1;
    for (size_t j = 0; j < eqs[group].size(); ++j) {
      if (!same_equation(eqs[group][j], expected_equations[group][j])) {
        std::cerr << "equation manifest mismatch in group " << group
                  << " at position " << j << "\n";
        return 1;
      }
    }
  }

  uint64_t systems = 0, rows = 0;
  // Compare all 56 G2/G3/G4 equations and solve each generated system.
  for (uint64_t s = 0; s < 2500; ++s) {
    std::array<int, 4> B{};
    for (int& x : B) x = 1 + static_cast<int>(next_u32() % 624);
    FastLin fast;
    Lin<40> scalar;
    uint64_t step = 0;
    for (int k = 0; k < 4; ++k) {
      for (const Equation z : eqs[k]) {
        const R5 packed = makerow(z, B);
        const auto plain = scalar_makerow(z, B);
        for (int j = 0; j <= 40; ++j) {
          if (packed.get(j) != plain[j]) {
            std::cerr << "equation-construction mismatch at system "
                      << s << " step " << step << " coefficient " << j
                      << "\n";
            return 1;
          }
        }
        const bool fp = fast.add(packed);
        const bool sp = scalar.add(plain);
        ++rows;
        if (fp != sp || !same_state(fast, scalar, s, step)) return 1;
        ++step;
      }
    }
    ++systems;
  }

  // Exercise all pivots, dependent rows, and contradictions in consistent
  // systems with a known solution and shuffled coordinate rows.
  for (uint64_t s = 0; s < 2500; ++s) {
    std::array<uint8_t, 40> solution{};
    for (auto& x : solution) x = static_cast<uint8_t>(next_u32() % 5);
    std::vector<std::array<uint8_t, 41>> equations;
    equations.reserve(81);
    for (int i = 0; i < 40; ++i) {
      std::array<uint8_t, 41> row{};
      row[i] = 1;
      row[40] = solution[i];
      equations.push_back(row);
    }
    for (int q = 0; q < 40; ++q) {
      std::array<uint8_t, 41> row{};
      int rhs = 0;
      for (int j = 0; j < 40; ++j) {
        row[j] = static_cast<uint8_t>(next_u32() % 5);
        rhs = (rhs + row[j] * solution[j]) % 5;
      }
      row[40] = static_cast<uint8_t>(rhs);
      equations.push_back(row);
    }
    for (size_t i = equations.size(); i > 1; --i) {
      size_t j = next_u32() % i;
      std::swap(equations[i - 1], equations[j]);
    }
    FastLin fast;
    Lin<40> scalar;
    uint64_t step = 0;
    for (const auto& row : equations) {
      const bool fp = fast.add(pack(row));
      const bool sp = scalar.add(row);
      ++rows;
      if (fp != sp || !same_state(fast, scalar, s + 2500, step) || !fp)
        return 1;
      ++step;
    }
    std::array<uint8_t, 41> bad{};
    bad[40] = 1;
    const bool fp = fast.add(pack(bad));
    const bool sp = scalar.add(bad);
    ++rows;
    if (fp || sp || !same_state(fast, scalar, s + 2500, step)) return 1;
    ++systems;
  }
  std::cout << "PASS: " << systems << " systems, " << rows
            << " row insertions; the 56-equation manifest, all packed row "
               "coefficients, all 40 pivots, dependent rows, affine RHS, "
               "contradictions, rank, and conversion agree exactly.\n";
}
