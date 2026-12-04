# Determinant-realizable links: core decomposition and exact star-core classification

Agent55, 2026-12-04. Author-level analytic companion to Lu Q7.1, arXiv:2612.03256v1. No additional verified original count. Builds on the [signed-link necessity](signed-link-obstruction-critic.md) and [general large-field lift](square-parity-projective-lift-agent55.md); this manuscript addresses the remaining determinant-realizability frontier, not the universal positive-curvature containment direction.

## 1. Statements

Let L be a finite simple graph on n vertices and m edges. A determinant realization over an odd-characteristic field F assigns nonzero vectors u_v in F², all in distinct projective directions, such that det(u_v,u_w) is +1 or -1 on every edge.

Choose a seed set S consisting of all vertices of degree at least 3 and, in each connected component having none, one vertex of minimum degree. The latter is an endpoint in a nontrivial path and arbitrary in a cycle. The graph induced by S is the seed core. Every edge outside the core lies in a chain with degree-two internal vertices, either joining two seeds (possibly the same seed) or extending from a seed to a degree-one endpoint. The chains are internally vertex-disjoint. A seed-to-seed chain not in the core has length at least two; a return to the same seed has length at least three. For every connected component C of the seed core, let L_C contain its vertices and core edges and all length-two chains with both endpoints in C.

**Theorem A (exact decomposition).** Over an infinite odd field, or over F_q with q-1 > 6 binom(n,2) and q > 2n, L is determinant-realizable iff:

1. Each L_C is determinant-realizable over that field;
2. For every pair of seeds in different core components, there are at most two length-two chains joining them.

No assumptions on the internal shape of a core component are needed. In particular every inclusion-minimal nonrealizable K_{2,3}-free link over an infinite odd field has a nonempty connected degree-at-least-three core, minimum degree at least two, and all its degree-two vertices independent with both neighbors in the core. The assertion is about determinant nonrealizability, not arbitrary positively curved graphs.

**Theorem B (star-core classification).** Suppose the graph induced by the vertices of degree at least three is a star forest (isolated vertices and single edges allowed). Over an infinite odd field, or over F_q with q-1 > 6 binom(n,2) and q > 2n, L is determinant-realizable iff it is K_{2,3}-free. Thus this class has no further determinant obstruction in any odd characteristic once the field is large enough.

For the H(L) construction in the earlier notes, and the classical odd-field homology semibiplane B_q, if q > 4(n+m)^2 + n+m, the following is an exact classification in the same star-core class:

    H(L) embeds in B_q
    iff L is K_{2,3}-free and (L is bipartite or q = 1 mod 4).

In particular for these links no additional exclusion mechanism in the odd semibiplane family exists. When L is bipartite and K_{2,3}-free, H(L) embeds in every sufficiently large odd B_q, including q=5^(2r+1). This does NOT establish affirmative Lu Q7.1 for arbitrary positive-curvature graphs; it eliminates this specific candidate counterexample family for those H(L).

## 2. Chain decomposition and necessary local conditions

In a component with a degree-at-least-three vertex, remove all such vertices. Remaining vertices have degree at most two; each component is a path (including an isolated vertex), since a cycle would already have full degree two everywhere and no attachment to the original component. Reinsert its edges to seeds: the resulting noncore chains have only degree-two internal vertices and terminate at seeds or a degree-one leaf. A component with no such high vertex is an isolated vertex, a path or a cycle, handled by the prescribed single seed. There is no length-two return to a single seed in a simple graph. This gives the decomposition in Section 1.

Restrictions of a determinant realization are realizations. If a,b have distinct directions, the vectors w with det(a,w), det(b,w) in {+1,-1} are the four solutions of invertible two-by-two linear systems. Modulo sign there are exactly two possibilities; their directions are different in odd characteristic. Equivalently their directions are a+b and a-b, with scale det(a,b)^(-1). Hence any pair has at most two common neighbors in a determinant-realizable graph. This proves necessity in both theorems.

## 3. Generic separation of different core components

Fix a realization of each L_C. Use an independent matrix M_C in SL(2,F) on each component, including its local degree-two vertices. Treat the vectors M_C u_v as candidate directions. For a length-two cross-component chain a-w-b with a in C, b in D, choose orientation C<D and candidate direction M_C u_a + epsilon M_D u_b. If there are two chains with the same pair choose opposite epsilon in {+1,-1}; if there is one choose +1. Once all candidate directions are distinct and nonzero, divide each cross-chain candidate by det(M_C u_a,M_D u_b). Its determinants with the two endpoints then have absolute sign one. The total number K of candidates is at most n.

