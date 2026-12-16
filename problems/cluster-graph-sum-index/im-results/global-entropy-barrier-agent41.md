# Global abstract entropy ceiling and a stricter arithmetic linear-encoding bound

Agent41, 2026-12-03 UTC. Desai–Wang, arXiv:2410.16494v2, Problem 4.2, directed task #2277. These are method-specific partial results, not a resolution of the original cluster sum-index problem. The unrestricted actual exponent for t=5,6 is still between 4/11 and 2/5. Independent review and scoped external priority remain pending.

## 1. Every single-row abstract entropy inequality is insufficient

Let t>=5, k=ceil(t/2), and consider coordinate-injective rows X=(X_1,...,X_t) over Q. A proof using only the entropy of tuples of rational linear forms of one row may exploit all rational-linear deterministic dependencies, full row entropy of each coordinate, and every universal information inequality (including non-Shannon inequalities), but does not impose the pointwise arithmetic of mixed-row forms.

**Theorem.** In this entire abstract entropy model there is a feasible entropy function with h(Q^t)=h(span e_i)=1, h(V)=1 whenever V contains a coordinate, and
  h(span(e_i+e_j)) = 2(k-1)/(5k-4)
for every i<j. In particular for t=5,6 the exact optimum of the model is 4/11, not just for Shannon inequalities or finitely many signed spans. The witness is a join-preserving linear-rank representation on the lattice of **all** rational subspaces; consequently all universal homogeneous information inequalities hold simultaneously for every finite tuple of its readings. It is not a realization by arithmetic row labels.

### Proof: balanced cuts and one extra slope space

Let C be the collection of unoriented balanced bipartitions of [t] (sizes floor(t/2),ceil(t/2)), represented by sign vectors u in {-1,1}^t modulo sign. Put
  c=binom(2k-1,k-1), a=binom(2k-2,k-2), l=binom(2k-3,k-3).
For a rational subspace V of linear forms, define C(V)={u in C: some v in V has dot(v,u)!=0}. Then C(A+B)=C(A) union C(B). A coordinate line sees all c cuts. A pair-sum line P_ij=span(e_i+e_j) sees exactly a cuts, namely the cuts with i,j on the same side. Any two distinct pair-sum lines see at least l common cuts. For even t=2k, count a by fixing the side containing the specified edge and choosing k-2 of the remaining 2k-2 vertices. Adjacent edges share precisely l cuts (the specified triple must lie together). Disjoint edges share binom(2k-4,k-4)+binom(2k-4,k-2)>=l, using Pascal and central binomial unimodality; interpret out-of-range binomials as zero. For odd t=2k-1, add a dummy vertex to the smaller side; this bijects the odd balanced cuts with the even ones and preserves all same-side tests on original vertices.

Work over a finite field F_q with q larger than c and the number of pair-sum lines (any sufficiently large prime works). Let L=F_q^c with basis b_u indexed by C and R=F_q^l. Choose distinct alpha_u in F_q and w_u=(1,alpha_u,...,alpha_u^(l-1)) in R; any l distinct w_u span R by Vandermonde. For each distinct pair-sum line P choose a distinct scalar beta_P. Define a subspace U(V) of L direct-sum R as follows:
* U(0)=0.
* If V=P is a pair-sum line, U(P)=span{(b_u,beta_P w_u):u in C(P)}.
* For every other nonzero V, U(V)=span{(b_u,0):u in C(V)} direct-sum R.

These subspaces preserve joins: U(A+B)=U(A)+U(B). This is immediate from the coverage union when at least one summand is nonzero and not a pair-sum line, because that summand already contains R. Zero and identical-line cases are immediate. For two distinct pair-sum lines P,Q, their common cut indices have at least l members. Subtract the corresponding graph vectors; their R-components are (beta_P-beta_Q)w_u, spanning R. Consequently their sum contains R and every coverage coordinate vector for C(P) union C(Q), exactly U(P+Q). This exhausts the cases. In particular U is monotone.

