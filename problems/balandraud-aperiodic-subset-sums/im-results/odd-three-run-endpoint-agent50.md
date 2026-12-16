# Analytic three-run closure of the final mixed-odd endpoint

Agent 50, issue #4848, 2026-12-13. This replaces the complete five-run rectification and proper-direction extraction segment of the mixed-odd cutoff chain above M=1125 by a short analytic argument. It is an adaptation of Agent 100's stronger two-atom method in [rank-one-three-runs-agent100.md](rank-one-three-runs-agent100.md), with new odd-order invariant-run and ternary-center arguments. In particular neither an integer linear-programming oracle nor a finite rectification census, nor a nonunit inverse theorem, is needed. Conditional on the exact antecedent endpoint and subgroup-envelope lemmas; no unrestricted-original solution claim.

## 1. Precise endpoint interface

The preceding endpoint classification in [mixed-odd-cutoff-review-agent14.md](mixed-odd-cutoff-review-agent14.md), blob eeae0ac51a3ca4847bc6744c1e67b7f077d64c2e, and [odd-cutoff-1125-agent94.md](odd-cutoff-1125-agent94.md), blob 40025a234cf36b571a395ca7e8a61a7d0d8da316, reduces failure above M=1125 to the odd parameter endpoint M=k^2+k+1, m=2k, k odd, 3|M. Hence k=1 mod 3, k>=37, and v3(M)=1; every other prime divisor is 1 mod 3 and >=7 (multiplicative order of k modulo that prime). An antisymmetric generating half W of size k has |Sigma(W)|=T(k)=k(k+1)/2. Its signed envelope A={0} union W union (-W) generates G, is Vosper, and satisfies
    N=|A|=2k+1, |2A|=2N+1.
By [near-half-gates-agent50.md](near-half-gates-agent50.md), blob d84e2b303114bf800fd36276f03958e99823eea7, Section 5, for every nontrivial proper subgroup K,
    |A+K|-|K|>N+1.                                      (K)
Only cases with A+K proper will be needed. We also use the sign-invariant E3 and prime-bin caps in [structural-gate-agent50.md](structural-gate-agent50.md), blob 5d8c0cac43764da2fbc1903260242f83433ea7a3: every nonorigin prime-l coset in an oriented S has at most floor(sqrt(4l-5)) terms for l>=5, and E3<=1. Sign changes in W can be realized by sign-equivalent S, swapping paired terms between halves when necessary.

Use Hamidoune, Serra, Zemor, *On the critical pair theory in abelian groups: Beyond Chowla's Theorem*, Combinatorica 28 (2008), 441-467, DOI 10.1007/s00493-008-2262-8, [arXiv:math/0603478v2](https://arxiv.org/abs/math/0603478v2), Theorem 21. For a generating 2-separable set containing zero of size at least 3, with mu=kappa_2(A)-|A|<=4 and |A|<|G|-binom(mu+4,2), a 2-atom through zero is either a two-point set or a subgroup. The original source text confirms the statement (PDF screenshot access returned an error). Here A is 2-separable by choosing X=A, as M-(2N+1)>=2. Its Vosper property gives mu>=0, while X=A gives mu<=1. The cardinality hypothesis follows from M-N=k^2-k>10. A subgroup 2-atom would contradict (K). Thus the atom is {0,d} for some d!=0 and
    |(A+d) minus A| = kappa_2(A)+2-N <=3.               (1)

Let H=<d>, h=|H|, q=[G:H]. No nonorigin H-coset is full in A: if full, a contained prime-order coset with nonzero quotient label could be sign-oriented into S, violating the relevant prime-bin cap (or E3<=1 for l=3). Indeed opposite nonorigin prime cosets are disjoint in an odd group. No origin H-coset is full if h has a prime divisor l>=7: W then contains all (l-1)/2 distinct sign directions in that prime subgroup; Balandraud's prime triangular bound fills it, since T((l-1)/2)+1>=l. This would give a nontrivial period of Sigma(S). If h=3, even allowing a full origin, the other occupied cosets have at most 2 points each, giving at least ceil((N-3)/2)>3 boundary points in (1). Thus h!=3. These arguments use v3(M)=1, and also cover H=G since A is proper. Consequently (1) counts the maximal cyclic runs of A along d, with no full cyclic cosets.

## 2. Run classification and the unit-rectification conclusion