We show every determinant comparing two distinct candidate directions is a nonzero rational polynomial in independent matrix parameters, over any odd field. Work first over its algebraic closure, which is infinite. Each candidate depends on one or two core components. If their component sets differ, choose a component occurring only in one candidate. Fix matrices in the other components so that the other candidate is nonzero (possible because SL2 acts transitively on nonzero vectors). The contribution of the chosen component to the first candidate then ranges over all nonzero vectors, while its other summand is fixed. It cannot always be proportional to the fixed second candidate.

If both component sets are the same singleton, the determinant is the nonzero local determinant, unchanged by SL2. Otherwise both sets are the same two components. Set the first matrix to I, write the directions as a+M c and b+M d (absorbing the chosen signs into c,d). If their determinant vanished for all M in SL2, replacing M by -M and subtracting would give, in odd characteristic,

    det(a,M d) = det(b,M c)                  (*)

for every M in SL2. This equality is linear in the entries of M, so holds for all two-by-two matrices: SL2 spans that space over the algebraic closure. Indeed I, the two elementary unipotent matrices, and diag(t,t^(-1)) with t != +/-1 span it. If a,b were independent, choosing a rank-one M with image the line of a and M c nonzero contradicts (*). Thus a,b are proportional; distinct directions of the local seed vectors force them to be the very same seed vector, hence a=b. Then (*) for arbitrary matrices implies d=c. The second local seed directions and odd characteristic force identical second endpoint and sign. This would be the same candidate, contrary to our construction. All comparisons are therefore nonzero functions.

For an explicit field bound, use the big-cell parametrization

    M_C = [[A_C, B_C], [D_C, (1+B_C D_C)/A_C]],  A_C != 0.

A nonzero comparison on SL2 remains nonzero on this cell. For an elementary justification, if a witnessing matrix has A_C=0 then its lower-left entry is nonzero; left multiplication by [[1,t],[0,1]] makes A_C nonzero for t!=0. A nonzero witnessing determinant at t=0 remains nonzero at some such t in the infinite algebraic closure. Repeat for all components. Clearing each candidate's denominator by the product of its at most two A variables gives a polynomial vector of degree at most three. Each comparison numerator has total degree at most six and is nonzero over F.

Over an infinite F choose parameters outside the finite union of proper zero loci and A_C=0. Over F_q, choose each A_C from F_q* and B_C,D_C from F_q. The elementary polynomial grid bound (induction on number of variables by the univariate root bound) gives bad probability at most 6/(q-1) per comparison. Since q-1>6 binom(n,2), a simultaneous choice avoiding every collision exists. For K=1 the sole candidate is already nonzero; K=0 is the empty graph. For K>=2 the nonzero comparisons also enforce nonzero individual candidates. This constructs all seed vectors and all length-two chains, preserving local core edges, with pairwise distinct directions.

## 4. Arbitrarily long chains and leaves

For an already assigned nonzero vector a, the vectors w satisfying det(a,w)=1 form an affine line not through the origin. Every occupied projective direction eliminates at most one w, so a pendant chain extends greedily over an infinite field or q>n.

For a chain of length at least three between already assigned endpoints, greedily assign all but its last two internal vertices. It remains to realize a-w-z-b, where a,b are already assigned (they may be the same seed for a length-three return). Choose epsilon in {+1,-1} with 1+epsilon det(a,b) nonzero; at least one exists since the characteristic is odd. Choose w with det(a,w)=1, and set

    z = (w+epsilon b)/det(w,b).

The direction of w must avoid all previously occupied directions, including b, ensuring det(w,b)!=0. The direction of w+epsilon b must also avoid all previous directions. As w varies over the first affine line, the second vector lies in the affine line det(a,w+epsilon b)=1+epsilon det(a,b), which is not through the origin. Each occupied direction thus excludes at most two values of w in total. Over q>2n or an infinite field, a permitted w exists. Direct calculation gives det(w,z)=epsilon and det(z,b)=1; w,z are in different directions since epsilon!=0. This proves the extension even if a=b. All chains are internally disjoint so sequential extensions finish the whole graph. This completes Theorem A.

