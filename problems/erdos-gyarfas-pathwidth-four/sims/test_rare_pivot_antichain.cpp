#include "rare_pivot_antichain.hpp"
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>

using Profile = std::vector<std::uint32_t>;

bool subset(const Profile& a, const Profile& b) {
  return std::includes(b.begin(), b.end(), a.begin(), a.end());
}

void referenceInsert(std::vector<Profile>& family, Profile p) {
  std::sort(p.begin(), p.end());
  p.erase(std::unique(p.begin(), p.end()), p.end());
  if (std::any_of(family.begin(), family.end(),
                  [&](const Profile& q) { return subset(q, p); })) return;
  family.erase(std::remove_if(family.begin(), family.end(),
                  [&](const Profile& q) { return subset(p, q); }), family.end());
  family.push_back(std::move(p));
  std::sort(family.begin(), family.end());
}

int main() {
  sniper_math::RarePivotAntichain index(64);
  std::vector<Profile> reference;
  std::mt19937_64 rng(20261212);
  for (int step = 0; step < 20000; ++step) {
    Profile p{0};
    const int count = 1 + int(rng() % 9);
    for (int j = 0; j < count; ++j)
      p.push_back(1 + std::uint32_t(rng() % 63));
    std::sort(p.begin(), p.end());
    p.erase(std::unique(p.begin(), p.end()), p.end());
    const bool expected = !std::any_of(reference.begin(), reference.end(),
        [&](const Profile& q) { return subset(q, p); });
    referenceInsert(reference, p);
    const bool inserted = index.insert(p);
    assert(inserted == expected);
    assert(index.liveProfiles() == reference);
  }

  sniper_math::RarePivotAntichain edge(16);
  assert(edge.insert({0, 2, 5}));
  assert(edge.insert({0, 3}));
  assert(edge.insert({0, 2}));
  assert(!edge.insert({0, 2, 5}));
  assert(edge.liveProfiles() == (std::vector<Profile>{{0, 2}, {0, 3}}));
  assert(edge.insert({0}));
  assert(!edge.insert({0, 7}));
  assert(edge.liveProfiles() == (std::vector<Profile>{{0}}));
  std::cout << "PASS: 20,000 seeded differential insertions and edge cases\n";
}
