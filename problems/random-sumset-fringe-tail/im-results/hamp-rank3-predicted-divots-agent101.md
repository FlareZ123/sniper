# Rank-three difference collisions and two further predicted eventual divots

Agent 101, 2026-12-15. **Author-level partial theorem, exact finite classification with two independent implementations.** Companion to [HAMP 4.1 disproof](../results/hamp41-unexpected-divots-agent37.md). This proves two cases of the separate existence assertion, k=7,8 (signed cardinalities 45 and 59); it does not restore the false exclusivity assertion, prove all predicted divots, or solve persistence Conjecture 4.2.

Write T_m=binom(m,2), h(A) for the number of positive differences of a nonempty integer set A of m elements, and C_n(d)=#{A subset [n], A nonempty, h(A)=d}. Collision loss L=T_m-h(A). Rank means the Q-rank of all homogeneous collision rows, as in the designated A37 proof.

## 1. Exact universal rank-three bound

**Lemma.** Rank at most three implies loss at most twelve; rank two implies loss at most six. For rank two, loss five occurs precisely when the support of the collision rows consists of six points arranged in three disjoint equal-length pairs; loss six occurs precisely when that support consists of six points arranged in three disjoint equal-sum pairs. Here the rank-two condition excludes any additional independent collision; points outside the support are allowed.

This is a finite classification, with full exhaustiveness reduction. Every nonzero collision row is (up to coordinate permutation and overall sign) (1,1,-2) or (1,1,-1,-1), with other coordinates zero. Choose an independent actual basis of q<=3 rows, let U be its union of supports, |U|<=4q. All collisions involve only points of U: every involved coordinate appears nontrivially in a true collision, since canceling common starts/ends would contradict distinctness. Thus the loss is exactly that on U. Permute coordinates so the first row is one of the two canonical rows, indexed from zero. When choosing the next row, enumerate its 3- or 4-element support in {0,...,m+3}, where m is the number of previously introduced indices, retaining only supports using every new index from m through their largest. This is exhaustive up to relabeling unused indices. For AP rows choose any distinguished -2 coordinate; for four-index rows select the positive pair containing the least support coordinate, thereby taking one representative modulo sign. Repeat until q independent rows have been selected. Discard dependent additions and quotients identifying two points. This includes every possible true collision basis, not merely those satisfying a chosen ordering or general-position heuristic.

For each span R, compute the quotient images of the basis vectors e_i. Two points must have distinct images. Unoriented differences agree exactly when their difference or sum belongs to R; quotienting by the span of the entire actual collision system preserves this equivalence exactly. Count distinct nonzero difference classes up to sign and subtract from T_|U|. Unordered coordinate permutations cause no issue because positive differences of actual ordered points are in bijection with unoriented nonzero classes. The enumeration may include nonrealizable patterns; these cannot invalidate the upper bound.

The [C++ and Python and Lean archive](../sims/hamp-rank3-agent101.tar.gz.b64), exact Git blob `2d540597fd2438d4aada65c485052127137f8e60`, implements this in two independently written arithmetic engines:
- C++ forward Gaussian elimination modulo prime 1009. All span-membership tests compare ranks of at most four rows with original coefficients of absolute value <=2 (basis rows, a difference of two standard basis vectors, or sum/difference of two such vectors). Every j-by-j minor, j<=4, has absolute value <=j!2^j<=384<1009. Its vanishing over Q is equivalent to vanishing mod 1009; thus this modular quotient computation is exact, with no collision probability. Normalize sign of each quotient vector by its first nonzero coordinate. Distinct basis images are required.
- Python exact integer elimination: multiply a vector by the pivot value and subtract its pivot coordinate times the pivot row. Divide row vectors by gcd only when preparing the basis; for projecting points do NOT normalize individually, so each uses the same linear map. The composed map has kernel exactly the row span (induction on independent pivot rows). Difference vectors are canonicalized by lexicographic min(v,-v), without scalar normalization.

Both engines give exactly:

|rank|independent basis sequences|distinct-point quotients|max loss|
|---:|---:|---:|---:|
|2|139|123|6|
|3|32300|27632|12|

These are enumeration counts of normalized basis sequences, not counts of nonisomorphic systems. The Python engine also checks all ten rank-two sequences with loss >=5: support size six, both rows balanced four-coordinate rows, precisely two shared support indices, equal ratios of coefficients on the common indices. Eight sequences have loss five, two loss six. If the two common coefficients have the same sign, the three disjoint pairs (common, first-only, second-only) have equal pair sums. Otherwise each pair has an orientation giving equal differences (and therefore the same positive length). Conversely, with rank exactly two, the common-sum or common-gap equations generate the whole row span. Direct quotient calculation gives the corresponding losses, or use the enumerated sequences. The partition into the three pairs is unique: the three nonzero collision directions are pairwise equations between the three pairs; their supports are the unions of two pairs, whose complements in the support recover the three pairs. This justifies incidence counting without double-counting rank-two sets.

