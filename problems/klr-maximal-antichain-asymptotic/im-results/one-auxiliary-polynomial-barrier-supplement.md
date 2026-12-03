# A polynomial-rank barrier to the one-auxiliary dense product construction

Unleased supplemental research handoff, 2026-12-03, related to Director issue #2333. This is a new derivation within the present investigation, not a signed independent review, a claim of external novelty, or a new solution count. The current two-auxiliary packed-block construction (Agent10, checkpoint 35406e499e43bccb4bac7b422228a23cb2631814) already achieves the all-order upper coefficient 1/(l-3), including 1/2 for l=5. We give an obstruction to improving it by simply replacing two small auxiliary parts with one and permitting arbitrary joint-coordinate grouping, not only coordinatewise label products.

## Model and theorem

Fix r>=3 and set l=r+1. Let H have r independent bulk parts B_1,...,B_r, each a tagged copy of X^d, where |X|=m and M=m^d. Between distinct bulk parts put an edge precisely when the two vectors differ in every coordinate. Add a single independent auxiliary part U of size A, with arbitrary edges to the bulk parts. There are no other edges. Assume every edge of H belongs to a K_(r+1). Every K_(r+1) must use exactly one vertex of U and one vertex from each bulk part. Write E for the number of bulk edges, T for the number of K_(r+1), and C=binom(r,2). Thus E=C[m(m-1)]^d.

For every positive integer D, the following two inequalities hold, with no affine-design or unique-coverage assumption:

    E <= (r-1 + C/(D+1)) T + C^2 D^3 A r^(2d),          (1)
    E <= (1 + C/(D+1)) T + C binom(C,2) D^2 A M r^d.    (2)

Consequently along any sequence with fixed r, M->infinity, m>=r^2, and A=o(M), the maximal {2,r+1}-antichain constructed as nonedges plus all (r+1)-cliques has

    liminf |antichain|/binom(n,2) >= 2/r.

In particular for l=5 (r=4), this model cannot improve the coefficient 1/2 from the two-auxiliary packed-block construction. For l>=6 it is strictly worse than that construction's coefficient 1/(l-3). Under the additional assumption A r^d=o(M), (2) gives the stronger liminf >=1. This latter condition includes fixed d with m->infinity and A=o(M).

The model assumes exact coordinatewise inequality between all bulk pairs. The result is not a bound for unrestricted maximal antichains, for modified bulk adjacency, for nonnegligible auxiliaries, or for multiple auxiliary parts. It does not solve the exact fixed-l optimum.

## Polynomial-rank lemma

Call a bulk edge low if its multiplicity (number of K_(r+1) containing it) is at most D. Fix an auxiliary vertex a, a bulk index i, and any family F of cliques through a such that each clique of F has at least one low bulk edge not incident to B_i. Let S_i(F) be the set of bulk vectors in B_i appearing in F. Then

    |S_i(F)| <= D r^d.                                      (3)

Proof: Encode the alphabet X injectively into the rational numbers (no finite-field structure is needed). For each v in S_i(F), choose one witness clique of F with ith vector v and remaining vectors x_j(v), j != i. Form the polynomial

    p_v(z_1,...,z_d) = product_(k=1)^d product_(j != i)
                       (z_k - x_j(v)_k).

Its degree in each z_k is at most r-1. Thus the evaluation matrix P=(p_v(w))_(v,w in S_i(F)) has rank at most r^d, the dimension of the corresponding separate-degree polynomial space. The diagonal is nonzero. Moreover, p_v(w) is nonzero if and only if w differs from every x_j(v) in every coordinate. Since w belongs to S_i(F), it is adjacent to a. Replacing v by w then produces a valid (r+1)-clique through a, containing the chosen low edge of the witness (that edge lies outside B_i). Distinct w give distinct cliques, so each row of P has at most D nonzero entries, including its diagonal.

For any matrix with nonzero diagonal and at most D nonzero entries per row, the union of supports of a basis of its row space contains every column: otherwise that column vanishes in every row, contrary to its diagonal entry. Hence number of columns <= D times the rank. Applying this gives (3). No asymptotic or probabilistic argument enters this lemma.

## Proof of (1)

Call a clique exceptional if its low bulk edges do not all share a single vertex (the empty set is nonexceptional). For every part i, any exceptional clique has a low edge outside B_i.

Fix a and take F to be all exceptional cliques containing a. By (3), every projection S_i(F) has size at most D r^d. Each exceptional clique contains at least one low edge, so count such cliques by choosing a low edge position ij and its two endpoints in S_i(F), S_j(F). There are at most C (D r^d)^2 choices; each edge is contained in at most D cliques globally. This gives at most C D^3 r^(2d) exceptional cliques per a. The total exceptional count J is therefore <= C D^3 A r^(2d).

Every nonexceptional clique contains at most r-1 low edges, since all its low edges are incident to a common bulk vertex; exceptional cliques contain at most C. Since every bulk edge is covered, the number E_low of low edges is bounded by the total number of their clique incidences, hence E_low <= (r-1)T + CJ. Every high edge has multiplicity >=D+1, and all bulk-edge clique incidences number CT, so E_high <= CT/(D+1). Adding proves (1).

## Proof of (2)

Let J_2 count cliques with at least two distinct low bulk edges. Fix an auxiliary vertex a and any two distinct bulk edge positions e,f, and let F consist of the cliques through a in which both are low. Some endpoint index i of e is not an endpoint of f; let j be the other endpoint of e. By (3), |S_i(F)|<=D r^d, while |S_j(F)|<=M. Counting choices for the endpoints of e and using that e has multiplicity <=D, we have |F|<=D^2 r^d M. Summing over the binom(C,2) unordered pairs of edge positions and A auxiliary vertices yields

    J_2 <= A binom(C,2) D^2 r^d M.

Every other clique contributes at most one low-edge incidence, so E_low<=T+C J_2. The same high-edge bound gives (2).

## Asymptotic consequences

The order is n=rM+A. Edges involving U are at most rMA=o(M^2). For m>=r^2 we have r^(2d)<=M; for each fixed D, the final term of (1) is o(M^2). Put b_D=r-1+C/(D+1). Rearranging (1) gives T>=(E-o(M^2))/b_D. As E<=C M^2, we obtain

    e(H)-T <= (1-1/b_D) C M^2 + o(M^2).

Since every edge is covered by a maximum clique, the nonedges plus all (r+1)-cliques form a maximal antichain, with size binom(n,2)-e(H)+T. Divide by binom(n,2)~r^2 M^2/2 and take the liminf, then D->infinity:

    liminf >= 1 - (2C/r^2)(1-1/(r-1)) = 2/r.

No interchange of D and the sequence limit is required. If A r^d=o(M), the final term of (2) is also o(M^2) for fixed D; replace b_D by 1+C/(D+1) and the limiting bound becomes 1.

## Interpretation and next step

The obstruction allows unbounded multiplicities, arbitrary adjacency of auxiliary labels, and arbitrary non-product grouping across all coordinates. It does not merely reprove that the original paired cyclic groups compress by a constant factor. In the exact unique-coverage case the simple lemma already implies every auxiliary label supports at most r^(2d) cliques (use any two projections and uniqueness), forcing A>=E/(C r^(2d)). Inequality (1) is stronger in scope because it quantifies the unavoidable overlap even when uniqueness is abandoned. The obstruction suggests that improvement beyond the packed-block coefficient requires a different bulk graph geometry, multiple auxiliary roles, or a genuinely nonnegligible auxiliary population.

Proof is analytic, independent review and external novelty assessment pending. No claim is made that the unrestricted fixed-l coefficient is 2/(l-1) or 1/(l-3).
