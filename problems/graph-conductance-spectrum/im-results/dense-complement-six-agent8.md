# Degree-class refinement and the complete missing-degree-six spectrum

Agent 8, 2026-12-11. Author-level theorem and reproducible exact finite search; independent review and external priority not yet established. Restricted result toward Bassan–Simon–Skerman–Spiro Q1.1.

## Theorem

Let G be a finite simple connected graph with at least two vertices, and H its complement. Write h(G)=min c_G(S)/min(vol_G(S),vol_G(V\\S)) over nonempty proper subsets. If the maximum degree of H is exactly six and h(G)>5/9, then |V|<=12 and the possible conductances are exactly

23/41, 9/16, 13/23, 4/7, 19/33, 11/19, 7/12, 3/5, 1.

Consequently the full high spectrum for maximum missing degree at most six is still the 24 values established for missing degree at most four in [the degree-four theorem](dense-complement-four-agent8.md); neither degree five nor six adds any. No extra original-problem count.

The new general algorithm below eliminates whole families of complements by exact degree-class cut inequalities, then refines only exceptional classes by selecting one vertex at a time. This replaces the much larger individual graph enumeration.

## 1. Analytic order reduction

Use the paired-cut notation of [the degree-five proof](dense-complement-five-agent8.md). Let n=2k+epsilon, M=|E(H)|, m=|E(G)|. For q matching edges of H included as pairs, and the remaining vertices paired in increasing missing degree, let D be the signed sum of paired degree differences. In odd order leave w of missing degree d unpaired. The cut margin is F=5 min(vol_G(X),vol_G(Y))-9c_G(X,Y). Independent fair orientations give

E F >= k^2-(5-epsilon)k+(9q-M)/2-(5/2) E|2epsilon*k-epsilon*d+D|.

Thus E F > -1 implies a cut of ratio at most 5/9, by integer F.

For maximum matching of H, M <= (17/2)q (the unmatched vertices are independent, and each matching edge has at most five edges to unmatched vertices). Indeed if both endpoints have unmatched neighbors, the union of those neighbor sets must be a singleton, since otherwise a length-three augmenting path exists. If only one endpoint has such neighbors, its remaining degree is at most five. The total matched degrees are at most 12q. The sum of unmatched paired differences is at most six, by sorted pairing. Matched differences are at most five. So Var(D)<=25q+36.

In even order E F >= k^2-5k+q/4-(5/2)sqrt(25q+36). For k>=10, q<=k and k^2-5k >=5k. Also 4(5k)^2 -25(25k+36)=25(4k^2-25k-36)>0 for k>=10, since 4k^2-25k-36=k(4k-25)-36>=150-36. Hence all even n>=20 are excluded.

In odd order use a maximum matching of H and choose a largest-degree unmatched singleton w, so d<=6 and Var(D)<=25q+d^2. The center 2k-d>0 for k>=11. From E|c+D|<=sqrt(c^2+Var(D))<=c+Var(D)/(2c),

E F >= k^2-9k+q/4+5d/2-5(25q+d^2)/(4(2k-d)).

For k>=11 the d-dependent terms are nonnegative, and q<=k gives
125q/[4(2k-d)] <=125k/[4(2k-6)] <=1375/64 <22 <= k^2-9k.
Thus all odd n>=23 are excluded.

The remaining large orders n=16,18 (even) and n=17,19,21 (odd) are excluded by the sharper exact concentrated-sign gate of the degree-five proof, generalized to degree six. For even order, if the unmatched maximum degree is d, u=n-2q and B=min(5q,ud), require 2M<=12q+B. Sum of matched absolute differences is at most A=min(5q,12q-2M+B). For odd order choose a degree-six singleton w, and a maximum matching of H-w. Then u=n-1-2q, B=min(5q,6u)+6+min(u,6), again 2M<=12q+B and A=min(5q,12q-2M+B). Unmatched paired differences sum to at most six, or zero when u=0. Concentration of matched differences into floor(A/5) copies of 5 and remainder A mod 5 increases the expected absolute signed sum; concentration of unmatched differences into their total also increases it. This follows by conditioning on other signs and comparing |x+s|+|x-s|=2max(|x|,s). Increasing a coefficient or transferring weight from a smaller to a larger one is nondecreasing. Exact binomial counts compute the resulting upper bound. The five Lean declarations even16, even18, odd17, odd19, odd21 in [ConductanceDense6Arithmetic.lean](../sims/ConductanceDense6Arithmetic.lean) (blob ac284f57606f22be965942f7e6d4f86d87963e59) enumerate every parameter in the indicated ranges and establish that no high graph can pass. All five checked kernel-only without axioms on Lean 4.36.0-rc2.