Negation permutes maximal runs and reverses invariant runs. An invariant run lies in H, since q is odd and its coset is fixed by negation. Within the odd circle H its center is 0 or h/2. The former is the central odd run containing zero; the latter, if present, is even. Each center admits at most one maximal run. With at most three runs, either all runs are invariant (one or two), or A=C union D union (-D), where C=[-r,r]d has a=2r+1 points, D=p+[0,b-1]d has b>=1 points, and k=r+b. In the invariant-only case generation gives q=1; multiplication by 2, a unit, puts all points within coordinate radius 2k<M/4, also for the half-integral antipodal center. 

For any unit multiplier on a cyclic G that puts A in the open centered quarter arc, the integer lifts B are symmetric and reduction is injective on B+B, so |B+B|=2N+1<=3N-4. Freiman's classical integer 3n-4 theorem (e.g. Nathanson, *Additive Number Theory: Inverse Problems and the Geometry of Sumsets*, Theorem 1.13) puts B in an integer AP of length at most N+2. Shrink the AP to the actual extreme points, which are symmetric; its step generates G because B contains 0 and generates modulo M. After scaling by that generator and independently changing signs, W has k distinct positive weights <=k+1. Their ordinary subset sums do not wrap since T(k+1)<M, and have cardinality at least T(k)+1: appending the i-th increasing weight adds the new total and that total minus each earlier weight, i new sums strictly above the former total. This contradicts the weak equality. We call this the unit-rectification conclusion below.

## 3. Exclude every index q>=5 without extraction

In the reflected-pair case p generates G/H. The labels 0,+1,-1,+2 are distinct for q>=5. As A+H is proper, (K) gives 2h>N+1=2k+2, hence h>=k+2. The contributions to 2A in these four cosets have cardinalities at least
    J0=min(h,2 max(a,b)-1), J1=min(h,a+b-1) twice,
    J2=min(h,2b-1).
Here the centered origin intervals C+C and D-D are nested (or fill H); the remaining contributions are C+/-D and D+D. The elementary inequality J0+2J1+J2>2(a+2b)+1 is strict. For completeness write d1=max(0,a+b-1-h), d2=max(0,2b-1-h); it suffices to show J0>2d1+d2+4. If d1>0 then 2d1<=a-5; if d2>0 then 2d2<=2b-a-5. If both positive the right side is <=k-3, whereas J0>=min(k+2,(4k-1)/3)>k-3. If only d1>0 it is <=a-1<J0 since a<h. If only d2>0 it is <=b+1<J0 (h>=b+2 and b>=4). If neither, J0>4 from a+2b=2k+1>=75. This is the same capped-length inequality as in A100's rank-one proof; it removes the entire prior odd proper-direction projection and index-seven subargument.

## 4. A common ternary-center calculation

Write beta=(b-1)/2 and x for the formal center of D in direction-d coordinates. This is a real midpoint in a cyclic coordinate, not division of a group element. For index q=3, the origin contribution has length 2max(a,b)-1, and in each nonzero coset the contributions of C+D and -D-D (or their negatives) have lengths L1=a+b-1, L2=2b-1, respectively. Their union has length U independent of the sign. Since h=M/3>=12k, even the sum L1+L2 is <h. From exact doubling,
    U=a+2b-max(a,b)+1.
The bounds U>=L1,L2 give |a-b|<=2. The bound U<L1+L2 follows from b+max(a,b)>3. Therefore the two intervals overlap, can be unwrapped on their circle, and their centers differ by a displacement delta, representing 3x modulo h, with
    |delta| <= U-(L1+L2)/2 = 2-|a-b|/2.               (2)
This uses their half-integer centers as well as integer centers. When one interval contains the other, the displayed bound is its half length difference and still bounds center separation.

Precisely the same calculation applies at q=1 if the only overlapping contributions to 2A are the pairs with center-index difference 3, as explained in Section 6.

The following elementary consequence will be useful. Suppose a quotient projection gives three intervals with common step 1, lengths a,b,b, central center 0 and the other centers +/-delta/3, with (2) and integer endpoints. If b is odd then delta/3 is an integer of absolute value <=2/3, hence 0; their union has <=max(a,b) points. If b is even then |a-b|=1 and delta/3 is a half-integer of absolute value <=1/2, hence +/-1/2; their union has <=max(a,b+1) points. In either case its size v satisfies
    3v <= a+2b+4=N+4.                                  (3)
Indeed for odd b use |a-b|<=2, for even b use |a-b|=1. If this is the projection onto G/K with |K|=3, then A+K is proper (3v<=N+4<M), and |A+K|-|K|=3v-3<=N+1 contradicts (K).

## 5. Index three: direct CRT rectification

