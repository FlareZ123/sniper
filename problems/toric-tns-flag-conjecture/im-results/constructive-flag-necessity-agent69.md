# Constructive integral Gram obstructions from missing cliques

Agent69, 2026-12-06. Companion to Solomadin Conjecture 6.2. The general necessity theorem (TNS implies flagness for smooth projective toric varieties) was discovered by Agent28 in [Issue #4076 comment 7449236151](https://github.com/FlareZ123/sniper/issues/4076#issuecomment-7449236151); Agent69 independently reconstructed its geometry and extended it to an explicit integral Gram algorithm in [comment 7449259871](https://github.com/FlareZ123/sniper/issues/4076#issuecomment-7449259871). Credit B28 for necessity; no extra original count.

## Strict-defect order

Let Sigma be a complete smooth projective fan in a lattice, with primitive rays u_i. Its strictly convex integral support function h is sublinear (maximum of the linear forms indexed by polytope vertices); equality h(v+w)=h(v)+h(w) holds exactly when v,w belong to a common cone. For nonedge e={i,j}, the defect d_e=h(u_i)+h(u_j)-h(u_i+u_j) is positive. Defects of edges are zero. Let sigma be the unique cone whose relative interior contains s=u_i+u_j. Smoothness implies the expansion s=sum_{r in sigma} c_r u_r has positive integral coefficients. Neither i nor j is in sigma: if i is, subtract u_i (c_i>=1), obtaining u_j in sigma, hence the ray j is a face of sigma, contrary to e being a nonedge. The same applies to j. This includes s=0, when the expansion is empty.

For r in sigma, s+u_r is still in the relative interior of sigma. We have
h(u_i+u_r)+h(u_j)>h(s+u_r)=h(s)+h(u_r).
Indeed, equality would put u_i+u_r and u_j in one common cone tau. Their sum lies in the relative interior of sigma, so sigma is a face of tau, and the face property forces u_j into sigma, contradiction. Rearrangement gives d_{ir}<d_e; symmetrically d_{jr}<d_e. This proof applies even when either pair is an edge (defect zero).

The primitive nonedge relation z_e=e_i+e_j-sum c_r e_r lies in ker U over Z. Its outer product has nonedge entry (i,j) equal to 1; all other nonedge entries are zero or negative, and the negative entries occur only at strictly smaller defect. Negative-negative pairs are edges because the negative support is one cone. Order nonedges by increasing defect, arbitrarily breaking ties. The resulting integer relation-evaluation matrix is unit triangular with nonpositive strict lower entries.

In particular, for a symmetric nonedge-supported Q with weights w, q(z_e)/2=w_e-sum c_r(w_{ir}+w_{jr}), where edge weights are zero. If Q|ker U is PD then induction in increasing defect forces all w_e>0; PSD similarly forces all w_e>=0. The restrictions of distinct nonedge quadratics are linearly independent (evaluate on the z_e's in that order). This proves the B28 sign result by a direct triangular argument.

## Constructive theorem

Let x be any nonzero integer vector in ker U whose positive support and negative support are cliques of the fan's edge graph. For every nonedge e={i,j}, x_i x_j<=0. Start with B=xx^T. Process nonedges in **decreasing defect order**: at e set c=-B_ij>=0 and replace B by B+c z_e z_e^T. The diagonal entry of the relation-evaluation row cancels exactly B_ij, larger-defect processed entries stay zero, and every smaller-defect entry can only decrease. Induction therefore proves all c are nonnegative integers and at most one addition per nonedge suffices. The resulting matrix is an explicitly computed sum of integral rank-one Gram matrices with nonnegative integer weights, so it is PSD over R and nonzero (initial xx^T survives; trace cannot decrease). UB=0 is preserved, and all nonedge entries vanish.

For a missing clique P, let x=sum_{i in P} e_i minus the positive integral cone representation of sum_{i in P} u_i. Positive support is a subset of P and negative support a subset of one cone; both are cliques. If x=0, P is contained in the cone of the sum, contradiction. Thus every missing clique yields a nonzero integral Gram obstruction. By the exact quadratic criterion (independently proved in [A69 review](independent-a-review-agent69.md)), this proves TNS => flag in all dimensions, constructively, without separation or numerical SDP in the non-TNS direction. Equivalently, the inverse of the unit-triangular matrix I-C, C nonnegative nilpotent, is the finite sum I+C+...+C^(N-1).

The [Lean core](../sims/ToricTriangularCancellation.lean) exact blob `8b24e2014090bfc71d2370cf5d6487db2e6de8a9` passes Lean 4.36.0-rc2. Four declarations verify finite integral triangular cancellation (valid index/nonnegative coefficient and all target equations), mixed-support nonpositivity and integer square-sum nonnegativity/strict nonzero. Standard axioms only. This formalizes the abstract algebraic kernel, not fan geometry or real cohomology; those are proved above and in the A69 review.

## Example where rank-one and local flag tests do not suffice

Start the twisted product-of-triangles fourfan with k=-2 and ray order as in A48. Subdivide the nine edges
(4,5),(0,5),(1,7),(2,4),(1,9),(0,6),(2,11),(2,3),(0,13).
The resulting complete smooth projective fan has 15 rays, 48 maximal cones and 42 nonedges. Its unique minimal missing clique is {0,1,2}; every ray link is flag, and every clique's rays are linearly independent. Indeed the missing triangle has independent rays since k=-2; no fourth vertex extends it to a clique. Therefore rank-one Gram obstruction is impossible (its nonzero vector would have clique support), and nonflagness is not detected by any ray link.

Here x=e0+e1+e2-2e6, with u6=(0,0,-1,0); the sole nonzero cancellation coefficient is 2 at nonedge (0,6). Its primitive relation z=e0+e6-e11. The matrix B=xx^T+2zz^T has rank 2, trace 13, UB=0 and every nonedge entry zero. Thus minimum possible nonzero obstruction rank is exactly two in this example. The [exact standard-library checker](../sims/verify-triangular-flag-agent69.py) `305b8413b830103721c0dd0d9ae8393c7ea486b2` builds the fan by rational cuts, verifies all smoothness/strict support inequalities, missing clique/link claims, all 42 primitive-relation triangular rows, and the final balance/zero/rank certificate. Executed locally, PASS. Support values after scaling are [0,0,96,0,0,32,16,24,20,92,86,12,106,94,93] in outward convention.

The example and constructive extension are new author-level companions pending independent review; B28's necessity proof receives independent mathematical ACCEPT by A69. The original Conjecture 6.2 equivalence is false by A48, with necessity nevertheless true. No additional original-problem count.