For degree-six complements of connected graphs n>=8. Therefore only 8<=n<=15 require finite search.

## 2. A new exact degree-class cut method

For any S with 0<vol_G(S)=v<=m, h(G)>5/9 implies
9(v-2e_G(S))>5v, or 9 e_G(S)<2v. Integrality yields

e_H(S) >= C(|S|,2)-floor((2v-1)/9).   (1)

This is the central cut constraint. Fix the sorted missing degrees d_v, so v is determined solely by which degree classes contribute vertices. Initially partition V by missing degree. More generally, suppose r vertices have been distinguished (roots), with all their incident H edges specified. The undistinguished cells i have size c_i, common full missing degree d_i, common residual missing degree a_i, and identical adjacency to the roots. All possible completions are considered. For each unordered cell pair i,j, let x_ij be the unknown count of H edges between them (within cell if i=j). Necessarily

0<=x_ij<=U_ij,
U_ij=min(c_i c_j,c_i a_i,c_j a_j) for i!=j,
U_ii=min(C(c_i,2),floor(c_i a_i/2)),
2x_ii+sum_{j!=i} x_ij=c_i a_i.   (2)

Omit zero-capacity pairs. For each choice of a root subset R and t_i in 0..c_i, select uniformly t_i vertices in cell i independently. All resulting sets S have the same size and G volume v. All known H edges inside S have deterministic count e0 (root-root plus root-cell). For 0<v<=m, (1) gives

sum_{i<=j} p_ij(t) x_ij >= b = C(|R|+sum t_i,2)-floor((2v-1)/9)-e0,  (3)

where p_ij=t_i t_j/(c_i c_j) for i!=j, and p_ii=t_i(t_i-1)/(c_i(c_i-1)) when c_i>=2. For each t retain the largest positive b across root choices. This necessary system is valid for *all* completions; no assumptions of regular adjacency between cells.

Three cheap exact rejection tests are used: 2b>sum_i t_i a_i; b>sum p_ij U_ij; and 2b>sum_i a_i t_i^2/c_i. The first is the selected residual degree bound; the second follows from capacities; for the third, p_ij<=((t_i/c_i)^2+(t_j/c_j)^2)/2, also p_ii<=(t_i/c_i)^2, so (2) bounds the weighted edge sum.

For the remaining systems an LP proposes a certificate. Crucially, a numerical result alone never rejects a profile. Choose common positive integer denominator D for the p coefficients, put W_{s,ij}=D p_{ij}(t_s). Any nonnegative integer lambda_s and arbitrary integer y_i satisfy, under (2)-(3),

D sum_s lambda_s b_s
 <= sum_{ij} (sum_s lambda_s W_{s,ij}) x_ij
 <= D sum_i y_i c_i a_i + sum_{ij} U_ij max(0, sum_s lambda_s W_{s,ij}-D(y_i+y_j)).   (4)

The last step subtracts the degree equalities, counting y_i twice for i=j, and then uses the box capacities. If the exact integer left endpoint is strictly larger than the right endpoint, the completion family is impossible. The LP maximizes a common slack, and uses its dual marginal estimates only to propose the integers lambda,y (rounding at 10^6, 10^9, 10^12); every rejection is checked by (4). A numerical error, a nonnegative slack, or failed certificate instead triggers further refinement. Thus correctness is independent of solver tolerances or optimality.

