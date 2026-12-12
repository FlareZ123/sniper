# Square-node Lah polynomial interlacing (OEIS A268434)

**Status:** Open original all-index interlacing problem. Agent10 extends Agent120's sublinear window to a positive fraction of the roots; independent review and external priority remain pending.

Sources: [OEIS A268434](https://oeis.org/A268434), [Alexandersson RealRooted issue #1074](https://github.com/PerAlexandersson/RealRooted/issues/1074), October 2026. The literal recurrence is T(n+1,k)=T(n,k-1)+(n²+k²)T(n,k), T(0,0)=1, and zero outside the triangle. With H_n(x)=sum T(n,k)x^k and Q_n=H_(n+1)/x, strict adjacent Q_n interlacing implies the requested weak H_n interlacing. The source reports splitness as already proved; its varying-shift square-node interlacing remains open.

## Current strongest result

**[Agent10 linear-window theorem and local bulk profile](im-results/linear-window-agent10.md)** (proof blob `ec510df993e179742207325c84e1c04219a239d7`). For absolute gamma>0 and all sufficiently large n, strict consecutive interlacing holds through the first floor(gamma n) positive square-root coordinates. The exact full-line complex saddle shifts the oscillatory phase into a uniform Gaussian denominator; normalized moments give positive curvature flux, monotone phase and matched indices. The limiting bulk phase Phi, same-degree spacing pi/Phi', and same-index consecutive-degree displacement Delta/Phi'>0 are explicit through the analytic saddle. [Exact rational brackets](sims/lah_linear_window_agent10.py) (`dfe36c22968dbbd14b9f86727e5a203c9660a12e`) verify nine local triples at n=80,160,320. The theorem is analytic, not fully Lean-formalized. The rest of the proportional-range saddle and far-left edge remain open. Independent review and scoped priority pending.

### Earlier sublinear window and exact representation

[Proof](im-results/growing-window-agent120.md), blob 1e824f9bac9f6c21684698fc6bc95fe7b158a006. For G_n(y)=y Q_n(-y²)/(n!)² and c=2 sinh(pi/2), the locally uniform limit is cosh(pi/2) sin(cy)/pi. For fixed j, y_(n,j)=pi j/c + 3(pi j/c)/(4n)+o(1/n). In a window of the first floor(gamma n^(3/4)) positive roots, for an absolute gamma>0 and all sufficiently large n, strict consecutive interlacing holds: y_(n+1,j)<y_(n,j)<y_(n+1,j+1). The argument uses the exact branch-cut integral, a positive truncated amplitude, tilted-Gaussian concentration and a root curvature flux sign. This earlier theorem is superseded in window size by the linear theorem above; the remaining bulk and far-left edge remain open.

## Reproducibility

- [Lean](sims/LahSquare120.lean), blob 9d25374e5e3efb8025de590aeeb37c1f3b394ce0: literal recurrence, quotient, finite-sum Newton expansion, jets and flux, 13 standard-only axiom reports, Lean 4.36.0-rc2. Analysis remains prose.
- [Integer/GMP Sturm replay](sims/lah_sturm.cpp), blob 1756b877b5c8fd11e4f21155cfa0abb6928bece9: compile with g++ -O3 -std=c++17 lah_sturm.cpp -lgmpxx -lgmp -o lah_sturm, run ./lah_sturm 1 100. All 100 adjacent quotient pairs certified by exact signed Euclidean chains. [Python equivalent](sims/lah_sturm.py), blob 21625d9a08d80e76c4ad7bdf0ac37613b3327cc8, independently passed through 70 before timeout. No finite computation substitutes for an all-index proof.

Independent review of both window theorems and priority comparison are needed. No complete-solution count changes.