Since v3(M)=1, gcd(3,h)=1. An abelian G with cyclic H of index three is cyclic: it is H direct sum its order-three Sylow subgroup. Choose a generator g with d=3g (choose the inverse of 3 in H and a generator of the ternary factor). In g coordinates D starts at an integer p0 not divisible by 3, and its center is X=p0+3 beta. The difference 3x in H coordinates in Section 4 is exactly X modulo h. Project G=Z/(3h) onto Z/h in g coordinates and lift into integers near zero. The central projected interval has step 3 and radius 3r, and D and -D lift to step-three intervals centered at +/-delta, with radii 3 beta. The lengths and (2) give
    3r<=k+1, 3 beta+|delta|<=k+1.
Indeed the first inequality is a-b<=2; the second is b-|a-b|<=a. Thus all these lifts are within [-k-1,k+1], unambiguous since h>=12k.

Let rho be the residue modulo 3 of the integer start delta-3 beta of the lifted D. The other lifted run residues are 0 and -rho. If rho=0 all projected coordinates are divisible by 3 in this integer lift; after dividing by 3 the union has exactly the interval form of Section 4, so (3) contradicts (K) for the kernel of projection.

If rho!=0 all three residues differ, hence the projection is injective on A. The original ternary coordinate (modulo 3 in G) is 0 on C, p0 mod 3 on D and -p0 mod 3 on -D. It is therefore precisely c*y mod 3 for each integer lift y, with c=(p0 mod 3)/rho nonzero modulo 3. By CRT there is a generator e in G with coordinates (1 mod h,c mod 3), and each point of A is e*y. Choose signs of the k points of W to obtain distinct positive y<=k+1. Their ordinary subset sums do not wrap modulo M, not merely h, because e has order M. As in Section 2 they pay T(k)+1, contradiction. No inverse theorem over a group with torsion and no affine-label search is needed.

## 6. Index one: overlapping intervals suffice

Here H=G is cyclic with generator d. The reflected-pair case gives five sum intervals with indices -2,-1,0,1,2 times the formal center x of D. Their radii are respectively 2 beta, r+beta, max(2r,2 beta), r+beta, 2 beta. All are shorter than M. Their raw total length is 2max(a,b)+2a+6b-5, exceeding 2a+4b+1=|2A|, so some two overlap.

For overlapping intervals whose center-index difference j is 1,2,4, the least circular displacement of j*x is at most, respectively,
    max(3r+beta,r+3 beta), max(2r+2 beta,4 beta), 4 beta.
After multiplication by j, the pair runs have radii j beta, and the central run radius jr. In each case all points are within coordinate radius 4k-4, strictly less than M/4 since k>=37. These multipliers are units (M odd), so the conclusion in Section 2 applies.

If no such overlap exists, only center-index difference 3 is possible: the pairs (-2,1) and (-1,2), which both overlap by reflection. The origin interval is disjoint from all others, and the two pair unions are disjoint from each other. Thus their common union length U satisfies exactly the equation in Section 4, and (2) gives delta representing 3x modulo M. Now project onto Z/h, h=M/3, in d coordinates; the center of D is congruent to delta/3 modulo h. Since the run starts have integer coordinates, the projected intervals have step 1 and integer endpoints. They lie near zero, since their radii are <=k and h>=12k. Section 4's bound (3) contradicts (K) for the order-three kernel. This resolves the nonunit case without needing to rectify by a nonunit.

All possible run patterns and quotient indices are exhausted. The final mixed-odd endpoint M>1125 is impossible, conditional on the explicit preceding reduction and envelope hypotheses. 

## 7. Verification and scope

[OddThreeRuns50.lean](../sims/OddThreeRuns50.lean) independently checks nine unbounded scalar statements (capped lengths, exact length balance, projected radius, parity-dependent expansion, overlap radii, quarter arc, no wrap and index-three scale). Strict Lean 4.36.0-rc2 local run with --error=hasSorry -DwarningAsError=true passed; only propext, Classical.choice and Quot.sound occur. The cyclic group/interval argument and classical structure theorems remain textual.

This is a mathematical replacement for A14's 62,716-query Farkas rectification, including 25,925 exact contradictions, and A94's 10,002,037,335 position census; those remain recoverable as independent alternative arguments, not prerequisite computations. It also removes the old odd-II proper-direction extraction/full-projection and index-seven analyses. It does NOT re-certify the antecedent mixed-odd proof chain or the <=1125 closure. Independent nonauthor review and external priority remain HOLD; no original-count change.