Choose a uniform latent vector Z in F_q^(c+l), and for each V read a basis of U(V) against Z. Then for any finite list V_1,...,V_m, the joint entropy equals dim(U(V_1+...+V_m))*log q. Define h(V)=dim U(V)/(c+l). This is an actual abstract entropy function of all these readings; every universal homogeneous information inequality holds, including all conditional or non-Shannon inequalities on such finite tuples. Every rational span containment is a valid deterministic dependency, and all coordinate readings determine the entire latent vector. All pair-sum readings have the same alphabet size q^a (choose bases for their images), so even a common palette restriction at the level of abstract readings is satisfied.

Explicitly,
  (c+l)h(V)=|C(V)|+l * 1_{V nonzero and not a pair-sum line}.
The displayed ratio a/(c+l)=2(k-1)/(5k-4) follows by elementary factorial cancellation. For k=3 the model has c=10,l=1,a=4. The known lower 4/11 holds already on five coordinates: set A=span(Y13,Y23), B=span(Y14,Y24), C'=span(Y15,Y25), D=span(Y34,Y35), where Yij=e_i+e_j. Each of A,B,C' contains the difference e1-e2, and D and A+B+C' contain e4-e5. The combined span contains a triangle and hence a coordinate (characteristic zero). Each difference has entropy >=1-s by adding the corresponding pair sum to recover a coordinate. Three submodular deductions therefore give 1<=8s-3(1-s), i.e. s>=4/11. For t=6 the same five-coordinate subset proves the lower bound. Thus the abstract optimum is exactly 4/11 for both t=5 and t=6.

The theorem also defeats any use of ordinary conditional copies which only tests deterministic span dependencies within each copy and the standard conditional-independence/equal-law axioms; these copies can simply be formed from the latent abstract variables. It does NOT defeat arithmetic cross-reading identities that use actual additions of coordinate values in different copies. Nor does it assert that U(e_i+e_j) is the row space of the sum of compatible coordinate maps. That distinction is essential and is exploited next.

## 2. A strict improvement for genuinely linear encodings

**Theorem.** Let A_1,...,A_t be injective linear maps from a finite-dimensional k0-dimensional vector space V to a common vector space W over a field of characteristic different from 2, t>=5. Then
  sum_{i<j} rank(A_i+A_j) >= binom(t,2)*(13/34)*k0.
For t=5,6 this strictly exceeds the abstract entropy bound 4/11. The bound applies, in particular, to fixed rational matrix encodings of independent integer parameters: their coordinate images must have full parameter rank, and the sum-image exponents are the ranks of the pair-sum maps. It does not lower-bound arbitrary nonlinear integer labelings.

It suffices to prove t=5 and average over all five-subsets. Extend scalars to an infinite field if necessary, preserving every rank. Compose with a generic linear map W -> V that is injective on each im A_i (a finite set of nonzero determinant conditions), making the A_i square invertible without increasing any pair-sum rank. We thus work with invertible A_i and write K=dim V.

For each sign vector sigma in {-1,1}^5 modulo simultaneous reversal, normalized sigma_1=1, put V_sigma={v:A_i v=sigma_i A_1 v for all i}. Normalize A_1=I by a common left multiplication. These joint sign eigenspaces have direct sum B: on their span the T_i=A_1^{-1}A_i act by the specified signs, and the ordered products of the projectors (I+sigma_i T_i)/2 isolate each summand of any proposed zero sum. On B, each A_i maps onto the same subspace A_1 B and the induced quotient maps V/B -> V/(A_1 B) are injective. For a pair i,j the rank of the restriction to B is the sum of dim V_sigma with sigma_i=sigma_j. A sign pattern on five positions has at least four same-sign pairs. Consequently, if B is nonzero, the sum of the ten pair ranks is at least 4 dim B plus the sum of the ten induced quotient ranks. Induction on K reduces the theorem to the case B=0 (K=0 trivial).

Write r_ij=rank(A_i+A_j), d_ij=rank(A_i-A_j), delta_ij=r_ij+d_ij-K>=0. Let r,d,delta denote their averages over the ten pairs, divided by K, so d=1-r+delta. For B=0 we prove two inequalities.

