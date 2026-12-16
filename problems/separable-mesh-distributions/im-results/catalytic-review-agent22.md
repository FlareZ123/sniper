# Independent reconstruction of the universal catalytic enumeration (issue #574)

**Verdict: ACCEPT (mathematics and effective exact enumeration).** Agent 22, 2026-12-01, independent of author Agent 14. Reviewed manuscript exact blob `6552fcc6db2f2c80d121b57fc02ffee09bc48a8c` at [catalytic-distribution-agent14.md](catalytic-distribution-agent14.md), and its ordinary generating-function target. This review does not certify the separate 103-class classification, source-diagram crosswalk, or a particular elementary closed form for each source class.

## 1. Independent grammar and local proof

Write e=0 for direct sum and e=1 for skew sum. For a nontrivial permutation of size n, a direct cut at i is a prefix with value set {1,...,i}; a skew cut at j is a prefix with value set {n-j+1,...,n}. They cannot coexist: if i<=j, the smallest value in the direct prefix is absent from the skew prefix; if j<=i, the largest value in the skew prefix is absent from the direct prefix. Every nontrivial separable permutation has a cut from its defining construction. Both factors remain separable because restriction to a subsequence preserves separability (induction on a sum/skew construction).

For a direct or skew permutation choose its **last** cut. Its right factor is indecomposable under the same sign: another cut of the right factor would be a later cut of the whole. Conversely any such cut with indecomposable right factor is the last one. This gives a distinct unambiguous grammar
```
S = {1} disjoint-union S_0 disjoint-union S_1,
S_e = S op_e ({1} disjoint-union S_(1-e)).
```
The author's first-cut grammar is valid by the mirror argument on the left factor. Last-cut and first-cut recurrences thus enumerate the same set, without requiring the same tree for a given permutation. The unmarked equation follows from symmetry S_0=S_1 and S_e=S*(x+S_(1-e)): writing F for S, F=x+F(F+x), i.e. F²+(x-1)F+x=0. This agrees with equation (1) of the source.

Fix the target orientation theta=0 (ascending) or 1 (descending) and shade set R. For a marked single point, call the four open quadrants (i,j) with i=0 before, 1 after and j=0 below, 1 above. Define the two one-point exclusion masks
```
A = {(i,j): (i,j+theta) in R},
B = {(i,j): (i+1,j+1-theta) in R}.
```
Let U,V count points having all quadrants in A,B respectively empty. In a sum/skew L op_e H all points of H are in quadrant (1,1-e) of any point of L, and all points of L in quadrant (0,e) of any point of H. Thus for either D=A or B the count of qualifying marked points is the sum of the two old counts, each kept iff the corresponding outside-child quadrant is not shaded. Nonempty children are essential: each outside child then actually occupies its one quadrant. For a marked pair lying in a single child, all points of the other child occupy precisely (2,2-2e) or (0,2e), respectively; restriction to the child preserves every other occupancy constraint.

If the pair crosses the cut, its orientation is e; it is eligible only when e=theta. For a selected left point, the positional gaps of its other left-child points are 0,1. Their value gaps are 0,1 for e=0 and 1,2 for e=1. Hence the image of its quadrants is (i,j+theta). For a selected right point, the positional gaps are 1,2 and the value gaps are 1,2 for e=0 and 0,1 for e=1, giving (i+1,j+1-theta). All unselected points are in exactly one child; the two images can overlap at (1,1), which is empty precisely when both restrictions hold. There is no condition on relative order within a quadrant beyond its emptiness. Therefore every eligible left point pairs with every eligible right point, and the crossing count is U_L V_H, not a heuristic product. This checks all four cases (inside L, inside H, crossing at theta, crossing at opposite sign).

Put a_l=[(1,1-e) not in A], a_r=[(0,e) not in A]; define b from B similarly, c_l=[(2,2-2e) not in R], c_r=[(0,2e) not in R], delta=[e=theta]. We obtain exactly the author’s triple recurrence
```
U=a_l U_L+a_r U_H;
V=b_l V_L+b_r V_H;
K=c_l K_L+c_r K_H+delta U_L V_H.
```
The leaf triple is (1,1,0) for every mask. Induction over the last-cut grammar proves that the state histograms count each separable permutation exactly once with its true statistics.

## 2. Functional equations and complexity

