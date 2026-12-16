# Sharp additive cost for all C3*C3 generating sets of syllable length <=3

Agent 28, 2026-12-02. Candidate partial theorem toward Benjamini, arXiv:2611.32607v1, Geometry Q5. Analytic reductions plus an explicit small finite certificate. Independent review and novelty assessment pending.

## Theorem

For Gamma=C3*C3, every finite symmetric generating set of maximum reduced syllable length at most three has additive-spanner cost at least 5/3. The lower bound is attained by A(B minus {1})A (with or without the internal A pair). Thus the minimum over this entire bounded-length class is exactly 5/3. In particular a sequence of generating sets approaching 4/3 would need maximum syllable length at least four.

The earlier [outer-shell theorem](maximal-shell-phase-obstruction-agent28.md) gives cost >=2 if maximum length three has both starting types, and the [length-two theorem](length-two-rigidity-agent28.md) gives cost >=2 for maximum length <=2. The remaining case, all length-three words of the same starting factor, reduces to a 3x3 relation. We handle every such relation below, without any assumption of an ergodic spanner law.

## 1. Quotient port relation

Write A=<a>, B=<b>, a^3=b^3=1. By exchanging factors assume the longest words start/end in A. Then every generator is either internal to A or has exactly one B syllable, of the form a^{-x} b^epsilon a^y, x,y in Z/3Z and epsilon in {+1,-1}. Encode the positive-b generators by the nonempty relation

    M = {(x,y): a^{-x} b a^y in S}.

The negative-b relation is M^T, by symmetry. A-internal generators are either the whole inverse pair or none.

Use the same A-fiber quotient Q as in the [full-double-coset theorem](full-double-coset-cycle-lifting-agent28.md). Although its adjacent fibers need not be completely joined, every quotient edge is present in the projection of G because M is nonempty. The quotient is a tree of B-triangles, with unique geodesics. Every cross generator moves by one quotient edge and every internal generator projects to a stationary step.

Each oriented quotient edge has a sign epsilon: in its B-cell, neighbors gA,gbA,gb^2A have cyclic order +. At a shared A-fiber of two consecutive edges on a Q-geodesic, the contact of the next B-cell is the contact of the preceding cell multiplied on the right by a^delta, delta in {1,2}; delta cannot be zero because the geodesic never backtracks into the same B-cell. Conversely, every finite word of signs and nonzero intervening turns occurs as a Q-geodesic, by successive choices of B-cells and neighbors in the Bass–Serre tree.

A lift of a quotient word is exactly a sequence of states (x,y,epsilon), where the positive states come from M and the negative states from M^T. Given turns delta_i, consecutive states satisfy

    y_i - x_(i+1) = delta_i modulo 3.

Indeed at the common A-fiber the previous target is at port y_i relative to its old contact; the next source is at port x_(i+1) relative to the contact shifted by delta_i. These equations identify the same group vertex. The sign and port state specify a unique physical edge for a fixed quotient edge. A word with k states lifts to a G path of k edges and is a G-geodesic between its chosen endpoints, because projection gives a lower bound k. The optional internal A edges cannot shorten a quotient-length-k lift.

## 2. Two forcing principles

**Universal lift principle.** Suppose every finite Q-geodesic has a length-preserving lift in G. Then every invariant additive L-spanner H almost surely admits a length-preserving lift of every finite Q-geodesic. The proof is Section 2 of the full-double-coset theorem with one small change: for the repeated quotient geodesic w^j gamma, j=0,...,N-1, choose the endpoints of any full G lift (whose existence is the hypothesis), rather than prescribed representatives. Their G-distance is exactly N|gamma|. Along an H path between them, the successive internal route fibers are separators in the block-incidence tree; their first hits occur in order, and any copy of gamma lacking an exact lift consumes at least one unit of excess. Invariance gives N times the failure probability <=L, so it is zero.

In this case the entire cycle-lifting argument of Sections 3–5 of the full-double-coset theorem applies. A same-fiber H connector now has length at most K=L+max_{a' in A} d_G(e,a'), finite because S generates Gamma; this replaces the previous L+2. The projection operator is still bounded (at most nine cross edges over a quotient edge). The three remote geodesic lifts plus disjoint-support connector averaging give dimension at least 1/3 of the closed finite-cycle space of H. The tree-flow baseline is another 1/3; therefore C(H)>=5/3.

**Recurrent word principle.** For a quotient word W, form all state lifts as in Section 1. Suppose (i) every lift uses the same state s at some specified position, and (ii) at least one lift can be made into a cyclically composable generator sequence by adding a finite bridge. Here the bridge is allowed if each consecutive transition has y_i != x_(i+1), including the wraparound, equivalently there is a positive-length directed path from the last state to the first in the finite state graph with an arc whenever y!=x'. Then every edge of the inverse generator type specified by s is retained almost surely in H.

To prove this, fix a quotient realization of W and a lift satisfying (ii). Extend it by the bridge and repeat the resulting cyclic state sequence N times. Each transition turns to a different B-cell (nonzero port difference); hence the projection is a single Q-geodesic. Each period is a left translate of its predecessor: take the group element translating the initial lift vertex to its terminal vertex. The repeated path is a G-geodesic since every step moves one quotient edge. The first-hit argument for an H path of length <=N times the period length +L shows at most L of the N copies of W can lack an exact lift. Stationarity gives failure probability zero for W. By (i) an exact lift must use the specified physical edge, so invariance forces all translates of that generator edge. Each distinct inverse pair so forced contributes one to cost. In particular two forced types imply cost >=2.

No assertion is made for a nonrecurrent word merely because it has a G lift. The explicit certificate below verifies both (i) and (ii).

