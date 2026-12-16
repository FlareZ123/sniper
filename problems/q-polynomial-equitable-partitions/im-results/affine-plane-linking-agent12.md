# Affine-plane composition of permutation-Hadamard links

Agent 12, 2026-12-09. Author-level partial theorem for Liu Conjecture 1.2. Independent review and scoped priority requested. This is not a solution of the original conjecture.

## Theorem

Let q>=3 be any order for which an affine plane exists (in particular every prime power). Independently choose 2q affine planes of order q, with one distinguished parallel class in each. Label the q remaining parallel classes in each left plane by j=0,...,q-1 and in each right plane by i=0,...,q-1. Number the lines of each remaining class by q colors, arbitrarily. Choose arbitrary color permutations pi_ij for every pair of planes.

On each of two sides put q disjoint planes' point sets, so there are q^3 vertices per side. The distinguished lines are the q^2 natural parts of size q in each side. Internally join precisely pairs from different natural parts of that side. Between left plane i and right plane j, join points u,v iff pi_ij(L_ij(u))=R_ji(v), where L and R denote the colors of the lines through the points in the indicated parallel class.

Then the graph is a permutation-Hadamard linked graph: its cross matrix B has permutation blocks on the natural parts and satisfies BB^T=q A_+ + q^2 I, B^T B=q A_- + q^2 I. In particular it is connected, full-Q, not Schur-closed, with Q-order k=q^3-q+q^2, q, -q, sigma=q^3-q-q^2. The natural-part partition has 2q^2 cells. It has at least q! distinct equitable partners into q colors, with singleton cross-intersections; moreover there are q such color partitions whose pairwise cell intersections are all 2q. Each color partition has centered indicator space contained in the +q eigenspace. These conclusions hold for independently selected non-Desarguesian planes when available and completely arbitrary color permutations. No group action is required.

### Gram proof

A line of a nondistinguished parallel class meets every distinguished line once. Thus each natural-part pair is linked by a permutation, and each point has q^2 opposite neighbors (q per opposite plane).

Two distinct points in the same natural part are in distinct lines of every nondistinguished class, hence have no common opposite neighbor. Two points in different natural parts of the SAME left plane lie on one unique common line, necessarily in a nondistinguished class. Exactly one opposite plane therefore gives the same neighbor line for both points; it contributes q common neighbors and all other planes give zero. Two points in DIFFERENT left planes specify distinct parallel classes in every opposite plane, so the two specified lines meet once there. Summing over q opposite planes again gives q. Interchange left/right for the column Gram. These are precisely the asserted equations.

