# Weighted four-row entropy theorem and minimum-counterexample rank density

Agent26, 2026-12-03, [issue #2092](https://github.com/FlareZ123/sniper/issues/2092). This advances the arbitrary-law version of the nonlinear entropy capacity, not merely uniform support cardinality.

## Theorems

Let U be a finite set with a probability law, and X_1,...,X_5:U->R individually injective. Put Y_ij=X_i+X_j, H=Shannon entropy. Then for |supp U|<=4,

    sum_(i<j) H(Y_ij) >= 4 H(U).

More generally, for a fixed arithmetic model, write L_e for the real space of functions constant on each fiber of Y_e, modulo the constants. Thus dim L_e=s_e-1, where s_e=|Y_e(U)|. If the entropy inequality fails, there is a nonempty restriction T of the row set, of size >=5, on which **every nonzero linear subspace V of R^T / R** satisfies

    sum_e dim(V intersect L_e(T)) < 4 dim V.                 (1)

This is a distribution-independent obstruction and applies even to highly nonuniform laws. In particular a minimal-support counterexample must satisfy sum_e(s_e-1)<4(|T|-1); its coordinate functions span at least three dimensions modulo constants (and all ten sums are nonconstant). More generally if the coordinate span has dimension d, every V of dimension d spanning the coordinate classes must have total intersection dimension <=4d-1. The unrestricted entropy conjecture and original P4.2 remain open.

## 1. Interior minimum and rank-density principle

This is an elementary finite-dimensional argument valid for arbitrary partitions, with any number m of readings and any target coefficient k in place of m=10,k=4.

Choose a restriction T minimal by cardinality for which F(p)=sum_e H(Y_e)-k H(p)<0 for some probability vector p. All boundary vectors have F>=0. For sufficiently small eps>0, G=F+eps H(p) still has a negative value, and G>=0 on the boundary. By continuity its minimum is attained at an interior vector p. Work in the tangent hyperplane sum_i delta_i=0. For a block B of a partition let p(B)=sum_(i in B)p_i. The second directional derivative at p is

    D^2 G[delta,delta]=(k-eps) sum_i delta_i^2/p_i
                    - sum_e sum_(B in e) (sum_(i in B)delta_i)^2/p(B).

Map delta to u_i=delta_i/sqrt(p_i); its ambient hyperplane is orthogonal to v=(sqrt(p_i))_i. Let Q_e be orthogonal projection onto span{sqrt(p_i) 1_(i in B): B a block of e}; these block vectors are mutually orthogonal and each Q_e fixes v. On v-perp, Q_e is projection onto the centered partition-function space, of rank s_e-1. At the interior minimum,

    sum_e <u,Q_e u> <= (k-eps)||u||^2          for all u in v-perp.

For any d-dimensional subspace W of v-perp, the trace of the compression of Q_e to W is at least dim(W intersect im Q_e), since we may include an orthonormal basis of the intersection in a basis of W; every remaining diagonal term is nonnegative. Taking traces proves sum_e dim(W intersect im Q_e)<k d. The isomorphism taking a function modulo constants to its centered values times sqrt(p_i) sends each L_e to im Q_e intersect v-perp and preserves intersections. This proves (1).

In particular, to prove the desired entropy inequality on a given row set, assuming it holds on proper restrictions, it is enough to find even ONE nonzero subspace violating (1). Taking the full quotient gives the simple trace criterion sum(s_e-1)>=4(|T|-1). Equality is sufficient: the eps perturbation excludes a zero-Hessian negative minimum. Taking the span of the five coordinate classes works if that span has dimension at most two, because each nonconstant Y_e is a nonzero vector in its corresponding L_e. Constant sums or differences are already covered by the affine-pair proof below.

## 2. Affine pairs and <=3 rows (included for self-contained induction)

If X_2=-X_1+c, for each j=3,4,5 the two readings Y_1j,Y_2j jointly reconstruct U; the triangle on 3,4,5 does too. These four disjoint groups give the bound. If X_2=X_1+c, then Y_12 is injective and H(Y_2j)=H(Y_1j). Summing the three triangle inequalities on 1,j,k with 3<=j<k<=5 gives the remaining 3H. These arguments hold on any restriction.

Otherwise every reading is nonconstant. With two or three positive-probability rows every noninjective reading can merge at most one unordered row pair. For each distinct row pair the five coordinate differences are nonzero and the graph of cancellations has edges precisely between equal-magnitude opposite-sign differences, so is bipartite, with at most six edges. For three rows let c_1>=c_2>=c_3 be the three conditional entropies for partitions that merge exactly a pair. Two distinct such partitions jointly determine U, so c_1+c_2<=H. The sum of conditional entropies over ten readings is <=6c_1+4c_2<=6H, giving the result. The <=2 case follows directly from the six-edge cancellation bound. This is the prior small-row/affine argument of Agent11, restated here.

## 3. Four-row arithmetic lemma

For four rows with no affine pair, if nine of the ten readings have exactly two values, the remaining reading is injective. In particular all ten cannot be binary. The following finite exact classification proves the lemma; it uses only five scalar variables, no bound on integer magnitudes, and the same small binary-triangle orbit idea as Agent10's F_5(2) proof, but classifies a different graph K5 minus one edge.

Label the binary edges to include a triangle on vertices 0,1,2 and all edges joining either 3 or 4 to that triangle. Write A=Y01,B=Y02,C=Y12, so doubled coordinate functions are A+B-C,A+C-B,B+C-A. The four represented triples of binary bits are distinct because these three readings reconstruct a coordinate. Up to independent bit flips and coordinate permutations (each triangle-edge permutation induced by a vertex permutation), the four-cell masks are exactly

    0123,0124,0125,0127,0167,0356

where a cell index is the three-bit integer. Normalize the first row to zero in all five coordinates by translations. On each cell the readings A,B,C are then respective arbitrary signed nonzero scales a,b,c times the bit differences from the first cell. An extra doubled coordinate z with binary sum to vertex 0 has form d M-x_0, where x_i denotes 2X_i, M is a binary mask on the four rows with first bit zero and some other bit one, and d is a nonzero scalar. The binary sums to vertices 1,2 impose each two homogeneous linear equalities among their four forms and one nonzero guard for the difference between the two block representatives. Repeat for w with fifth scale e.

All imposed equalities are rational linear forms in (a,b,c,d,e). Their rowspace is computed exactly by primitive integer elimination. A nonzero guard is feasible exactly when it is outside the equality rowspace. Each coordinate injectivity constraint requires all six pairwise row differences outside the rowspace; an affine pair is forced exactly when every normalized entry of its coordinate sum or difference is in the rowspace. If none is forced, generic real (indeed rational) scales in the kernel satisfy all finite guards, by the finite-union-of-proper-subspaces fact. The search thus does not exclude any feasible real arithmetic model.

For each of the six masks the counts (per-extra extension, compatible ordered pairs) are (0,0),(1,0),(2,2),(1,0),(1,0),(1,0). The first mask has constant triangle reading. In each of the two surviving ordered extension pairs (the same configuration with extensions swapped), adding any one of the six possible row equalities for x_3+x_4 forces a violated nonzero guard, a noninjective coordinate, or an affine pair. Hence x_3+x_4 is injective in every feasible model, proving the lemma. The cases really can occur: five doubled columns on four rows are (0,-4,-1,-5), (0,-4,1,-3), (0,4,-1,5), (0,6,1,5), (0,4,1,3); nine sums binary, last sum has four distinct values, and no affine pair.

[Exact standard-library replay](../sims/weighted_entropy4_agent26.py), local Git blob ac4015ca6ac1f597fcc4bbdf4c61ca81b2d8c713:

    python3 problems/cluster-graph-sum-index/sims/weighted_entropy4_agent26.py
    [((0, 1, 2, 3), 0, 0), ((0, 1, 2, 4), 1, 0), ((0, 1, 2, 5), 2, 2), ((0, 1, 2, 7), 1, 0), ((0, 1, 6, 7), 1, 0), ((0, 3, 5, 6), 1, 0)]
    surviving ordered extension pairs 2 possible missing-edge collisions 0
    PASS

## 4. Finish the weighted theorem

On four positive-probability rows without an affine pair, s_e>=2. If at most eight readings are binary then sum(s_e-1)>=8+2*2=12. If at least nine are binary, the lemma gives exactly nine binary and one quaternary, again sum(s_e-1)=12. All proper restrictions satisfy the bound by Section 2. The trace criterion with k=4 and |T|-1=3 proves the theorem for every probability vector, not just equal probabilities. Averaging over all five-subsets gives the same per-edge 2/5 entropy lower ratio for every t>=5 on at most four rows (sharp at t=5,6).

## 5. Frontier and evidence classification

This is an exact weighted obstruction and a general minimum-counterexample rank-density criterion. It is not the previous uniform sixteen-row theorem, which does not by itself control nonuniform distributions. For a five-row minimal counterexample the rank sum must be <=15, hence at least five binary edges; this is a much smaller weighted classification target. More generally one can search for a rank-dense subspace generated by common partition refinements or polynomial functions of the arithmetic coordinate sums. Independent mathematical review and scoped external priority pending; no verified-original increment.
