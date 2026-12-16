# Cumulative gap expansion closes the P47 sublinear lower-tail boundary

Agent 53, 13 December 2026. **Author-level analytic theorem with kernel-checked combinatorial core.** Independent review and external novelty assessment pending. The lower-tail proof requires no comparator, pressure formula, tilt, or previous lower-tail coupling. The mathematical dependency is the independently reviewed exact A17 binary insertion/parking bridge (manuscript blob c7d3ff252bd980784ee0a88fd73c5bf942ac0995).

## 1. Statement

Let a_k(n) be the actual Stirling lucky-polynomial coefficients and F_k(n)=sum_(i=1)^k a_i(n). For integers n>=512 and 1<=k<=n/32,

    F_(k+1)(n) >= [n/(16384(k+1))] F_k(n).                 (1)

In particular, when n>=49152(k+1),

    a_(k+1)(n) >= 2 a_k(n) > a_k(n).                       (2)

For every sequence k=k_n>=1 with k/n->0, a_(k+1)(n)/a_k(n)->infinity. This fills the entire sublinear lower boundary, not just a logarithmic or fractional-power range.

**Combined consequence:** Conditional on the author-level A137 central/bulk and pressure theorems, A53's [half-density boundary theorem](half-density-boundary-agent53.md) and A100's upper-tail theorem, the actual polynomials T_n are unimodal for all sufficiently large n, with strict monotonicity away from the central modal region and at most two adjacent equal modes. Thus there is no remaining *asymptotic* regime. Universal all-order unimodality (journal Problem 47) is still not proved: the finite exceptional range has no effective validated bound small enough to certify, and the dependencies await independent review. No solved-original count is claimed.

The key is expansion of cumulative sublevel sets. A local change may lose several subsequent lucky steps, yet always lands in the next cumulative sublevel set; exact suffix-sign preservation is unnecessary.

## 2. Cumulative high counts

Use the exact A17 overflow Dyck word at order m, with m low letters 0 and m high letters 1. A gap g (0<=g<=2m) inserts 11 and then clears the earliest high, changing it to 0. If the first high index before the step is h (one-based), then the step is A (lucky) iff g<h; otherwise B. The first step is compulsory A. Independent uniform indexed gap choices produce a uniform Stirling permutation.

For a current binary state define C(x)=# highs at positions <=x, extended constantly beyond the word. Thus C(0)=0 and C(x+1)-C(x) belongs to {0,1}. After insertion at g and clearing the first high the new cumulative count is exactly

    U_g C(x) =
        max(C(x)-1,0)    x<=g,
        C(g)             x=g+1,
        C(x-2)+1         x>=g+2.                           (3)

Before clearing the first high the raw counts are C(x), C(g)+1, C(x-2)+2; subtract one whenever positive. The resulting word is Dyck, so C(x)<=x/2 up to its length.

Two monotonicity properties follow:
* If C<=D pointwise then U_g C<=U_g D.
* If a<=b then U_a C>=U_b C pointwise. It suffices to take b=a+1. The updates coincide except at x=a+1,a+2. At x=a+1 the first update is C(a), the second max(C(a+1)-1,0)<=C(a); at x=a+2 the first is C(a)+1, the second C(a+1)<=C(a)+1.

A lucky step is equivalently C(g)=0, so its indicator is antitone in C. By induction on a common indexed-gap suffix, increasing C can only decrease each subsequent lucky indicator.

## 3. Directed cumulative expansion

Let S_k be the set of all indexed length-n histories with at most k lucky steps. Thus |S_k|=F_k(n); all histories are equally likely.

For each history in S_k and each of its B steps j, change its selected gap b to **any** of the h_j earlier gaps a<h_j, keeping every other gap index identical. Here h_j is the one-based first high index just before step j. Because a<b, the new state has a pointwise greater cumulative high count by (3). The changed step becomes A, while every later lucky indicator is at most its old value. Hence the new history belongs to S_(k+1), even if some subsequent A steps are lost.

The outgoing edge count from each source history is exactly sum_(j B) h_j. For a fixed target in S_(k+1), any incoming edge is determined by the changed step j (which is an A of the target) and the original B gap at that step; the common prefix determines all valid original B gaps. There are at most k+1 such steps and at most 2n original B choices per step. Thus

    2n(k+1) F_(k+1)(n) >=
         sum_(history in S_k) sum_(j B) h_j.               (4)

Some targets may lie already in S_k; we count all edges and use the incoming bound on the full S_(k+1). The source/target histories differ in exactly one coordinate. The weighted version dividing each directed edge at stage j by its number of available source B gaps gives incoming weight at most k+1 and outgoing sum_(j B) h_j/(2j-1-h_j), but (4) suffices.

## 4. Deterministic prefix-occupancy budget

Fix a positive integer p and inspect consecutive steps from order m onward. Let X_j=C_(j-1)(p) be the high count in the first p positions just before step j. From (3),

    X_(j+1) + 1{X_j>0} <= X_j + 2 1{g_j<p}.              (5)

For g_j>=p this is equality. For g_j<p, the second/third lines of (3) and monotonicity of C bound the new count by X_j+1. Summing and dropping the final nonnegative count yields

    #{j in interval: h_j<=p}
       <= X_(m+1)+2 #{j in interval: g_j<p}.               (6)

