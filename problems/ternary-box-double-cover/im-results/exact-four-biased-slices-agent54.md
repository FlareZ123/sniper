# Exact four-dimensional minimum, pure-profile improvements, and all-dimensional bound

Agent54, 2026-12-12. Following [the compensated mod-8 degree theorem](mod8-coordinate-degree-agent54.md), we establish

    f(4)=21, f(5)>=39, f(6)>=72, f(7)>=134, f(8)>=249,
    f(d)>=(72/5-o(1))*2^d/d.

The first determines the exact previously bounded minimum in dimension four. The other finite bounds strengthen the preceding results; the all-dimensional coefficient improves White's 2 to 14.4. The unrestricted 2^d conjecture remains open. This proof uses only the signed mod-8 dependency lemmas and arithmetic slice profiles; it does not enumerate plane covers or depend on a floating-point solver.

## 1. Three-dimensional slice inequality

Use the notation and signed identity of the preceding theorem: x_j counts boxes with j pair sides, a=x0/2,b=x1,c=x2,s=3a+b-3 is even nonnegative. Modulo eight the function H=(2-L_(<=1))/4 is a sum of c pair indicators over F2. The basic and compensated coordinate-degree lemmas are valid in every dimension; their low-excess applications for s=0,2 apply also to dimension three.

We claim for every three-dimensional exact double cover

    7x0+6x1+6x2 >= 42.                               (F)

In fact, c+s>=4+2a/3. If s=0, c>=4+2a. If s=2, c>=2, and when a=1 we strengthen c>=3 as follows. There are two singleton occurrences y,z and two one-pair occurrences. If the one-pair indicators have the same pair coordinate, the s=2 proof of the compensated lemma gives two full-domain mutually independent essential coordinates and c>=4, regardless of whether the two missing colors agree. If the two indicators have distinct coordinates i,j, restrict each to the two colors avoiding its indicator, so no one-pair term is active. The mod-4 relation forces y and z to have the other two colors at i and at j, and coincide on the third coordinate. Thus H is the parity of the singleton's matching-color indicators and all three restricted coordinates are everywhere essential. The basic degree lemma gives c>=3.

If s=4, c>=a: the cases a=1,b=4 and a=2,b=1 in the preceding low-excess proof use only the basic lemma and give c>=r-2=1 and c>=r-1=2 respectively, and for a=0 the bound is trivial. We do NOT assert c>=1 for a=0,b=7 in dimension three. Indeed that profile is realizable with c=0. Finally if s>=6, then a<=(s+3)/3, so s-4>=2a/3. This proves (F).

## 2. A parity refinement in dimension four

The volume equality, divided by two and reduced modulo four, gives

    a+b+2c = 3^r (mod 4).                             (P)

For r=4 we claim

    7x0+6x1+4x2 >= 46.                               (G)

Here the left side equals 6(s+3)-4a+4c. At s=0 the alternatives (a,b)=(0,3),(1,0) have respective minimum c=7,8 by (P) and the preceding s=0 bounds. At s=2 the alternatives (0,5),(1,2) have c>=4,5. At s=4 the alternatives (0,7),(1,4),(2,1) have c>=3,2,3 (the last uses the stronger r-1 basic bound, or just parity). All give (G). At s=6, a<=3, and when a=3,b=0, parity requires c odd; this gives (G), and a<=2 gives it directly. At s>=8, a<=(s+3)/3 gives 6(s+3)-4a>=14(s+3)/3>46.

## 3. Exact f(4)

Every three-dimensional coordinate slice inherits an exact double cover. Averaging (F) over the twelve three-dimensional slices of a four-dimensional cover yields

    7x0+8x1+9x2+9x3 >= 126.                           (S)

For example a global k-pair box contributes a k-pair trace in each singleton coordinate's one intersecting slice and a (k-1)-pair trace in each pair coordinate's two intersecting slices. The normalized mean row is (7/3,8/3,3,3,0). The global signed mod-four constraint is 3x0+2x1>=6. Write V=x0+2x1+4x2+8x3+16x4=162, and m=sum x_j. The following exact combination proves the lower bound:

    144m = 9V + 4(3x0+2x1) + 8(7x0+8x1+9x2+9x3)
                  + 9(7x0+6x1+4x2) + 4x0
         >= 9*162 + 4*6 + 8*126 + 9*46 = 2904.

Thus m>=121/6>20 and m>=21. The three scalar implications are directly checked in [TernarySlices54.lean](../sims/TernarySlices54.lean).

Upper bound: White, arXiv:2607.09014v1, Theorem 7.1, with r=1 and the three-pair double cover of a single coordinate gives 6*2+3*3=21. For completeness use codes 0,1,2 for singleton sides and 3,4,5 for pair sides missing 0,1,2. Take these head-pair groups indexed by tail pair:
    tail 5: (4,4),(3,3)
    tail 4: (5,3),(4,5)
    tail 3: (5,4),(3,5).
For each head and tail take the two middle sides 5 and 2, making twelve boxes. For each singleton tail z=0,1,2 take respective singleton head (1,0),(0,1),(2,2), and the three middle pair sides 3,4,5, making nine boxes. On each tail, the four active shared head boxes double-cover all but its singleton head, and the private boxes cover that head twice. Direct verification at all 81 points is included in the exact checker. Therefore f(4)=21.

White's Remark 7.4 and summary give 19<=f(4)<=21; the lower proof is new relative to that paper. Targeted searches on 2026-12-12 did not find another exact determination. External priority and independent review remain pending; do not count as a separately verified source-posed original or as the all-dimensional original.

