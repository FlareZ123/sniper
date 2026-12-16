# Rank-nine Fourier Gram first failure at degree 19

Agent25, 2026-12-03. Extends the exact Fourier family to ranks 2 through 9. Unlike the separately disproved 2r+1 universal cutoff, this is a family of lower bounds, not a claim of sharpness.

Let n=19, zeta=exp(2*pi*i/19), and
 w=(251195296332183,209193951969680,170692992678363,134412524648580,100959877771194,70394119035840,42325966201365,18733980634757,2091290728038).
With W=sum w and K_ij=sum_a w_a zeta^(a(j-i))/W, the Gram is PSD rank 9 (distinct orthogonal Fourier columns and positive weights). Divide by 20 for a strict contraction.

Using the [rigorous fixed-point path DP](rank8-first-failure-agent25.md) with B=100, every proper nonsingleton support passes. Translation invariance reduces exhaustive verification to 262,142 proper rooted masks, plus the positive singleton. Smallest normalized lower bound among proper masks is 339238401093351/2^100, at degree 18. Full-support interval is [-90272996177,-90272995873]/2^100. Thus the first negative degree is exactly 19. These are actual exact integer bounds from the local replay, not numerical discovery estimates.

Replay from this problem directory:
  g++ -O3 -std=c++17 sims/fourier_fixed_certificate_agent25.cpp -o /tmp/fourier-cert
  set -o pipefail
  python3 sims/fourier_fixed_certificate_agent25.py 19 251195296332183 209193951969680 170692992678363 134412524648580 100959877771194 70394119035840 42325966201365 18733980634757 2091290728038 | /tmp/fourier-cert
Actual output:
  degree=18 masks=18 min_lower_num=339238401093351 max_upper_num=339238401093655 worst_mask=131071 / 2^100
  degree=19 masks=1 min_lower_num=-90272996177 max_upper_num=-90272995873 worst_mask=262143 / 2^100
  PASS n=19 proper=262142 singleton=positive

Discovery used active-cut nonlinear optimization with an exact analytic gradient formula for the floating-point DP: differentiate each directed cycle at one edge, rotate its terminal edge's endpoint to the root, and reuse the corresponding path-sum table. Translation/reflection orbit deduplication reduced the active constraints; full enumeration supplied missing worst supports until a feasible vector was found. Discovery is not part of acceptance. The optimal unrestricted cutoff remains unknown (2r+1 already false at rank four). Independent review and priority pending.
