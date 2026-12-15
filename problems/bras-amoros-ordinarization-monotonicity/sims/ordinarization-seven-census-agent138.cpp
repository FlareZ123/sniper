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
U interval(int lo, int hi) { return lo > hi ? 0 : bit(hi + 1) - bit(lo); }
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
bool low_closed(int g, const std::array<int, 7>& a) {
  for (int i = 0; i < 7; ++i)
    for (int j = i; j < 7; ++j)
      if (a[i] + a[j] <= g &&
          !std::binary_search(a.begin(), a.end(), a[i] + a[j]))
        return false;
  return true;
}

// Count upper-gap sets B for one fixed closed low set A. Offset z represents
// the upper gap g+z, 1<=z<g. principal[z] is the complete set of offsets
// forced by closure under addition by the elements of A.
I count_upper(int g, const std::array<int, 7>& a) {
  U forbidden = 0;
  for (int i = 0; i < 7; ++i)
    for (int j = i; j < 7; ++j) {
      const int z = a[i] + a[j] - g;
      if (z >= 1 && z < g) forbidden |= bit(z);
    }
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

// Independent literal closure check for a fixed A, used through genus 20.
I literal_upper(int g, const std::array<int, 7>& a) {
  U gaps = interval(1, g);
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
  const int max_genus = argc > 1 ? std::atoi(argv[1]) : 60;
  if (max_genus < 1 || max_genus > 60) {
    std::cerr << "supported exact census range is 1..60\n";
    return 2;
  }
  const std::array<const char*, 60> expected = {
    "0","0","0","0","0","0","0","0","0","0",
    "0","0","0","1","1","2","2","7","7","25",
    "47","142","340","1266","3483","10171","26489","69692","161111","382713",
    "816457","1763299","3533977","7088495","13371197","25321828","45500820","81612546","140878791","241699680",
    "402445891","664483703","1072569052","1711738040","2688862529","4165828031","6388426599","9636305171","14462411903","21315788394",
    "31361724150","45261354652","65456046672","92650304809","131854838815","183527700072","257257855547","352541637091","487861451474","658660819259"
  };
  const std::array<uint64_t, 60> expected_low = {
    0,0,0,0,0,0,1,1,2,4,7,12,23,39,67,103,177,257,426,590,
    913,1230,1932,2400,3668,4591,6670,8069,11820,13725,
    19743,22934,31749,36454,50606,56153,77021,86100,114726,126621,
    169134,183099,241948,262736,339569,366863,474740,504160,646876,690575,
    870791,924505,1166468,1224764,1534237,1615568,1995852,2096224,2590001,2692879
  };

  I previous = 0;
  for (int g = 1; g <= max_genus; ++g) {
    I total = 0;
    uint64_t closed_low_sets = 0;
    std::array<int, 7> a{};
    auto emit = [&]() {
      auto b = a;
      std::sort(b.begin(), b.end());
      if (!low_closed(g, b)) return;
      ++closed_low_sets;
      const I count = count_upper(g, b);
      if (g <= 20) assert(count == literal_upper(g, b));
      total += count;
    };

    // Generic A: min(A)>g/2, so every seven-subset of the upper half
    // is automatically additively closed.
    auto generic = [&](auto&& self, int first, int chosen) -> void {
      if (chosen == 7) { emit(); return; }
      for (int x = first; x <= g - (7 - chosen) + 1; ++x) {
        a[chosen] = x;
        self(self, x + 1, chosen + 1);
      }
    };
    for (int x = g / 2 + 1; x <= g - 6; ++x) {
      a[0] = x;
      generic(generic, x + 1, 1);
    }

    // Nongeneric A: for multiplicity a0, each used nonzero residue has a
    // terminal chain endpoint in (g-a0,g] and contributes a full consecutive
    // a0-chain; the forced multiples of a0 occupy floor(g/a0) slots.
    for (int a0 = g / 8 + 1; a0 <= g / 2; ++a0) {
      const int multiples = g / a0;
      const int extra = 7 - multiples;
      if (extra < 0) continue;
      for (int j = 0; j < multiples; ++j) a[j] = (j + 1) * a0;
      auto chains = [&](auto&& self, int next, int remaining) -> void {
        if (remaining == 0) { emit(); return; }
        for (int z = next; z <= g; ++z) {
          if (z % a0 == 0) continue;
          const int max_len = std::min(remaining, (z - a0 - 1) / a0 + 1);
          for (int len = 1; len <= max_len; ++len) {
            for (int j = 0; j < len; ++j)
              a[7 - remaining + j] = z - j * a0;
            self(self, z + 1, remaining - len);
          }
        }
      };
      chains(chains, g - a0 + 1, extra);
    }

    if (decimal(total) != expected[g - 1] ||
        closed_low_sets != expected_low[g - 1]) {
      std::cerr << "pinned census mismatch at genus " << g << "\n";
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
  std::cout << "PASS: exact n(g,7) census and monotonicity for 1 <= g <= "
            << max_genus << "\n";
}