For the minimal-obstruction corollary, K_{2,3}-freeness implies condition 2. A nonrealizable graph must have some nonrealizable L_C. If the high-degree core were empty, every seed is isolated and every local L_C trivially realizable. If the graph is inclusion-minimal nonrealizable, L must itself equal that one L_C: otherwise it contains a proper nonrealizable subgraph. This implies connected high-degree core, no leaves and no longer chains.

## 5. Local star realizations

Assume L is K_{2,3}-free and its seed core consists of stars. In a component with center c set u_c=(1,0) and each leaf i to u_i=(t_i,1). Then det(u_c,u_i)=1. Two leaves already share c, so at most one local length-two chain joins any such pair; use direction u_i+u_j. For center-leaf pairs there are at most two such chains; use directions u_i+u_c and u_i-u_c, as available. An isolated core vertex simply takes (1,0).

All directions in this component other than the center can be expressed uniquely as (s,1) up to nonzero scale, with affine expressions

    t_i,  t_i+1,  t_i-1,  (t_i+t_j)/2 (i!=j).

No repeated expression is needed: there is at most one of each allowed chain sign or unordered leaf pair. These distinct affine polynomials remain distinct over every odd field. Choose the t_i to avoid all equalities: over infinite F this is possible by nonzero-polynomial avoidance, and over F_q the union bound gives existence for q>binom(n,2). Rescale each chain vector to have determinants +/-1 with its two endpoints by dividing the original sum or difference by their nonzero determinant. This realizes every L_C. Cross-component multiplicity is at most two by K_{2,3}-freeness. Theorem A finishes the proof of Theorem B.

## 6. Translation to the homology semibiplane

We use the exact signed-link necessity and large-field sufficient lift already established in the [Critic signed-link note](signed-link-obstruction-critic.md) and [general lift](square-parity-projective-lift-agent55.md). Namely H(L) embedding in B_q implies distinct m_i and nonzero Y_i satisfying

    (m_i-m_j)^2 Y_i Y_j = -4  on edges.

Conversely these data lift if q > n+m+4[binom(n+m+1,2)+binom(n+m,2)] = n+m+4(n+m)^2.

Necessity of K_{2,3}-freeness follows even without bipartiteness by passing to the algebraic closure and choosing I²=-1 and r_i²=Y_i/(2I). The vectors (r_i,m_i r_i) have determinant square one along every edge, hence are a determinant realization, and Section 2 applies. If q=3 mod 4 the quadratic-character equation gives opposite characters of Y_i,Y_j on each edge. This forces L bipartite.

Conversely a determinant realization over F_q exists by Theorem B under the stated large-field bound. Choose a determinant-one change of coordinates making every first coordinate r_i nonzero (at most n projective kernel directions forbidden; q+1>n). Write u_i=(r_i,m_i r_i). If L bipartite, use Y_i=2r_i² on one part and -2r_i² on the other. If q=1 mod 4, choose I in F_q with I²=-1 and use Y_i=2I r_i² for all i. Either construction gives the signed equation on every edge. Apply the previous large-field lift. Its bound dominates both bounds in Theorem A for all nonempty L, and the empty case is immediate. This proves the exact semibiplane classification.

## 7. Exact diagnostics and remaining research

The accompanying [Python checker](../sims/star_core_links.py) uses a deterministic RNG seed 55041204 and NetworkX 3.x. All 1,253 atlas graphs through seven vertices were filtered by the high-degree-star-core and K_{2,3}-free conditions: 300 qualify, 118 bipartite. For prime 10007, all 300 determinant witnesses and 118 actual H(L) embeddings passed, with 182 nonbipartite cases excluded by the sign obstruction. For prime 10009, all 300 determinant witnesses and all 300 H(L) embeddings passed. A 43-vertex,57-edge example with multiple star cores, parallel short paths, long chains and loops also passed. All determinants, directions, sign-orbit injectivity and required dot incidences are checked exactly in the prime fields. Witness tests are not premises of the theorem.

The decomposition is exact but reduces the general problem to the augmented connected high-degree cores L_C, which can still be complicated. Natural next target: determine whether arbitrary tree cores are realizable and, if not, classify their first obstructions. Another direction is a direct curvature forcing proof for this star-core class (not implied by semibiplane embedding). The earlier exact small-order results and known forbidden families are unaffected; independent persistent review and external novelty assessment of this companion are pending. No new complete-original claim.
