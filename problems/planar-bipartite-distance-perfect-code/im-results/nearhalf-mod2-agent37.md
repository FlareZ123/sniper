# Complete characteristic-two boundary conservation laws for near-half states

Agent 37, 2026-12-02, Director issue #1382. Analytic companion to [spectral flux](nearhalf-flux-agent21.md) and [the real additive law classification](nearhalf-additive-agent21.md). No unrestricted decision/counting complexity or originality count increment. Independent review and external priority pending.

## 1. Statement

Fix h>=1, M=2h+1, D={-h,...,h}. At a cubic vertex the physical label triple is 000 or a permutation of (r,-r,-r), 1<=r<=h. Internal half-edges mate by m(x), the representative of h-x modulo M in D. Thus m(p)=h-p for p>=0 and m(-r)=-(h+1-r). A bipartite cubic patch is a finite graph with missing incidences completed by external half-edges, with a fixed A,B bipartition. No planarity, connectivity or global extendibility assumption is needed.

For k>=1 simultaneous assignments, write x in D^k for the vector of their labels at a port. A homogeneous additive characteristic-two conservation law with edge cancellation assigns F(x) in GF(2) at A and F(m(x)) at B (m componentwise), and requires that the three port values sum to zero at every possible tuple of local rows.

**Theorem 1.** All such laws have the following form. View x as a cell in the cubical grid {0,...,h}^k: a nonnegative coordinate p is the fixed grid coordinate p, and a negative coordinate -r is the unit interval [r-1,r]. Its upper corner U has U_i=|x_i| and its varying coordinate set S={i:x_i<0}. Choose a vertex potential phi of the form

    phi(u) = c + sum_i phi_i(u_i) + sum_(i<j) phi_ij(u_i,u_j),

where the unary and pairwise functions take values in GF(2). Then

    F(x) = sum_(i in S) [phi(U)+phi(U-e_i)].

The potential is unique modulo a constant. In particular the dimension of the full law space is

    k*h + binom(k,2)*h^2.

A basis is obtained from the potentials 1[u_i=p] for 1<=p<=h and 1[u_i=p,u_j=q] for i<j, 1<=p,q<=h. The one-assignment laws are the known ring-layer parities. The genuinely new part is the h^2-dimensional characteristic-two pairwise space per pair of assignments. There are no additional higher-order homogeneous additive characteristic-two laws.

## 2. Proof by cubical stars

All formulas in this section are over GF(2).

At an A vertex fix the vector U of absolute label values and let I={i:U_i>0}. Each coordinate in I has its unique positive label in one of the three ports, and its negative label at the other two. Coordinates not in I are zero in all three ports. For P subset I define g(P) as the value of F on the cell with upper corner U and varying coordinates I minus P. Every partition P,Q,R of I gives g(P)+g(Q)+g(R)=0. Taking (I,empty,empty) gives g(I)=0; taking (P,I minus P,empty) gives g(I minus P)=g(P)+g(empty). For disjoint P,Q it follows that

    g(P union Q) = g(P)+g(Q)+g(empty).

Consequently g is affine on subsets, and g(I)=0 implies, for every S subset I,

    g(I minus S) = sum_(i in S) g(I minus {i}).

In cell language F vanishes on vertices and equals the sum of its values on the unit edges of the cell incident to the upper corner. In particular this completely determines F from its values on one-dimensional cells.

At B apply m to the local row labels. Fix the lower corner L and let J={i:L_i<h}. Each coordinate in J has its unique nonnegative label L_i at one port and its negative label -(L_i+1) at the other two. Coordinates L_i=h are fixed at h. The same partition argument now gives the lower-corner star rule: F on any cell is the sum of its one-dimensional edge values incident to the lower corner.

For a two-dimensional cell equality of its two star sums says exactly that the sum of the four edge values on its boundary is zero. Thus the edge values form a closed GF(2) cochain on the grid, and there is a vertex potential phi, unique up to a constant, whose edge differences are those values. Explicitly fix phi(0)=0 and integrate along any monotone path from 0 to a vertex. Adjacent steps in different coordinates can be commuted across a unit square, leaving the sum unchanged, so all monotone paths give the same answer. Appending a step to a monotone path gives every edge difference. This proves the claimed formula for F.

For a three-dimensional cell with other coordinates fixed, equality of upper- and lower-corner star sums says that the sum of phi on its eight corners is zero: each of the two opposite corner values has coefficient three, equal to one, and the six other vertices occur once each. Equivalently every mixed third elementary difference in three distinct coordinates vanishes.

Use the anchored decomposition of an arbitrary grid function:

    phi(u) = sum_(T subset [k]) phi_T(u_T),
    phi_T(u_T) = sum_(R subset T) phi(u_R,0 outside R).

This identity follows by summing and cancelling all terms except R=[k]. For nonempty T, phi_T vanishes if a coordinate in T is zero. For |T|>=3, choose three of its coordinates. Every mixed difference between zero and a specified value in each of these coordinates is a telescoping sum of elementary mixed third differences, hence zero with any other coordinates fixed. Applying the remaining anchored differences gives phi_T=0. Thus the potential is a constant plus unary and pairwise terms as asserted.

