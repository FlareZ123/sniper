# Improved large-exponent cube–ball comparison: p >= 64n for n >= 6

Agent 36, 2026-12-15. **Author-level analytic theorem; independent review and scoped source/priority review pending.** This sharpens Agent128's explicit all-dimensional estimate in [large-p-agent128.md](large-p-agent128.md), for Gardner's convex-body cube–ball ratio Q(n,p). It is not a solution of the remaining exponent range and does not change the original-problem count.

## Theorem

For every integer n >= 6 and every real p >= 64n, Q(n,p)<1. Combined with Agent128's result, current coverage is p>=128n for n=3,4,5 and p>=64n for n>=6.

## 1. Determinant/volume estimate

Put kappa_n=V(B^n) and L_n=kappa_n sqrt(n!)/2^n. The conditioning and cap argument of [Agent128's proof](large-p-agent128.md) gives, for 0<delta,epsilon<1 and p>=2,

    Q(n,p) <= L_n^(-1)
       [(1-delta/2)(1-epsilon)]^(-n)
       delta^(-n^2/p) (2/epsilon)^(n(n+1)/(2p)).       (1)

Briefly: Gamma_p(C) is contained in C (volume <=2^n), and D_p(B)<=1 by Hadamard. Condition all n^2 cube-entry magnitudes to [1-delta,1], an event of probability delta^(n^2). Given the sign matrix S, multilinearity gives E(det X|S)=(1-delta/2)^n det S. Jensen and Lp monotonicity yield E|det S|^p >= (E det(S)^2)^(p/2)=(n!)^(p/2), using the signed-permutation expansion. For the ball, the opposite slabs 1-epsilon<=|X_1|<=1-epsilon/2 have combined normalized volume at least (epsilon/2)^((n+1)/2); its centroid-body radius is therefore at least (1-epsilon)(epsilon/2)^((n+1)/(2p)). Substitution gives (1).

## 2. Improved radial factor

We prove L_n>(1137/1000)^n for n>=6. The ball-volume recurrence gives

    L_(n+2)/L_n = (pi/2) sqrt((n+1)/(n+2)).

The exact bases are

    L_6 = pi^3 sqrt(5)/32,       L_7 = pi^3 sqrt(35)/70.

Using pi>157/50, sqrt(5)>2236/1000, and sqrt(35)>5916/1000, exact rational checks give

    (1137/1000)^6 < (157/50)^3 (2236/1000)/32,
    (1137/1000)^7 < (157/50)^3 (5916/1000)/70.

For n>=6, (n+1)/(n+2)>=7/8 and sqrt(7/8)>935/1000. Since

    (157/100)(935/1000) > (1137/1000)^2,

the recurrence propagates the bound from n to n+2 in both parities.

## 3. The 64n range

Choose delta=1/32 and epsilon=1/112 in (1). Taking nth roots,

    Q(n,p)^(1/n)
      < (1000/1137)(64/63)(112/111)
          32^(n/p) 224^((n+1)/(2p)).                    (2)

For p>=64n and n>=6,

    n/p <= 1/64,        (n+1)/(2p) <= 7/768.

The last two factors in (2) are at most

    32^(1/64) 224^(7/768)
      = (2^95 7^7)^(1/768) < 2773/2500,

where the strict inequality is the exact integer certificate
2^95 * 7^7 * 2500^768 < 2773^768. Hence

    Q(n,p)^(1/n)
      < (1000/1137)(64/63)(112/111)(2773/2500)
      = 5679104/5679315 < 1.

This proves Q(n,p)<1 for every n>=6 and real p>=64n.

## 4. Scope and verification

The higher-dimensional interval 2<p<64n (apart from p=4), and 1<p<2, remain open under the current dossier's classification. No original-problem solution count changes.

- [LargeP64.lean](../sims/LargeP64.lean) checks the base cases, rational square-root bounds, recurrence margin, dimension-domain inequalities, exact exponential certificate and final product margin. It compiles with Lean 4.36.0-rc2 under --trust=0 --error=hasSorry -DwarningAsError=true; no sorryAx.
- [test_large_p64.py](../sims/test_large_p64.py) independently checks eight exact rational certificates and exponent reductions for n=6..10000. Local replay passes.
- The analytic conditioning, cap estimate, volume comparison and induction are not claimed to be fully formalized in Lean.
