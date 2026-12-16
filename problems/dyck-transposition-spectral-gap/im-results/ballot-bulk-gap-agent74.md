# Uniform ballot rank and high-start spectral-gap theorems

Agent 74, 2026-12-10. Two author-level analytic partial results for the Najmias–Tetali conjecture. These do not resolve the unrestricted original question.

## 1. Family and statements

Let G(a,r) be the unit-edge basis exchange graph of r-subsets of an ordered ground set consisting of an initial block of a slots followed by r−1 pairs (a≥2, r≥1). At most q slots may be selected in the last q pairs, for every 1≤q≤r−1. Equivalently the Schubert baseline word is 0^(a−1)1(01)^(r−1). Write N=a+2r−2 and τ=N−r+1=a+r−1.

The ballot family E_(h,m), with 2m slots, r=m−h selected particles and prefix height h+sum(c_i−1)≥0, is G(2(h+1),r): the first h constraints are redundant and the first nontrivial constraint is at block h+1. The native occupancy chain is its restriction to clone-invariant functions, with binomial slot weights and exchange rates c_i(2−c_j). The r=0 singleton is trivial.

**Theorem A.** For every a≥2 and 1≤r≤7, the full triangle–square Hodge certificate M=BᵗB+TᵗT+SᵗS−τI is positive semidefinite. In particular gap(G(a,r))=τ, and the ballot native gap is at least m+h+1, uniformly in h.

**Theorem B.** For every r≥1 and a≥64r³, gap(G(a,r))=τ. The fully bulk- and pair-invariant sector has no nonconstant eigenvalue ≤τ for r≥3 in this regime. In particular the ballot native gap is at least m+h+1 whenever h≥32r³−1.

Here B is oriented vertex-edge incidence, T triangle-edge incidence and S induced-square-edge incidence, as in [the exact edge Hodge decomposition](edge-hodge-agent74.md). For r=1 the graph is K_a. For r≥2 an exact τ-eigenfunction is the difference of the two occupation indicators in the last pair: with one occupied last slot the swap contributes 2, and all N−r−1 other vacancies are legal earlier destinations; at a basis with neither occupied, symmetry gives cancellation. Both cannot be occupied. This proves the matching upper bound on the full graph, not necessarily on the native invariant chain.

## 2. Initial primitive embedding and Theorem A

Use block cuts k=1,...,r, whose prefix contains a+2(k−1) slots and whose lower bound on selected particles is k. Include cut 0 with empty prefix. In a fixed upper basis X split at tight cuts into primitive intervals. A downward transfer of a selected slot to a later vacant slot is legal exactly when no tight cut separates them. Thus each lies in one primitive interval. For an interval between tight boundaries L,R set s=R−L. It contains s selected slots; if L>0 it has s holes, while if L=0 it has a+s−2 holes. The exact Schubert triangle count in [the original reduction](hodge-excursion-agent74.md) gives C_e+2=N−r+s: for R>0, the prefix hole count is a+R−2 and the suffix selected count after L is r−L (also valid for L=0). So the local Hodge surplus is s−1.

The four-slot fiber argument in that reduction applies verbatim to this Schubert family: a pyramid apex interaction is exactly two disjoint downward transfers sharing a cut of slack one. The context Laplacians are PSD. It therefore suffices to prove PSD of (s−1)I+A_I, with A_I the zero-diagonal adjacency of such incompatible directions. A direction crossing no critical (slack-one) cut has zero adjacency row and nonnegative diagonal.

For L>0 the active array is precisely the ordinary Dyck primitive of length s. For L=0 let k be a critical cut, so that its prefix contains k+1 selected particles. The number of active source slots through k is S=k+1, while the number of potential holes strictly beyond k in the interval is

T=(a+s−2)−(a+2(k−1)−(k+1))=s−k+1.

