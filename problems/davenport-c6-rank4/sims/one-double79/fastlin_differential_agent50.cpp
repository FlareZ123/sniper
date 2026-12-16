// Differentially check the packed FastLin echelon implementation against
// the independent scalar Lin<40> implementation on exact F_5 row systems.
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
    }
  }
  return true;
}

int main() {
  prep();
  uint64_t systems = 0, rows = 0;
  // Include exact boundary cases before the generated systems.
  for (int rhs = 0; rhs < 5; ++rhs) {
    FastLin fast;
    Lin<40> scalar;
    R5 row;
    std::array<uint8_t, 41> plain{};
    row.put(40, rhs);
    plain[40] = static_cast<uint8_t>(rhs);
    const bool a = fast.add(row), b = scalar.add(plain);
    if (a != b || !same_state(fast, scalar, systems, 0)) return 1;
    ++systems;
  }

  for (uint64_t s = 0; s < 2500; ++s) {
    FastLin fast;
    Lin<40> scalar;
    const int count = 1 + static_cast<int>(next_u32() % 80);
    for (int step = 0; step < count; ++step) {
      R5 packed;
      std::array<uint8_t, 41> plain{};
      for (int j = 0; j <= 40; ++j) {
        int value = static_cast<int>(next_u32() % 5);
        plain[j] = static_cast<uint8_t>(value);
        if (value) packed.put(j, value);
      }
      const bool fp = fast.add(packed);
      const bool sp = scalar.add(plain);
      ++rows;
      if (fp != sp || !same_state(fast, scalar, s + 5, step)) return 1;
    }
    ++systems;
  }
  std::cout << "PASS: " << systems << " systems, " << rows
            << " generated row insertions; packed pivots, affine RHS, "
               "contradictions, rank, and conversion agree exactly.\n";
}
