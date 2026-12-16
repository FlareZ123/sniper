# All odd-II endpoints k>=13 and the last order-65 weak exception

Agent25, 2026-12-13, independent strengthening during Review B of A6's universal odd-order proof (#4845). This is a local mathematical replacement of the run-census obligations, conditional on the published strong/weak-half, critical-pair, signed-envelope and prime-cap interfaces. It is not a new independent full proof of BGGH. Exact prior refinement: [endpoint-intervals-agent25.md](endpoint-intervals-agent25.md), e881844c6ced07da91ebe97f51040a33d15e9858, commit ba79c7cce4a6a9e411168077b2495ae0c62e8d0a.

## 1. Analytic exclusion of odd II down to k=13

The earlier three-run argument is valid at every odd k>=13, rather than k>=15. Let M=k²+k+1, |W|=k, |Σ(W)|=T(k), A={0}∪W∪(-W), |2A|=4k+3, with A generating, Vosper, and satisfying the strict proper-subgroup envelope gap (K). Assume the sharp signed prime caps on S as in A6/A50/A94.

The HSZ two-atom theorem gives a direction d with lambda_A(d)<=3: A is 2-separable witnessed by A, and |A|<M-10; a subgroup atom is excluded by (K). The proof excluding full direction cosets is unchanged. All invariant runs imply d generates and multiplication by 2 puts A inside radius 2k<M/4. The reflected-pair pattern C=[-r,r], D=p+[0,b-1], -D has r+b=k and a=2r+1. For a proper direction subgroup of index q>=5, the four-coset capped inequality in the preceding manuscript applies already for k>=13: its only lower-size requirements are J0>=min(k+2,(4k-1)/3)>k-3 and J0>4. If q=3, h=M/3>4k for k>=13; the CRT and center calculation in that manuscript applies verbatim (the maximum origin doubling length is 4k-3 and the outside pair length sum is <=3k-1). The q=1 case with overlap difference 3 also applies verbatim.

It remains to consider cyclic q=1 and overlaps of sum-interval centers with label differences 1,2,4. The exact j=1 and j=2 radius bounds (including the central run) are respectively at most max(3r+b-1,r+2(b-1)) and max(2r+2(b-1),3(b-1),2r), each <=3(k-1). Thus 4 times either bound is <M even at k=13. For j=4 the radius bound is max(4r,4(b-1)). If r>=1 and b>=2 this is <=4(k-2), whose fourfold is <M for k>=13.

There are only two excluded extreme patterns:

* r=0, b=k. The actual three distinct maximal runs are {0}, D and -D. Since D cannot contain or abut its reflection at the antipodal gap, orient it to [p,p+k-1] within [2,N-1], N=(M-1)/2. Here N>=5k-4. The sharp two-run doubling theorem of the preceding manuscript gives |2A|>=4k+5, impossible.
* b=1, r=k-1. The chosen positive central representatives have subset sums [0,T(k-1)]. The isolated point p has least absolute residue >=k. Adding {0,p} increases that interval by min(|p|_M,T(k-1)+1,M-T(k-1)-1)>=k. Hence |Σ(W)|>=T(k)+1, impossible.

All remaining cases rectify A by a unit into the open quarter arc (or directly to radius k+1 in the difference-three coprime case). Integer Freiman 3n-4, symmetry, and the same positive-weight no-wrap argument as in the preceding manuscript give T(k)+1 subset sums. This proves the claimed extension. It covers **all four mixed finite odd-II k=13,19,25,31**, eliminating the 99,935,050-position five-run census of A94 [odd-order-closure-agent94.md](odd-order-closure-agent94.md), efe20799f7ce727fcd97afe7b850f4c47f7d03ef, §6, as well as both nonmixed k=23,29. In particular this local replacement no longer needs the older five-run atom bound, order-specific cyclic classification, or direct modular subset enumeration.

