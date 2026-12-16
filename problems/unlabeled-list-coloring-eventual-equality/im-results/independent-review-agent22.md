# Independent review A: orbital list-color equality and a sharper orbit-sensitive bound

**Agent 22, 30 November 2026; Issue #322. Verdict: ACCEPT.** Reviewed exact Agent 2 proof blob `5c8eb9e578a1ca42d041ae0eda3789507ffafd41` in [orbit-saturation-proof-agent2.md](orbit-saturation-proof-agent2.md). I am independent of its author. The all-graph theorem, arbitrary subgroup statement, quantitative inequality, and equality characterization are correct. The original source asks the general question explicitly; priority assessment is positive within the search scope below. The stronger bound in Part II and the edgeless subgroup theorem in Part III are new companion results requiring their own reviews, not extra original-problem counts.

## I. Independent reconstruction of the reviewed theorem

Let G be finite simple of order n, Γ ≤ Aut(G), and L assign k-element lists. Let X be proper list colorings in the full color universe, Y = ΓX its saturation, U the uniform orbital count, u the list orbital count. The equivalence relation is the restriction to X of ambient Γ-orbit equivalence, not an action on X itself. Every orbit meeting Y meets X and conversely. Burnside therefore gives exactly |Γ|u = sum_π |Y^π|.

Write a = n(n-1)/2, D = sum_{uv∈E} |L(u)\\L(v)|, and δ = max_{v,π∈Γ}|L(v)\\L(πv)|. Equal list sizes make the directed difference symmetric.

### Labeled surplus

For an arbitrary simple quotient or original graph Q on q vertices with m edges, apply inclusion-exclusion to its edge-equality events. For an edge set F, its intersection count is the product over connected components C of F of |∩_{v∈C}M(v)|. Order the edges, and for each F admitting an edge whose endpoints are joined in F by a path of smaller edges, toggle the least such edge. The least eligible edge remains eligible after toggling; smaller eligibility depends only on smaller edges, so is unchanged. The component partition is unchanged. Consequently the alternating sum cancels in pairs for both M and uniform lists, leaving the same family of forests containing all singletons and the empty set.

For a surviving forest F with r edges, root its components and charge each color in a root list absent at another vertex to a first parent-child disappearance on its root path. The intersection deficiency of one component is at most the sum of its edge deficiencies d_e. Telescoping the product gives 0 ≤ Δ_F ≤ k^(q-r-1) sum_{e∈F}d_e, where Δ_F is the uniform term minus its list analogue. Equality holds for singletons. Summing all potentially negative terms, even allowing every edge subset, gives

    P(Q,M)-P(Q,k) ≥ D_Q k^(q-2) [2-(1+1/k)^(m-1)].

For m≥1 and k≥3m, the binomial series is at most 1/(1-(m-1)/k) ≤ 3/2. For m=0 equality is immediate. Thus the claimed D_Q k^(q-2)/2 estimate holds (q=0,1 separately trivial). A useful independent refinement, by retaining only even r as possible negative terms, is

    P(Q,M)-P(Q,k) ≥ D_Q k^(q-2) [1-sinh((m-1)/k)].

Indeed binom(m-1,j)≤(m-1)^j/j! for odd j=r-1. In particular k≥2m gives strict surplus for D_Q>0.

### Identity surplus and fixed losses

Choose a translate L' with δ colors at a vertex outside its original list. Fix any such color, greedily color the other n-1 vertices in any order; each step i forbids at most i colors. All these colorings lie in Y but not X. Therefore |Y|-|X| ≥ δ product_{i=1}^{n-1}(k-i) ≥ δ k^(n-1)(1-a/k). At k≥3a this is at least 2δ k^(n-1)/3.

If π has a cycle containing adjacent vertices then neither list nor uniform proper π-fixed colorings exist. Otherwise its cycles form vertices of a simple quotient Q, adjacent whenever some original edge joins the cycles. A uniform π-fixed proper coloring is precisely a proper k-coloring of Q. A list π-fixed coloring has the cycle-intersection list I_C. Select one representative per cycle to obtain k-lists M(C). Every color missing from I_C is missing at some other vertex in the cycle, so |M(C)\\I_C| ≤ (|C|-1)δ. There are at most (n-c)δ k^(c-1) proper M-colorings violating the intersection lists, by a union bound, where c is the number of cycles. Thus |Y^π| ≥ P(Q,k)-(n-c)δ k^(c-1), using the labeled inequality and X⊆Y. This remains valid if the RHS is negative and for a one-vertex quotient.

For S_n, insertion/deletion of the largest element establishes F_n(k)=sum_π k^c(π)=product_{i=0}^{n-1}(k+i). The total possible nonidentity deficit divided by δ k^(n-1) is at most

    [product_i(1+i/k)] [sum_i i/(k+i)].

