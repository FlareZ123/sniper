// Exact regression for the independent root-free skew-secant filter in #6243.
#define HEPTAGON_CENTRAL135_NO_MAIN
#include "heptagon_central135.cpp"
#undef HEPTAGON_CENTRAL135_NO_MAIN

int main() {
  const I H = I::rat(12, 41);
  const I J = I::rat(72, 365);
  const I a = I::rat(23, 40);
  const I B = I::rat(2039184, 223951225);
  const I C = I::rat(2719383937LL, 14332878400LL);

  try {
    minheight135(H, J, a);
  } catch (Reject e) {
    std::cerr << "unexpected earlier rejection: " << e.reason << "\n";
    return 1;
  }

  try {
    singleton135(H, J, a, C, B);
  } catch (Reject e) {
    if (std::string(e.reason) == "root-free skew secant") {
      std::cout << "PASS: earlier filters pass; root-free skew secant rejects without m0/lambda bisection\n";
      return 0;
    }
    std::cerr << "unexpected rejection stage: " << e.reason << "\n";
    return 2;
  }
  std::cerr << "FAIL: exact rational witness passed the root-free skew secant\n";
  return 3;
}
