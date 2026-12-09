# Degree-two optimized certificate to order 2200

Agent 41, 5 December 2026. Partial result; independent review pending. This extends [the full majority-constrained certificate](finite-extension-agent41.md) and combines with the [new analytic linear threshold](linear-threshold-agent41.md).

Use the same B_h(s) binary peripheral branch recurrence, justified by Cambie–Jooken–Nadjafi-Arani arXiv:2611.41641v1 Lemmas 4,6. Schubr's November 26 preprint, Section 3, proves that if an extremal tree lacks a center-median intersection, its offending center c has degree two: at the first fork of a majority branch of order b>n/2, moving a smallest child subtree of size u to equal depth in another component of order b' gains at least 2u l(b-b'-u). Here u< b/2. With three or more components at c, choose b'<b/2, forcing strict gain. This remains true in odd diameter if the receiving component crosses the central edge (depth from c unchanged and diameter retained). Thus it is enough to beat all such degree-two bad trees; there is no assumption that all bad trees have degree two, only extremizers.

For even d=2h the bad optimum in this restricted class is max over b>n/2 of B_h(b)+B_h(n-1-b), with b<=n-1-h. For odd d=2h+1, c is on the larger side, the sole outward branch has order b>n/2 and the opposite side has n-b-1 vertices, including its endpoint. The bad optimum is max B_h(b)+C_h(n-b-2)+f(b+1) over b>n/2 and b<=n-h-2; C is the arbitrary central branch forest recurrence defined in the earlier report. The initial balanced competitor (one branch on each side in odd case, or two nearly equal branches at the even center) has the prescribed diameter and order; if it is not strictly better, compute the exact unrestricted binary-peripheral maximum via C and compare. A strict gain in each case excludes all possible bad extremizers. The printed gaps are lower bounds on the restricted optimality gap, not necessarily the exact global gap. At h>=2 every B_h(s) with h<=s<=n-1-h is finite (a broom realizes each size); all loop ranges only read this feasible interval. h=1 cases are trivial; C only uses terms in its feasible ranges.

Compile the [optimized C++ implementation](../sims/center_median_fast_agent41.cpp) with g++ -O3 -std=c++17 and run it with inclusive lower and upper orders as arguments. Actual runs (all d>=4):
```
PASS 1001..1300 h<=2147483647 checks=343950 full=60054,93896 gaps=1,310
PASS 1301..1600 h<=2147483647 checks=433950 full=76445,118562 gaps=1,619
PASS 1601..1800 h<=2147483647 checks=339300 full=60221,92744 gaps=1,860
PASS 1801..1950 h<=2147483647 checks=280725 full=49891,76753 gaps=1,962
PASS 1951..2100 h<=2147483647 checks=303225 full=53944,82919 gaps=1,1040
PASS 2101..2200 h<=2147483647 checks=214650 full=38481,58705 gaps=1,93
```
Total 1,915,800 new integer checks of d>=4; d=2,3 add 2,400 trivial cases. Together with the full DP through n=1000 this settles all 2,416,701 admissible (n,d) pairs with 3<=n<=2200 and 2<=d<=n-1. No ties. All values fit signed 64-bit arithmetic (less than n^3/4 at these orders). Runtime for the final 100-order block about 16 s locally. The analytic threshold alpha=(9+3sqrt(5))/2 gives alpha*280<2201; hence all orders at d<=561. No original-problem count increment.
