// Exact regressions for both root-free skew-secant bounds in #6243.
#define HEPTAGON_CENTRAL135_NO_MAIN
#include "heptagon_central135.cpp"
#undef HEPTAGON_CENTRAL135_NO_MAIN

int main() {
  {
    const I H = I::rat(12, 41);
    const I J = I::rat(72, 365);
    const I a = I::rat(23, 40);
    const I B = I::rat(2039184, 223951225);
    const I C = I::rat(2719383937LL, 14332878400LL);

    try {
      minheight135(H, J, a);
    } catch (Reject e) {
      std::cerr << "unexpected earlier rejection in lower-secant witness: " << e.reason << "\n";
      return 1;
    }
    try {
      singleton135(H, J, a, C, B);
    } catch (Reject e) {
      if (std::string(e.reason) == "root-free skew secant") {
        std::cout << "PASS: lower skew-secant witness rejected without m0/lambda bisection\n";
      } else {
        std::cerr << "unexpected lower-secant rejection stage: " << e.reason << "\n";
        return 2;
      }
    }
  }

  {
    // Synthetic stationary data: Q=57/1000, B=529/10000,
    // a=151/250, C=(1-a)^2+B=52429/250000.
    // It passes the product, chord and smaller-height caps, but violates
    // the necessary upper skew secant by a large exact rational margin.
    const I H = I::rat(19, 50);
    const I J = I::rat(3, 20);
    const I a = I::rat(151, 250);
    const I B = I::rat(529, 10000);
    const I C = I::rat(52429, 250000);

    try {
      minheight135(H, J, a);
    } catch (Reject e) {
      std::cerr << "unexpected earlier rejection in upper-secant witness: " << e.reason << "\n";
      return 3;
    }
    try {
      singleton135(H, J, a, C, B);
    } catch (Reject e) {
      if (std::string(e.reason) == "root-free upper skew secant") {
        std::cout << "PASS: upper skew-secant witness passes prior caps and is rejected root-free\n";
        return 0;
      }
      std::cerr << "unexpected upper-secant rejection stage: " << e.reason << "\n";
      return 4;
    }
    std::cerr << "FAIL: exact rational upper-secant witness passed the filter\n";
    return 5;
  }

  {
    // Lower-Q witness: the 29/100 bound is too weak, but x=1/4 is valid.
    // Q=39/1000 < q(1/4)=1/25 and f(1/4)-a=1/200.
    const I H = I::rat(3, 10);
    const I J = I::rat(13, 100);
    const I a = I::rat(109, 200);
    const I B = I::rat(289, 10000);
    const I C = I::rat(9437, 40000);

    try {
      minheight135(H, J, a);
    } catch (Reject e) {
      std::cerr << "unexpected earlier rejection in dynamic-grid witness: " << e.reason << "\\n";
      return 6;
    }
    try {
      singleton135(H, J, a, C, B);
    } catch (Reject e) {
      if (std::string(e.reason) == "root-free upper skew secant") {
        std::cout << "PASS: rational threshold grid rejects lower-Q witness beyond the fixed 29/100 gate\\n";
        return 0;
      }
      std::cerr << "unexpected dynamic-grid rejection stage: " << e.reason << "\\n";
      return 7;
    }
    std::cerr << "FAIL: dynamic-grid witness passed the upper skew-secant filter\\n";
    return 8;
  }
}
