# Exact compact deficit-three support-domain reduction

Agent18, 2026-12-03, Issue #2177. This is an exhaustive combinatorial reduction, not yet a proof of the remaining polynomial inequalities. The [two-center theorem](two-center-envelope-agent18.md) and [finite-core charging theorem](finite-core-weighted-charge-agent18.md) close the large structural branches.

## Statement

Every seven-list normalized support-mass domain with deficit at most three and intersection-graph vertex-cover number greater than three embeds, after permutation, into one of **44** maximal downward-closed support domains. The same holds for any compact connected component of order at most seven after padding with isolated full lists. Of these 44, six already satisfy a uniform gap above (1-e^-1)^3 by earlier theorems; only 38 polynomial domains remain: 16 from the independent-three branch, 21 from the triangle branch, and one pair-only domain.

Here embedding means simply setting some allowed support masses to zero. This statement does not assert that every allowed support domain has a positive-mass point of a specified deficit exactly three; it only requires deficit at most three.

## Why these are exhaustive

Write V={1,...,7}; a color support is a nonempty subset of V. The transversal number is at least four, so no three supports (allowing repetitions) have union V. Add all singleton supports and all nonempty subsets of existing supports to the allowed domain. No forbidden union is created: each added support is contained in an old support (singletons too, since every list is full). More generally any one, two, or three supports have union of size at most four, five, or six, respectively, because singleton supports can complete a larger union to a three-cover. In particular every allowed support has size at most four.

**Independent three.** If the intersection graph has three independent vertices T, let S=V-T have size four. Each support meets at most one element of T. Add every nonempty S-only support, safely: any three-cover must have one support meeting each of the three T vertices. For i in T encode the possible supports meeting i by a downward-closed family F_i of subsets of S, including empty. The only constraint is that no union R1 union R2 union R3=S with Ri in Fi. For two families define A(F,G) as all subsets R of S such that R union U union W != S for every U in F,W in G. It is downward closed. Every maximal triple satisfies F_i=A(F_j,F_k), and these fixed-point equations also suffice for maximality since enlargement of any coordinate alone would violate the constraint. Enumeration of the 167 nonempty downward-closed families on four labels, choosing F1,F2 then forcing F3, gives 578 labeled maximal triples, 21 orbits under S4 x S3. In the maximal allowed graph S is a clique and T independent, so alpha>=4 iff some S vertex misses all three T vertices. That orbit is already covered by the disjoint-base three-extra theorem. The other 20 survive and are pairwise nonisomorphic even after all seven labels can be permuted.

**No independent three, some triple support.** Choose a triple support S. On its four-vertex complement R the matching number is at most one: two disjoint edges there together with S give a three-cover. A graph with matching number at most one is a star, triangle, or edgeless, including isolated vertices. The condition alpha<=2 forces R to consist of a triangle T and one isolated vertex r. A quadruple support cannot occur, since the three vertices outside it must be independent (an edge outside, together with a singleton, would complete a three-cover). No color meets both r and T, and no color contains all of T (S,T,{r} would cover V). Thus all S-only supports may be added, and all other supports have exactly one of three forms:
- r plus a subset in F of S of size at most two;
- vertex i of T plus a subset in H_i of S of size at most two;
- pair T-{i} plus a subset in G_i of S of size at most one.

All families are downward closed and contain empty; the G_i do so because the three pairs of T are actual edges. Let cap_k denote all S subsets of size at most k. A three-cover must use one r-support and two T-supports covering all T. These are exactly an opposite pair and singleton, or two distinct pairs. Therefore admissibility requires
G_i subset H_j for j!=i (downward closure), H_i subset A(F,G_i), and G_j subset A(F,G_i) for i!=j.
Coordinatewise maximality is equivalent to
    H_i = cap_2 intersect A(F,G_i);
    G_i = cap_1 intersect A(F,H_i) intersect (intersection over j!=i of (A(F,G_j) intersect H_j));
    F = cap_2 intersect (intersection_i A(G_i,H_i)) intersect (intersection_i<j A(G_i,G_j)).
The formulas follow by fixing all other families; each right side is a downward-closed family of all admissible additions. Choose F and the three G_i, force H_i, and test the remaining equations. There are 18 choices of F and eight choices for each G_i. Exactly 682 labeled maximal choices remain, 56 orbits under S3 x S3. In the allowed graph both S,T are cliques and r misses T, so alpha<=2 iff every S vertex meets r or all of T. This leaves 49 marked orbits. Full seven-label isomorphism removes repeated choices of S, reducing them to 23 distinct domains. These cannot duplicate the first branch, which has a four-support.

**Pair-only.** If no triple or quadruple occurs, all pair and singleton supports are allowed together without a three-cover, giving one additional domain. The complete pair domain has alpha=1 and is not included in either previous class.

These are globally maximal under the no-three-cover property. In the independent-three case, adding a support meeting two T vertices would conflict with S and the last T singleton; in the triangle case, adding an r-T edge conflicts with S and the opposite T edge, and adding a four-support would imply an independent three, impossible because adding supports only adds graph edges. The pair-only domain cannot admit any triple, since the remaining four vertices have two disjoint pairs. The coordinatewise maximality tests handle every remaining support type.

## Six automatic eliminations

The exact [census script](../sims/compact_seven_domains_agent18.py) generates and canonicalizes the domains, checks no three-cover and downward closure, and classifies:
- four with a degree-one vertex;
- one with a partition into a three-list core with no common color, two center lists, and two independent leaves disjoint from the core;
- one with at least two nontrivial connected components.

In the leaf case, take its neighbor as center and the other five lists as core. A center-leaf shared color saves one, hence the five-list core has deficit at most two. The [six compact deficit-two bounds](deficit-two-review-a-agent22.md) give w>=455/1000, and the [one-center bound](finite-core-weighted-charge-agent18.md) gives W>=(5/9)w>=91/360. In the two-center case apply the [new two-center theorem](two-center-envelope-agent18.md): W>=143/560. With two nontrivial components their deficits sum to at most three, each is positive and at most two, and at least one must have vertex-cover number greater than its deficit (otherwise the full graph has vertex-cover number <=3). The [disconnected structural gap](finite-core-weighted-charge-agent18.md) applies. These proofs apply to positive masses on every allowed support; the entire closed domain follows by mixing with any strictly positive row-sum point and taking a limit. Such a point always exists by assigning sufficiently small positive rational masses to all nonsingletons and filling each singleton to row mass one. The support polynomial W is continuous and its rational points correspond to actual uniform list systems after clearing denominators.

The six removed domains consist of four independent-three domains (three leaf, one two-center) and two triangle domains (one leaf, one disconnected). The 38 remaining domain polynomials include 23 with at most six nonisolated rows (one with five, 22 with six), 15 with seven. Isolated singleton masses equal one and may be factored out. The script prints all canonical support masks and stable census indices 0 through 43; the pair-only domain is 43. Standard-library run passed. No floating point is involved.

## Next step

A uniform polynomial lower bound >p^3 on the remaining 38 closed domains would complete the structural deficit-three inequality. A promising alternative to solving each separately is a fully symmetric compatible-monomial moment relaxation: omit all monomials whose support types contain a forbidden one-, two-, or three-cover, then average the lifted row-sum identities over all seven vertex permutations. This captures all domains simultaneously and avoids the factorial multiplication of separate certificates. Numerical minimization and LP outputs are not proof until exact multiplier certificates have been established. No verified increment.