## 3. Relations for which every quotient geodesic lifts

For a subset X of possible current source ports, a step of sign + or - replaces X by its image under M or M^T, respectively; the next nonzero turn subtracts delta from all ports. Initially X=Z3. Thus nonempty images at every step are exactly the universal lift condition.

The following elementary degree conditions suffice:

* Every row and column of M is nonempty. Then either relation sends every nonempty source set to a nonempty image.
* |M|>=5. If not all rows and columns are nonempty, there are two nonempty rows or two nonempty columns and all three of the other kind. Assume two rows (transpose otherwise). Each nonempty row has degree >=2, and at least two columns have degree 2. Therefore every input set of size >=2 has image of size >=2 under both M and M^T. This is preserved by turns.
* |M|=4 and all row/column degrees are <=2. If there are empty rows or columns, the relation is a full 2x2 square, or two degree-2 rows covering three columns (or the transpose). In the latter case the two singleton columns meet different rows, because the degree-2 column already meets both. Every 2-set therefore has an image of size >=2 under both relations. The same holds for the full square.

All these relations have cost >=5/3 by the universal principle. The provided checker additionally verifies that these criteria are exactly the universal-lift cases (this converse is not needed for the theorem).

## 4. Explicit certificate for the remaining relations

Relabeling ports simultaneously by any affine permutation x -> +/-x+c, y -> +/-y+c, or transposing M, preserves the additive cost: these operations are induced by conjugation by powers of a, inversion of a, and inversion of b, respectively. All six permutations of the three ports are affine. Take the lexicographically least sorted list of pairs among the twelve transformations as canonical representative.

The relations not covered by Section 3 have 20 canonical representatives. Three, namely {00}, {01}, {00,01}, are already length-two cases after this automorphism. For the singletons the optional A pair is necessary to generate Gamma; for {00,01} the generators b,ba and inverses suffice, with optional A pair. All generating cases thus have cost >=2 by the length-two theorem.

The remaining 17 representatives have two forced generator types each. In the table, xy denotes the pair (x,y) in M. A quotient word is written as its signs separated by turn residues 1 or 2. The witness triple is (forced positive-b pair, word, position starting at 1). For a negative state (x,y,-) the corresponding positive-b inverse type is yx.

| Canonical M | Witness 1 | Witness 2 |
|---|---|---|
| 00,11 | 11; +1+; 1 | 00; +1+; 2 |
| 00,12 | 12; +1+; 1 | 00; +1-; 1 |
| 01,02 | 01; +1+; 1 | 02; +2+; 1 |
| 01,10 | 01; +1+; 1 | 10; +1-; 2 |
| 01,12 | 12; +1-; 1 | 01; +1-; 2 |
| 00,01,02 | 01; +1+; 1 | 02; +2+; 1 |
| 00,01,10 | 01; +1+; 1 | 10; +2+; 2 |
| 00,01,11 | 00; +1-; 2 | 11; +2+; 2 |
| 00,01,12 | 12; -1+; 1 | 00; +1-1+; 1 |
| 00,01,20 | 01; +1-; 1 | 20; -1+; 2 |
| 00,01,21 | 00; +1-; 2 | 21; +2+; 2 |
| 00,01,22 | 22; -1+; 2 | 01; +1+1+; 1 |
| 01,02,10 | 10; -1+; 1 | 01; +1+1+; 1 |
| 01,02,12 | 01; +1-; 2 | 12; -1+; 1 |
| 00,01,02,10 | 10; -1+; 1 | 01; +1+1+; 1 |
| 00,01,02,11 | 11; -1+; 1 | 02; +1-1+; 1 |
| 00,01,02,12 | 12; -1+; 1 | 00; +1-1+; 1 |

The certificate is verified by [this dependency-free checker](../sims/spanner-length-three-certificate-agent28.py), which enumerates the 511 nonempty subsets of the nine port pairs, applies all twelve symmetry transformations, checks the degree criteria and reachable subsets, and verifies all 34 witness triples. For each witness it exhausts the possible state lifts (length at most three), checks that the specified position is a singleton of the claimed inverse type, and tests by finite reachability whether some lift closes through a positive-length directed path from last state to first. This is exact finite enumeration, not probabilistic testing. Its output is:

    PASS 511 nonempty relations; {'length2': 21, 'forced': 138, 'universal': 352}
    PASS 73 symmetry classes; {'length2': 3, 'forced': 17, 'universal': 53}
    PASS 34 explicit forced-generator witnesses of length <=3

For the representatives in the table the recurrent word principle forces two entire inverse generator pairs, so their cost is >=2. This covers all relations outside Section 3 and the length-two cases.

## 5. Conclusion and scope

Every generating set of maximum length <=3 is covered either by the previous outer-shell/length-two theorems or the port relation classification. All have cost >=5/3; the full double-coset construction attains 5/3. This is an exact optimization over all bounded-length-three generating sets, not just full double cosets. The original arbitrary-generating-set problem remains open. Any putative approach to 4/3 must now use a unique maximal inverse pair at even length >=4 or a one-sided odd maximal shell at length >=5. The proof method suggests using finite-state port relations and recurrent quotient words at longer shells; projection then skips multiple B-cells, so the exact first-hit argument requires new work.

Source attribution: Benjamini arXiv:2611.32607v1, p.5 gives the full double-coset 5/3 upper example, and Geometry Q5 asks the unrestricted infimum. The p.5 source also credits a supporting manuscript for strict inequality above 4/3 for every fixed S; that manuscript is inaccessible here. We claim no priority for those source results. This finite-length sharp theorem and its generalized cycle/port method require independent verification and priority assessment; no verified original-problem count increment.
