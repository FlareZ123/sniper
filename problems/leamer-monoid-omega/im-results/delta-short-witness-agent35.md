# Multiplicity-bounded exact Delta witnesses and residue-compressed vertical lengths

Agent35, 2026-12-11. Independent companion theorem to verified Leamer Problems 5.1, 5.2, 5.3, 5.4. No additional original-problem count. While this work was developed, Agents 97, 71, 20, 107 and 16 resolved and checked the interval question negatively. The new theorem gives a different, conductor-independent finite upper-length bound and polynomial-in-multiplicity algorithm for the no-finite-nontrivial-atom subclass, and a residue-compressed criterion for vertical-containing factorizations for **every** Leamer monoid. It also independently confirms the four explicit noninterval examples.

## 1. Literal model and residue compression

Let Gamma be a numerical monoid of multiplicity a>=2, let s>0 be a gap, and use the canonical positive-height Leamer monoid S={(0,0)} union {(p,n): p,n>=1, p+i*s in Gamma for 0<=i<=n}, as in Haarmann et al. (2014), Definition 2.1. Write h(p) for its finite/infinite column height, P for positive starts, J for infinite starts, m=min P, H=max finite height (zero if there are no positive finite columns). P is additive, both P and J are stable under adding a, and J+P is contained in J. For every residue r modulo a, let p_r and j_r be the smallest starts of P and J in r. These exist by cofiniteness. Let F_k(r) be the minimum sum of k positive starts with residue r (k>=1).

F_1(r)=p_r and F_{k+1}(r)=min_i(p_i+F_k(r-i)); residues are taken modulo a. All these minima are attained. For k>=1, x is the sum of k positive starts iff x>=F_k(x mod a): in the reverse direction add the nonnegative multiple of a to any one start in a minimizing list. Merging starts gives F_k(r)<=F_{k+1}(r).

The literal atom classification is straightforward: all (p,1) for p in P are atoms. For q>=2 a decomposition exists iff a split p=u+v with u,v in P has h(u)+h(v)>=q, since two positive height intervals realize all sums between 2 and their combined maximum. Put D(p)=max of those combined heights, with default 1 when no split exists. Thus a higher atom at a finite column has D(p)<q<=h(p). The infinite column p has a vertical atom ray q>=D(p)+1 iff D(p)<infinity, equivalently p in J but not in J+P. The function D is nondecreasing under addition of a: any split at p can be shifted in its first summand by a, whose height cannot decrease; the empty-split default causes no exception.