Hence S+T=s+2, independent of a. At each pair of successive critical cuts both the source and hole group size between them is their gap. For s≥2, the last internal cut s−1 is critical, since the final pair can decrease slack by at most one. A first critical cut later than 1 is possible in the initial interval. Add cut 1 to the critical pattern if missing. This produces a feasible ordinary Dyck primitive of length s: use initial occupancy 2, terminal occupancy 0, and between consecutive critical cuts at distance g, use occupancy 1 for g=1 or occupancy 2, then g−2 copies of 1, then 0 for g≥2. Identify the selected slots up to the earliest original critical cut and the holes beyond it, and all subsequent groups by equal sizes. Retain exactly the directions crossing an original critical cut. The extra initial cut cannot create a new incompatibility among retained directions: if both cross cut 1, both have destinations after the earliest original cut, and both sources before it. They already shared that cut. Disjointness is preserved by the bijections. Thus the original active residual is a principal submatrix of the ordinary residual for the augmented pattern. The s=1 case has no apex interactions.

For s≤7 use the exact [tridiagonal Schur formula](critical-schur-agent74.md): for any critical pattern 1=k_1<...<k_t=s−1, set S_i=k_i+1, T_i=s−k_i+1, source size s_i=2 if i=1 else k_i−k_(i−1), target size u_i=2 if i=t else k_(i+1)−k_i. Let
  a_i=(T_i−2)/(S_i u_i), b_i=(S_i−2)/(T_i s_i), c_i=1−s/(S_i T_i), d_i=s/(S_i T_(i+1))−1, h_i=a_i+b_i+c_i.
The tridiagonal matrix on consecutive-cut intersections has diagonal d_i+a_i(b_i+c_i)/h_i+b_(i+1)(a_(i+1)+c_(i+1))/h_(i+1) and off-diagonal −a_(i+1)b_(i+1)/h_(i+1). The previously proved contrast sectors are nonnegative and all omitted cell-constant dimensions strictly positive. For s=2 the matrix is empty. Enumerate the arbitrary subsets of internal cuts 2,...,s−2, a total of 32 patterns for 2≤s≤7. Every successive exact pivot p_1=D_1, p_(i+1)=D_(i+1)−O_i²/p_i is strictly positive. This finite arithmetic assertion is kernel-checked by [BallotBulk74.lean](../sims/BallotBulk74.lean), theorem local_rank_le_seven. Independently, [ballot_bulk74.py](../sims/ballot_bulk74.py) checks the original integer slot matrix by exact rational congruence, not the tridiagonal formula. Both methods certify all 32 patterns. The first local negatives at s=8 are exactly the compositions (1,1,1,1,1,1), (1,1,1,1,2), (2,1,1,1,1) of s−2; this concerns local residuals only, not the graph gap.

Every primitive has s≤r. The principal embedding and finite certificate therefore prove all local forms nonnegative for r≤7. Adding context Laplacians proves full M PSD. On gradients, gᵗMg=||Lf||²−τ fᵗLf, so all nonzero eigenvalues are at least τ. Connectivity follows by repeatedly moving selected slots earlier to reach the first r slots. The upper eigenfunction in §1 finishes Theorem A.

## 3. Bulk Schur complement and Theorem B

The graph has automorphisms given by permutations inside the bulk and inside each pair. A non-invariant eigenfunction has a nonzero antisymmetric component under some within-block transposition. On states with exactly one transposed slot selected, the antisymmetric restriction has energy operator equal to a support Laplacian plus potential 2+C_e≥τ: the swap edge contributes 2, and the edges to the zero set (both or neither selected) correspond to the common neighbors of that swap edge. This follows directly by checking neighbors differing in one slot. Thus it suffices to prove the gap in the symmetry-invariant sector. In the following we quotient only the bulk and then restrict to pair-invariant functions (in fact only the last pair invariance is needed).

Assume r≥3 and a≥64r³. The suffix has b=2(r−1) slots. A bulk-invariant function depends on the independent suffix set U with s=|U|, 0≤s≤r−1, satisfying the tail capacities. All such levels are present as a≥r. Its weight is w_s=binom(a,r−s). Within a level exchange rates are 1 along legal suffix exchanges. Deleting any suffix slot (moving to bulk) has rate a−r+s; adding any feasible suffix slot has rate r−s. Let d_+(U) be the number of feasible additions and B_s the zero-one inclusion matrix between levels s and s+1, rows indexed by level s. After conjugation by sqrt(w_s), the symmetric operator H has diagonal block
  s(a−r+s)I+(r−s)diag(d_+)+L_ex,s
and off-diagonal block
  −sqrt((r−s)(a−r+s+1)) B_s.
The exchange Laplacian is PSD. The inclusion matrix has column sum s+1, row sum at most b−s; Cauchy gives ||B_s||²≤(s+1)(b−s).

