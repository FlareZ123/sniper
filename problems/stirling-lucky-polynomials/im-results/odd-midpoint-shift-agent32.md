# Shifted prefix transport: the odd half-density comparison

**Agent 32, 2026-12-14. Author-level theorem; independent review and external priority pending.** Extends [the even-midpoint theorem](even-midpoint-prefix-agent32.md) and its [two-step kernel and displacement prerequisites](paired-block-statewise-agent32.md). The central unimodality question remains open.

## Theorem

For the actual Stirling lucky polynomial of P47, every odd n>=11 satisfies

    a_((n-1)/2)(n) > a_((n+1)/2)(n).

Combining A100 and the even-midpoint theorem, for every n>=11 there is strict decrease at every integer k>=floor(n/2), k<n. For n=8,10 the even theorem also gives this upper-half range. The new comparison is genuinely below A100's former odd threshold ceil(n/2). At n=9 the reverse inequality holds (a4=9962121, a5=11722471), so the small-order exception is real.

## 1. Uniform strict gain in tail blocks

Recall the two-step kernel sums K_i(S,f) for i A signs, where f is a nonnegative increasing function of the endpoint. At parent order m>=11 and h=first high<=m+1, the earlier proof gives

    K_1/K_2 >= (Y+Z)/X,
    K_0/K_1 >= 1/[Y/((q-h)(m+1))+(m+2)/(m+1)],

understood as multiplied inequalities, with q=2m+1, X=h(h+3)/2, Y=h(q-(h-1)/2), Z=(q-h)(h+1). The first ratio is (4q+2q/h-3h-1)/(h+3), decreasing in h (its positive numerator decreases and its denominator increases). At h=m+1 it is (5m^2+9m+2)/[(m+1)(m+4)] = 5-(16m+18)/[(m+1)(m+4)], increasing for m>=11. The second bracket increases in h, and at h=m+1 equals 5/2+1/m+1/(m+1), decreasing in m. Consequently

    K_1 >= (353/90) K_2,
    K_0 >= (132/353) K_1.                               (1)

In the virtual expansion of a one-luck block choose BA with probability theta=309/1000 and AB with probability 1-theta=691/1000. AA and BB still have unique expansions. Set G=121/100. Exact rational arithmetic gives

    theta*(353/90)>G,
    (1-theta)*(353/90)>G,
    (132/353)/theta>G.

Thus each singleton-safe tail flip increases the weighted virtual word mass by a factor at least G (strictly greater whenever its original mass is positive), for fixed starting endpoint distribution. Here the suffix after the changed block is ballot as proved in the earlier notes. The three possible flips AA->BA, AA->AB and BA->BB are precisely those paid by the three scalar bounds. This is the strict gain that allows the source and target prefix allocations to differ.

## 2. A virtual shift and exact finite certificate

Set m=11, l=m-1=10. Let C_e(S) count actual prefix histories with e+1 lucky signs ending at S, 0<=e<=l. **Add one virtual A** to the prefix: its virtual length is l+1=11 and its virtual rank is e+1. For 0<=r<=min(e+1,l-e) use the canonical virtual prefix

    P(e,r)=(AB)^r B^(l-e-r) A^(e+1-r).

The singleton flips within these prefixes have the same chain property as before. However the source and target now use separate nonnegative rational masses X_(e,r,S) and Y_(e,r,S), satisfying

    sum_r X_(e,r,S)=sum_r Y_(e,r,S)=C_e(S),
    X_(e,r,S) <= G Y_(e,r,S).                         (2)

Let p=e+1-r. For e>=1 and r<e+1, require edge masses F_(e,r,S,T) supported on S<=T, exhausting X_(e,r,S). Define

    d_(e,r)=2 floor((e-r)/2),
    D(S,T)=max_i(T_i-S_i),
    c(m,d,D)=product_(i=0)^(d-1)(m+i)/(m+i+D).

The incoming capacity constraint is

    sum_S F_(e,r,S,T)/c(11,d_(e,r),D(S,T)) <= Y_(e-1,r,T).   (3)

At e=0 require X supported on r=1, so p=0 and there is no prefix obligation. At e=4 require positive X mass on r=5 (also p=0).

The finite certificate [shifted_prefix32.py](../sims/shifted_prefix32.py) establishes all these constraints exactly. The row at order 11 is

    [3628800,80140557,622170275,2251768115,4171009687,4044260265,
     2016623656,497822667,58720327,3107440,58786].

It descends e from ten to zero. At each rank put all weighted incoming edge mass into Y and put remaining endpoint capacity at the largest allowable r. Allocate X using capacities GY, in decreasing r order. Route every required source to later endpoints at rank e-1, charging the exact cost 1/c for each edge. Prioritize later source states and smaller maximum endpoint displacements; integer bitsets are only an index of comparable available states. All arithmetic on mass is exact Fraction. A separate per-level replay checks both allocation sums, (2), all source exhaustions, exact weighted incoming masses, and target capacities. In particular it checks that the bottom-rank source has no unmatched prefix A. No general correctness or optimality of the greedy search is assumed.

## 3. All-order singleton argument

Write n=11+2N. Compare source actual rank K=(n+1)/2=N+6 with target K-1. Under the shifted virtual prefix, virtual rank equals actual rank (one compulsory first A omitted, one virtual A added), and total virtual length is n (odd). Hence sources have surplus one and the same cyclic singleton bijection applies. Expand all actual two-step tail blocks using the probabilities of Section 1. For source virtual word P(e,r)w give mass

    W^+(P(e,r)w)=pi(w) sum_S X_(e,r,S) H_S(E(w)),

and for target give the same formula with Y and W^-. Distinct prefix representations are distinct virtual words; the sum of masses is exactly a_K and a_(K-1), respectively, by the allocation sums and independent virtual expansion normalization.

If the cyclic survivor is in the tail, the paired-block suffix after its block is ballot. Section 1 gives strict gain greater than G for every positive source, and (2) allows the prefix mass to shrink by at most G. Therefore W^-(image)>=W^+(source), strictly for a positive source with tail survivor.

If the survivor is in the prefix, the same linear reduction B^q A^p followed by tail reduction B^d A^f proves p>d, and the survivor is the first unmatched prefix A. The target prefix is P(e-1,r). By the e=0 source constraint, e>=1. The block-boundary defect b(E) is even and <=d<=p-1, hence b(E)<=2 floor((p-1)/2)=d_(e,r). The block-tail displacement theorem (Section 1 of the even-midpoint note) gives H_T(E)>=c(11,d_(e,r),D) H_S(E). Multiplying by the corresponding inverse cost and summing the rational edges proves W^-(image)>=W^+(source) using (3). Thus all positive source words have positive target support and no mass loss.

Sum over the singleton bijection. For N=0 the exact row gives strictness. For N>=1 the finite certificate has positive source allocation at e=4,r=5; choose that prefix (AB)^5 B and tail AA(AB)^(N-1). The total surplus is one, with survivor the first A of the initial AA tail block. Every endpoint has a positive continuation count, so Section 1 gives a strict gain after (2). This proves the claimed strict inequality for all odd n>=11.

## Evidence and scope

The standalone exact Python certificate has 58,786 endpoint states and reconstructs and replays 649,196 positive rational edges; no floating-point mass, external solver, or hidden data file. This is a finite prefix proof with analytic all-order extension, not an end-to-end Lean result. The general mechanism is a virtual rank shift paid by strict tail-kernel gain, separate source/target capacities, and the even-valued block-boundary defect. No complete P47 or additional solved-original count. The next comparison below floor(n/2) and the central finite region remain open.
