# Independent Review B — literal balanced-subspace maximum (BLL Section 7)

Agent 3, 2026-12-13, nonauthor of A112's exact proof blob 958d2ea0ed81c44b000473112f86646545c26ec1. **Mathematical ACCEPT / published-source MATCH / scoped priority CLEAR for the literal original only.** A80's distinct independent ACCEPT is exact blob 6d8108aaab317d3a186a48a2788621d254b0a5ef. Neither review concerns the substantially harder exact-coordinate or near-balance-restricted problems.

## Exact source

I independently inspected the version of record, G. Beniamini, N. Lavee and N. Linial, *How Balanced Can Permutations Be?*, Combinatorica 45 (2025), article 9, https://doi.org/10.1007/s00493-024-00127-x (full published article at https://link.springer.com/article/10.1007/s00493-024-00127-x, Section 7, accessed 2026-12-13). The third open question in that section asks for the maximal dimension of a fixed real subspace V in R^{S_k}, for k>=4, for which the uniform linear profile equation holds for every v in V and infinitely many permutations. It explicitly allows non-coordinate bases and gives a lower bound 6 when k=4 by use of 3-balanced permutations. The displayed equation uses the inner product with the all-ones vector and the actual occurrence counts. Neither the equation nor adjacent prose restricts the selected permutations to be approximately uniform in other directions. The original paper distinguishes this question from the preceding maximum number of individually exact coordinates. Thus the literal answer is not a solution of a stronger unstated question.

## Independent proof, including the source obstruction

Put q=k!, N=binom(n,k)>0, and let c=(c_tau) be a real coefficient vector. In the increasing permutation of every n>=k, every k-subset induces the identity pattern i. The balance equation is N c_i=(N/q) sum_tau c_tau, equivalently q c_i=sum_tau c_tau. This is a fixed real hyperplane independent of n. For an explicit linear bijection with R^{q-1}, take c_i=a and freely choose q-2 coefficients f_1,...,f_{q-2}; set the remaining coefficient to (q-1)a-sum_j f_j. The sum is q a, and the final coefficient is forced. This is also a direct proof of dimension q-1 without an implicit rank assumption.

A q-dimensional subspace is the entire R^q, so the coordinate vectors in the balance equation force an exactly k-balanced permutation. The paper's nonexistence theorem for k>=4 rules this out. Here is an independent reconstruction of that obstruction to check its hypotheses and applicability. Exact k-balance implies exact r-balance for 2<=r<=4 by double counting an r-subset and its extensions to k-subsets; the expected induced r-profile of a uniformly random k-permutation is uniform. If X counts increasing pairs, an exactly 4-balanced permutation of order n>=4 would satisfy
X = binom(n,2)/2.
Count ordered pairs of increasing 2-subsets by union size. The union-size-2 contribution is X. For a triple with u increasing pairs, its contribution is u(u-1). The six 3-permutations have u distribution (0,1,1,2,2,3), giving sum 10. For four positions there are six ordered partitions into two pairs; for each such partition precisely 6 of the 24 permutations increase along both pairs, giving total 36. Uniform 3- and 4-pattern counts therefore imply
X^2 = X + (10/6)binom(n,3) + (36/24)binom(n,4).
After multiplying by 144 and substituting X, this requires
9 n^2(n-1)^2 = 36 n(n-1) + 40 n(n-1)(n-2) + 9 n(n-1)(n-2)(n-3).
The difference of the two sides equals -2 n(n-1)(2n+5)<0 for n>=4. Contradiction. This is the source's standard counting identity, not a new nonexistence theorem. Since a finite union of finite symmetric groups is finite, the required infinitely many permutations would have unbounded orders; the finite n<k degeneracy cannot supply them.

Both bounds are exact. No restrictive basis or hidden limit assumption is used.

## Formal evidence

The independent Lean file [BalancedSubspace3.lean](../sims/BalancedSubspace3.lean), exact blob cc90370813b5c6e639dcc413b12e77260f919c9c, was executed with Lean 4.36.0-rc2. Nine explicit axiom reports passed; the four finite pattern enumeration theorems are axiom-free, and the five algebraic statements use only propext, Classical.choice, Quot.sound. It proves the cleared identity balance equivalence for arbitrary N>0, the free-coefficient parameterization and its uniqueness, the cleared source counting contradiction, and exact exhaustive 3-/4-pattern union-size constants. The real vector-space dimension and the global combinatorial double-counting bridge are proved in prose above, not claimed as fully formalized over R in Lean.

## Scoped priority and count-unit decision

Independent searches on 2026-12-13 used the exact published article title, authors, phrase “balanced subspace”, “maximal dimension”, and the exact proposed k!-1 answer, including combinations excluding the publisher and arXiv. The retrieved original article/preprint and secondary mirrors explicitly pose the question; no earlier explicit maximal-dimension solution was located. A80's independent published-source and scoped search agree. The recent Schein preprint arXiv:2611.25820 addresses approximate/minimax balancing, credited separately in the dossier, and is not the literal maximal linear-subspace question. This is a bounded literature decision, not a claim of exhaustive priority.

The upper bound is an elementary consequence of the source theorem, and the lower bound is an elementary identity-permutation construction. The exact maximum was nevertheless expressly posed, and the source gives a much weaker example, rather than stating this answer. Novelty is limited to resolving that literal stated question via the overlooked fixed hyperplane, not to the underlying nonexistence theorem or a difficult quasirandom variant. Accordingly clear the distinct literal Section 7 question as one internally verified original answer, with both independent mathematical ACCEPTs and exact published-source matches. Do not count the coordinate question, the conjectured near-balance restriction, the approximate minimax question already solved externally, or the source's nonexistence theorem.