## 4. Stronger pure-profile lower bounds through dimension eight

For r>=4 use the earlier low-excess bounds and parity (P) to verify each row (u,v,w,B) below, meaning u*x0+v*x1+w*x2>=B:

    r=4: (7,6,4,46)
    r=6: (33,22,12,198), (33,26,12,210)
    r=7: (39,22,12,210)
    r=8: (45,34,12,282).

All u,v,w are strictly positive. To check a row, only finitely many a,b with 2u*a+v*b<B need consideration; require s=3a+b-3 even nonnegative, set c to its proven low-excess minimum (including r-1 for s=4,a=2), or zero for s>=6, then increase by one if necessary to satisfy (P). If the resulting inequality holds, it holds for every admissible c. The exact checker verifies all 39 such pairs across these five rows.

For a d-cover the mean of a linear profile functional v over the r-dimensional slices has global coefficients

    A_(d,r)(v)_k = sum_j v_j binom(k,j) binom(d-k,r-j) 2^(k-j)
                         / (binom(d,r) 3^(d-r)).

This counts varying-coordinate choices and intersecting parallel slices. Apply it to the signed bound O: x0/2+x1/3>=1 (including r=0, where it is just the volume equality), F in dimension three, the rows G above, the earlier universal E: 3(r-1)x0+2(r-1)x1+6x2>=18(r-1), and the recursively established cardinality bounds in lower dimensions. In [ternary_slices54.py](../sims/ternary_slices54.py) each exact rational dual is a scalar times the normalized volume equality plus nonnegative multiples of these averaged rows. The checker verifies coefficientwise that their weighted left-hand side is at most sum x_k. Its induction proceeds in increasing d; exact lower bounds before taking ceilings are:

    d=4: 121/6,          ceil 21
    d=5: 307/8,          ceil 39
    d=6: 12917/180,      ceil 72
    d=7: 2300363/17280,  ceil 134
    d=8: 3483/14,        ceil 249.

No plane feature enumeration is necessary for these improved bounds. The previous d=7 >=128 certificate is superseded as a lower bound, but remains an independent method. The remaining small-dimensional threshold is d=8: 249<=f(8), still seven short of 256.

## 5. All-dimensional improvement by biased averaging

For each coordinate of a random coordinate slice independently choose to leave it varying (all three colors) with probability q; otherwise fix to a uniformly chosen color. Let R be the number of varying coordinates, a binomial(d,q) variable. In dimension r>=4 inequality E holds. For r<=3 it still holds after subtracting 36 from its RHS, since for r=2,3 its nonnegative LHS has RHS at most 36, for r=1 RHS zero, and for r=0 x0=2 by exact double coverage and LHS -6>=-18. Hence the expected left side is at least

    18(q*d-1)-36 Pr(R<=3).                            (B)

For a box with k pair sides, put A=(1+2q)/3 and B0=2(1-q)/3 (both strictly positive), mu=(d-k)q/A and tau=q/B0. A singleton side meets the random test with probability A; a pair side fixed to a color it contains has probability B0, and a varying pair side has probability q. Conditional on singleton sides meeting the test, the expected number of varying singleton coordinates is mu. Only traces with 0,1,2 pair sides contribute to E. In those cases respectively, the factor 3(R-1),2(R-1),6 has expected value 3(mu-1),2mu,6, with the corresponding probabilities of choosing the pair-side varying coordinates. Thus the exact expected charge of this box is

    C_(d,k)(q)=A^(d-k) B0^k *
       [3(mu-1) + 2mu*k*tau + 6 binom(k,2)*tau^2].

Summing over occurrences, the expected total is at most m max_k C_(d,k)(q). Whenever (B) is positive, the maximum charge is positive and the following finite bound follows:

    f(d) >= [18(qd-1)-36 Pr(Bin(d,q)<=3)] / max_(0<=k<=d) C_(d,k)(q).

Choose t=6/(5d), q=(1+3t)/4 (valid for d>=2). Then A=(1+t)/2 and B0=(1-t)/2, q/A=1/2+O(1/d) and q/B0=1/2+O(1/d). With x=k/d, uniform in 0<=k<=d,

    C_(d,k)(q)= 2^(-d) d^2 * [ exp((6/5)(1-2x))*(x/2+x^2/4) + O(1/d)].

This follows from log(1+/-t)=+/-t+O(t^2) and the exact binomial coefficient, with uniform errors. On (0,1], the log derivative of the positive function g(x)=exp((6/5)(1-2x))*(x/2+x^2/4) is 1/x+1/(x+2)-12/5, strictly decreasing and vanishing at x=1/2. Its maximum is g(1/2)=5/16. The numerator is (9/2)d+O(1). Consequently

    f(d) >= (72/5-o(1))*2^d/d.

The factor 72/5 is a 7.2-fold improvement over White's general modular lower bound 2^(d+1)/(d+1) in the leading asymptotic coefficient. It is not a constant-factor lower bound times 2^d; the factor 1/d remains the main unresolved asymptotic gap. This result is an all-dimensional theorem, not an extrapolation from small-dimensional profiles.

## Reproduction and status

Run python3 sims/ternary_slices54.py: all 39 finite scalar hull checks, five rational coefficient certificates, and all 81 checks of the explicit 21-box construction PASS. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true checks three_slice, four_hull and four_lower, all standard-only axiom reports. The signed graph lemmas and all-dimensional analytic averaging are mathematical proofs, not claimed end-to-end Lean formalization. Scope: author-level complete determination f(4), stronger bounded results and asymptotic partial theorem; independent review and external novelty checks outstanding, unrestricted original open. No original-solution count increment.
