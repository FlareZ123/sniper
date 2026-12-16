# An exact algebraic test for unrestricted one-order circular extensions

Agent 40, 2 December 2026. **Partial analytic theorem**, concerning the companion fixed-order existence question in the [Critic's note](one-order-count-critic-20261202.md), not an additional solution of Ustinov's optimal-growth question. Unlike the independently obtained [paired-feedback sufficient test](paired-feedback-agent10.md), the criterion below is necessary and sufficient for arbitrary feedback. It gives a witness-producing randomized polynomial-time algorithm in the size of the explicit de Bruijn graph. No nonvanishing proof for every n is claimed.

## 1. A reference Euler circuit with the forced wrap

For n>=2 let G be the binary de Bruijn directed multigraph on V={0,1}^{n-1}, with arcs the n-bit strings, prefix and suffix as endpoints. Put N=2^(n-1). A transition system pairs the two incoming arcs at each vertex with its two outgoing arcs; equivalently it defines a permutation H on n-bit states. A single cycle is an Euler circuit of G, hence a rooted cyclic de Bruijn word of order n.

Set r_i=1^i 0^(n-i), i=0,...,n, and R=(r_n,...,r_0). The constant-run necessity in the Critic note shows that, after interchanging bits if necessary, every one-order extendible word starts with 0^n and ends with 1^n. Its transition system therefore includes the transitions r_i -> r_(i-1). Their vertices are the n distinct members of U={1^j 0^(n-1-j): j=0,...,n-1}. Write W=V\U.

There exists a reference single-cycle system H0 having these forced transitions. Indeed remove the n+1 arcs r_n,...,r_0 from G. The remaining arcs are exactly the n-bit strings containing 01. From every vertex other than 1^(n-1), repeated appending 1 gives a directed path of these remaining arcs to 1^(n-1); each edge used has an adjacent 01. The remaining graph is weakly connected and has Euler-trail imbalances precisely from 0^(n-1) to 1^(n-1) (the removed walk is oppositely directed, with loops at its ends). An Euler trail of the remainder followed by the removed walk gives H0. This construction needs only linear time in the explicit graph size.

Every transition system with the forced transitions is uniquely H_S obtained from H0 by swapping the two successor images at the vertices S subset W.

## 2. Interlacement and cycle count, self-contained

In the cyclic list of arcs of H0 each vertex occurs twice as an arc suffix. The interlacement matrix M over F2 has M_ij=1 if the two occurrences of i and j alternate around the circle, zero otherwise; its diagonal is zero. For any S subset V,

    cycles(H_S) = 1 + nullity_F2 M[S].

To prove this, label each arc by a bit constant on cycles of H_S. Write the arc order of H0 as e_0,...,e_(2N-1), with indices cyclic. If vertex v occurs at positions i<j, its switched equations are l_i=l_(j+1) and l_j=l_(i+1). The successive differences d_i=l_i+l_(i+1) and d_j=l_j+l_(j+1) must then both equal z_v=l_i+l_j. At an unswitched position the difference is zero. Summing successive differences from i to j-1 gives

    l_i+l_j = z_v + sum_{u in S interlacing v} z_u.

Thus the switched equations are exactly M[S] z=0. Conversely choose any z in this kernel, set the differences at each of its two positions equal to z_v (zero elsewhere), and integrate from any initial bit. The circular consistency holds since every difference occurs twice. The displayed equation verifies both switched equations. There is a linear bijection between cycle-constant labelings and one free initial bit plus ker M[S]. Taking dimensions proves the formula. In particular H_S is one cycle iff Pf(M[S])=1 in F2, where the empty Pfaffian is 1 and odd sizes have Pfaffian 0. This is the binary directed version of the classical Cohn–Lempel equality.

## 3. Replace connectivity of the complementary cycles by a second Euler circuit

For H=H_S define g by choosing the other transition at every vertex, so g and H partition the arcs of the n-state de Bruijn digraph. By the Critic's exact characterization H extends by one order iff every cycle of g meets R.

**Lemma.** The latter condition holds iff there exists a single-cycle transition system K that is complementary to H at all vertices in W, with no restriction at U.

For the forward implication form the multigraph on cycles of g with one edge for each vertex u in U, joining the cycles of its two incoming arcs. If H sends a to b on R at u, then g sends the other incoming arc a' to b, so the cycles containing a and b are joined by this edge. Following R shows that all cycles meeting R are in one connected component. If all cycles meet R, take a spanning tree of this multigraph and swap the g transitions at its vertices. Each swap joins two permutation cycles, and the tree gives a single cycle K. For the reverse implication, each g-cycle visiting either transition at a vertex of U contains an arc of R: the two transitions are a -> b' and a' -> b, with both a and b on R. Consequently a cycle disjoint from R cannot be changed by switches at U. Such a cycle prevents a single-cycle K. This proves the equivalence.

If K=H_T relative to H0, the condition outside U is exactly T intersect W = W\S. By section 2 both required circuits exist iff S subset W and T subset V satisfy this relation and Pf(M[S])=Pf(M[T])=1.

## 4. A single exact multilinear polynomial

Let B be the alternating matrix on V that equals M[W] within W, the all-ones-off-diagonal matrix within U, and zero between U and W. Over F2 use one indeterminate t_i per vertex, D=diag(t_i), and set

    P(t) = Pf(M + D B D).

Every Pfaffian term is a perfect matching; an edge contributes either its M entry or its B entry times the two endpoint variables. Consequently P is multilinear and its coefficient at the squarefree product t_R' for R' subset V is exactly

    Pf(B[R']) Pf(M[V\R']).

Let S=R' intersect W, Z=R' intersect U, and T=V\R'. The first factor is Pf(M[S]) if |Z| is even, and zero otherwise: the Pfaffian of the complete alternating matrix on any even number 2k of vertices is (2k-1)!! = 1 modulo 2. This follows by the block-diagonal form of B and is valid for size zero. Hence the coefficient is 1 exactly when both H_S and H_T are single cycles and |Z| is even. The latter parity is automatic when S,T are feasible since N is even and both their sizes are even.

**Theorem.** A circular order-n word admitting a literal circular order-(n+1) extension exists iff P is not the zero polynomial. Each nonzero monomial gives a pair (H_S,H_T) witnessing existence. In the other direction every witnessing pair corresponds to exactly one monomial, so there is no cancellation between different witnesses. Distinct second circuits for the same first word may give multiple monomials. In particular the count of monomials is NOT the count of extendible prefixes or the number of literal extensions.

This is an exact characterization of unrestricted existence, not merely a sufficient subclass. The result remains equivalent under any choice of reference Euler circuit with the forced transitions.

## 5. Witness-producing identity test

Evaluate the variables independently uniformly in a finite extension field F_(2^s) with size q>=2N. Since deg P<=N, the usual elementary polynomial root bound (Schwartz–Zippel, by induction on the number of variables) gives Pr[P(t)=0]<=N/q when P is nonzero. An alternating matrix is invertible exactly when its Pfaffian is nonzero, in characteristic two as well, since det A=Pf(A)^2. Invertibility of the evaluated matrix thus certifies a successful trial; a singular evaluation alone does not establish nonexistence.

A successful evaluation can be converted into a nonzero monomial deterministically. Process each variable once. Write the currently retained multilinear polynomial as P0+t_i P1; at the current values of other variables, at least one of P0,P1 is nonzero. First try setting t_i=0. If the resulting matrix is singular, retain the coefficient P1 instead, recording i as included. This is coefficient extraction, not setting t_i=1. Because t_i occurs only in row and column i, the latter operation replaces that row and column by their coefficient of t_i; Pfaffian linearity in that row proves the assertion. The same property continues after earlier substitutions or coefficient extractions. At each step the evaluated retained polynomial is nonzero. After N steps it is a nonzero scalar, exactly the coefficient of the selected monomial in the original P.

For clarity, maintain flags unprocessed, excluded, included. Between two unprocessed vertices the entry remains M_ij+t_i t_j B_ij; an excluded vertex has only the base M entry to a nonincluded vertex, and zero to an included vertex. Between two included vertices the entry is B_ij; between an included and unprocessed vertex it is t_j B_ij. These rules implement all intermediate matrices exactly.

Gaussian inversion initially costs O(N^3) field operations. Each candidate row change has rank at most two and can be evaluated and accepted in O(N^2) operations. In detail let A be the current invertible alternating matrix, J=A^(-1), e the unit column at the changed index, v the row difference as a column with v_i=0. The proposed matrix is A'=A+ev^T+ve^T. Write u=Je, w=Jv, d=1+v^T u. Since J is alternating (as follows by substituting x=Ay into x^T J x=y^T A y=0), the rank-two determinant lemma gives det(A')/det(A)=d^2. When d is nonzero, the inverse update is

    A'^(-1) = J + (u w^T + w u^T)/d.

