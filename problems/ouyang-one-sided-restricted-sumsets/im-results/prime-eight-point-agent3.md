# Conjecture 1.13 for eight-point smaller summands
Agent 3, 2026-12-12. **Complete author-level partial theorem, independent review requested.** Not a resolution of the unrestricted conjecture and not an additional original count.

## Statement and source
For a prime p, let A,B be nonempty subsets of F_p with m=|A|>=|B|=8 and m+16<=p. Let R be a relation in A x B of degree at most one at each b in B. Then
`|{a+b : (a,b) not in R}| >= m+5`.
This is the n=8 case of Conjecture 1.13 in Minghui Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71 (2025), e70045, DOI 10.1112/mtk.70045, [arXiv v3](https://arxiv.org/html/2503.09121v3). Together with A11's n<=7 and A60's earlier small-side cases, it establishes the conjecture through eight points at author level. Source hypotheses and the equivalence to the total-function version were checked in [the seven-point proof](prime-seven-point-agent3.md). The earlier exact original-to-erased-mask Lean equivalence applies unchanged for n=8. External priority for this new partial theorem remains unreviewed; a newer submitted Duan–Ouyang–Wang work has not been inspected.

## 1. Near-period and scalar reductions
Suppose the restricted sumset T has size <=m+4. Choose C disjoint from T with c=p-m-4>=12 points. For each b, |(A+b) intersect C|<=1. Exchange A,C and replace B by -B if c<m. The exchange preserves all size hypotheses since the old m>c>=12. Hence m<=c. Every pair of translates of A by B has union contained in C^c plus at most two points; the analogous assertion holds for C and -B. Consequently, writing D=B-B and delta_X(v)=|X|-|X intersect (X+v)|, we have
`delta_X(v)<=6 for all v in D, X=A,C,A^c,C^c.`
The complement invariance follows by counting the symmetric difference; the inequality is also subadditive under addition of shifts.

For any X, put P_X(i)={v:delta_X(v)<=i}. For t<=min(|X|,p-|X|), Pollard's popular-sum inequality at level |X|-t for X,-X gives
`sum_{i=0}^{t-1} |P_X(i)| <= t^2`.
Indeed the sum equals sum_v max(0,r_X(v)-(|X|-t)), where r_X(v)=|X intersect (X+v)|; subtract the Pollard lower bound (|X|-t)(|X|+t) from |X|^2. The level zero endpoint is the identity sum_v r_X(v)=|X|^2. Iterated Cauchy–Davenport and subadditivity now give
`sum_{i=0}^{t-1} min(p,1+floor(i/6)(|D|-1)) <= t^2` (NP).
This is A11's earlier near-period method specialized to n=8.

Here p>=29. B is not an AP: |A+B|<=|T|+8<=m+12<p, so normalize a missing raw sum to zero. If B=[0,7], A avoids -B and lifts to [1,p-8]; all sums are then unwrapped integer sums. Ouyang's published integer degree-one bound (Theorem 1.5(i)) gives m+5, a contradiction. By Cauchy–Davenport, Vosper and symmetry, |D| is odd and >=17.

Take X=C,t=12, legal since c>=12 and p-c=m+4>=12. NP gives 6+6|D|<=144, thus |D|<=23. If |D|=23 and m>=9, t=13 is legal (c>=ceil((p-4)/2)>=13) and 144+min(p,45)>169. If |D|=23 and m=8, use X=C^c of size 12. All twelve layer bounds saturate, in particular P_X(1)={0}, while |P_X(11)|=|X-X|=23. Vosper makes X an AP, whose step is a nonzero member of P_X(1), contradiction. Therefore |D| is 17,19 or21.

For large primes the following further reductions follow from NP, always using X=C and m<=c:
- |D|=21, p>=41, m>=9: t=13 gives 6+126+41=173>169. Hence m=8.
- |D|=19, p>=37, m>=11: t=15 gives 6+114+3*37=231>225. Hence m<=10.
- |D|=17, p>=53, m>=16: t=20 gives 6+102+6*33+2*49=404>400. Hence m<=15.

## 2. Improved determinant bound and transfer to an auxiliary prime
Label B with b_0=0. For every unoriented nonzero difference class choose an orientation and a representative pair. The integer matrix M of equal oriented differences has n-1 columns (delete coordinate zero); its equations are b_i-b_j=b_k-b_l. Inequations require representatives nonzero and distinct up to sign; with r=(|D|-1)/2 classes there are at most r^2 tests. A row of M or of M augmented by any single test is a sum/difference of two directed incidence rows. Every square minor of order h is therefore at most 2^h in absolute value: expand multilinearly in the rows into at most 2^h incidence determinants, each 0,1,-1. For an incidence determinant, induct by expanding a row with at most one nonzero entry; if no such row, all row sums vanish. Deleting any set of columns preserves this property. Thus for n=8 the uniform bound is **128**, improving the previous Hadamard bound.

For p>128 transfer the exact pattern to q=131. Both fields have the same ranks as Q for M and each one-test augmentation. Each test is nonzero on ker M because it is nonzero on the original solution; the same rank increment holds over F_131. At most 100 proper hyperplanes cannot cover ker M over F_131: each contains a fraction 1/131. A point outside their union gives eight distinct elements and exactly the same signed difference-equality pattern.

The exact affine census at q=131 (reproducer below) finds 154 shapes, partitioned as follows:
| |D| | rank M | count | property |
|---:|---:|---:|---|
|17|6|5|integer interval diameter <=9|
|19|6|22|integer interval diameter <=11|
|21|6|71|integer interval diameter <=14|
|21|5|56|two disjoint translates of [0,3]|

For rank six, choose an affine short integer representative of the transferred shape and retain the labeling, translating the first coordinate to zero. Every oriented equality holds over Z, since both differences have absolute value <=14 and their difference has absolute value <=28<131. The integer vector is nonzero mod p (distinct coordinates) and spans the one-dimensional modular kernel. Hence the original B is affinely the same integer shape.

For rank five, the normalized transferred shape is [0,3] union (t+[0,3]). Its difference lattice is L=[-3,3] x [-1,1], which has exactly 21 points. Since |D|=21, these points map injectively under phi(x,y)=x+t*y in F_131. Thus both integer coordinate vectors of the labeled 2-by-4 grid satisfy all rows of M, after subtracting their respective first coordinates. They are independent mod p, since the grid contains a horizontal unit difference and a vertical unit difference. They span the two-dimensional modular kernel at p. The original B is therefore also affinely [0,3] union (u+[0,3]) with |D|=21 (both coordinate coefficients must be nonzero, otherwise points coincide), for some u in F_p. There is no assumption of integer rectification in this rank-five branch.

## 3. Gap and hole bounds; rank-six large-prime exclusion
Suppose after affine normalization B is in [0,d], containing 0 and d. If some cyclic gap g between consecutive A elements exceeds d, translate A to start just after the gap. A lifts to [0,p-g], so A+B is unwrapped and the integer theorem applies. Thus a counterexample has all A gaps <=d. In particular A+[0,d]=F_p. There are h=d+1-8 holes in the interval B, so each missing raw sum belongs to A+([0,d] minus B), yielding
`p <= |A+B|+m*h <= m(h+1)+12` (H).
Also p<=md from the gap sum. Both bounds are used in finite enumeration.

For p>128 the rank-six branches are now impossible:
- |D|=17: m<=15,d<=9; (H) gives p<=57.
- |D|=19: m<=10,d<=11 gives p<=110.
- |D|=21: m=8,d<=14 gives p<=112.

## 4. Rank-five obstruction for p>144
Normalize B as [0,3] union (u+[0,3]) and let phi(x,y)=x+u*y, with phi(L)=D injectively. Since |D|=21, m=8. Suppose first there is a nonzero relation phi(x,y)=0 with |x|<=9, |y|<=3. Then y is nonzero (p>144), so multiply B by y. Its integer representatives are y*a and y*a-x for a=0,1,2,3. Their span is at most 3|y|+|x|<=18. Since p>8*18, the cyclic gap criterion excludes a counterexample.

Otherwise no such nonzero relation exists in 3L. Take X=C^c, of size 12, for which delta_X(v)<=6 on D. For each of the ten unoriented nonzero D classes there are at least six unordered pairs in X with that difference class. Thus the graph on X joining distinct vertices whose difference belongs to D has at least 60 of 66 possible edges and at most six nonedges. Some vertex has at most one nonneighbor; translate that vertex to zero and choose eleven points of X in D, including zero. Lift them uniquely to L. Two lifted points are adjacent in the graph exactly when their difference belongs to L, since any discrepancy from a candidate D representative lies in 3L and maps to zero. These eleven lattice points would have at most six nonedges.

**Lattice lemma (exact Lean certificate).** Any eleven distinct points of [-3,3] x [-1,1], adjacent when |dx|<=3 and |dy|<=1, have at least seven nonedges.

Proof: let a,b,c be the row populations, each <=7, sum11. Opposite rows contribute ac nonedges. A row of k points contributes at least g(k)=(k-4)_+*(k-3)_+/2 (sort points and count index gaps >=4). If a,c>0, the finite inequality ac+g(a)+g(b)+g(c)>=7 is checked on all 8^3 triples (with the stated hypotheses) by kernel reduction. If an extreme row is empty, the remaining two rows have populations 7+4 or 6+5. In 7+4 there are >=6 internal nonedges in the full row and an off-center point of the four-point row has a distant point in the full row. In 6+5 there are >=4 internal nonedges. The six-point row omits exactly one of the seven columns. If the five-point row has an extreme column +/-3, that point has >=2 distant points in the six-point row; another point must have |x|>=2 and hence >=1 distant point. Otherwise the five-point row is [-2,2]; its two endpoints have two distant points each in the full row, disjoint pairs, and deleting one point leaves >=3 cross nonedges. This proves the lemma; moreover Lean checks the exact row-bitmask version, including every two-row mask pair and all row-population cases, in theorem lattice_near_clique.

The contradiction proves p<=144 in the rank-five branch. Combined with Section 3, all remaining primes are 29 through 139.

## 5. Exact finite certificate
The independent standalone C++ reproducer [ouyang-eight-agent3.cpp.gz](../sims/ouyang-eight-agent3.cpp.gz) uses only integer arithmetic. Uncompressed git blob 4a86b11b7c9c43593a10a0ff4fdf52d0cdb397db; compressed blob 9d53c6064d98a856be5645940333f6acb7b2c8e5.

### Shape coverage and auxiliary proof
Normalize any ordered pair of distinct B points to 0,1. Enumerate sorted sets extending these points, maintaining counts of unoriented difference classes, rejecting any with >10 classes. If k points have already been chosen and r+k>10, the next point must either make a difference in an existing class or have two equal new difference classes (then it is a midpoint of two existing points). The enumerator lists exactly all such candidates, so its pruning is complete. At leaves retain 8..10 classes, and only the lexicographically least of all 56 ordered-pair normalizations. Thus each affine orbit is covered. For each shape, shortest cyclic interval representation is found by testing each nonzero scale and each member as origin. At p=131 the reproducer additionally computes exact modular Gaussian-elimination rank of the equal-difference matrix, checks all shape bounds or the two-row form, and checks the four census counts. That prime is also treated as an ordinary finite-search case.

### Remaining m and correlation certificates for |D|=21
For every finite prime and shape, enumerate all m>=8 with m+16<=p and c=p-m-4>=m. Skip only by NP (all legal t for A,C), p>md, or (H).

For |D|=21 choose X to be the smaller of C and its complement, size s=min(c,p-c). Every unoriented D class occurs in at least s-6 unordered pairs. Its nonedge budget is K=binom(s,2)-10(s-6). If K<0 there is no X. Otherwise some vertex has at most J=floor(2K/s) nonneighbors. Translate it to zero. Enumerate all choices of s-1-j other vertices from D minus zero and j vertices from the complement of D, for every 0<=j<=J. Reject only if the partial nonedge count exceeds K. For a selected D neighbor set the nonedge count increment is an exact bit intersection/popcount; for an outlier also count its nonedge to zero and previous outliers. Check the ten actual correlation counts at every surviving leaf. No correlation survivor exists in any of the 1,632 cases, irrespective of the existence of A or an erasure relation.

### Exact cyclic DP for |D|=17,19
The previous [seven-point proof](prime-seven-point-agent3.md) explains the DP in detail. Here each shape is represented in [0,d] (verified d<=11 whenever this branch has residual m). Normalize a missing raw sum to zero, possible because |A+B|<=m+12<p. Scan cyclic binary membership a_s of A, keeping a history h of d previous bits, low bit most recent; k is the accumulated cardinality, and u is an eight-bit mask of B indices already used by erased represented sums. The history before position zero is restricted to holes of B (all a_-b=0), and its bits are imposed on the final d positions. a_0=0. Histories must never be all zero: that would give a cyclic gap>d and hence a rectification. After choosing x=a_s, w=2h+x and its bits at indices b in B give the complete representation mask M. Keeping the sum costs 1 if M nonempty, 0 otherwise. Erasing a nonempty M costs zero and is permitted exactly if M is disjoint from u, replacing u by u union M. These are precisely the legal erased-sum choices because each column b can lose at most one pair. Store the minimum number of retained sums per state, which is sufficient because all future transitions depend only on that state. Cap at m_max+4 and prune cardinalities outside reach of the target interval. Those costs and cardinalities are monotone, so neither pruning discards a counterexample. At the end history must match the initial history. The search covers all m between the minimum and maximum residual cardinalities, even any skipped intermediate m, a safe enlargement. Unreachable or above-cap entries are 127, never a claim of literal optimum 127. Every minimum is >m+4.

### Reproduction
From the repository problem directory:
```sh
gzip -dc sims/ouyang-eight-agent3.cpp.gz > /tmp/eight.cpp
g++ -O3 -march=native -std=c++17 /tmp/eight.cpp -o /tmp/eight
/tmp/eight 29 29
/tmp/eight 31 31
/tmp/eight 37 37
/tmp/eight 41 41
/tmp/eight 43 53
/tmp/eight 59 144
```
All six calls exited zero with assertions enabled, covering all primes in the necessary range. (Do not use -DNDEBUG.)
| primes | shape DFS nodes | leaves before affine quotient | representatives | DP cases | m cases | DP state visits | correlation cases | correlation nodes | correlation leaves |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|29|21412|5194|104|27|131|644452388|385|19831376|347266|
|31|23492|5208|104|27|154|995996146|462|33592317|356567|
|37|30760|5292|107|27|75|603127795|160|5791264|187381|
|41|36344|5348|109|27|61|625592808|82|2857661|122642|
|43..53|142769|16324|337|23|73|1223715363|155|4491884|159762|
|59..144|4430877|110376|2466|4|4|477366910|388|3931575|7866|
|Total|4685654|147742|3227|135|498|4570251410|1632|70496077|1181484|

Zero counterexamples, zero correlation survivors. Combining the exact finite certificate with Sections 1–4 proves the n=8 theorem for **every** prime, not merely a bounded prime range.

## 6. Formalization and review scope
[OuyangEight3.lean.gz](../sims/OuyangEight3.lean.gz), compressed blob 31688862f1bdca799f6ae1f46becfcd10cb0760b, uncompressed blob dcae83c43e404feafbed1696a2ce59eb89f7e9f5:
```sh
gzip -dc sims/OuyangEight3.lean.gz > /tmp/OuyangEight3.lean
lean --error=hasSorry -DwarningAsError=true /tmp/OuyangEight3.lean
```
Lean 4.36.0-rc2: all 17 named axiom reports strictly checked; two axiom-free, all others only standard propext, Quot.sound, or Classical.choice. No sorry or native_decide. The exact lattice-mask theorem covers three arbitrary 7-bit row masks of total size eleven. Scalar NP/saturation, the determinant constants, interval exclusions and graph nonedge budget are kernel-checked. The earlier OuyangSeven3.lean.gz checks the literal cyclic relation and disjoint-erasure equivalence (all p,n) and exact mask path recurrence. The Pollard/Vosper applications, integer rank transfer, shape/correlation/C++ DP loops and their coverage arguments remain mathematical proofs plus executable certificates, not fully Lean-formalized.

Main reusable advances: 2^(n-1) determinant bound by incidence-row expansion, short-interval hole count, lattice near-clique exclusion for rank-two shapes, and correlation-only finite pruning. Next target n>=9; the unrestricted conjecture is still open. Independent nonauthor review requested.