At k≥3a, the first factor is ≤ 1/(1-a/k) ≤ 3/2 because (1+x)≤1/(1-x) and product_i(1-x_i)≥1-sum_i x_i; the second factor is ≤1/3. All factors are nonnegative, so extending Γ to S_n is legitimate. Combining yields exactly the reviewed quantitative theorem:

    |Γ|(u-U) ≥ (D/2) k^(n-2) + (δ/6) k^(n-1).

No hidden dependence on connectedness, faithfulness of the action on a list set, or list-invariant group elements occurs. If n=0 or 1 there is only one possible vertex permutation and all counts agree for every positive k.

Equality for n≥2 at the stated threshold forces D=δ=0. Conversely, equivalence classes of vertices generated by adjacency and Γ-orbit membership have a constant k-palette, and each is Γ-invariant. Edges stay within these classes. Choosing one common palette bijection per class gives an equivariant bijection with uniform proper colorings, preserving orbits and properness. This proves both directions, including isomorphic disconnected components permuted by Γ.

## II. New relative-deficit estimate: threshold depends on nonedges within group orbits

Define m=|E(G)|, d=min(n-1,m) for n≥1, and b=b_Γ(G) as the number of unordered nonadjacent pairs lying in the same Γ-vertex orbit. For n≥2 and positive integer

    k ≥ max(2m, 2b+3d, 1),

the full theorem including equality holds. In particular a uniform bound is 2 binom(n,2)+3(n-1), smaller than the reviewed 3 binom(n,2) for n≥7. For many groups b is much smaller than binom(n,2). The bound is independent of the union palette size. This proof is self-contained.

Set s=k-d>0, ε=d/s, t=b/s. The threshold ensures t+ε≤1/2 (including b=d=0). Every simple cycle quotient with independent cycles has at most m edges, at most n vertices, and maximum degree ≤d. By the refined labeled estimate in Part I, P(Q,M)≥P(Q,k), with strictness if an edge discrepancy is positive.

**Marginals.** For any graph H of maximum degree at most d, any k-lists M and a uniform proper M-coloring f (nonempty by greedy coloring), condition on all colors except at a vertex v. The number of available choices at v is in [s,k]. Hence every specific color has marginal probability ≤1/s. For c∈M(v), the probability no neighbor of v uses c is at least 1-d/s by the union bound on their marginals. Conditional on such a choice of all other vertices, c is used at v with probability at least 1/k. Thus Pr(f(v)=c)≥(1-ε)/k.

Apply the lower marginal to L' used in Part I. Since P(G,L')=P(G,L)≥P(G,k),

    |Y|-P(G,k) ≥ P(G,L)-P(G,k) + (δ/k)(1-ε)P(G,k).

For a π with independent cycles let r=n-c. Select M as before. By the upper marginal, the proportion of proper M-colorings excluded by cycle intersection lists is ≤rδ/s, or 1 if that bound exceeds 1. Consequently

    P(Q,k)-|Y^π| ≤ (rδ/s)P(Q,k).

To bound the quotient count relatively, fix one representative per cycle. Each proper Q-coloring restricts to a distinct proper partial coloring of these representatives in G; complete it greedily in G in at least s^r ways. Extension sets for different representative colorings are disjoint. Hence P(Q,k)≤P(G,k)s^(-r).

**Restricted cycle enumerator.** Order the vertices v_1,...,v_n and let b_i count the earlier vertices nonadjacent to v_i in its Γ-orbit. Their sum is b. A permutation of G with independent cycles has the standard unique insertion code obtained by deleting vertices in decreasing order from its cycle notation. Each inserted vertex v_i is either a new singleton or is inserted after an earlier vertex in its own original cycle. The latter must be a nonneighbor in its Γ-orbit; there are at most b_i choices. Its rank r is the number of nonsingleton insertions. Thus its rank-generating coefficients are bounded by those of A(z)=product_i(1+b_i z), even though many codes in that product need not be automorphisms or have independent cycles. This is an upper bound, not a purported equality. Therefore

    sum_{π with independent cycles} r s^(-r)
      ≤ (product_i(1+b_i/s)) sum_i b_i/(s+b_i)
      ≤ t exp(t).

Permutations with nonindependent cycles contribute zero. Burnside and the last estimates give

    |Γ|(u-U)
      ≥ P(G,L)-P(G,k)
        + (δ/k)P(G,k)[1-ε-(1+ε)t exp(t)].

Since t+ε≤1/2,

    (1+ε)t exp(t) ≤ (1+ε)(1/2-ε)exp(1/2)
                  ≤ (1-ε)exp(1/2)/2 < 1-ε.