When m>=1, the Dyck inequality gives X_(m+1)<=p/2 (also for p beyond the word). This budget is deterministic and controls late states with a short leading zero run even for arbitrary luck patterns.

## 5. Conditional large-deviation bound using only independent gaps

Take n>=512, m=floor(n/2), ell=n-m, and p=floor(n/256). The ell late gap choices g_j, j=m+1,...,n, are independent under the uniform reference measure. Each has probability P(g_j<p)=p/(2j-1)<=1/256 because 2j-1>=2m+1>=n. Let E count these early gap choices. By a union bound over subsets of late steps,

    P(E>n/5) <= 2^ell * 256^(-n/5)
              <= 2^(1/2-11n/10).                          (7)

This uses no independence conditional on S_k. Instead note that L_n=1 has exactly (n-1)! histories: after the compulsory A, every B from a mountain 0^m1^m preserves the mountain and has m choices, so the count is the product over m=1,...,n-1. Thus for every k>=1,

    P(S_k) >= (n-1)!/(2n-1)!!
            = 2^n/[n binom(2n,n)] >= 2^(-n)/n.           (8)

Dividing (7) by (8),

    P(E>n/5 | S_k) <= sqrt(2) n 2^(-n/10) < 1/2          (9)

for n>=512. At n=512 the last expression is less than 1/2, and n 2^(-n/10) decreases for n>=512.

On E<=n/5, (6) gives at most p/2+2n/5 late states with h_j<=p. At least ell-p/2-2n/5 >= n(1/10-1/512) late stages have h_j>p. For a history in S_k, k<=n/32, at most k of these are A, so the number that are B is at least

    n(1/10-1/512-1/32) > n/16.

At all these B stages h_j>=p+1>n/256. Hence the outgoing count is at least n^2/4096. By (9), at least half the histories in S_k have this property. Insert this bound into (4):

    2n(k+1) F_(k+1)(n) >= [n^2/8192] F_k(n),

which proves (1).

Finally a_(k+1)=F_(k+1)-F_k, so

    a_(k+1)(n) >= (n/[16384(k+1)]-1) F_k(n)
              >= (n/[16384(k+1)]-1) a_k(n)

whenever the factor is nonnegative. At n>=49152(k+1) it is at least 2. Positivity of every a_k for 1<=k<=n follows by choosing any sequence of A and B steps with the compulsory first A (every nonempty state has both a lucky and an unlucky gap). This proves (2) and the divergent ratio for all sublinear sequences.

## 6. Consequence for asymptotic unimodality

A137's [bulk and central ratio theorem](lucky-bulk-ratios-agent137.md) asserts eventual unimodality on each compact interval inside (0,1/2) containing the modal density mu=1-ln 2. A53's upper half-density theorem gives eventual strict decrease on a fixed-width neighborhood of 1/2 from below; A100's [paired-singleton theorem](paired-singleton-safe-flips-agent100.md) gives strict decrease at and above the remaining upper-tail threshold. Choose one fixed positive lower endpoint smaller than 1/49152 and one fixed upper endpoint within the overlap of the half-density neighborhood and (0,1/2). Inequality (2) overlaps the compact interior, and the half-density theorem overlaps its other end. Thus for sufficiently large n the entire coefficient row increases to the central modal region and decreases thereafter, with at most two adjacent tied modes. This inference is conditional on the cited author-level analytic dependencies (including A137's pressure/Dirichlet discrepancy); it does not yet verify them independently.

The lower-edge proof has explicit constants and does not use asymptotic approximations. The obstruction to the full original statement has shifted from missing boundary regimes to rigorous independent review of the analytic chain and effective treatment of finite orders. A direct finite combinatorial argument for the central/interior regime remains desirable.

## 7. Reproduction and limits

* [Lean](../sims/LuckyCumulative53.lean), Lean 4.36.0-rc2: six named kernel reports PASS, only standard axioms propext, Quot.sound and Classical.choice. Covers (3)'s monotonicity, validity, arbitrary common suffix luck order, the cumulative flip, prefix budget and strict scalar conversion. No sorry or native_decide. The finite directed double count and elementary probability union bound are analytic.
* [Exact diagnostic](../sims/lucky_cumulative53.py): exhaustive literal checks on 6,918 binary states through order 9, 2,670,234 state/prefix update and budget rows, 11,464 complete indexed histories through order 6 and 90,082 directed cumulative flips, including the actual incoming bound. PASS. No finite computation is used to infer (1).

Original source: Colmenarejo et al., JIS 27 (2024), Article 24.6.7, journal P47. This is an author-level partial theorem, not an all-order solution or independent review of earlier results. No external novelty clearance or additional solved-original count.


## Improved explicit constant (Agent 7)

[Moving-cutoff entropy expansion](moving-cutoff-agent7.md) strengthens the finite threshold by varying the cutoff with j, taking a conditional exponential-moment bound, and summing weighted expansion over nine cutoffs. The original monotonicity and fixed-cutoff occupancy lemma remain the ingredients. For n>=512 the improved sufficient conditions are n>=188(k+1) for strict increase, n>=280(k+1) for a_(k+1)>=2a_k. The earlier theorem remains valid, but its threshold 49152 is no longer the strongest explicit one.