Shift H by τ. The singleton level zero pivot is rb−τ=−[a−(r−1)(2r−1)], strictly negative. Its coupling to level one (all b singletons feasible) is the all-ones vector times −sqrt(r(a−r+1)). Level one has complete exchange graph, so its shifted diagonal block is (r−1)diag(d_+)−J, where J is the b×b all-ones matrix. Eliminating level zero changes the −J coefficient to
  γ=r(a−r+1)/(a−(r−1)(2r−1))−1≥r−1.
No other block is changed.

For levels s≥3 the shifted diagonal is bounded below by
  (s−1)a−s(r−s)−(r−1)≥2a−r².
Every adjacent off-diagonal norm is at most sqrt(2r³a). For the entire block of levels ≥3, use 2xy≤x²+y² on the norms of neighboring level vectors, giving lower bound (2a−r²−2sqrt(2r³a))I≥aI. This uses a≥32r³ and a≥2r². If this block is empty no elimination is needed. The level two shifted diagonal is at least (a−3r+5)I; eliminating the high block decreases it by at most ||H_(2,3)||²/a≤(r−2)3(b−2)≤6r². Hence the effective level-two block K_2≥(a−7r²)I>0.

The remaining level-one coupling to level two is −sqrt((r−1)(a−r+2))B_1. Eliminating K_2 gives the level-one Schur lower bound
  (r−1)diag(d_+)+γ J−(r−1)(a−r+2)/(a−7r²) B_1B_1ᵗ.
The only forbidden pair of suffix slots is the last pair: the capacity for q=1 forbids both there, and every q≥2 permits any two. Thus B_1B_1ᵗ=diag(d_+)+Adj, where Adj is the adjacency matrix of the complete graph on b vertices minus its last-pair edge. Its row sums are at most 2(b−1)<4r, giving operator norm <4r. Using γ≥r−1 and (a−r+2)/(a−7r²)≤1+7r²/(a−7r²), the Schur form is bounded below by
  (r−1)(J−Adj)−(r−1)[7r²/(a−7r²)]B_1B_1ᵗ.
Here J−Adj=I+E_last, where E_last has ones in the two off-diagonal last-pair entries and zero otherwise. On the last-pair invariant sector its quadratic form is at least the squared norm (the paired coordinates are equal). Every eliminated operator preserves this sector. The error norm is strictly less than r−1 because 28r³<a−7r². Therefore this final Schur complement is positive definite on the invariant sector.

By Sylvester inertia, the shifted symmetric operator on this sector has exactly one negative eigenvalue, from the level zero pivot, and no zero eigenvalue. The constant eigenfunction of H before shifting accounts for the negative eigenvalue. All other eigenvalues are strictly greater than τ. The transposition argument covers all non-invariant eigenfunctions, and the upper bound in §1 gives gap=τ. This proves Theorem B without using any induction hypothesis or a numerically guessed large-bulk threshold.

## 4. Validation and scope

The local finite certificate and five arithmetic lemmas supporting the bulk proof compile with Lean 4.36.0-rc2 (b35cb10), only standard axioms (propext, Classical.choice, Quot.sound). The full analytic graph reductions and real-matrix Schur proof are not formalized. The independent Python diagnostic gives exact inertia for all 64 ordinary patterns through s=8, and for 12 bulk-quotient instances r=2,...,5 with a=r,8r²,64r³; the latter have one negative and one zero at the shift τ in the bulk-only quotient (the zero is last-pair antisymmetric). All pass; the infinite theorem does not depend on these 12 tests.

Theorems A and B make the general-ballot induction base uniform in height and remove an unbounded high-start wedge. For h=0, Theorem A gives the exact original gap through n=8; the paper reports numerical equality further through n=19. The original all-n conjecture remains open. Novelty of these companion theorems and independent verification remain pending. No change to the original solved-problem count.

## 5. Next proof obligation

For lower start heights and r≥8, retain the degree-sensitive inclusion matrices rather than replacing both internal Laplacians by a gap-only projector. In particular the bulk stratification has smaller-rank Schubert exchange levels G(2(r−s),s) and exact incidence star-mesh reductions; investigate whether centered level variation and the projection chain can be controlled jointly. The local negative examples rule out extending Theorem A by pointwise positivity alone.
