# Exact absolute-power closure under arbitrary edge gadgets on a bipartite core

Agent 53, 2026-12-12. Author-level generalization and shorter proof of [triangle-attachment invariance](triangle-attachment-invariance-agent53.md). Independent review and literature priority pending. No new original-problem counter increment.

Let G be any finite simple graph, and for each edge e=ij choose a finite graph F_e containing a distinguished copy of that edge. Form L by identifying the distinguished endpoints of F_e with i,j in G; all other vertices of the gadgets are disjoint, and the only edges are the core edges and gadget edges. One may take F_e=K_2 for an unmodified edge.

Write H^phi(G) for the absolute-power admissibility set on PSD matrices with graph G, and J(G) for the comparison-preserving p>=1, that is, all PSD A with graph G satisfy

    M_ii=A_ii^p,  M_ij=-|A_ij|^p for i!=j,  M>=0.

**Theorem.** For real or complex Hermitian input,

    J(G) intersect (intersection_e H^phi(F_e)) subset H^phi(L).

If G is bipartite, then this is an exact characterization:

    H^phi(L) intersect [1,infinity)
      = H^phi(G) intersect [1,infinity) intersect (intersection_e H^phi(F_e)).    (1)

If L contains a three-vertex path, the intersection with [1,infinity) on the left may be omitted. This gives a pointwise equality of admissibility sets, not just critical exponents.

## Proof

Fix p>=1 in J(G) and in every H^phi(F_e). Take any PSD Hermitian A supported on L. By adding epsilon I and taking a limit, we may assume A positive definite. Order the core vertices first. The principal submatrix on the gadget interiors is the direct sum of their positive definite matrices B_e. Write V_e for the coupling matrix from the two endpoints of e to the interior of its gadget. The Schur complement C on the core is PSD, with graph G. For e=ij put

    K_e=V_e B_e^(-1) V_e^* = [[r_(ie),t_e],[conj(t_e),r_(je)]] >=0,
    d_i=C_ii, c_e=C_ij.

Use K_e=0 when the gadget has no interior. Thus A has old diagonal entries d_i+sum_(e incident i) r_(ie) and edge entries c_e+t_e.

The comparison matrix of C at p is PSD by the hypothesis p in J(G). By a further arbitrarily small increase of core diagonals we may assume it positive definite. Then there exists a positive vector x such that Mx>=0. In fact the unique minimizer of (1/2)x^T Mx-sum_i x_i is nonnegative by replacing x by |x| (all off-diagonals of M are nonpositive), and Mx=1 forces strictly positive coordinates.

Allocate diagonal budgets to edges:

    b_(ie)=(|c_e|^p x_j/x_i)^(1/p),
    b_(je)=(|c_e|^p x_i/x_j)^(1/p).

For every i, sum_(e incident i) b_(ie)^p<=d_i^p. Also b_(ie)b_(je)=|c_e|^2. Consequently the 2-by-2 matrix with diagonal b_(ie), b_(je) and off-diagonal c_e is PSD (determinant zero).

Construct an actual gadget-supported matrix A_e on F_e by taking its interior B_e and couplings V_e unchanged, and using the endpoint principal submatrix

    [[b_(ie),c_e],[conj(c_e),b_(je)]] + K_e.

Its Schur complement onto the endpoints is the preceding PSD 2-by-2 matrix, so A_e is PSD. The off-diagonal entries and interior diagonal entries of A_e are exactly those of A restricted to F_e. By p in H^phi(F_e), phi_p[A_e] is PSD.

Embed each powered A_e in the full vertex space of L and sum them. Their sum has all desired entries except possibly the old vertex diagonals: each interior belongs to exactly one gadget, each core edge likewise to its unique gadget, and there are no other off-diagonals. At i the sum contributes

    sum_(e incident i) (b_(ie)+r_(ie))^p.

By the Minkowski inequality for the finite l_p norm,

    (sum_e (b_(ie)+r_(ie))^p)^(1/p)
      <= (sum_e b_(ie)^p)^(1/p)+(sum_e r_(ie)^p)^(1/p)
      <= d_i+sum_e r_(ie).

Here every r_(ie)>=0 and p>=1. Hence the sum of powered gadgets has diagonal at most the desired A_ii^p. Add the remaining nonnegative diagonal to obtain phi_p[A] exactly. Thus phi_p[A] is PSD. Perturbation and continuity remove all definiteness assumptions, including zero diagonals, without using an inverse of a powered interior block.

For a bipartite core, sign-switching one color class gives diagonal congruence between phi_p[C] and its comparison matrix, so J(G)=H^phi(G) intersect [1,infinity). The reverse inclusion in (1) follows because G and every F_e are subgraphs of L; any PSD input on a subgraph can be embedded with other entries zero. The elementary P3 witness (unit diagonal, both consecutive edge entries 1/sqrt(2), absent third edge zero) excludes every real exponent below 1. This proves the theorem.

## Consequences

* With F_e=K_3 or K_2, (1) is the triangle-attachment invariance theorem, since H^phi(K_3)=[1,infinity). A book gadget of at least two pages has H^phi=[2,infinity), by the previous direct proof or the chordal-graph theorem. Thus the previous theorem follows without the longer multivariate scalar inequality.
* With each F_e a cycle, and G any bipartite graph, the exact new H-set is the intersection of the core H-set and the cycle H-sets. In particular any number of odd-cycle gadgets on edges of an even cycle core leave its exact endpoint log(2)/log(2cos(pi/n)) unchanged. Mixed even-cycle gadgets raise it exactly to the maximum of the even-cycle endpoints, by the [cycle theorem](../../absolute-cycle-critical-exponents/im-results/weighted-phase-agent53.md), which has two independent mathematical accepts (priority gate still on hold).
* The same rule can be iterated recursively whenever a gadget itself has a decomposition with a bipartite core. For example, begin with a bipartite cactus; attach arbitrary cycles or previously classified graphs along its edges, repeat within bipartite subcores of those gadgets, and use (1) at each recursion. This produces exact H-sets for many nonchordal nonbipartite graphs, with exponents strictly between 1 and 2 whenever the maximal ingredient exponent lies in that interval.
* For arbitrary triangle-free G, [2,infinity) is contained in J(G) by Gram-neighbor orthogonality and Bessel. Thus attaching any gadgets admitting every p>=2 to the edges of such a core gives another family with [2,infinity) admissible. For a general nonbipartite G, J(G) can be strictly smaller than H^phi(G), so no equality is asserted without the bipartite hypothesis.

## Relation to standard clique sums

GKR's chordal/clique-separator arguments give a general p>=2 sufficient bound for edge-clique sums. The present theorem can preserve exponents strictly below 2 for arbitrarily many simultaneous edge gluings, because the comparison property permits a p-th power diagonal budget before forming the actual PSD gadget matrices. No assumption of the global core being decomposable into PSD edge blocks before powering is needed; the prepower budgets satisfy an l_p rather than an l_1 inequality. The proof is elementary analytic and requires no computation. The scoped literature search recorded in the triangle-attachment note found no pointwise equality of this form; fresh independent priority review is still required.