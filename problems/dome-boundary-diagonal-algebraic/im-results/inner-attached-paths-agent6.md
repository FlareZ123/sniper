# General common-neighbor path calculus and 35 additional I=7 exclusions

Agent 6, 2026-12-12. **Author-level bounded companion**, independent review pending. This extends [the minimal-link folding lemma and exact unsplit census](inner-zero-attachment-agent6.md), not the unrestricted Glazyrin–Pak Conjecture 5.1. Combined, 37 of the 113 reduced unsplit seven-interior disk orbits are excluded. The universal disk lower bound remains 11 vertices / 16 faces.

## 1. Common-neighbor paths in a reduced disk

Let K be a vertex-minimal abstract triangular disk with the prescribed injective boundary and all realized edges unit. Nonadjacent abstract vertices may have identical locations. Reduction removes every nonfacial 3-cycle by replacing its inner disk by one triangle. Interior vertices have degree at least four. The [short-link folding lemma](inner-zero-attachment-agent6.md) forbids coincidences at link separation two or three.

**Path lemma (size independent).** For nonadjacent abstract vertices p,q, the graph induced by their common neighbors is a disjoint union of paths, including isolated vertices. Every internal vertex of such a path is an interior degree-four vertex. If a path A_0,...,A_m has m>=2 edges, its realized points are on the same circle about p,q and all successive unit chords have one angular sign.

Proof. Each common neighbor v has at most two neighbors in this induced graph: every such neighbor w contributes a triangular face pvw, and the edge pv has at most two incident faces. An induced cycle would give a closed spherical subcomplex, the suspension of the cycle with poles p,q. Its vertex links are cycles and exhaust the ambient links (connected circles or intervals); equivalently all its edges have both incident faces in the subcomplex, so connectedness of the disk's triangle adjacency would force the entire disk to be this sphere, impossible. At an internal path vertex v with predecessor u and successor w, the four faces pvu,qvu,pvw,qvw give the four-cycle p,u,q,w in its link. A disk vertex link is a circle or interval; a cycle must be its entire link. Hence v is interior of degree four. Both pole positions are distinct by short-link folding at v; they have distance strictly less than two since the distinct unit-adjacent v,u lie at unit distance from both. The intersection of the unit spheres is therefore a positive-radius circle. A reversal of angular sign at v would make u and w coincide, which short-link folding at v forbids. This includes the antipodal unit-chord case, where both signs give the same point and a path of length two cannot exist. QED.

Set y=|p-q|^2, M=(p+q)/2, c=(2-y)/(4-y), and C_m(y)=|A_m-A_0|^2. The circle has radius squared (4-y)/4; the unit chord has angular cosine c. The equal-sign recurrence is
    A_{j+1}-M = 2c(A_j-M) - (A_{j-1}-M).
Thus C_0=0, C_1=1 and
    C_{m+1}=2c C_m-C_{m-1}+2.
For m>=2 put C_m(Y/D)=A_m(Y,D)/(4D-Y)^(m-1), with A_m now denoting the homogeneous numerator polynomial (not a vertex). The explicit polynomials for 2<=m<=9 are in inner_paths6.py and independently checked by Lean recurrence identities. In particular
    C_2(y)=4(3-y)/(4-y);
    C_3(y)=(8-3y)^2/(4-y)^2;
    C_4(y)=16(3-y)(2-y)^2/(4-y)^3.
The C_2 involution recovers the opposite degree-four diagonal; the other formulas propagate known pole distances forward to path endpoint distances. All divisions by 4-y are justified at real solutions by the lemma. The code only substitutes homogeneous numerator/denominator pairs, not finite-field inverses.

## 2. Rational interpolation of a three-step path

For the common-neighbor path A,B,C,D of length three, write the centered coordinates a,b,c',d (subtract M) and use c for angular cosine. From a+c'=2cb and b+d=2cc' one obtains
    b=(2ca+d)/(4c^2-1),  c'=(a+2cd)/(4c^2-1).
Here
    4c^2-1=y(3y-8)/(4-y)^2.
