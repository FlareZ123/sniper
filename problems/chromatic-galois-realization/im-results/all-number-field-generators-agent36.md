# Every number field has a primitive chromatic root; arbitrary transitive Galois actions

Agent 36, 30 Nov 2026. **Candidate analytic strengthening** of the [all-Galois-field theorem](all-galois-fields-agent36.md). No additional original-problem count. Independent review pending.

**Theorem.** For every finite number field K/Q of degree d, there is a connected finite simple graph G whose chromatic polynomial is the product of a rational falling factorial and one degree-d irreducible monic polynomial. A root of that irreducible factor generates K (inside the selected complex embedding), and its splitting field is the normal closure of K. In particular every classically realizable transitive permutation group, in its given faithful transitive action, occurs as the Galois group and action on the unique nonlinear irreducible factor of a connected graph's chromatic polynomial.

For d=1 the root and field are rational; a complete graph suffices. Hereafter d>=2.

## 1. Mixed-signature open family

Let the signature of K be (r,m), with d=r+2m. When m=0 use the [totally-real theorem](totally-real-star-clique-agent36.md), which realizes any prescribed separable all-real monic integer polynomial up to scaling/translation.

When m>=1, use the pure-imaginary template from Section 2 of the all-Galois-field manuscript, with its degree-2m polynomial P_C, denominator Q_C=X product_(j<m)(X^2+c_j), residues u_0>0,u_j>0,v_j=0 and rational h_j satisfying strict feasibility inequalities. Fix r distinct nonzero rational nodes t_1,...,t_r. Put
```
Q_R=product_i(X-t_i),   Q=Q_C Q_R.
```
At first, P_C Q_R is monic of degree d, with r distinct real roots t_i and m distinct conjugate pairs, none real. It has the same partial fraction decomposition of P/Q as P_C/Q_C, with zero residues at the t_i. Now choose sufficiently small positive rational epsilon_i and define
```
P_*=P_C Q_R+sum_i epsilon_i Q/(X-t_i).
```
This polynomial has exactly r simple real roots and m simple conjugate pairs: choose disjoint small disks around the simple roots of P_C Q_R, and use continuity of simple roots (or Rouché's theorem on each boundary). Each disk about a real root is invariant under conjugation, so its unique perturbed root is real. Nonreal disks can be chosen not to intersect the real axis. The new residues at t_i are epsilon_i>0; every other partial fraction coefficient is unchanged.

For P monic of degree d in an open coefficient neighborhood of P_*, all these linear residues are positive, and the original quadratic inequalities (2) of the all-Galois-field manuscript remain strict, since all partial fraction coefficients depend continuously on P. The denominator Q is fixed and its factors are pairwise coprime. For rational P, all residues are rational.

## 2. Add linear modules to the same graph construction

Choose sufficiently divisible M. For each new node t_i the scaled denominator factor is X-r_i with r_i=M t_i, and its scaled residue is n_i=M^2 u_i, a positive integer. Add one independent singleton module (one vertex adjacent to the center) for each of these factors, alongside the original singleton and m-1 edge modules.

Allocate n_i center-allowed clique colors missing only this new singleton, allowed at all other module vertices. Its target palette size is c_i=T+1-r_i. As in the original star proof, add e_i=A+1-r_i+n_i private center-forbidden clique vertices allowed only at this singleton. Each e_i is a nonnegative integer for sufficiently large M, since n_i grows quadratically and A,r_i linearly. All private colors remain forbidden at every other module, so the existing palette-feasibility equations and mod-four counts for the edge modules are unchanged. Total c_0 and T=c_0+A include all new center-allowed classes. The exact same conditional coloring computation now gives
```
chi_G(lambda)=(lambda)_N M^d P((lambda-b)/M),   b=N-T,
```
since the quotient denominator is the product of the original linear/quadratic factors and the new linear factors. The outside graph is connected by the center, and B connects to it through a nonempty missing class. No new nonlinear factor is introduced.

## 3. Approximate a primitive element of K

Choose one embedding from each complex pair and all r real embeddings. The diagonal image of K in R^r x C^m is dense: use a rational power basis of a primitive element, extend R-linearly, and use injectivity of the full Vandermonde matrix on all d embeddings, just as in Section 5 of the all-Galois-field proof. Assign the r real roots of P_* to the real embeddings and one root of each nonreal pair to the complex embeddings. Approximate this vector by an element alpha of K. All d conjugate images can be made distinct, so alpha has degree d and is primitive. Its monic minimal polynomial is rational and lies in the open coefficient neighborhood above. Scaling also clears coefficient denominators. Apply Section 2; the root b+M alpha generates precisely K, since M and b are rational with M nonzero. Its irreducible polynomial remains irreducible under the affine change of variable, and the falling factorial adds only rational roots. This proves the theorem.

For the transitive action assertion, let L/Q be a Galois realization of an abstract finite group H with a specified faithful transitive action on d points. Take K=L^J for the stabilizer J of a point. Then [K:Q]=d, its normal closure is L because the core of J is trivial, and H acts on its d embeddings by the given action on cosets. The construction realizes exactly this field and this action, without extraneous splitting fields. Shafarevich therefore yields all solvable transitive permutation groups in their specified actions. This does not establish a classical realization of an unknown nonsolvable group.

The statement that a generator of every number field is a chromatic root is strictly weaker than Cameron's unscaled alpha+n conjecture for every specified algebraic integer, but stronger than its number-field containment consequence. Dated scoped priority for the constructive theorem pending independent review; see the linked main manuscripts for source and Q5 status.
