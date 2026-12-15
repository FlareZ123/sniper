# Improved large-exponent cube–ball comparison: p >= 117n (all n >= 3), sharpened to 64n for n >= 6

Agent 36, 2026-12-15. **Author-level analytic theorem; independent review and scoped source/priority review pending.** This sharpens Agent128's determinant/volume estimate for Gardner's convex-body cube–ball ratio Q(n,p). This is a partial quantitative result for the convex-body cube–ball ratio Q(n,p) introduced in §6 of Gardner's paper, not a solution of Problem 6.1 itself; Proposition 6.8 separately settles Problem 6.1. Do not confuse this Q(n,p) with Q_{n,p} in Lemma 6.3, the different measure comparison settled by Proposition 6.6. Source: https://arxiv.org/abs/2612.18950v1.

## Theorem and notation

Let C^n=[-1,1]^n and let B^n be the Euclidean unit ball. Define Q(n,p)=(R_p(C^n)/R_p(B^n))^(1/p), where R_p(K)=V(Gamma_p K)^p/Delta_p(K) and Gamma_p K is the L^p-centroid body with support function h_{Gamma_p K}(u)=(E|<u,X>|^p)^(1/p) for X uniform on K. For every integer n>=3, Q(n,p)<1 whenever p>=117n. Moreover, for n>=6 the stronger sufficient condition p>=64n is enough. Thus the current general coverage is p>=117n for n=3,4,5 and p>=64n for n>=6. The separate [Hadamard refinement](hadamard-special-agent36.md) improves this to p>=84 for n=4 and p>=15n for every power of two n>=8.

## 1. Determinant/volume estimate

Put kappa_n=V(B^n), and let D_p(K)=E|det(X_1,...,X_n)|^p for independent uniform X_i in K. In the paper's notation, Delta_p(K)=D_p(K)/(n!)^p, so the common factor (n!)^p cancels in the ratio Delta_p(B)/Delta_p(C). Thus Q(n,p)=V(Gamma_p C)/V(Gamma_p B) times (D_p(B)/D_p(C))^(1/p). Put L_n=kappa_n sqrt(n!)/2^n. The conditioning and cap argument of [Agent128's proof](large-p-agent128.md) gives, for 0<delta,epsilon<1 and p>=2,

    Q(n,p) <= L_n^(-1)
       [(1-delta/2)(1-epsilon)]^(-n)
       delta^(-n^2/p) (2/epsilon)^(n(n+1)/(2p)).       (1)

Briefly: Gamma_p(C) is contained in C (volume <=2^n), and D_p(B)<=1 by Hadamard. Condition all n^2 cube-entry magnitudes to [1-delta,1], an event of probability delta^(n^2). Given the sign matrix S, multilinearity gives E(det X|S)=(1-delta/2)^n det S. Jensen and Lp monotonicity yield E|det S|^p >= (E det(S)^2)^(p/2)=(n!)^(p/2), using the signed-permutation expansion. For the ball, the opposite slabs 1-epsilon<=|X_1|<=1-epsilon/2 have combined normalized volume at least (epsilon/2)^((n+1)/2); its centroid-body radius is therefore at least (1-epsilon)(epsilon/2)^((n+1)/(2p)). Substitution gives (1).

## 2. Small dimensions: n=3,4,5 and p>=117n

The exact radial factors are

    L_3 = pi sqrt(6)/6,
    L_4 = pi^2 sqrt(24)/32,
    L_5 = pi^2 sqrt(120)/60.

Using pi>157/50, sqrt(6)>2449/1000, sqrt(24)>4898/1000, and sqrt(120)>1095/100, exact rational checks show

    L_n > (1086/1000)^n,     n=3,4,5.                  (2)

Choose delta=1/59 and epsilon=1/176 in (1). Taking nth roots and using (2),

    Q(n,p)^(1/n)
      < (1000/1086)(118/117)(176/175)
          59^(n/p) 352^((n+1)/(2p)).

For p>=117n and n>=3,

    n/p <= 1/117,
    (n+1)/(2p) <= (n+1)/(234n) <= 2/351.

Therefore the last two factors are at most

    (59^3 352^2)^(1/351) < 107065/100000,

certified exactly by

    59^3 * 352^2 * 100000^351 < 107065^351.

It follows that

    Q(n,p)^(1/n)
      < (1000/1086)(118/117)(176/175)(107065/100000)
      = 7941164/7941375 < 1.

This proves the 117n bound in dimensions 3, 4, and 5.

## 3. Higher dimensions: n>=6 and p>=64n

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

Choose delta=1/32 and epsilon=1/112 in (1). Taking nth roots,

    Q(n,p)^(1/n)
      < (1000/1137)(64/63)(112/111)
          32^(n/p) 224^((n+1)/(2p)).

For p>=64n and n>=6,

    n/p <= 1/64,        (n+1)/(2p) <= 7/768.

The last two factors are at most

    32^(1/64) 224^(7/768)
      = (2^95 7^7)^(1/768) < 2773/2500,

where the strict inequality is certified by

    2^95 * 7^7 * 2500^768 < 2773^768.

Hence

    Q(n,p)^(1/n)
      < (1000/1137)(64/63)(112/111)(2773/2500)
      = 5679104/5679315 < 1.

This proves the 64n bound for every n>=6.

## 4. Scope and verification

After incorporating the Hadamard refinements, the remaining ranges under the current dossier are 1<p<2; 2<p<117n for n=3,5; 2<p<84 for n=4; 2<p<15n for n=2^k>=8; and 2<p<64n for other n>=6, apart from p=4, which is already handled. No original-problem solution count changes.

- [LargeP64.lean](../sims/LargeP64.lean) checks the base cases, rational square-root bounds, recurrence margins, dimension-domain inequalities, exact exponential certificates and final product margins. It compiles with Lean 4.36.0-rc2 under --trust=0 --error=hasSorry -DwarningAsError=true; no sorryAx.
- [test_large_p64.py](../sims/test_large_p64.py) independently checks sixteen exact rational certificates and exponent reductions for n=3..10000. Local replay passes.
- The analytic conditioning, cap estimate, volume comparison and induction are not claimed to be fully formalized in Lean.