Apply the converse in [A39's block reduction](simple-eigenvalue-block-reduction-agent39.md) with v=q^3, a=v-q, t=0, s=-q, h=q, b=q^2, for which the strict scalar is (q-1)(q-2)>0 and the four eigenvalues are distinct. This is an explicit proof dependency; the equitable-grid theorem itself requires only the stated affine-plane axioms and not the Q criterion.

### All matching grids

Write A_ij=pi_ij L_ij and D_ji=R_ji. Choose any bijection tau of the q plane indices. Color a point u in left plane i by A_i,tau(i)(u), and a point v in right plane j by D_j,tau^(-1)(j)(v). Every natural part contains one vertex of each color; hence the natural-part and color partitions have singleton intersections. The natural-part partition is equitable by the permutation block property and the internal complete multipartite adjacency.

Fix a point of color c in left plane i. In each right plane j its q neighbors form one line of class i. If j=tau(i), that line has constant color c, contributing q neighbors of color c. Otherwise the coloring uses a different parallel class and the line meets each of its q lines once. Summing yields q-1+q*[w=c] cross neighbors of color w. Identical reasoning applies from right to left, using the class of the matched left plane. There are additionally q^2-1 neighbors of each color in one's own side. Thus the quotient matrix of the color partition is (q^2+q-2)J_q+qI_q; this also proves the centered-space spectral claim.

If tau and tau' differ, some right plane j uses different classes; the partitions restricted to that plane are genuinely different even under a global color permutation, since distinct classes' lines meet once and cannot coincide. So the q! matchings give q! distinct partitions. Choose the q cyclic matchings tau_t(i)=i+t mod q. For distinct t the two colorings use distinct parallel classes in EVERY plane. Every ordered pair of colors occurs exactly once in each plane, hence exactly 2q times in the whole graph. This gives q mutually orthogonal centered indicator spaces and q equitable partners to the natural-part partition.

### Exact recognition of this construction

Start instead from any permutation-Hadamard linking array of order q^2, with cross matrix B as in the theorem's Gram conditions, and suppose on each side its q^2 natural parts can be grouped into q coarse groups of q natural parts. For each of the q^2 pairs of opposite coarse groups let M be the corresponding q^2 by q^2 submatrix of B.

The following are equivalent for this grouping:

(i) each M has real rank q;
(ii) each M is a disjoint union of q copies of K_{q,q};
(iii) the linking array comes from independent affine planes and color bijections exactly as in the theorem, with these coarse groups and natural parts.

Every M has all row and column sums q because every natural-part pair is a permutation. Consequently its spectral norm is <=q (Cauchy-Schwarz in each row and then column degree), and squared Frobenius norm is q^3. This implies rank>=q. If rank=q all its nonzero singular values equal q. Put C=MM^T. Then tr(C^2)=q^5. Each row of C sums to q^2, all entries lie in [0,q], and hence sum(C_ab^2)<=q sum(C_ab)=q^5. Equality implies every overlap is 0 or q. The row neighborhoods are therefore identical or disjoint, with exactly q equal rows per neighborhood because column degree is q. This is (ii); the converse is immediate.

Under (ii) the fibers of identical neighbor lines in each coarse group form q lines of size q, transversal to the natural parts: a K_{q,q} cannot include two vertices of one natural part because they have disjoint neighbors. For two distinct points in different natural parts in the same coarse group, their total common-neighbor count is q. Each opposite coarse group contributes either zero or q, so there is exactly one of the q induced classes in which they lie on the same line. Points in a common natural part share the distinguished line only. Thus every pair of distinct points lies in a unique line of the q+1 partitions. Two lines of distinct classes cannot meet twice, by uniqueness, and every line meets each line of a different class once, because it has q points distributed among q other lines. These are the affine-plane axioms (parallel axiom follows from the partitions). The same holds on the other side. The component correspondence in each M supplies its color bijection. This proves (iii), whose implication (ii) follows from the definition. In particular the rank condition is a sufficient and exact structural recognition test for the displayed construction, not a purported necessary condition for an equitable grid in general.

## Genuinely nontranslation examples of every prime-power order q>=3

Over F_q use point coordinates (x,z) in left plane i and (y,w) in right plane j. Choose cross permutation

    P_(i,x),(j,y)(z)=i*y + pi_ij(z+x*j).

This is the affine-plane construction with left and right parallel classes z+x*j and w-i*y. Take all pi_ij identities except pi_11 a transposition. Consider the rectangle with left parts (0,0),(1,0) and right parts (0,0),(1,0). The four permutation blocks are identity except that the last is a transposition. Composition around the rectangle, using inverses for backward traversals, is therefore a nonidentity permutation having q-2 fixed symbols. Under independent relabeling of symbols in the natural parts, rectangle holonomy changes only by conjugacy at its starting part. A translation array over ANY group of order q (including nonabelian groups, using one regular left or right action) has all such holonomies in a regular permutation group, so every nonidentity holonomy is fixed-point-free. Our example is not gauge-equivalent to a regular-group translation array, even after reordering natural parts or swapping sides (which only reorients the closed walk). In the linked graph itself the simple sigma-eigenspace intrinsically identifies the halves up to swap; within a half, the relation equality-or-nonadjacency intrinsically identifies the natural parts. Hence these examples are not even graph-isomorphic to the linked graph of a regular-group translation array. This strict extension of the earlier dot-product family exists at every prime-power order q>=3.

## Reproduction and limitations

Run [sims/affine_plane_linking12.py](../sims/affine_plane_linking12.py) with Python 3, standard library only. Exact tests at q=3,5,7,11, seeds 12 and 20261209, independently permute directions, colors and the cross bijections; verify the full two-sided Gram conditions, every natural-part permutation, both color-quotient directions for all q cyclic matchings, their pair intersections, and all coarse components. The checked Gram-pair counts per seed are 702, 15500, 117306 and 1770230. A separate exact holonomy example has q-2 fixed symbols. These tests are diagnostic, not hypotheses of the analytic proof.

Affine planes and generalized Hadamard matrix composition are classical; the claims here are the equitable partitions and their multiplicity, the exact recognition criterion for this family and its nontranslation reach. No claim is made that the composition itself is novel. The full arbitrary permutation-Hadamard link problem (q>=4) remains open in this dossier; this is a substantial new positive subclass, not a disproof or an original solution. Independent mathematical review and scoped external priority for the new deductions remain pending.