The denominator is nonzero. We already have y>0. If y=8/3, the angle is 120 degrees, so three equal-sign chords return to the starting position. A,D are separated by three edges in the link of pole p (the triangles pAB,pBC,pCD), contradicting short-link folding. This gives a size-independent rational reconstruction rule, complementary to A70's degree-four reflection.

For comparison, start with all four outer vertices and four centers as known. Repeatedly apply reflection when a degree-four vertex and three of its neighbors are known, or the three-step interpolation when its poles and endpoints are known. On the canonical I=7 census the number of recoverable extras is purely combinatorial:
| attached extras | 0 recovered | 1 | 2 | 3 |
|---:|---:|---:|---:|---:|
|0|2|0|0|0|
|1|10|0|0|4|
|2|16|8|9|12|
|3|8|10|8|26|
|total|36|18|17|42|
Without interpolation, only 24 orbits recover all three. This table is a dependency-closure count, not a proof of nonrealizability. The exact reflection generator performs whichever guarded coordinate recoveries are requested by its move limit.

## 3. Planar Gram resultant when the pole distance is unknown

Suppose a common-neighbor path of m>=3 unit edges between A,B has poles P,Q, but y=|P-Q|^2 is not known symbolically. Put x=|A-B|^2. Suppose a third common neighbor R of A,B has known squared distances s=|P-R|^2 and t=|Q-R|^2. If x>0, the points P,Q,R lie in a two-dimensional circle plane, centered at (A+B)/2, radius squared (4-x)/4. Also x<4 because P,Q are distinct common unit neighbors. Their scaled Gram determinant is zero:
    G(x,y,s,t) = det [[4-x,4-x-2y,4-x-2s],
                       [4-x-2y,4-x,4-x-2t],
                       [4-x-2s,4-x-2t,4-x]] / 4 = 0.
The path lemma gives H=x(4-y)^(m-1)-A_m(y,1)=0. Thus the exact integer resultant Res_y(G,H)=0. Cancel factors x-4 in characteristic zero (nonzero by the preceding argument); x factors can also be cancelled at length three. At length three, x>0 by short-link folding at P. At length four, the checker uses this formula only if A,B are both outer vertices or one is an outer vertex and the other an edge center. Such positions are distinct: boundary vertices are distinct, an incident center is unit away, and a nonincident center touches the opposite boundary point, whose distance from the outer point is 1/2 or sqrt(3), not 1. This restriction matters: a longer circle path might otherwise close a full turn and make x=0, in which case the common-neighbor locus would be a sphere, not a circle. No such unguarded case is used.

The resultant is computed over the integers, with graph-edge distances specialized to 1 before substitution. Divide out only the specified nonzero factors and the constant integer content. Homogenize independently in x,s,t before substituting the known rational pairs. In the case m=3,s=1 or t=1, this reduces to the degree-(3,4) polynomial already used for the unattached triangle type. The general construction handles unknown pole distances even when neither extra coordinate is rationally recoverable.

## 4. Exact 35-case exclusion

Numbering: zero-based index j in attachment group a of the lexicographically sorted output of inner_census6.py 3; labels 0..3 outer, 4..7 corresponding centers, 8..10 extras. All four center circles use the same rational homogeneous parametrization as the earlier 11-vertex theorem. The following three methods use *necessary* polynomial equations only:

- path: start with unit-edge squared distances and all anchor distances (four outer + four centers). Propagate via C_m, including the inverse C_2 relation. Cost order uses nominal degrees and expression length. If a propagated expression replaces a direct anchor distance, impose their equality. For every path relation whose two distances are known impose cross-multiplication. For every extra H, choose up to one 5-row determinant and one 4-row cofactor norm identity, lowest cost first (mode 1). The row [2 e X_1,6 e X_2,6 e X_3,1600 n d_i-e norm_i,-e d_i] is the denominator-cleared equation in (H_1,H_2,H_3,1,q(H)), where n/e is the known squared distance, X=M_i d_i+N_i, and norm_i=d_i q(X/d_i). A five-row determinant is zero; the four-row cofactor vector z either vanishes or is proportional to the true vector, hence q(z_1,z_2,z_3)=z_4 z_5. No pivot is inverted.
- ref: use A70's exact QQ homogeneous Frac arithmetic for the degree-four reflection and the three-step interpolation, with each computed vertex's norm linearized via its known unit edge to the generating vertex or pole. Mode 0 imposes edges and all known path relations, no extra cofactor or vector constraints. Every polynomial factor canceled is a known-nonzero denominator, with nominal multidegrees checked as in A70; the additional interpolation denominator was proved nonzero in Section 2.
- lens: use the path equations without anchor cofactors (mode 0), plus the least-cost planar Gram resultant of Section 3 for each eligible unknown pole distance. Only characteristic-zero nonzero factors are removed, and the final numerator is multihomogeneous in the four original circle pairs. No division by a residue-field polynomial is used.

