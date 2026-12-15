#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>

using Perm = std::vector<int>;
using Label = std::array<int, 5>;

bool avoids_13_24(const Perm& p) {
  const int n = static_cast<int>(p.size());
  for (int i = 0; i + 1 < n; ++i)
    for (int j = i + 2; j + 1 < n; ++j)
      if (p[i] < p[j] && p[j] < p[i + 1] && p[i + 1] < p[j + 1]) return false;
  return true;
}

bool avoids_24_13(const Perm& p) {
  const int n = static_cast<int>(p.size());
  for (int i = 0; i + 1 < n; ++i)
    for (int j = i + 2; j + 1 < n; ++j)
      if (p[j] < p[i] && p[i] < p[j + 1] && p[j + 1] < p[i + 1]) return false;
  return true;
}

// 23-1-4: positions i,i+1,j,k have relative order 2,3,1,4.
bool avoids_23_1_4(const Perm& p) {
  const int n = static_cast<int>(p.size());
  for (int i = 0; i + 1 < n; ++i)
    for (int j = i + 2; j + 1 < n; ++j)
      for (int k = j + 1; k < n; ++k)
        if (p[j] < p[i] && p[i] < p[i + 1] && p[i + 1] < p[k]) return false;
  return true;
}

// Beaton-Britt's five-statistic label F=(rmin,u,pi_1,asc,lmin).
Label label_F(const Perm& p) {
  const int n = static_cast<int>(p.size());
  int rmin = 0, lmin = 0, asc = 0, min_ascent_top = n + 1;
  for (int i = 0; i < n; ++i) {
    bool right_min = true, left_min = true;
    for (int j = i + 1; j < n; ++j) right_min = right_min && (p[i] < p[j]);
    for (int j = 0; j < i; ++j) left_min = left_min && (p[i] < p[j]);
    rmin += right_min;
    lmin += left_min;
    if (i + 1 < n && p[i] < p[i + 1]) {
      ++asc;
      min_ascent_top = std::min(min_ascent_top, p[i + 1]);
    }
  }
  const int u = (min_ascent_top == n + 1) ? n : min_ascent_top - 1;
  return {rmin, u, n == 0 ? 0 : p[0], asc, lmin};
}

// b(P) is the first 1-based position j at which a 23-1 prepattern ends,
// or n+1 if no such prepattern exists.
int active_bound(const Perm& p) {
  const int n = static_cast<int>(p.size());
  int bound = n + 1;
  for (int j = 0; j < n; ++j)
    for (int i = 0; i + 1 < j; ++i)
      if (p[j] < p[i] && p[i] < p[i + 1]) bound = std::min(bound, j + 1);
  return bound;
}

// Descent positions are 1-based: d is a descent iff p[d-1] > p[d].
std::vector<int> descents(const Perm& p) {
  std::vector<int> out;
  for (int i = 1; i < static_cast<int>(p.size()); ++i)
    if (p[i - 1] > p[i]) out.push_back(i);
  return out;
}

std::vector<int> update_descents(const std::vector<int>& d, int n, int slot) {
  std::vector<int> out;
  for (int x : d) {
    if (x < slot) out.push_back(x);
    else if (x > slot) out.push_back(x + 1);
  }
  if (slot < n) out.push_back(slot + 1);
  std::sort(out.begin(), out.end());
  return out;
}

void check_active_site_rule() {
  const std::array<unsigned long long, 9> expected = {
      1, 1, 2, 6, 23, 105, 549, 3207, 20577};
  for (int n = 0; n <= 8; ++n) {
    Perm p(n);
    std::iota(p.begin(), p.end(), 1);
    unsigned long long count = 0;
    do {
      if (!avoids_23_1_4(p)) continue;
      ++count;
      const int b = active_bound(p);
      const auto d = descents(p);
      for (int slot = 0; slot <= n; ++slot) {
        Perm child = p;
        child.insert(child.begin() + slot, n + 1);
        const bool legal = avoids_23_1_4(child);
        assert(legal == (slot < b));
        if (legal) {
          int expected_b = b + 1;
          if (std::binary_search(d.begin(), d.end(), slot))
            expected_b = std::min(expected_b, slot + 2);
          assert(active_bound(child) == expected_b);
          assert(descents(child) == update_descents(d, n, slot));
        }
      }
    } while (std::next_permutation(p.begin(), p.end()));
    assert(count == expected[n]);
    std::cout << "23-1-4 n=" << n << " avoiders=" << count
              << " active-site rule PASS\n";
  }
}

int max_insertion_child_count(const Perm& p) {
  const int n = static_cast<int>(p.size());
  int count = 0;
  for (int pos = 0; pos <= n; ++pos) {
    Perm child = p;
    child.insert(child.begin() + pos, n + 1);
    count += avoids_23_1_4(child);
  }
  return count;
}

int main() {
  const std::array<unsigned long long, 11> expected = {
      1, 1, 2, 6, 23, 105, 550, 3231, 20960, 148460, 1138127};
  for (int n = 0; n <= 10; ++n) {
    Perm p(n);
    std::iota(p.begin(), p.end(), 1);
    unsigned long long avoid_a = 0, avoid_b = 0;
    do {
      avoid_a += avoids_13_24(p);
      avoid_b += avoids_24_13(p);
    } while (std::next_permutation(p.begin(), p.end()));
    if (avoid_a != expected[n] || avoid_b != expected[n] || avoid_a != avoid_b) {
      std::cerr << "n=" << n << " counts=" << avoid_a << "," << avoid_b
                << " expected=" << expected[n] << '\n';
      return 1;
    }
    std::cout << "13-24/24-13 n=" << n << " avoiders=" << avoid_a << '\n';
  }

  check_active_site_rule();

  const Perm p = {3, 2, 4, 1};
  const Perm q = {3, 4, 2, 1};
  assert(avoids_23_1_4(p) && avoids_23_1_4(q));
  assert(label_F(p) == label_F(q));
  assert(label_F(p) == Label({1, 3, 3, 1, 3}));
  const int cp = max_insertion_child_count(p);
  const int cq = max_insertion_child_count(q);
  assert(cp == 4 && cq == 3);
  std::cout << "F-label collision: 3241 and 3421 both have (1,3,3,1,3),"
            << " but max-insertion child counts are 4 and 3.\nPASS\n";
}