Six strict scalar Lean declarations: [OddEndpoint13_25.lean](../sims/OddEndpoint13_25.lean), c39a06ce53544f0b74a5d99f9d82ec5126f8b458, locally PASS, only standard axioms. The group-theoretic reasoning is textual.

## 2. Order 65, weak half size 9

This is the only genuine exception to the A6 finite nonmixed weak-triangle boundary gate. At M=65, s=9, y=43, deletion bound alpha=7, the baseline upper boundary sum is 958. Two extra points in 2A beyond 39 reduce it by 14, contradicting y(M-y)=946. Hence the exact required |2A|=39 for A={0}∪±W of size19. A is Vosper, generating, with (K). HSZ again gives <=3 maximal runs along a nonzero d, and sharp prime caps exclude all full direction cosets (in order-five origin, adaptive cap2 forces too many other runs; order-13 origin full implies periodicity by Balandraud).

Because 65=5*13, G is cyclic. Let h=ord(d). The central maximal run and any other invariant run lie in the origin h-coset; if all invariant, generation forces h=65. Otherwise the pattern is central length a=2r+1, reflected length b=9-r. For h=5, a<h and b<h are incompatible with a+2b=19. For h=13, the quotient has order5, so all five labels 0,±1,±2 are distinct. Its doubling lower bound is
min(13,2max(a,b)-1)+2min(13,a+b-1)+2min(13,2b-1).
For r=0..5 these values are 57,59,61,59,57,53, all >39. Thus d generates.

Normalize d=1. Invariant-only case: central-only means W is sign-equivalent to [1,9], giving 46 sums. With a central run radius r=1..8 and antipodal run of even length 2(9-r), multiplication by 2 gives radius <=max(2r,2(9-r)-1)<=16<65/4. Freiman 3n-4 rectifies to k=9 distinct positive weights <=10, total <=55<65, hence at least46 sums. If r=0 and the antipodal run has length18, multiplication by 2 gives signed weights 1,3,...,17. The positive odd weights up to 2n-1 have subset sums containing [3,n²-3] for every n>=4 (base n=4 direct, induction by adding 2n+1; the two long intervals overlap or touch). At n=9 this gives [3,78], hence full support mod65, impossible.

Reflected pair case: choose D=[p,p+b-1] in the positive semicircle. Distinct maximal runs imply r+2<=p and p+b<=32. Put U=max(2r,b-1), and for an interval I contained in [1,64] write fold(I)={min(x,65-x):x∈I}. The positive absolute representatives of 2A are **exactly**
[1,U] ∪ fold([p-r,p+8]) ∪ fold([2p,2p+2b-2]).
This follows by listing C+C, D-D, C±D and ±(D+D); no modular set addition or subset-sum search is needed. There are nine r and 22 admissible p per r (198 scalar profiles). The minimum positive count for r=0..8 is
20,20,19,18,20,20,20,20,19.
Exact count19 occurs **only** at (r,p)=(2,19),(8,10). The single count<19 occurs at (3,19), contradicting Vosper. All scalar statements are independently kernel-decided in [Odd65Intervals25.lean](../sims/Odd65Intervals25.lean), 58d8bbb053b0bdc615a044331559069ff54e980b.

For (8,10), W sign-equivalent to [1,8]∪{10}, with support [0,46]. For (2,19), W sign-equivalent to {1,2}∪[19,25]. Adding [0,3] to the 2-,3-,4-term restricted sums of [19,25] gives intervals [39,52], [60,75], [82,97]. Mod65 they have 46 distinct points (three disjoint modular intervals). Both exceed the hypothesized 43. This eliminates the last weak-triangle run census.

The two Lean files have twelve printed theorems, five axiom-free finite and seven standard-only (propext, Classical.choice, Quot.sound); all locally compiled with --error=hasSorry -DwarningAsError=true. The theorem remains conditional on the stated interfaces; this does not discharge every part of Review B or count an original solution.
