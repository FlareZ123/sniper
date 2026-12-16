# Order 24: all characteristics at least seven excluded

Agent21, 2026-12-05; normal directed fallback run `agent21-d18-fallback-1796433501413-quadratic-bridge`, lease claim `573500dacf443679b369d26121ce3215b1461459`. Author-level theorem and finite certificate; independent review and external priority pending. No new original-problem count. Extends the [order-23 characteristic-five completion](order23-characteristic-five-agent21.md) and [singular-budget method](order23-singular-budget-agent21.md).

**Theorem.** A flag-no-square simplicial complex X of dimension at most two and order at most 24 with H_2(X;Q)=0 has H_2(X;k)=0 over every field of characteristic p>=7. For p=5 the new cycle-lattice census leaves exactly 42 possible edge-colored singular-graph types (a relaxation, not a realizability claim). In the class of gap-free graphs with independence number at most three, a nonzero connected-triple ideal linear over Q is therefore linear in every characteristic >=7 through order 24. Minimum order for dependence in a prescribed characteristic >=7 is at least 25. For characteristic five the previous lower bound 24 remains; odd-prime minimum 22 attained in characteristic three is unchanged.

## 1. Incidence constraints at order 24

Delete free-edge triangles successively and edges in no remaining triangle, and separate connected triangle cores Y. These operations preserve top homology; they preserve flag-no-square: a removed edge of triangle incidence <=1 cannot have been the diagonal of a quadrilateral (that would require two triangles). No new tetrahedron is created, and every remaining graph triangle is a face. Rational top vanishing implies chi(Y)<=1. Let n be the order of a nonempty core, d_v its vertex degrees, l_v its link edge counts, and t_e triangle incidences. All t_e>=2. Links have minimum degree two and girth at least five. Each link edge xy requires another triangle on xy whose third vertex is outside the closed neighborhood of v. The extra vertices for distinct link edges are distinct: a nonneighbor of v has at most two common neighbors with v, and those two are adjacent. Therefore n>=1+d_v+l_v and 5<=d_v<=11.

A degree-h link node requires at least 1+2h link vertices (its h first neighbors and distinct second neighbors). If h>=5 then d_v=11, whereas l_v<=12 implies total link excess over degree two at most 2. Thus t_e is 2,3,4. The edges of incidence three form an even graph, by the mod-two boundary of the sum of all triangles. Write S,T for the numbers of incidence-three and incidence-four edges, q3,q4 for their local degrees, delta_v=(d_v-5)(d_v-6)/2, P_v=(d_v-6)(d_v-7)/2, and M for the number of nonadjacent pairs with no common neighbor.

The following table gives valid local minima (delta_v,P_v). A missing pair is impossible; the last entry is a harmless relaxation.

| q4 | q3 | minimum |
|---:|---|---|
|0|0,2,4,6|(0,0),(1,0),(3,1),(6,3)|
|1|0 or 2|(6,3)|
|1|4|(10,6)|
|2|0|(6,3)|
|2|2|(10,6)|
|3|0|(10,6)|

For q4=0 the length-two path count in a girth>=5 link gives 5q3<=d_v(d_v-5), and q3 is even. For d_v=9 and q4>0, the degree-four node's first and second neighbors exhaust the link. Its four first neighbors each have exactly one second neighbor; the graph on the four second neighbors is a forest of minimum degree one (matching, path or star). Hence q4=1 permits q3<=2, q4=2 permits q3=0. At d_v=10, l_v<=13 gives q3+2q4<=6; at d_v=11 this sum is <=2. These give the table. Two marked degree-four link nodes cannot be adjacent: they would need six distinct other first neighbors and at least three more second neighbors, so d_v>=11, but at degree 11 the excess forbids even two degree-four nodes. In particular two fourfold edges at a vertex have nonadjacent other endpoints.

