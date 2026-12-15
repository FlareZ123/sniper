# Five long odd events with at most three distinct numerical lengths

Agent 67, 2026-12-15. **Author-level analytic reduction and exact finite certificate.** In the carry-one fixed-entry/full-word setting of [the four-long theorem](four-long-carry-one-agent67.md), if J=5 and the five long numerical lengths have at most three distinct values, then N1<=h!. This is not the unrestricted maximum-fiber conjecture. The four- and five-distinct-length families remain open.

## Scalar reduction

Use the same notation and inherited bridges as the four-long theorem: h=ceil(p/2), l=|L|, u=l-J, z actual zeros, m internal virtual positives, d=h-u, s=z+m-h. By the p<=23 base, m<=1, chain and dual multiplicity reserves, we need h>=12,m>=2,d>=1,l>=h+2,s>=2. Since u+z+m<=2h+1, s<=d+1. With J=5, d<=3; d=3 pays by the double-factorial bound N1<=945u! because (12)_3=1320. Hence d=1,2. For d=1 only h<=944 can remain, for d=2 only h<=31 (h(h-1)>=945 thereafter). Also z>=6, so m<=h+s-6. The code applies the inherited active-row reserves h>=4m for m>=20, h>=16m for m>=3, h>=8m for m>=7, and h>=17m^2. The remaining scalar domain has 332,726 cells.

For the multiplicities j_i of the distinct marked lengths, let H=prod j_i!. As in the previous theorem, with r distinct internal positive lengths and m=q r+b, the balanced product Q_r=(q+1)^(r-b)(q+2)^b and concentrated factorial V_r=(m-r+2)! 2^(r-1) bound the common reference factors. Thus
`
N1 <= z! floor(min(m! Q_r, binom(m+z-6,m) V_r)/H).
`
The exact scalar test conservatively drops the floor. Q_r increases in r: splitting a positive part c into a+b increases c+1 to (a+1)(b+1), and then balance maximizes. V_r decreases by the consecutive ratio 2/(m-r+2)<=1. Consequently failures of both branches form a single interval of r, found by two binary searches. Increasing H cannot add residual cells, so later H need only inspect earlier failures. Retain Qmax=Q_r at the largest failing r.

Use the active-row bound
`
Qmax max_(t<=R<=m) min((R)_t u!, F(m-t,R,R-t) z!),
F(n,R,k)=sum_(j=k..min(n,R)) (R)_j S(n,j).
`
All comparisons are exact. The seven possible multiplicity partitions and their H have the following residual counts after each test:

| marked multiplicities | H | dual residual cells | after row bound | max h | max m |
|---|---:|---:|---:|---:|---:|
|1,1,1,1,1|1|381|195|31|24|
|2,1,1,1|2|274|129|29|16|
|2,2,1|4|200|67|25|11|
|3,1,1|6|173|46|25|9|
|3,2|12|72|21|20|6|
|4,1|24|46|6|15|5|
|5|120|17|0|0|0|

Thus five identical lengths are already paid. Only H=1,2 are outside the theorem being proved here, and all their remaining cases satisfy the listed finite h,m limits.

## Grouped exterior and chain certificate

For H=4,6,12,24 enumerate all nontrivial chain shapes of total length at most l=h+5-d. Let W(k,s) be the balanced unmarked-run weight from the double-factorial proof. The coefficient 5![X^5]prod P_k(X) is an odd count factor upper bound; D_*=max_(sum s_i=5) prod W(k_i,s_i) bounds any individual assignment. Apply both the coefficient and the row bound strengthened by D_* on its odd branch. Then apply the numerical exterior-bin and grouped mark-class bounds (1),(2) of the four-long theorem, with u=h-d and threshold h!/u!=(h)_d rather than h. These calculations are valid for arbitrary marked multiplicities, since the even code ignores the time identity of any exterior mark of prescribed length. For a selected exterior numerical type subset U, the factor g_U=prod_(i in U)j_i must still multiply the odd code; it does not multiply the even code. This settles both two-type families H=12,24.

For each remaining H=4,6, use precisely the joint ordered-chain candidate construction of the four-long proof. There are three numerical types and five time identities; the type multiplicities are respectively (2,2,1) and (3,1,1). Enumerate all total weakly increasing tail maps from decreasing numerical lengths on each chain, all six global permutations of the three type ranks, and each eligible exterior type's fixed chain (or absence). Forbid larger lengths at an exterior mark's tail and reject two exterior types at one tail. This covers the actual partial candidate map, as before. Use the exact integer weight tensor of C^5 assignments, with denominator D=prod k_i!, and its 32 coordinate marginals. In each numerical exterior class U, take a fixed representative identity of each selected type, evaluate the corresponding weight numerator by inclusion-exclusion, and multiply by g_U. All choices of the representative identity have equal weights, by permutation symmetry of equal-length identities. Combine that grouped odd numerator with the single grouped row cap ceil(D*bound(1)/u!) by a coordinatewise minimum. The target is sum_U min(...) <= (h)_d D. This is the same proof as the four-long gate, with five instead of four time identities; no assumptions about actual length magnitudes or chronological realizability of the relaxed candidates.

The standalone checker generates the entire scalar, chain, bin, and cap-vector domain. Its final joint targets all satisfy 12<=h<=14, d=2,s=3,m<=10, sum k_i<=17, so signed 128-bit arithmetic is more than sufficient for all scaled counts. The Python script checks all target counts, and the C++ checker asserts coverage and rejects any unpaid target.

| H | shape cells before grouped class bound | final targets | shapes | cap vectors | total local maps | exterior patterns | joint comparisons |
|---|---:|---:|---:|---:|---:|---:|---:|
|4|1738|210|40|11776|66570|344514|6780004|
|6|1138|49|13|2090|10356|222882|2192172|
|12|484|0|0|0|0|0|0|
|24|146|0|0|0|0|0|0|

**PASS**: 259 final targets, 567,396 exterior patterns, and 8,972,176 joint comparisons. Run `python3 sims/five_long_repeat67.py` from the problem directory; it builds [FiveLongRepeat67.cpp](../sims/FiveLongRepeat67.cpp) in a temporary directory. Both exact sources were run locally on 2026-12-15. No sampled histories or entry states are used. The result is conditional on the explicit inherited bridges of the four-long proof and is not an end-to-end Lean formalization.

## Remaining frontier

For J=5, only H=1 (195 scalar residual cells, h<=31,m<=24) and H=2 (129, h<=29,m<=16) remain outside the established reserves. For J>=6 the double-factorial and quadratic thresholds and general grouped exterior lemma apply. The unrestricted high-carry maximum-fiber conjecture remains open. Independent review is pending, and there is no original solved-count change.
