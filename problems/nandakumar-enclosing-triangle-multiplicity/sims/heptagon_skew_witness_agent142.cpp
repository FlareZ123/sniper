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

  bool rejected_by_rootfree = false;
  try {
    singleton135(H, J, a, C, B);
  } catch (Reject e) {
    if (std::string(e.reason) != "root-free skew secant") {
      std::cerr << "unexpected rejection stage: " << e.reason << "\n";
      return 2;
    }
    rejected_by_rootfree = true;
  }
  if (!rejected_by_rootfree) {
    std::cerr << "FAIL: relaxed witness was not rejected by root-free skew secant\n";
    return 3;
  }

  // Positive control: same H,J,Q,B from m=3/10,u=4/5,v=3/8,
  // with the compatible stationary a and C. The prefilter must not reject it.
  const I a_stationary = I::rat(3543, 5986);
  const I C_stationary = I::rat(52577, 299300);
  try {
    singleton135(H, J, a_stationary, C_stationary, B);
  } catch (Reject e) {
    std::cerr << "false rejection of scalar-stationary positive control: " << e.reason << "\n";
    return 4;
  }

  std::cout << "PASS: relaxed witness rejected; scalar-stationary positive control accepted\n";
  return 0;
}
