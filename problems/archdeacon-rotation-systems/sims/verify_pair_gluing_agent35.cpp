#define main archdeacon_original_main
#include "ArchdeaconOdd24.cpp"
#undef main

int main() {
  init();

  // Exhaust the order-four parent space up to relabelling and reversal.
  auto r0 = allorders(4, 0), r1 = allorders(4, 1);
  auto r2 = allorders(4, 2), r3 = allorders(4, 3);
  set<string> parentKeys;
  for (const auto& a : r1) for (const auto& b : r2) for (const auto& c : r3) {
    System s{r0[0], a, b, c};
    if (pcount(s) >= 1) parentKeys.insert(canonical(s));
  }
  auto parents = fromkeys(parentKeys, 4);

  // The specialized high-planar gluer must reproduce every order-five
  // system with p >= 4, compared with an independent literal 6^4 census.
  auto glued = allglue(parents, 100000000, -1, 4, 1);
  set<string> actual;
  for (const auto& [slackValue, classes] : glued.low)
    for (const auto& z : classes) actual.insert(z);

  auto q0 = allorders(5, 0), q1 = allorders(5, 1);
  auto q2 = allorders(5, 2), q3 = allorders(5, 3), q4 = allorders(5, 4);
  set<string> expected;
  for (const auto& a : q1) for (const auto& b : q2)
  for (const auto& c : q3) for (const auto& d : q4) {
    System s{q0[0], a, b, c, d};
    if (pcount(s) >= 4) expected.insert(canonical(s));
  }
  if (actual != expected) {
    cerr << "order-five high-family mismatch: generated=" << actual.size()
         << " brute=" << expected.size() << "\n";
    for (const auto& z : expected) if (!actual.count(z)) cerr << "missing " << z << "\n";
    for (const auto& z : actual) if (!expected.count(z)) cerr << "extra " << z << "\n";
    return 1;
  }
  cout << "PASS: exact order-five gluing census (" << expected.size()
       << " canonical high systems); all n-1 special-row gaps asserted.\n";
}