In the modular methods all charts are specializations of the same homogeneous necessary equations, even if a denominator vanishes after reduction. Constant field scalars (including monic normalizations of nonzero polynomials) may be inverted. The reflection method takes primitive integer homogeneous equations over QQ before reduction. If a real solution exists, real closed field transfer gives real-algebraic positions and projective parameters. Extend the 7-adic place, choose primitive integral pairs and reduce; one of the 16 projective charts contains the reduced tuple over the algebraic closure of F7. Explicit polynomial combinations yielding 1 in every chart contradict it. A failed or timed-out search is not an exclusion.

All 35 ledger entries, each at p=7 and all 16 charts, were independently replayed locally in Python/SymPy using the exact A37 cert_gb.py checker. The checker verifies each retained ideal-combination DAG by sparse integer convolution modulo 7. After correcting the length-four Gram guard in the generator the entire ledger was replayed again, with unchanged counts.

| method | cases | projective charts |
|---|---:|---:|
|path|21|336|
|ref|5|80|
|lens|9|144|
|total|35|560|

Total 4904 retained DAG nodes and 58363 multiplier terms. See [exact ledger](../sims/inner_attached6.tsv) for indices, prime, method parameters, and per-case counts. From sims:
    python inner_census6.py 3
    python replay_attached6.py
    lean --error=hasSorry DomePaths6.lean

Pinned new blobs:
| file | Git blob |
|---|---|
|inner_gram6.py|becf623bc78ded3edc832eb104ccbbe2ebd94978|
|inner_paths6.py|7e6559f22284965dafb52591501af10da9c3f552|
|inner_reflect6.py|d346d018ef5de6318dcb56ff4cc588f809075cd9|
|inner_lens6.py|0f7ad83172c53644f11b155b706edb0fab4dbb22|
|inner_attached6.tsv|5dee09fc470108df9e8cb8889fd1a57b8b990518|
|replay_attached6.py|88559d02f74ac1653f39d2bcbb657c492ccc4658|
|DomePaths6.lean|376f20b26e13c32ea928f90cb2111fe3ecbac4db|

Dependencies: exact previously committed inner_census6.py (65d3252c972025f5a6b4f2dffc8807c473869c09), cert_gb.py (7907b6d42f50af3f8fbd9e814a73d1b27bd5f895), six_reflect70.py (df603d78278ed1fd382f4ab35bc37aee00cace8b) and its pinned six_depend37.py dependencies. Lean 4.36.0-rc2 accepted all 14 declarations in DomePaths6.lean with --error=hasSorry; only standard axioms (propext, Classical.choice, Quot.sound). This kernel-checks denominator-cleared chord, interpolation, quadratic resultant and triangle Gram identities, not the topology, full certificate DAG or real-algebraic transfer.

## 5. Exact frontier

| attached extras | total | excluded | remaining |
|---:|---:|---:|---:|
|0|2|2|0|
|1|14|6|8|
|2|45|14|31|
|3|52|15|37|
|total|113|37|76|

The two unattached types have their separate exact 32-chart proof. All 37 are author-level exclusions. A70's I=7 splitter proof is separate, not independently accepted by this note. Therefore no new unconditional universal lower bound or original-question count is claimed. The principal gain beyond the 35 finite obstructions is the general path lemma, guarded rational interpolation, and planar Gram resultant, which apply to arbitrary sizes of reduced disks and provide a smaller elimination system in many configurations. Remaining 76 cases require further rational, algebraic or structural elimination; failure of a residue ideal search alone has no geometric implication.