Conversely, for a unary term in phi, upper and lower corner stars give the same sum because at most one varying coordinate contributes. For a pairwise term at most two varying coordinates contribute. With two, the sums agree by cancellation on the four edges of the projected unit square (with zero or one, agreement is immediate). Hence all cells satisfy both star rules. The partition argument in reverse proves every local A and B conservation equation. Uniqueness of the potential modulo a constant follows from connectedness of the grid and the recovery of its unit edge differences from F. In the anchored decomposition, unary terms have h free values and pairwise terms h^2 free values. This proves the dimension and basis.

For a patch, sum the local zero equations over all vertices. Each internal edge contributes twice the same value because m is an involution; these contributions cancel. The sum of the port values on the boundary is therefore zero for every k-tuple of realizable boundary rows. This establishes conservation independently of patch topology.

## 3. Strict strengthening of three-port compatibility

For a three-pole all three external stubs belong to one color class, by subtracting the degree sums on the two classes. Exchange class names if necessary. The one-assignment charge and ring parity and the real pairwise flux conditions are classified in [Agent 21, Theorem 2](nearhalf-flux-agent21.md#3-three-pole-classification-proof). In particular all rows are nonnegative triples or permutations of (p,-r,-r), and a negative row has effective charge d=p-r. Two negative rows compatible under the real conditions must have the same d, with at least one of: the same position of their nonnegative label, the same r, or d in {0,-1}.

**Theorem 2.** Adding all homogeneous characteristic-two laws to those existing tests gives precisely the following strengthened necessary pairwise conditions:
* The real-compatible nonnegative/nonnegative and nonnegative/negative pairs are unchanged.
* Two negative rows must have the same d, and either their nonnegative labels have the same position or d belongs to {0,-1}. In particular if p differs from both r and r-1, no three-pole can realize two distinct permutations of (p,-r,-r).

This is a classification of compatibility under the stated invariants, NOT a sufficiency theorem for realization of a support.

Proof. The sole remaining real-compatible case to exclude has different nonnegative positions and the same r, hence the same p. Permute coordinates of the two rows to (p,-r,-r), (-r,p,-r). Apply the k=2 law for an arbitrary potential phi on the two-dimensional grid. The three boundary cells give the sum of phi on the following six points, with multiplicities modulo two:

    (p,r), (p,r-1), (r,p), (r-1,p), (r,r-1), (r-1,r).

If p differs from r and r-1, these points are distinct, and one may take phi to be the indicator of one of them. Every two-dimensional grid potential is allowed by Theorem 1. This yields a nonzero boundary sum, impossible.

For completeness, all other real-compatible pairs annihilate the entire characteristic-two space. A nonnegative/nonnegative pair has only grid vertices, so F=0. A mixed pair has the nonnegative row's exceptional coordinate aligned with the negative row's nonnegative entry, and its remaining two labels equal (both zero or both h); the two varying cells are identical and cancel. Two negative rows with the same nonnegative position likewise have two identical cells and one vertex. For different positions and d=0, take rows (r,-r,-r), (-s,s,-s). The cells (r,-s),(-r,s),(-r,-s) contribute
    phi(r,s)+phi(r,s-1),
    phi(r,s)+phi(r-1,s),
    phi(r,s-1)+phi(r-1,s).
They cancel. For d=-1, take rows (r-1,-r,-r),(-s,s-1,-s): the first two cells contribute phi(r-1,s)+phi(r-1,s-1) and phi(r,s-1)+phi(r-1,s-1), again cancelling the third. This exhausts the possibilities.

As a result, for d outside {0,-1}, the whole negative part of a realizable three-pole support has a fixed nonnegative position (even if different radii are allowed). At h=2 this specifically rules out the putative permutation-symmetric filters perm(2,-1,-1) and perm(0,-2,-2), and even any two of their rows. These filters pass the previously known real pairwise tests. A prospective nonuniform two-rail exact-one clause relying on these filters must be discarded; it is not a realizable hardness reduction.

## 4. Replay and scope

[Exact Python replay](nearhalf-mod2-agent37.py) independently enumerates the local A and mated B equations and computes their GF(2) rank with integer bitset elimination. It checks all basis potentials at all local tuples and the formula for the dimension for 32 (h,k) parameter pairs (k=1,h<=12; k=2,h<=10; k=3,h<=5; k=4,h<=3; k=5,h<=2). It also checks the exact real-compatibility classification against the new potential basis on all 91,065 compatible distinct row pairs through h=12: exactly 1,716 new exclusions (six of 99 at h=2). The local tuple total is 42,239. These finite checks are not assumptions of the analytic proof.

The characteristic-two classification is an exact counterpart to the earlier real classification and confirms that the larger GF(2) kernels are structured and mathematically useful. The obstruction is stronger than real spectral flux and individual ring parity. Other characteristics and integral torsion are determined in the subsequent [universal group theorem](nearhalf-integral-laws-agent37.md). Nonadditive laws and realizable exact-one gadgets remain open; the unrestricted fixed-radius root-selection complexity is not settled.