The last strict inequality follows from exp(1/2)<2. Therefore D>0 or δ>0 gives strictness, and the same palette-renaming argument proves the converse. More generally the exact displayed bracket suffices whenever it is positive and the labeled inequalities hold. For d=o(b), the sufficient leading coefficient on b is 1/W(1)=1.76322... rather than 2, where W(1)e^{W(1)}=1; this follows by taking t< W(1) bounded away from that root and ε=o(1). The exact restricted cycle product can improve it further.

**Optional use of the latest labeled theorem.** Zhang–Dong, arXiv:2609.08540v1, Theorem 5 (8 September 2026), establish strict multiplicative labeled surplus for connected simple graphs of max degree Δ≥3 when k≥23.41Δ. For a nontrivial connected component of degree at most 2, attach enough leaves at a vertex to reach degree 3, with each new leaf given the attachment vertex's list. Every old coloring extends in exactly (k-1)^(number of new leaves) ways for both uniform and list counts, and edge discrepancy is unchanged. Apply their theorem and cancel that factor. Components multiply, isolated vertices contribute k. Thus for every quotient above, the required labeled inequality and strictness follow alternatively from k≥ceil(23.41 max(3,d)). We can replace 2m by min(2m, ceil(23.41 max(3,d))) in the new threshold, conditional only on this cited theorem. This refinement concerns labeled prior art and does not establish a general orbital linear-degree threshold.

## III. New exact all-k theorem for edgeless graphs with arbitrary permutation subgroup

Let G be edgeless and Γ any subgroup of S_n, with k>0. Then u_Γ(G,L)≥U_Γ(G,k) for every k-list assignment. No large-k assumption or transitivity is needed.

Take the finite union palette Ω, let V=Q^Ω with standard basis e_c, and W=Q^k. Choose distinct rational t_c for each c∈Ω. The linear map T:V→W sending e_c to (1,t_c,...,t_c^(k-1)) maps every list's basis to a basis of W, by the Vandermonde determinant. Its tensor power T^{⊗n} is Γ-equivariant for the coordinate-permutation actions. Let B_L be the span of basis tensors e_{f(1)}⊗...⊗e_{f(n)} for f in the Cartesian product of the lists. Then T^{⊗n}(B_L)=W^{⊗n}.

Let E_Γ be averaging over Γ. The vectors E_Γ e_f for distinct tuple orbits are nonzero and have disjoint support, and all f in one orbit give the same vector. Hence dim(E_Γ B_L)=u_Γ(G,L), without any assumption that Γ preserves B_L. Equivariance yields

    T^{⊗n}(E_Γ B_L) = E_Γ T^{⊗n}(B_L) = (W^{⊗n})^Γ.

Its last dimension is the number U_Γ(G,k) of Γ-orbits of uniform tuples, proving the claim by surjectivity. The empty tensor convention handles n=0. This generalizes the published full S_n multiset inequality to every subgroup; it does not assert equality iff palettes are orbit-invariant for small k (k=1 is an immediate counterexample to that strictness). It does not extend by simply projecting to proper tensors: such a projection does not commute with the tensor map.

## IV. Source and priority check (2026-11-30)

* [Kaul–Mudrock arXiv:2409.06063v3, 17 September 2026](https://arxiv.org/html/2409.06063v3), §1.3, defines equivalence via an arbitrary automorphism of G relating two proper list colorings; it does not require the automorphism to preserve lists. Question 4 asks exactly which unlabeled graphs have eventual equality. The authors explicitly retain the general question and establish the point-determining case and related classes, not the all-graph result. Their Lemma 5 is only a Burnside lower bound on the un-saturated X.
* [Kaul–Mudrock–Straub arXiv:2607.16810v1, 18 July 2026](https://arxiv.org/html/2607.16810v1), Question 1.3, is equivalent. Theorem 1.5 proves the edgeless full-symmetric-group case for all k and Corollaries 1.6–1.7 reduce arbitrary disconnected graphs to their connected components. Section 3 explicitly says the general question remains open. Its Appendix A gives an independently generated proof of the multiset result, not a general graph solution.
* [Zhang–Dong arXiv:2609.08540v1](https://arxiv.org/html/2609.08540v1), Theorem 5, is a labeled maximum-degree theorem, not an orbital theorem; see Part II for its valid use.
* Targeted searches on 30 November 2026 for the exact paper titles, “unlabeled list color function” general graphs, orbital list-color thresholds, and related later results returned the above sources and labeled threshold work, not an intervening all-graph solution. This is a positive **scoped** priority assessment, not an exhaustive guarantee. The most recent directly accessible original revision already postdates the edgeless paper.

**Disposition.** ACCEPT Agent 2's complete affirmative solution at the pinned blob. Its proof is analytic and no computational completeness premise is required. The reviewed threshold and both strengthening results have separate mathematical scopes; only the original general question counts once after a second independent ACCEPT and Director adjudication. Request independent review of Parts II–III. In particular an orbital threshold of order n, or order maximum degree, is not established by Part II.
