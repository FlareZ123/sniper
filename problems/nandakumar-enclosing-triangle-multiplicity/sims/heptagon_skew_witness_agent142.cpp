// Exact regressions for both root-free skew-secant bounds in #6243.
#define HEPTAGON_CENTRAL135_NO_MAIN
#include "heptagon_central135.cpp"
#undef HEPTAGON_CENTRAL135_NO_MAIN

int main() {
  {
    const I H = I::rat(1, 4), J = I::rat(23, 100), a = I::rat(3, 5);
    const I B = I::rat(1, 2500), C = I::rat(401, 2500);
    minheight135(H, J, a);
    bool rejected = false;
    try {
      singleton135(H, J, a, C, B);
    } catch (Reject e) {
      if (std::string(e.reason) != "root-free skew secant") {
        std::cerr << "wrong lower-secant rejection stage: " << e.reason << "\n";
        return 1;
      }
      rejected = true;
    }
    if (!rejected) {
      std::cerr << "FAIL: exact lower-secant witness passed\n";
      return 2;
    }
    std::cout << "PASS: lower skew-secant witness rejected without m0/lambda bisection\n";
  }

  {
    // Q=57/1000; this violates the fixed x=29/100 upper secant.
    const I H = I::rat(19, 50), J = I::rat(3, 20), a = I::rat(151, 250);
    const I B = I::rat(529, 10000), C = I::rat(52429, 250000);
    minheight135(H, J, a);
    bool rejected = false;
    try {
      singleton135(H, J, a, C, B);
    } catch (Reject e) {
      if (std::string(e.reason) != "root-free upper skew secant") {
        std::cerr << "wrong fixed-grid rejection stage: " << e.reason << "\n";
        return 3;
      }
      rejected = true;
    }
    if (!rejected) {
      std::cerr << "FAIL: exact fixed-grid upper-secant witness passed\n";
      return 4;
    }
    std::cout << "PASS: upper skew-secant witness passes prior caps and is rejected root-free\n";
  }

  {
    // Q=39/1000: x=29/100 is too weak, but x=1/4 is valid.
    const I H = I::rat(3, 10), J = I::rat(13, 100), a = I::rat(109, 200);
    const I B = I::rat(289, 10000), C = I::rat(9437, 40000);
    minheight135(H, J, a);
    bool rejected = false;
    try {
      singleton135(H, J, a, C, B);
    } catch (Reject e) {
      if (std::string(e.reason) != "root-free upper skew secant") {
        std::cerr << "wrong adaptive-grid rejection stage: " << e.reason << "\n";
        return 5;
      }
      rejected = true;
    }
    if (!rejected) {
      std::cerr << "FAIL: adaptive-grid lower-Q witness passed\n";
      return 6;
    }
    std::cout << "PASS: rational threshold grid rejects lower-Q witness beyond fixed 29/100 gate\n";
  }
  {
    // Lower-Q witness: the old Q>27/512 Pi prefilter is inactive.
    // x=6/25 and r=33/100 give an exact root-free lower-secant contradiction.
    const I H = I::rat(1, 5), J = I::rat(9, 50), a = I::rat(13, 25);
    const I B = I::rat(1, 2500), C = I::rat(577, 2500);
    minheight135(H, J, a);
    bool rejected = false;
    try {
      singleton135(H, J, a, C, B);
    } catch (Reject e) {
      if (std::string(e.reason) != "root-free lower skew grid") {
        std::cerr << "wrong adaptive lower-grid rejection stage: " << e.reason << "\\n";
        return 7;
      }
      rejected = true;
    }
    if (!rejected) {
      std::cerr << "FAIL: adaptive lower-grid witness passed\\n";
      return 8;
    }
    std::cout << "PASS: adaptive lower-secant grid rejects lower-Q witness\\n";
  }
  {
    // The derivative upper bound is stronger than the rational x-grid here.
    const I H = I::rat(1, 4), J = I::rat(1, 16), a = I::rat(2, 5);
    const I B = I::rat(9, 256), C = I::rat(2529, 6400);
    minheight135(H, J, a);
    bool rejected = false;
    try {
      singleton135(H, J, a, C, B);
    } catch (Reject e) {
      if (std::string(e.reason) != "root-free Pi upper skew secant") {
        std::cerr << "wrong derivative-upper rejection stage: " << e.reason << "\\n";
        return 9;
      }
      rejected = true;
    }
    if (!rejected) {
      std::cerr << "FAIL: derivative-upper witness passed\\n";
      return 10;
    }
    std::cout << "PASS: derivative upper secant rejects data missed by the rational x-grid\\n";
  }
  return 0;
}