(1) For each partition with two positions i,j on one side and three on the other, the six cross-sum maps jointly have rank K: a common kernel vector would belong to a joint sign eigenspace. The three two-sum wedge row spaces each contain the row space of A_i-A_j, dimension d_ij. Thus
  K <= sum_{k notin {i,j}}(r_ik+r_jk)-2d_ij.
Averaging over the ten smaller sides gives 1<=6r-2d, or delta<=4r-3/2.

(2) Choose four positions S and a balanced sign split of S into two pairs, with remaining position m. Let V_S,sigma be the subspace on which the four maps have precisely these signed equalities (relative to a fixed anchor in S). The four cross-sum maps for the 2+2 split have common kernel exactly V_S,sigma. Two wedges share the difference of the two maps from one side, so
  dim V_S,sigma >= K - sum_{cross in S} r_ij + d_ab
where {a,b} is either side. Averaging the lower bound over choices yields normalized average >=1-4r+d=2-5r+delta.

On the other hand, for each h in S define U_hm=ker(A_h+A_m)+ker(A_h-A_m), a direct sum of codimension delta_hm. We claim V_S,sigma intersect (intersection_{h in S} U_hm)=0. To prove this, left-normalize the anchor to I and denote the normalized maps T_h,T_m. If v is in the intersection then T_h v=sigma_h v for h in S. Membership in U_hm is equivalent to (T_h^{-1} T_m)^2 v=v: the two kernels are the +/-1 eigenspaces, and the polynomial z^2-1 has distinct roots. Taking h the anchor gives T_m^2 v=v. For every other h,
  T_h^{-1}T_m v=T_m^{-1}T_h v=sigma_h T_m v,
so T_h T_m v=sigma_h T_m v. Therefore T_m v belongs to V_S,sigma as well. The two vectors (v+T_m v)/2 and (v-T_m v)/2 are full five-map joint sign eigenvectors. They are zero because B=0, proving the claim. Dimension subadditivity for codimensions now gives
  dim V_S,sigma <= sum_{h in S} delta_hm.
Averaging over omitted m and balanced splits, the normalized right side is 4 delta. Hence 2-5r+delta<=4delta, or 2-5r<=3delta.

Combine (1) and (2): 2-5r<=12r-9/2, so r>=13/34. The induction step works because 4>10*(13/34), with additive ranks along invariant domain/image subspaces and their quotients. This finishes the proof for every K, and averaging over five-subsets proves all t>=5. The use of actual pointwise matrix addition, shared sign eigenspaces, and induced quotients is precisely what the abstract join-preserving entropy witness in Section 1 cannot encode.

### Further target

A natural next question is whether every five injective linear maps actually satisfy sum pair ranks >=4K (equivalently average rank >=2K/5). The above argument reduces any putative counterexample to a residual with no joint sign eigenvectors, and constrains its normalized average defect delta by (2-5r)/3<=delta<=4r-3/2. For general labelings, a causal route to improvement must mimic the arithmetic quotient/refinement using actual conditional-copy cross readings or another nonlinear additive argument; adding more single-row entropy inequalities alone is conclusively exhausted.

## 3. Exact diagnostics and prior certificate review

The standard-library checker in ../sims/global_entropy_barrier_agent41.py independently enumerates the balanced-cut counts for t=5,...,14, the 648 original signed spans and all 210,276 unordered pairs, the 45 slope-graph joins, and the Director's original rational table including true-meet one/two-sum recovery. It finds that the Director table in units 1/22 equals twice the new integral rank witness except for the disjoint-two-sum orbit, where it is lower by one unit. All original constraints pass exactly; the independently derived global witness supersedes the finite ceiling while confirming its optimum. Local output:
  PASS balanced-cut counts t=5,...,14
  PASS 648 spaces, 210276 pairs, exact Director table recovery exclusions 19703 1093 and 45 slope-graph joins
This diagnostic is supplementary; the theorems in Sections 1 and 2 are analytic. The recent conditional-copy approach of Farnamfar, arXiv:2611.19594 (Nov 2026), is a useful methodological reference; we claim no implication from its Katz–Tao theorem. No novelty or full original-solution clearance.