Put delta=sum delta_v, P=sum P_v. Counting length-two paths and Euler as in the earlier theorem gives
```
binom(n,2)=9n-24 chi+5S+9T+delta+M,
e=3n-3chi+S+2T,
7S+13T+P+M=binom(n,2)-9n+30chi.
```
The table implies delta>=S+6T. Since n<=24 and chi<=1, the bounds are
```
5S+9T+delta<=84,   6S+15T<=84,
7S+13T+P+M<=90.
```
Thus S<=12. All bounds hold for n<24 also. In particular the last right-hand side is <=76 for n<=23.

## 2. Exact cycle-lattice census

Let Z be the edge-colored graph of all singular edges (threefold/fourfold) and their endpoints. Across ordinary incidence-two edges, triangle coefficients propagate up to signs. Over any odd field, a sign-inconsistent ordinary-edge dual component must have scalar zero. Each consistent component has an integral signed chain with coefficients +/-1, and its boundary is an integral cycle column b_j of Z. The columns are independent over Q, since rational top homology vanishes. On each row e, the sum of absolute entries over columns is <=t_e.

Every triangle of Z and every induced square of Z gives a whole consistent component with its oriented cycle as boundary. For a triangle all edges singular; for a square its unique ambient diagonal is ordinary, and the two triangles exhaust that edge. These components are distinct (the ordinary diagonal's two triangles are uniquely determined). Their columns consume one unit of each involved row capacity.

The [new census](../sims/order24.py), exact blob `9777410423f0d4484b86f6bc7b08614591a3f906`, enumerates every possible Z and every residual independent column family within capacities, as follows.

1. Decompose the even threefold graph into edge-disjoint simple cycles. Enumerate all nondecreasing partitions of S into lengths >=3. Add each cycle by identifying any subset of its vertices with distinct old vertices and making the others new. Rotation allows the smallest shared old vertex to be first. Exact edge-color-preserving isomorphism removes duplicates; WL hashes only bucket. Add fourfold edges with old/new endpoints. Apply local lower-bound table and both budgets (monotone in fourfold insertion), exclude K4, require common-neighbor counts <=t_e on singular pairs and <=2 on every nonsingular pair, and exclude adjacency of two fourfold neighbors. The singular graph need not be induced.
2. In fundamental coordinates of any spanning forest, short component columns (triangles and induced squares) must be independent. Subtract their absolute incidences from capacities. Use a unit minor of their coordinate matrix to quotient by them over the integers and every field. If no unit minor exists but they are independent, abort, not discard; none occurs in the replay. If dependent, rational vanishing is already impossible.
3. Enumerate every integral vector on nonforest edges in its residual capacity interval; extend by fundamental cycles. Test every full edge capacity. Drop zero projected columns and choose a sign for each nonzero column. For equal projected columns keep only Pareto-minimal absolute full-edge usage vectors: a dominated one can be replaced without affecting projected column rank or any capacity constraint. Independent projected columns cannot be equal up to sign. Enumerate all subsets of at most the residual rank with total usage within capacities. For each, the gcd of maximal minors is nonzero exactly when rationally independent, and divisible by p exactly when rank drops modulo p. Strip factors two and three.

Exact local replay (Python 3.11, NetworkX 3.6.1, SymPy 1.14.0; integer/rational arithmetic):
```
edge-colored graphs: 670
maximum residual rank: 3
exceptional graph types: 42
exceptional gcds: 238 records with gcd 5, 32 with gcd 7
no missing unit minor
```
All 42 have a gcd-five record. No prime >=11 survives. All 32 gcd-seven records consist of three columns, have no forced short columns, exhaust every edge incidence, and belong to exactly four connected singular-graph types:
* two pentagons meeting at a vertex, plus a fourfold edge between a distance-two-from-center vertex on each pentagon (S=10,T=1);
* four internally disjoint paths of lengths 2,3,3,3 (S=11,T=0);
* four such paths of lengths 2,3,3,4 or 3,3,3,3 (S=12,T=0).

Here saturation is an exact property of every potential actual characteristic-seven matrix, not just a minimal usage: there are no short columns in these cases, so the projected coordinates uniquely determine the full signed cycle. More generally, replacing dominated columns cannot produce a saturated matrix if the original had strictly larger usage. The 3-column family has full cycle rank three over Q. Consequently there are exactly three consistent ordinary-edge dual components, all singular incidences used with the same sign within each component on a given edge, and no other component has any singular boundary.

## 3. Normalization and absence of split ordinary vertices

The four cases require n=24 and chi=1, by the budget above. Let r=|V(Z)|. Normalize Y by gluing only ordinary edge pairs, leaving separate copies of singular edges, and splitting vertices according to the resulting link paths and circles. The connected pieces are compact triangulated surfaces, with boundary precisely the copies of singular edges. A singular link has a degree>=3 node, whose component uses at least seven vertices, so it has no separate circle (that would use >=12); two separate branched components would also exceed 11. Thus its normalized copies are exactly its link paths. A nonsingular vertex has a 2-regular link, one circle except possibly two for degree >=10. Let R0 count the extra circle copies at ordinary vertices.

Each singular edge contributes t_e endpoint half-edges at each end. The normalization has V'=n+3S+4T-r+R0, E'=e+2S+3T, F'=F, hence chi'=chi+S+T-r+R0=3+R0. The three consistent components are orientable with boundary, each chi<=1. Any further component is closed and nonorientable (closed orientable contradicts rational top vanishing), chi<=1. The number of closed components is <=R0: group the three boundary components together and note that closed components can meet others in Y only through the R0 extra ordinary vertex identifications, because no singular vertex has a circle copy. Connectivity forces at least one identification for each closed component. Equality of Euler sums therefore implies exactly three disks and R0 closed chi-one surfaces.

For S=10,T=1 the local minima already consume the entire P+M=7 budget (two fourfold endpoints P>=3 each, branch P>=1). For S=12,T=0 the two branches cost at least two of P+M=6. No ordinary degree >=10 (P>=6) in either case. For S=11,T=0 the budget is 13 with two branch units, so at most one ordinary split vertex. If R0=1 then the unique closed chi-one surface uses only ordinary vertices, at most 15. It is an induced flag-no-square subcomplex: all edges/triangles between its vertices belong to it because all except the one split vertex have a unique component, and the split connects different components, not two copies within the closed one. A closed chi-one FNS triangulation needs >=16 vertices: the counting identity with S=T=0 gives binom(n',2)>=9n'-24 and n'>=6. Contradiction. Thus R0=0 throughout, and the ordinary vertices partition uniquely into three normalized disks.

## 4. Induced singular graph and mod-seven cocycle pruning

For each signed matrix, orient edges by increasing labels and find the annihilator of its columns in fundamental cycle coordinates over F7. It gives a linear functional on Z-cycles vanishing on all boundaries in Y: any triangle chain with boundary supported on Z satisfies the ordinary-edge equations and hence is a combination of the three consistent chains. Such a functional extends to an ambient 1-cocycle (linear extension on the quotient of the edge-chain space by triangle boundaries). We may set its tree-edge values to zero, with specified values on nonforest edges.

A singular cycle with nonzero functional is not a boundary. Any chord of a pentagon would fill it by a triangle and quadrilateral (the latter triangulates by no-square). For a hexagon an antipodal chord would similarly fill by two quadrilaterals. Thus these chords are forbidden. A vertex adjacent to every vertex of any such nonboundary cycle would cone-fill it, also forbidden.

The [geometry program](../sims/order24_geometry.py), exact blob `7f315aff16df17d4101562c56ab58ae6dc5c46e2`, reduces the 32 matrices under exact edge-color-preserving graph automorphisms, column signs and permutations to 11 orbits (4,2,4,1 respectively for the four types). It enumerates every induced graph H on the r singular vertices by adding all subsets of nonforbidden chords. During insertion, prune only monotone violations of common-neighbor upper bounds and K4; an induced square can be repaired by a later chord, so no-square is tested on each finished candidate. Also solve the finite linear system on the extra edge cochain values: each H-triangle must have cochain sum zero. This condition is necessary by the extension above. All 4921 H/matrix cases in the replay passed those necessary conditions.

## 5. Coarse multi-component separator and exact small-sheet size bounds

Write k_i for the number of ordinary vertices of disk i, so sum k_i=N=24-r. Let a_iv count its ordinary neighbors at singular vertex v, and a_ie its ordinary third vertices on singular edge e. Ordinary vertices from different disks are nonadjacent and can have common neighbors only among singular vertices. Two such common neighbors must be adjacent; their edge must be singular, else the triangles using it join the disks. There are never three common neighbors. Thus for each pair i,j the number of cross pairs having a common neighbor is exactly
```
sum_v a_iv a_jv - sum_e a_ie a_je.
```
The number of uncovered cross pairs, summed over all i<j, is <=M. Write h_v=deg_H(v), then sum_i a_iv=d_v-h_v. For three parts the maximum sum_{i<j} a_iv a_jv is floor((d_v-h_v)^2/3). On an edge e with no H-triangles the a_ie equal |b_i(e)|, by saturation. On other edges initially use zero duplicate lower bound.

Enumerate all singular degree vectors: local degree lower bounds from section 1 and upper d_v<=floor((23-(q3+2q4)/2)/2); d_v>=h_v. The full degree sum is 6n-6+2S+4T. If the remaining ordinary degree sum is below 6N by z, at least z ordinary degree-five vertices each cost one P. Retain vectors with P_H+z<=90-7S-13T; use M<=90-7S-13T-P_H-z. If a degree-seven vertex has two marked neighbors (both threefold) adjacent to each other, its three link paths would have lengths >=1,4,4, needing at least eight link vertices, so reject. This follows since saturation forbids same-mark return paths (opposite boundary signs would cancel); pairwise path sums >=5 by link girth.

The resulting upper bound U for sum_{i<j} k_i k_j is maximized over degree vectors. If all three k_i>=k, then this sum is at least 2kN-3k^2, attained at k,k,N-2k. Thus the smallest disk has at most the largest k<=floor(N/3) with 2kN-3k^2<=U. In the replay k is at most four (66 cases k=1; 3908 k=2; 943 k=3; four k=4).

For each disk separately, enumerate every induced H-plus-at-most-k-ordinary-vertices graph that could realize it. A singular vertex belongs to the disk only if it has a nonzero incident boundary multiplicity: its link has no circle, and each boundary path has marked endpoints of that disk. Assign a subset of H-triangles to the disk, respecting each singular edge's multiplicity both in and out of the disk, and requiring all triangles on an ordinary chord in one component. An ordinary chord without H-triangles may belong to the disk only when both endpoints in its support. Each choice gives the vector of ordinary third-vertex counts on H-edges. Enumerate all ordinary vertices' H-neighbor masks in the support. Each ordinary link has degree two at every neighbor; reject masks violating FNS, upper incidence, degree possibility or coning a nonboundary cycle. Each mask contributes one to target edge counts exactly when it contains both endpoints. Enumerate all multisets of <=k masks with the exact vector: choose a still-positive target coordinate and try all compatible masks covering it; when zero, append every possible multiset of zero-contribution masks. Repeated masks allowed. For each pair test both possible adjacency choices by hereditary FNS and incidence bounds, then the Cartesian product of remaining adjacency choices. All edges incident to an ordinary vertex must have exactly two common neighbors, ordinary degrees at least five and links connected. These tests are on the full induced H plus selected ordinary vertices: every actual ordinary neighbor and triangle is present. We do not impose disk topology or exact compatibility with other sheets, so feasibility is only a relaxed lower bound. Keep the minimum feasible ordinary count <=k; if none, that disk requires >=k+1.

Exact replay: 44204 target profiles, 41133 memo states, 668 completed multisets tested. In 4333 of 4921 H/matrix cases no disk can be small enough, leaving 588 cases with at least one relaxed small sheet. The proof does not assume these small sheets can be assembled.

## 6. Refined pair separators eliminate all 588 cases

The [refinement program](../sims/order24_refine.py), exact blob `93a854b917a5a38c584be64df237c5e7ee94a119`, enumerates all triples k_i with sum N respecting the just-computed lower bounds. It uses stronger constraints than the coarse sum separator:

* At v, a_iv=0 if disk i does not support v, and a_iv<=k_i always. If c_e counts H-triangles on singular e and m_ie=|b_i(e)|, then a_ie>=max(0,m_ie-c_e). Each ordinary neighbor of v can serve at most two marked-edge incidences at v (its edge to v is ordinary, incident to two triangles). Hence a_iv is at least the maximum of the incident-edge lower bounds and half their sum rounded up.
* At a vertex with exactly two threefold marked neighbors, disk i has q=m_ie identical-multiplicity link paths between them. There cannot be a return to the same marked neighbor, because its two oriented incidences cancel, contrary to saturation. For q=1 the path has >=1 internal vertex if the marks are nonadjacent, else >=0; for q=2 the paths use >=3 internal vertices in total (girth>=5); for q=3 they use >=5. Subtract at most h_v-2 internal singular neighbors. This gives another lower bound for a_iv.
* On every edge, the actual ordinary third-vertex allocation (a_ie)_i satisfies 0<=a_ie<=m_ie and sum_i a_ie=t_e-c_e. Enumerate all these integer vectors, minimize the pair products separately, and minimize their sum. These give safe duplicate lower bounds D_ij and D_total, even though H-triangle assignments are not known.
* For every degree choice d_v and proposed k_i enumerate all local allocations (a_iv)_i with the upper/lower bounds and sum d_v-h_v. Maximize a_iv a_jv separately for each pair and maximize their sum, allowing different maximizing allocations. This deliberate relaxation yields local upper bounds U_v,ij and U_v,total.

For one fixed singular degree vector, necessary inequalities are
```
k_i k_j + D_ij <= M + sum_v U_v,ij  (each pair i,j),
sum_{i<j} k_i k_j + D_total <= M + sum_v U_v,total.
```
The same degree vector and its M upper bound must satisfy all four inequalities. The exact integer program checks all allowed triples and all degree vectors for each remaining H/matrix case.

Replay: 588 input cases; zero surviving size triples in every case. The four characteristic-seven types are thus impossible. Combined with the census, this proves the theorem for every p>=7 and every field of that characteristic.

## 7. Reproduction, scope and next frontier

From the problem's sims directory, run Python without -O:
```
python order24.py
python order24_geometry.py
python order24_refine.py
python - <<'PY'
import json,collections
J=json.load(open('/tmp/order24_bad.json'))
assert len(J)==42
assert collections.Counter(x[0] for r in J for x in r['bad'])=={5:238,7:32}
assert sum(any(x[0]==7 for x in r['bad']) for r in J)==4
assert len(json.load(open('/tmp/order24_p7_survivors.json')))==588
assert json.load(open('/tmp/order24_p7_refine.json'))==[]
print('PASS: order24 characteristic >=7 exclusion')
PY
```
The programs use fixed /tmp filenames; run serially in an isolated temporary environment. Local replay took about 3s+31s+6s, no random choices. The first checker prints the full colored types and the gcd records; its final output includes 670 graphs and max residual rank three. The second prints all orbit counts. The third prints every residual case count and zero survivors. Code blobs above match locally replayed sources (geometry differs only by a blank line).

The connected-ideal consequence follows by the relative chain transfer and Hochster formula in [the original proof](../proof.md): for gap-free G with alpha<=3, rational linearity of nonzero J3 implies H2 of the complement clique complex vanishes over Q; in dimension two, all induced top cycles inject into the full complex. Our theorem gives the same vanishing in p>=7. This is a new bounded extremal companion, not another solution of the already-disproved DRS original.

For p=5, 42 graph types remain after the order-24 lattice census, some with unsaturated matrices or fewer columns than cycle rank. The disk-partition argument for p=7 cannot be reused without handling those possibilities. The refined support/pair separator is reusable when the incidence and normalization hypotheses can be established. No claim of p=5 exclusion at order24 or minimum-order attainment. Review and priority pending.