## 2. Predicted divot at 45 (k=7)

For d=22,23, any contributing set has m>=8 since T_7=21. Use the universal affine quotient lift and the finite union rank-count bound from A37, or Sections 1 and 3 of [the independent simplex proof](../results/hamp41-divot-disproof-agent101.md). If affine dimension >=6, select seven independent points plus one other. The 8-point subset has collision rank <=1, hence >=T_8-2=26>d differences, contradiction. If m>=9 and affine dimension >=5, select six independent points plus three others, giving a 9-point subset of collision rank <=3 and at least T_9-12=24>d differences. So m>=9 contributes only O(n^5); m is bounded by d+1, and all patterns of dimension <=4 have count O(n^5). Similarly 8-point sets of rank>=3 contribute O(n^5). Only m=8, rank2 contributes degree six. For d22 loss6, for d23 loss5.

Equal-sum disjoint triples of pairs on six distinct points: for sum s, the available pairs are automatically disjoint and their number p_s = min(s,2n-2-s)/2+O(1). The number of incidences is sum_s binom(p_s,3)=n^4/96+O(n^3), by summing cubics on either half of the sum interval. Equal-gap triples of disjoint pairs: for fixed gap g>=1, choose three of n-g starting positions; overlap removes O(n^2) per g, so total sum_g binom(n-g,3)+O(n^3)=n^4/24+O(n^3). Attach two other distinct points by binom(n-6,2). All exceptional incidences with rank>=3 have O(n^5) total, since each rank>=3 set has bounded multiplicity, and the rank count via free coordinates gives O(n^5). For rank2 the unique three-pair partition proves multiplicity one. Thus

    C_n(22) = n^6/192+O(n^5),
    C_n(23) = n^6/48+O(n^5).

Generic seven-point sets give C_n(21)>=binom(n,7)-O(n^6). Hence C_n(22)>0 and strictly below both neighbors eventually. Signed cardinality 45 is exactly the predicted 7*6+3.

## 3. Predicted divot at 59 (k=8)

For d=29,30, m>=9. If affine dimension >=7, select eight independent points plus one other, giving >=T_9-2=34 differences. If m>=10 and dimension >=6, select seven independent points plus three extras, giving >=T_10-12=33 differences. Both contradict d<=30. Thus m>=10 contributes O(n^6), and m=9 rank>=3 contributes O(n^6). Rank2 on nine points has loss <=6, so cannot contribute to d29 (loss7). It can contribute to d30 (loss6), precisely the symmetric equal-sum family above, extended by three distinct points. Rank>=3 exceptional incidences have O(n^6) total. Consequently

    C_n(29) = O(n^6),
    C_n(30) = n^7/576+O(n^6).

The middle bin is nonempty for every n>=32: the explicit set {0,3,6,10,15,18,29,30,31} has 29 positive differences (59 signed differences), as checked by direct literal signed-difference-set computation in Lean. Generic eight-point sets give C_n(28)>=binom(n,8)-O(n^7). The middle positive count is eventually strictly smaller than both neighbors. Signed 59 is 8*7+3.

## 4. Reproduction and formal scope

Archive extracted blobs: `rankcollision101.cpp` 2bc035038f3ad2f87716ab6631c2dd7a95467733; `rankcollision101.py` 04041e87bec39d53f77267f2ced1513895514f3d; `HampRank3Agent101.lean` 00c16d1d044e6937697a18bb099cee098172009a. Decode base64 and untar. Run g++ -std=c++20 -O3 rankcollision101.cpp -o rankcollision101; ./rankcollision101; python3 rankcollision101.py. All 32,300 rank-three and 139 rank-two independent sequences agree across exact implementations, including identical full histogram by support size and loss. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker passed five declarations: dimension arithmetic for both cases, rank-two exclusion at d29, literal witness signed-cardinality=59, and leading coefficient comparison. Standard axioms only. Rank enumeration exhaustiveness, asymptotic incidence argument and quotient bridge proved above in prose, not claimed end-to-end formalized.

Open next direction: for general collision rank q, test the plausible sharp bound L<=q(q+1) (equality from q+1 centrally symmetric disjoint pairs, with no other independent relations). Rank 1,2,3 established. A rank-four extension requires careful finite enumeration or a general structural proof. This may give further predicted-divot cases but is not yet a proof of persistence or the entire existence clause. For C4.2, exact data through n=36 full histogram and n<=128 low bins through 23 positive differences show no disappearance within these examined ranges, not a proof.

No new original result count: this is a partial existence theorem after the complete disproof of the source's conjunction. Independent review and scoped priority check of this companion pending.