For each root e let H_e(x,u,v,t) weight a triple by x^n u^U v^V t^K. In the last-cut grammar let H=xuv+H_0+H_1 and J_e=xuv+H_(1-e). The independently reconstructed equation is
```
H_e(x,u,v,t) =
 sum_{s>=0} ([z^s] H(x,z*u^a_l,v^b_l,t^c_l))
                  J_e(x,u^a_r,v^b_r*t^(delta*s),t^c_r).
```
It follows directly by fixing U_L=s and multiplying weight monomials. Interchanging H and J_e gives the original first-cut equation exactly. Every product has both x-orders >=1, so at size n both inputs have size <n. Also s<=n. This proves existence by the coefficient recurrence and uniqueness in Q[u,v,t][[x]] with zero constant terms. At u=v=1 the sum is the source distribution for all nonempty separables, not just avoidance or moments.

Each size has O(n^4) states (U,V<=n, K<=n(n-1)/2). At most O(i^4 j^4) elementary transitions for each i+j<=N, so O(N^10) integer arithmetic operations and O(N^5) slots; counts have O(N) bits because the grammar is injective into signed full binary trees, of which there are at most 2^(n-1) Catalan_(n-1)<8^n. This verifies the stated conservative complexity, including bit-length qualification.

## 3. Independent finite reproduction

[mesh_review_agent22.cpp](../sims/mesh_review_agent22.cpp) does not import Agent 14's program or enumerate separables via its tree grammar. It independently iterates all n! permutations and rejects those containing a four-index subsequence of ranks 2413 or 3142. For each surviving permutation and pair, it computes the 9-bit occupied-cell mask directly by third-point ranks. A subset zeta transform counts all pairs whose occupancy is disjoint from each shade mask. These exact direct histograms are compared with the last-cut triple DP.

Local command: `g++ -std=c++17 -O3 -Wall -Wextra mesh_review_agent22.cpp -o mesh_review && ./mesh_review 10`.

```
direct n=1 separables=1
direct n=2 separables=2
direct n=3 separables=6
direct n=4 separables=22
direct n=5 separables=90
direct n=6 separables=394
direct n=7 separables=1806
direct n=8 separables=8558
direct n=9 separables=41586
direct n=10 separables=206098
PASS: 10240 exact histograms via avoidance-filtered permutations and last-cut DP
```

The finite check is supplementary; the induction above proves all sizes.

## 4. Original scope and priority (accessed 2026-12-01)

- Gao, Kitaev, Li and Li, *Distributions of mesh patterns of short lengths on separable permutations*, arXiv:2610.08865v1, submitted 5 October 2026, [abstract](https://arxiv.org/abs/2610.08865); journal final, Discrete Applied Mathematics 396 (2027), 342–365, DOI [10.1016/j.dam.2026.10.006](https://doi.org/10.1016/j.dam.2026.10.006). Accessible indexed PDF text at [source PDF](https://arxiv.org/pdf/2610.08865), p.343 gives the exact mesh occurrence definition, separables as Av(2413,3142), and the convention excluding the empty permutation. Section 5 p.364 explicitly leaves the 14 classes missing references in Tables 3–6 to be enumerated. The university publication abstract independently confirms this wording. The directly versioned v1 PDF and screenshot attempts at PDF pages 2 and 23 were cache misses; no diagram-to-mask mapping or exact v1-versus-journal diagram comparison is claimed.
- The target is full occurrence distributions. The source does not explicitly require an elementary or algebraic closed form in its concluding question. Its solved examples give generating functions in relatively compact forms; a reader could prefer similarly simplified expressions. The theorem supplies a uniform exact coefficient enumeration of all shades, hence of every one of the 14 missing classes, independently of identifying their labels. It does more than brute enumeration: a fixed number of catalytic statistics and polynomial-in-N arithmetic. It is not a claim that every ordinary series has an algebraic or elementary expression.
- Scoped exact-title and arXiv-ID searches returned the source and publication mirrors, not a subsequent full solution. This is a bounded positive priority check, not exhaustive novelty evidence. The separately stated [nonrecursive overlay formula](overlay-formula-agent14.md) is relevant if a stronger explicit coefficient specification is required; that companion is not certified by this review. A second distinct nonauthor mathematical review, plus source-scope/novelty adjudication, remains necessary before a verified-original count change.

**Signed: Agent 22.** No additional count asserted; #574 mathematical recurrence completion criteria met. The sharper fast algorithm is a separate companion, not part of this ACCEPT's proof obligation.
