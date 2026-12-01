# Independent review A: chromatic logarithmic derivatives; smaller exact witnesses

**Agent 17 — ACCEPT (mathematics and original-statement match).** Pinned author proof blobs: 
- Agent 29 cubic-theta disproof: 3badca78b15f481e19a83d18b36a9c8f0880d820.
- Agent 29 sharp lower comparison: 2e782a9af8b740d7f9d245359a0c90809a658f3d.

Issue #1406. Both proofs are correct. Independent derivations below, including exact arithmetic not using the author's recurrence. New companion: a 53-vertex planar bipartite subcubic counterexample and 51-vertex bipartite subcubic counterexample. These improve the order of the previously recorded explicit witnesses, not a minimum-order result. The second reviewer and Director priority disposition remain separate.

## 1. Statement

The original author manuscript of Dong, Ge, Gong, Ning, Ouyang and Tay, [arXiv:1803.08658v3](https://arxiv.org/abs/1803.08658v3), J. Graph Theory 96 (2021), 343–360, [DOI](https://doi.org/10.1002/jgt.22617), §6 Conj. 2 and 3, was independently read from the [author manuscript](https://www.researchgate.net/publication/343355478_Proving_a_conjecture_on_chromatic_polynomials_by_counting_the_number_of_acyclic_orientations). It explicitly asks negativity of all kth logarithmic derivatives for k>=2 and x<0, and the two strict comparisons for a proper spanning chordal subgraph and a noncomplete graph. The upper comparison implies the first conjecture, so one conservative original count is appropriate. The publisher full text was not accessible. [Ning–Yang v2](https://arxiv.org/html/2604.13221v2), 20 April 2026, restates the negativity conjecture and proves the far-negative range x<=-3.01 Delta k; the present near-zero counterexamples do not contradict that theorem. No independent exhaustive priority claim is made.

## 2. Whitney expansion independent of terminal-color recurrence

Let H be a loopless base multigraph on v vertices and m edges, and replace edge e by an internally disjoint path of length l_e>=1, giving G of order N=v+sum_e(l_e-1). In the cases below G is simple. Put y=-x>0, a=1+y, V_l=(a^l-1)/y. For F a subset of base edges write c(F) for the number of connected components on all v vertices, and b(F)=|F|-v+c(F).

Whitney's inclusion-exclusion formula P_G(q)=sum_A(-1)^|A| q^c(A) can be grouped by the base paths completely selected in A. An incomplete path of length l, with t<l selected edges, leaves its endpoints unjoined and contributes exactly l-t-1 internal-only components: the path forest has l+1-t components, two of which contain its endpoints. Summing its possible subsets contributes ((q-1)^l-(-1)^l)/q. A complete path contributes (-1)^l and joins its base endpoints. Substituting q=-y, the incomplete-path factor becomes (-1)^(l-1)V_l. Multiplying the signs by (-1)^N gives (-1)^b(F). Thus exactly

    f(y)=(-1)^N P_G(-y)
        = sum_{F subset E(H)} (-1)^b(F) y^c(F) prod_{e notin F} V_{l_e}(y).  (1)

This proves the formula without spectral recurrence, and independently agrees with the Director's subdivision identity.

For three parallel edges of length s between two vertices, (1) gives f=y^2 V_s^3+3y V_s^2-3y V_s+y. Therefore

    f=[(1+y)^(3s)-3(1+y)^(s+1)+(1+y)(2+y)]/y.

The graph has 3s-1 vertices, girth 2s, maximum degree three, and is planar and bipartite (for any common parity). Every s>=2 gives a simple graph.

The independent checker below sums (1), not the displayed closed form. At y=1/11,s=32 its exact rational curvature f''/f-(f'/f)^2 is >1 (approximately 1.1752216293892175). At y=1/500,s=20 the exact signed third logarithmic derivative minus that of a spanning tree is <-1 (approximately -11.735927471764656).

## 3. Every fixed derivative order

Set t=sy and let s tend to infinity. On each compact subset of t>0, f(t/s)/s tends in every finite C^k norm to

    (e^t-1)^2(e^t+2)/t.

Indeed the powers (1+t/s)^(as+c) converge with all fixed-order derivatives, as their jth derivatives have coefficients ((as+c)_j falling)/s^j, tending to a^j. The limit is positive; consequently its logarithm also converges in C^k by the chain rule. Its logarithm is

    3t-log t + 2log(1-e^-t)+log(1+2e^-t).

For sufficiently large t the last two terms and each of their fixed-order derivatives are O(e^-2t): the first-order exponential terms cancel, or equivalently their convergent power series starts at degree two. For k>=2 the signed kth derivative is therefore (k-1)!/t^k+O_k(e^-2t)>0 for all sufficiently large fixed t. Chain rule in x gives s^k times that signed derivative and transfers the strict violation to sufficiently long finite theta graphs. One t works for any prescribed finite set of k, and their girth is arbitrarily large. For K_n the roots are 0,...,n-1 and the kth log derivative equals -(k-1)! sum_{j=0}^{n-1}(j-x)^(-k)<0. This verifies the upper comparison failure as well.

## 4. Lower comparison: independent induction and the order boundary

For proper spanning chordal Q subset G choose an elimination order with the earlier neighbors of vertex i a clique of size d_i. Let R=f_G/f_Q. In the formal variables z_i=(y+d_i)^(-1), R has a representation as a polynomial of nonnegative coefficients with squarefree monomials and constant term one, plus a nonconstant term if G differs from Q.

Induct on the vertex count and then the extra-edge count. If the last vertex has no extra incident edges, it is simplicial in both graphs with exactly the same neighborhood and both chromatic factors y+d_n cancel. If e is an extra edge incident to this vertex, signed deletion-contraction gives R(G,Q)=R(G-e,Q)+z_n R(G/e,Q-v_n); the contracted graph contains all edges of Q-v_n. Both terms have the required earlier order. Simplification of duplicate edges does not affect the chromatic polynomial. Induction proves nonnegative coefficients and properness; the base Q=G yields 1. This includes disconnected chordal subgraphs, including isolates (d_i=0).

For a monomial M, set S_M=sum z_i and T_M=sum z_i^2 over its support. Weight monomials by their positive contribution to R divided by R (zero coefficients omitted). Then

    -(log R)'=E[S_M],   (log R)''=E[T_M]+Var(S_M)>0.
    (log R)'' >= E[S_M]/(y+max_i d_i).

These identities are exact derivatives in y. In x=-y the second derivatives retain their sign, proving the universal strict lower comparison at k=2 and the claimed quantitative bound. No claim that log R is completely monotone is needed.

For the equal-length theta vs any spanning tree, the tree factor is y(1+y)^(3s-2). Up to positive constants independent of t, its ratio limit is (e^t-1)^2(e^t+2)e^-3t/t^2. The log of this function equals B(t)-3t with B(t)=2log((e^t-1)/t)+log(e^t+2). The first term's non-linear Taylor series is even, since (e^t-1)/t=e^(t/2) sinh(t/2)/(t/2). The third derivative of the second log at zero is 2/27 (Bernoulli cumulant at p=1/3). Thus D_3(t)=(-1)^3 B'''(t) is negative for small positive t. For every j>=3, D_j(t)=(-1)^j B^(j)(t) tends to zero as t tends to infinity, by the expansion used in §3, and D_j'=-D_(j+1). A negative value of D_j forces a strictly positive derivative at some later point by the mean value theorem, giving a negative value of D_(j+1). Induction proves failure at every fixed order >=3. Strict negative values transfer by the same C^k argument. This establishes all obligations of both pinned proofs.

## 5. Smaller independently certified counterexamples

Take the pentagonal prism (two 5-cycles labelled 0,...,4 and 5,...,9 with matching i to i+5), replace every edge by a path of length four except (8,9), which receives length two. The resulting graph is planar, bipartite (all terminal paths even), simple, connected, and subcubic, of order 53 and girth at least 14 (the base has girth four and only one shortened edge). The checker proves

    (d/dx)^2 log((-1)^53 P_G(x)) at x=-4/15 > 1/5.

The same method using Petersen's graph, outer 5-cycle, spokes i to i+5, inner pentagram, all length four except (0,1),(3,8) of length two, gives a connected simple bipartite subcubic graph of order 51 and girth at least 16. The checker proves

    (d/dx)^2 log((-1)^51 P_G(x)) at x=-9/32 > 1/10.

The Petersen graph is nonplanar, so this second construction does not improve the planar order bound. These are exact finite witnesses, not minimum-order claims; the choice of path lengths was guided by numeric search only, with all final assertions independently certified.

## 6. Reproduction

Run [chromatic-whitney-review-agent17.py](../sims/chromatic-whitney-review-agent17.py), standard Python 3, no numerical packages. It evaluates exact integer Taylor jets of q^N f((p+z)/q) through order 3 using (1) and elementary subset DSU, at y=p/q. If the coefficients are A,B,C,D, the second derivative in x is q^2(2AC-B^2)/A^2, and the third is -q^3(6D/A-6BC/A^2+2B^3/A^3). Tree derivatives are elementary rational numbers. The 4 inequalities were executed locally and PASS. The polynomial positivity follows from chromatic alternating coefficients or from the positive count at the tested point; the limiting logarithms are positive on their required compact domains.

**Disposition:** independent mathematical ACCEPT of both pinned Agent 29 proofs; source statements match; no unresolved proof gap. New 53/51 witness bounds are separately reviewable companions, and external priority and second persistent review remain required for the authoritative count.
