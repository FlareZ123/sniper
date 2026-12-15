#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>

using U = __uint128_t;
using I = __uint128_t;

U bit(int x) { return U(1) << x; }
int pc(U x) {
  return __builtin_popcountll(static_cast<uint64_t>(x)) +
         __builtin_popcountll(static_cast<uint64_t>(x >> 64));
}
I choose(int n, int k) {
  if (n < k || k < 0 || n < 0) return 0;
  I r = 1;
  for (int j = 1; j <= k; ++j) r = r * (n - j + 1) / j;
  return r;
}
std::string decimal(I x) {
  if (!x) return "0";
  std::string s;
  while (x) { s.push_back(char('0' + x % 10)); x /= 10; }
  std::reverse(s.begin(), s.end());
  return s;
}

bool low_set_closed(int g, const std::array<int, 7>& a) {
  for (int i = 0; i < 7; ++i)
    for (int j = i; j < 7; ++j)
      if (a[i] + a[j] <= g &&
          !std::binary_search(a.begin(), a.end(), a[i] + a[j]))
        return false;
  return true;
}

// Count upper-gap sets B for one fixed, additively closed low set A.
// Offsets z represent upper gaps g+z, 1 <= z < g.
I count_upper_gap_sets(int g, const std::array<int, 7>& a) {
  U forbidden = 0;
  for (int i = 0; i < 7; ++i)
    for (int j = i; j < 7; ++j) {
      const int z = a[i] + a[j] - g;
      if (z >= 1 && z < g) forbidden |= bit(z);
    }

  // principal[z] is the complete set of upper-gap offsets forced by
  // requiring g+z to be a gap and closing under addition by A.
  std::array<U, 128> principal{};
  U minimal_offsets = 0, upper_offsets = 0;
  std::vector<U> upper_principals;
  for (int z = 1; z < g; ++z) {
    if (forbidden & bit(z)) continue;
    U forced = bit(z);
    bool possible = true;
    for (int x : a) {
      if (x >= z) break;
      if (!principal[z - x]) { possible = false; break; }
      forced |= principal[z - x];
    }
    if (!possible || pc(forced) > 7) continue;
    principal[z] = forced;
    if (z <= a[0]) minimal_offsets |= bit(z);
    else { upper_offsets |= bit(z); upper_principals.push_back(forced); }
  }

  const int free_minima = pc(minimal_offsets);
  I answer = choose(free_minima, 7);
  // Select every upper offset of B. The union of its principal ideals
  // must contain exactly the selected upper offsets; otherwise an
  // unselected upper gap is forced, or a selected one is duplicated.
  auto enumerate = [&](auto&& self, int first, U forced, int selected) -> void {
    for (int i = first; i < static_cast<int>(upper_principals.size()); ++i) {
      const U next = forced | upper_principals[i];
      const int size = pc(next);
      if (size > 7 || pc(next & upper_offsets) != selected + 1) continue;
      answer += choose(free_minima - pc(next & minimal_offsets), 7 - size);
      if (selected + 1 < 6 && size < 7)
        self(self, i + 1, next, selected + 1);
    }
  };
  enumerate(enumerate, 0, 0, 0);
  return answer;
}

// Independent literal closure check: directly enumerate all 7-subsets of
// upper offsets and test the numerical-semigroup closure condition.
I literal_upper_gap_count(int g, const std::array<int, 7>& a) {
  U gaps = (bit(g + 1) - bit(1));
  for (int x : a) gaps &= ~bit(x);
  std::array<int, 7> b{};
  I answer = 0;
  auto enumerate = [&](auto&& self, int first, int chosen) -> void {
    if (chosen == 7) {
      U candidate = gaps;
      for (int z : b) candidate |= bit(g + z);
      for (int x = 1; x < 2 * g; ++x)
        if (!(candidate & bit(x)))
          for (int y = x; x + y < 2 * g; ++y)
            if (!(candidate & bit(y)) && (candidate & bit(x + y)))
              return;
      ++answer;
      return;
    }
    for (int z = first; z <= g - (7 - chosen); ++z) {
      b[chosen] = z;
      self(self, z + 1, chosen + 1);
    }
  };
  enumerate(enumerate, 1, 0);
  return answer;
}

int main(int argc, char** argv) {
  const int max_genus = argc > 1 ? std::atoi(argv[1]) : 50;
  if (max_genus != 50) {
    std::cerr << "the pinned regression is defined through genus 50\n";
    return 2;
  }
  const std::array<const char*, 50> expected = {
    "0","0","0","0","0","0","0","0","0","0",
    "0","0","0","1","1","2","2","7","7","25",
    "47","142","340","1266","3483","10171","26489","69692","161111","382713",
    "816457","1763299","3533977","7088495","13371197","25321828","45500820","81612546","140878791","241699680",
    "402445891","664483703","1072569052","1711738040","2688862529","4165828031","6388426599","9636305171","14462411903","21315788394"
  };

  I previous = 0;
  for (int g = 1; g <= max_genus; ++g) {
    I total = 0;
    uint64_t closed_low_sets = 0;
    std::array<int, 7> a{};
    auto enumerate_low = [&](auto&& self, int first, int chosen) -> void {
      if (chosen == 7) {
        if (!low_set_closed(g, a)) return;
        ++closed_low_sets;
        const I count = count_upper_gap_sets(g, a);
        if (g <= 20) assert(count == literal_upper_gap_count(g, a));
        total += count;
        return;
      }
      for (int x = first; x <= g - (7 - chosen) + 1; ++x) {
        a[chosen] = x;
        self(self, x + 1, chosen + 1);
      }
    };
    enumerate_low(enumerate_low, 1, 0);

    if (decimal(total) != expected[g - 1]) {
      std::cerr << "count mismatch at genus " << g << ": got "
                << decimal(total) << ", expected " << expected[g - 1] << "\n";
      return 1;
    }
    if (total < previous) {
      std::cerr << "monotonicity failure at genus " << g << "\n";
      return 1;
    }
    std::cout << g << " " << closed_low_sets << " " << decimal(total) << " ";
    if (g > 1) std::cout << decimal(total - previous);
    else std::cout << "-";
    std::cout << std::endl;
    previous = total;
  }
  std::cout << "PASS: exact n(g,7) census and monotonicity for 1 <= g <= 50\n";
}