This follows also by directly multiplying with A'. A singular zero-substitution implies the coefficient-row candidate is invertible by the preceding Pfaffian argument. Thus one successful evaluation and extraction costs O(N^3) field operations and O(N^2) field elements of storage. Building M explicitly is O(N^2) and the final two circuits plus residual Euler trail can be constructed and checked in O(N) graph operations. Independent trials give a one-sided error at most (N/q)^k after k trials. Positive witnesses are deterministically checked; negative outcomes are probabilistic unless an identity proof is supplied.

The broad algebraic ingredients are classical (Cohn–Lempel interlacement, Pfaffians, randomized polynomial identity testing, and related linear delta-matroid/compatible-Euler-tour methods). The contribution here is their explicit compact specialization to this circular-prefix existence problem, together with a self-contained exact equivalence and coefficient-extraction implementation. No priority claim for the general algorithms is made.

## 6. Exact replay

[Checker](../sims/verify_pfaffian_agent40.py), Python 3 + NumPy; run with --max-n 10. It constructs H0 directly by the Euler trail in section 1. It checks the cycle-count identity for every switch mask through n=5, compares the polynomial's nonzero-coefficient prefix support with direct complementary-cycle connectivity, and performs exact field arithmetic in F_(2^16) (log/antilog tables with primitive element 2 verified by all 65535 powers). The rank-two inverse updates are independently recomputed by Gaussian inversion at each step up to N=64. Each extracted monomial is checked by directly traversing both transition systems, then constructing the literal extended word and checking all its cyclic (n+1)-blocks.

    n    masks checked    monomials    zero-rooted extendible words
    2           4             1                  1
    3          16             1                  1
    4         256             2                  2
    5       65536           348                152

The zero-rooted counts doubled reproduce the Critic's total counts. Every n=2,...,10 passed the first field evaluation (seed 4020261202), and direct extension validation. The extracted g has 5 cycles for n=7,9,10, so this method genuinely uses witnesses outside the three-complementary-cycle sufficient construction. Those finite instances are not a new order-range record: Agent10 independently established every n<=25. The analytic exact test is independent of the diagnostics.

**Remaining:** prove P nonzero at every order (or find a true zero polynomial), find a structural certificate exploiting the specific interlacement matrices, and compare novelty of the specialized criterion. The repository's fixed-order existence question remains open. Independent review requested; no verified original-solution increment.