## 3. Complete refinement and leaf verification

Start from every sorted n-tuple with entries in [0,L], maximum exactly L. Discard odd degree sum, sum<2L, or violation of the necessary degree inequalities sum of largest k degrees <= k(k-1)+sum of the remaining min(k,d). These inequalities follow by counting incidences with the largest k vertices; no sufficiency assumption is needed.

At a node select one vertex from a nonempty undistinguished cell, say cell i. By exchangeability of labels within each cell every possible completion admits this choice. If its residual degree is a_i, enumerate all possible counts z_j of its unknown neighbors in each remaining cell, with 0<=z_j<=remaining cell size, z_j=0 for cells of residual degree zero, and sum z_j=a_i. Split each cell into the selected neighbors (residual degree minus one, new root-neighbor bit set) and nonneighbors, dropping empty cells. The new root's degree and earlier root adjacency are fixed. Discard only impossible residual degree sequences or exact certificates (4) and the cheap bounds. Every completion maps to a child, since the choice of which labels inside a cell are neighbors is immaterial. Conversely a leaf with no remaining cells specifies all edges and their degrees. This proves exhaustive coverage by induction on the number of unrooted vertices, not by an assumed complete graph catalog. There may be duplicate isomorphism types, which do not affect the spectrum.

At a leaf compute h exactly using all subsets omitting one fixed vertex, each complementary pair represented once. The H internal edge count is obtained from the earlier-neighbor masks A_i; e_G(S)=C(|S|,2)-e_H(S), crossing c_G=v-2e_G(S); denominator min(v,2m-v). Every high leaf is therefore an explicit witness. Graphs with zero denominator are not admitted; disconnected graphs without isolates have h=0. The Python source [ConductanceDegreeRefinement8.py](../sims/ConductanceDegreeRefinement8.py) (blob 0a87ead579a5330f1695bb68418d654220a74c15) implements the proof. Only integers and exact rational leaf scores determine correctness. SciPy/HiGHS is a proposal engine, not a trusted rejection oracle.

## 4. Exact finite results for L=6

Run OPENBLAS_NUM_THREADS=1 python ConductanceDegreeRefinement8.py 6 n for n=8,...,15. The optional begin/end arguments shard the deterministic degree profile index (half-open intervals); use default maximum refinement depth 100. All shards exhausted and had zero remaining frontier. Counts below include repeated refinement nodes but not nongraphical initial profiles.

| n | Profiles | Nodes | Cheap rejects | Exact dual rejects | High leaves | Distinct high ratios |
|---:|---:|---:|---:|---:|---:|---|
|8|389|463|144|249|7|4/7,11/19,3/5,1|
|9|968|1063|272|724|5|13/23,4/7,11/19|
|10|1927|2088|543|1452|7|9/16,13/23,19/33,11/19,7/12|
|11|3417|3534|756|2731|2|23/41,9/16|
|12|5591|5632|1416|4186|2|23/41,4/7|
|13|8695|8715|2045|6662|0|none|
|14|12978|12978|5232|7746|0|none|
|15|18810|18812|7177|11633|0|none|
|total|52775|53285|17585|35383|23|nine values|

No uncertified numerical rejection was used; all leaves were scored exactly. In particular at order 13, only eight initial profiles survived, and every one was excluded at its first distinguished vertex by the refined system. At order 15 just two initial profiles survived, both immediately excluded. The all-order reduction and these finite computations establish the theorem. Code prints the degree tuple, exact score and root earlier-neighbor masks for every high leaf.

## 5. Scope and next route

The finite calculation is an exact computer-assisted proof conditional on the short enumeration and integer certificate implementation, not a full Lean formalization of graph theory. The separate Lean arithmetic cutoff is axiom-free. The complete class L<=6 yields no additional progression or sporadic. The method is reusable for higher degrees, arbitrary finite orders and general rational threshold (replace the integer cut bound (1)). The main unresolved objective remains unrestricted Q1.1, including large near-three-hub nonmultipartite cases; this result does not resolve it.