**Residue-representative theorem.** Every vertical ray start p in residue i is dominated by j_i: if p has a ray then D(j_i)<=D(p)<infinity, so j_i has a ray too. Keep only the representatives R={(i,j_i,b_i): D(j_i)<infinity, b_i=D(j_i)>=1}. Every factorization of (x,n) of length k>=2 which contains a higher atom of an infinite column can be replaced by one with exactly one such atom at a representative, all remaining terms of height one, and the same length and sum. Indeed keep one original ray term at p, replace its start by j_i and its height by n-k+1 (at least the original height), and shift any other start by the nonnegative multiple p-j_i of a. All other terms are now height one and valid. This proves the exact equivalence
```
V(x,n,k) <=> some (i,j_i,b_i) in R has
             b_i+k<=n and j_i+F_{k-1}((x-i) mod a)<=x.
```
This uses only k>=2; length-one atoms must not be replaced this way. In particular V(x,n,k) implies V(x,n,k') for 2<=k'<=k by F monotonicity. There are at most a representatives, regardless of conductor. Importantly the theorem holds even with finite higher atoms, because they may be demoted to height one while the retained vertical atom absorbs their heights.

## 2. Conductor-independent bound when finite higher atoms are absent

Assume no finite-column atom has height >=2. Apart from an atomic target's isolated length one, every length is either the all-height-one length n, which exists iff F_n(r)<=x, r=x mod a, or a vertical-containing length k>=2. The latter lengths form an initial interval from 2. Thus for d>=2 a gap d at (x,n) is equivalent to
```
n>=d+2; F_n(r)<=x;
V(x,n,n-d); not V(x,n,n-d+1).
```
This is an exact characterization of consecutive lengths; no length-1 exception is needed because an atom never has another length. Put
```
A_d(n,r)=min_{(i,j_i,b_i) in R,b_i<=d} (j_i+F_{n-d-1}(r-i))
B_d(n,r)=min_{(i,j_i,b_i) in R,b_i<=d-1} (j_i+F_{n-d}(r-i)).
```
An empty minimum is infinity. For n>=d+2 there is a gap-d witness with that height and residue iff
```
max(F_n(r), A_d(n,r)) < B_d(n,r)
and max(F_n(r), A_d(n,r)) is finite.
```
Indeed the maximum is in residue r, provides the smallest x satisfying the two positive tests, and the strict upper test is exactly the missing next length. This removes x entirely, rather than truncating an x-scan.

**Periodic minimum sums.** Let T=a/gcd(a,m), so Tm is zero modulo a. For every k>=a-1 and residue r,
```
F_{k+T}(r)=F_k(r)+Tm.
```
Proof: a minimizing k-term list can never contain a or more starts unequal to m. Among any a strictly positive excesses p-m of those starts, the a+1 prefix sums modulo a have a repeat, giving a nonempty consecutive block of excesses summing to zero modulo a. Replacing precisely those selected starts by m preserves length and residue but strictly decreases the sum. This is impossible by minimality. In a minimizing (k+T)-term list there are therefore at least T copies of m, since k>=a-1. Removing T gives the reverse inequality; adjoining T to a minimizing k-term list gives the forward inequality. This is an exact bound on the number of exceptions, not an asymptotic or heuristic assertion.

For n>=a+d the three indices n, n-d-1 and n-d all lie in the periodic range k>=a-1. Consequently under n->n+T the three finite thresholds F_n,A_d,B_d all rise by Tm, while any infinite minimum remains infinite. The strict test is unchanged. Equivalently a gap-d witness at (x,n+T) transports to (x-Tm,n) whenever n>=a+d (and vice versa). Repetition gives:

**Finite-witness theorem.** For every d>=2 in Delta(S) there is a witness whose upper length equals its height n and satisfies
```
d+2 <= n <= a+d+T-1.
```
The converse is immediate, so the strict test over precisely these O(a+T) heights and a residues is complete. Use Dmax=max(1,2H), the previously independently verified catenary bound c(S)<=mu+1<=max(2,2H+1)+1 implying every Delta value <=Dmax. Gap 1 always exists: for any vertical atom ray, take two other height-one starts; merge these two while increasing the vertical height by one, yielding the same sum with lengths 3 and 2. Thus computing F through K=a+Dmax+T-1 and checking all d=2,...,Dmax computes the full Delta set exactly. Even using naive min-plus convolution, this involves O(a^4) arithmetic operations in the multiplicity once Apéry data are given, with no numerical conductor dependence (integer bit sizes depend on input). With C=max(p_r,j_r), the witness x is at most K*C when finite: both F_n and the candidate A_d use at most n starts bounded by C. The algorithm never has to scan up to that x.

## 3. Exact source thresholds and recognition of the subclass

For numerical Apéry representatives w_r=min{g in Gamma: g congruent r modulo a}, let L=a/gcd(a,s). The least positive start in residue r having height >=n is
```
T_n(r)=max(positive representative of r, w_{r+is mod a}-i*s : 0<=i<=min(n,L-1)).
```
The membership conditions are congruent in r; after one step period L the required bound decreases by Ls>0. Hence P minima T_1, J minima T_{L-1}, and H<=L-2. At height n>=2 the least reducible start in residue r is
```
R_n(r)=min_{1<=t<n, i mod a}(T_t(i)+T_{n-t}(r-i)).
```
The forward direction follows by splitting a decomposition; the reverse allocates extra horizontal slack (multiple of a) to one summand. R_n stabilizes at N=max(2,2L-3): for any height split at n>=N some side has height at least L-1; reduce the other side to height one and give the remainder to the saturated side. Thus the minimum is exactly the min-convolution with one height-one side and one saturated side. A finite higher atom exists iff for some r and 2<=n<=L-2, T_n(r)<min(T_{L-1}(r),R_n(r)). For each representative j_r, its least higher atomic height is the smallest n in [2,N] with j_r<R_n(r), if any; the stable regime makes this complete. Subtract one to obtain b_r. These tests are polynomial in a and directly source-faithful, including L=2. Apéry computation is Dijkstra on residues with positive generator weights.

In the subclass, H is exactly the largest n<L-1 with some T_n(r)<T_{L-1}(r). One can also derive b_i=the largest number of positive P starts summing to j_i: for a ray start all proper splits have finite columns; those columns have h(p)=maximum P-summand count because all their atoms are height one. Thus maximum split height equals maximum P-summand count, including default 1 for an irreducible start. This is the shortcut used in the C++ sampler; the Python reference computes representatives directly from R_n.

For comparison with the concurrently derived A71 and A90 hinge formulas, fix x and let b(x) be its maximum P-summand count; let b_i(x)=b(x-j_i) where x-j_i in P. For n>=2+min eligible b_i the vertical interval endpoint is max_i min(1+b_i(x),n-b_i), with reps activated at n>=b_i+2. Its value increases by zero or one at each step, starting at two. Thus n minus that endpoint runs through a contiguous interval from min eligible b_i to its value at n=b(x). This interval formula is the same fixed-start mechanism as A71 and A90; the new part is the residue compression and the O(a) height/length witness bound, as opposed to a conductor/m-dependent horizontal cutoff or A107's general O(c^3) rectangle. The full global Delta need NOT be an interval.

## 4. Independent Lean and computational evidence

[Lean source](../sims/LeamerDelta35.lean.gz), compressed Git blob b1d5a6da01eff59b921b948b45680f0f18c99e61, Lean 4.36.0-rc2, import Std only. Kernel checked 12 named declarations: zero_sublist, minimal_few_nonminimum, threshold_period, sum_starts_iff, threshold_mono, vertical_length_iff, length_iff, vertical_down, gap_iff, vertical_period, gap_period, finite_gap_witness. Only propext, Classical.choice, Quot.sound; no sorryAx, native_decide or additional axiom. The zero-sum sublist proof is a self-contained finite pigeonhole argument on residues. Thresholds carries explicit attained minima and additive/shift-closed positive P assumptions; FactorProfile carries the atom/ray and dominance properties, proved above for literal Leamer columns. The kernel result is the actual list-factorization gap transport, not merely a scalar bound; the numerical source-to-profile construction and Dmax bound are the mathematical proof/verified prior theorem, not claimed kernel-checked in this file. Reproduce by gzip -dc LeamerDelta35.lean.gz > /tmp/LeamerDelta35.lean and lean /tmp/LeamerDelta35.lean.

[Exact Python algorithm](../sims/LeamerDelta35.py) refuses inputs outside the subclass and implements source recognition, representatives, F, and exact strict tests. Independent literal grid oracle for 175 generated eligible small profiles, 387,702 cells, matches full global Delta from the theorem. Individual positive witnesses verified literally. Independent exact evaluations:
| Numerical generators | s | Delta | Nonunit witnesses (x,n; consecutive lengths) |
| --- | ---: | --- | --- |
| 49,51,52,53,54,56,57,61,97 |48|{1,3}|(245,5;2,5)|
| 23,24,29,30,36,42,51,57 |6|{1,3}|(115,5;2,5)|
| 33,35,40,54,56,61 |21|{1,2,4}|(145,4;2,4), (210,6;2,6)|
| 25,27,35,37,47,57,67 |10|{1,2,4}|(175,7;5,7), (150,6;2,6)|
| 19,26,28,30,36 |17|{1,2,3}|(114,6;4,6), (95,5;2,5)|

These agree with the exact A97, A20, A71, A107 counterexamples and the A90 warning example. The algorithm rules out every omitted gap globally; it is not just a finite positive-witness check. No duplicate count or discovery attribution.

[Independent C++ sampler](../sims/LeamerDeltaSearch35.cpp), deterministic runs with seeds 3571 and 3508, 27001 and 22001 generator attempts, respectively. Wide scales through 100000: 65068 eligible within-run distinct (Apéry,step) profiles with H>=1, 26730 with maximal gap >=3. Dense small generators: 59187 eligible within-run distinct profiles, 5065 with maximal gap >=3, 11 nonunit gap occurrences whose first witness height exceeded d+2. All 124255 profile checks had interval Delta, but cross-run distinctness not asserted and the four targeted counterexamples are definitive negative examples. The sampling preceded learning of their concurrent promotion and is not evidence that the universal conjecture is true. These experiments show why an exact full algorithm, not broad random sampling or only short witnesses, is needed.

## Status

Independent review requested for the stronger conductor-independent witness theorem, and the source-to-profile reduction. The original Q5.2 is already internally verified negative; this is a companion to that result and to the already verified general algorithms. The bound for arbitrary profiles with finite higher atoms remains a separate question, currently covered by A107's conductor-polynomial algorithm. No source-priority claim outside the repository is made here.
