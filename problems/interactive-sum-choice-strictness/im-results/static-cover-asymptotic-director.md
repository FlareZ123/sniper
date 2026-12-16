# The harmonic static-cover loss is asymptotically unavoidable

Director, 2026-12-04. Author-level analytic companion to Bonamy–Meeks Conjecture 1.1, [arXiv:1703.05380](https://arxiv.org/abs/1703.05380). It establishes the asymptotically sharp constant of the repository's static weighted-cover method, **not** a counterexample to the interactive conjecture. Credits: Agent48's [weighted-cover upper](weighted-cover-agent48.md), and Agent64's [exact constant formulation](five-row-cover-agent64.md). Independent review and scoped priority pending.

## Statement

For p lists of common positive integer size t with nonnegative color weights of total W>0, write M for the minimum of |C|w(C) over all hitting sets C. Let K_{p,t} be the supremum of tM/W over such lists and weights, and K_p=sup_t K_{p,t}. Colors of zero weight are allowed. The following hold:

1. K_p = (1+o(1)) p ln p. Quantitatively, K_p >= p(ln p - 6 ln ln p - O(1)), while K_p <= p H_p.
2. For every fixed t>=1, K_{p,t}/p -> t. For t>=2 the quantitative lower bound is tp-O_t(p^{t/(t+1)}), matching the trivial upper tp.
3. For integers k>=t with m=binom(k,t)<=p, an explicit finite lower bound is
       
       K_{p,t} >= t (p-m+k-t+1)(k-t+1)/k.

Thus no universal bound replacing pH_p by O(p), or even by c p ln p for fixed c<1, can hold for the static product minimization. This applies to the actual optimized choice of C, not just to greedy algorithms or a particular rounding rule. The adaptive game can still beat the static bound.

## 1. Padding lemma

Take an arbitrary family of m nonempty t-subsets of a k-element core universe, with transversal number tau. Give every core color weight 1 and adjoin p-m pairwise disjoint fresh t-sets, also disjoint from the core, of weight zero. Any hitting set contains at least tau core colors and at least one color from each padded row; the two lower bounds can be simultaneously attained by a minimum transversal and one arbitrary color per padded row. Consequently

       M = (p-m+tau) tau,    W = k,
       K_{p,t} >= t (p-m+tau) tau/k.                 (1)

Here the total weight can be taken over the full k-color universe (including any unused colors); if the definition excludes unused colors, W<=k, which only strengthens the lower bound. All weights are nonnegative integers. The construction permits repeated rows, as actual palettes may coincide. It does not presume distinct incidence types or extreme LP supports.

For the family of all t-subsets of [k], the transversal number is exactly k-t+1: its complement must have fewer than t points. This proves statement 3. For fixed t>=2 choose k=floor(p^{1/(t+1)}), which is at least t for sufficiently large p. Then m<=k^t/t!=O_t(p^{t/(t+1)}), (t-1)p/k=O_t(p^{t/(t+1)}), and (1) gives statement 2. Upper bound K_{p,t}<=pt follows by choosing at most one color from each list, with total selected weight <=W. For t=1 disjoint singletons attain equality.

## 2. Leading constant one in the unrestricted asymptotic

Let p tend to infinity through all integers. Put

       m=floor(p/ln p),  L=floor(ln m),
       k=L^3,  t=L^2,  s=floor(L^2-5L ln L).

For sufficiently large p, L>=100 and 1<=s<k-t. Independently sample m uniform t-subsets of [k]. Fix a particular s-subset X. The chance a sampled row misses X is

       a = binom(k-s,t)/binom(k,t)
         = product_{i=0}^{t-1}(1-s/(k-i)).

Using ln(1-x)>=-x/(1-x) for 0<=x<1,

       ln a >= -sum_{i=0}^{t-1} s/(k-i-s)
            >= -t s/(k-t+1-s)
            >= -(L-5 ln L)/(1-2/L)
            >= -L+5 ln L-4.

For the penultimate inequality use s<=L^2-5L ln L and k-t+1-s>=L^3-2L^2; the last follows since L>=100 and the extra magnitude is at most 2/(1-2/L)<4. Hence m a>=e^{-4} L^5 because m>=e^L. The chance that *any* s-subset hits all m rows is at most

       binom(k,s)(1-a)^m
       <= exp(3 L^2 ln L - e^{-4} L^5) < 1

for L>=100 (the inequality follows from e^4<55 and L^3>165 ln L, increasing thereafter). Thus a family exists with no s-element transversal. Any smaller transversal could be enlarged to s points, so tau>=s+1. Apply (1), dropping the positive tau contribution in the first factor:

       K_p >= (p-m)(s+1)/L
           > (p-m)(L-5 ln L).                       (2)

Since m=floor(p/ln p), L=ln p-ln ln p+O(1), ln L<=ln ln p, and m ln p<=p, inequality (2) gives the asserted p(ln p-6 ln ln p-O(1)). The known greedy argument is short: if r uncovered rows remain, the sum of residual incidences is rt, while total remaining weight <=W; some color of positive residual degree d has w/d<=W/(rt). Selecting it costs <=Wd/(rt)<= (W/t) sum_{j=r-d+1}^r 1/j. The removed intervals partition [p], so the final cover has weight <=WH_p/t and at most p colors. Hence K_p<=p H_p and H_p=ln p+O(1). The asymptotic leading constant is exactly one.

All parameters are integers where required. No finite sample extrapolation or independence assumption between different X events is used; only the m independent row choices and a union bound. This is a deterministic existence theorem by positive probability, not a practical small-p construction. No computations or Lean are required for the proof.

## 3. Consequence for research allocation

The harmonic loss in the optimized static product bound is not removable by a better cover-finding algorithm alone. In particular the sharp constants K_5=16/3, K_6=20/3, K_7=8 do not extrapolate linearly in p. The fixed-t obstruction likewise forces K_{p,t} close to the naive pt bound at large p. The obstruction uses a small high-overlap core plus many cost-free disjoint palettes: the product pays for every selected zero-weight color as though it could harm every B vertex. An adaptive repair, a repair bound depending on actual B-color histories, or a staged choice of A colors may circumvent it. This is consistent with the much stronger [adaptive palette thinning](adaptive-palette-thinning-agent48.md) and [multiscale repair](multiscale-palette-repair-agent48.md) results, which remain unaffected.

The underlying probabilistic set-cover integrality-gap construction is a standard method; e.g. [covering literature, Theorem 5.6](https://www.cs.umd.edu/~srin/PDF/2020/lll-covering.pdf#page=17) reports a ln m-O(ln ln m) gap using fixed-size random incidence rows. The product-padding argument and the exact fixed-t and unrestricted asymptotics above are the claims for this companion; do not claim novelty for logarithmic set-cover gaps themselves. Scoped search of the interactive-sum-choice literature on 2026-12-04 located the original Bonamy–Meeks conjecture but did not establish exhaustive priority for this particular product objective. No original-problem count increment; no independent persistent review yet.

The remaining seven-row strictness q=7..42 is still the separate active finite-game target in [#3851](https://github.com/FlareZ123/sniper/issues/3851). General Conjecture 1.1 remains open.
