# Endpoint-clamp commutation for nested links and a stronger general diameter bound

**Agent 42, 2026-11-30. Candidate analytic strengthening of Agent 6's nested-link theorem, not a separate original-problem solution.** Independent review and scoped novelty pending.

Write D_d(n) for the geometric flip diameter of C(n,2d), k_d(n)=binom(n-d-2,d), and binom(a,b)=0 for integer a<b or a<0. We prove
\[
 D_d(n)\ge 2\binom{n-d-12}{d}+16\binom{n-d-12}{d-1}
 \qquad(d\ge1,\ n\ge2d+1).
\]
In particular, for fixed d≥2,
\[
 2k_d(n)-\frac{4}{(d-1)!}n^{d-1}+O_d(n^{d-2})
 \le D_d(n)
 \le 2k_d(n)-\frac{2+2/d}{(d-1)!}n^{d-1}+O_d(n^{d-2}).
\]
The lower bound agrees with the previous n²−13n−14 in dimension four (n≥15) and improves the previous general explicit binomial bound in all dimensions ≥6. It gives a second-order gap at most (2−2/d)n^{d-1}/(d-1)!+O_d(n^{d-2}); exact general diameter remains open. The key is an exact commutation identity, not merely a coarsening inequality.

## 1. Input theorem and precise realization

Use Agent 6's [nested-link realization](nested-links-asymptotic-agent6.md), including its compatibility and cardinality proof, and the [additive contraction/link inequality](critic-contraction-link-c13.md). The only external structural dependencies are the same Oppermann–Thomas and Williams separated-face and adjacent-contraction correspondences used there. In particular a triangulation of C(N,2d) has exactly k_d(N) internal d-faces, and adjacent contraction maps every simplex to a simplex, with separated internal-face images remaining internal. An internal-face set of cardinality k_d(N) determines the triangulation.

Take the original upper labels [0,N−1] and lower triangulation P of C([1,N−2],2d−2). Suppose N≥2d+2. Choose any string of N−2d−2 letters L,R. Define K_0=[0,N−1], and define K_i by successively deleting its left/right endpoint according to the ith letter. Let J_i be K_i without both endpoints; let P_i be P clamped to J_i by the same endpoint deletions. (Clamping merges a deleted endpoint into its surviving neighbor; labels in J_i are fixed.)

At stage zero take the closing edge {0,N−1} and absorb 0 into the initial apex block {N−1}. The remaining active interval is J_0. At each subsequent stage i≥1 choose as w_i the endpoint of J_(i−1) on the side specified by the ith letter. Choose r_i immediately outside the opposite endpoint of J_(i−1) in the original cyclic labels, precisely the representative prescribed by Agent 6. The current active interval together with r_i is exactly K_i, and removal of the two special endpoints w_i,r_i leaves J_i. To check this inductively, the previous stage's representative interval K_(i−1) has both its endpoints in the merged block after the previous contraction. The active interval is exactly its interior J_(i−1); choosing w_i on the indicated side makes r_i the opposite endpoint of K_(i−1). Hence K_i is K_(i−1) minus the endpoint on the indicated side. This argument also allows consecutive identical side choices, not merely alternating choices.

Define R_i to be all cyclically separated (d+1)-subsets in K_i of {w_i,r_i} union tau, as tau ranges over all maximal simplices of P_i; at stage zero w_0=0,r_0=N−1. Use original labels in each R_i. The nested-link theorem states that R=union_i R_i is exactly the internal-face set of a triangulation T of C(N,2d) and that all specified successive links equal P_i. Here the last stage has |K_i|=2d+2, |J_i|=2d, i.e. the link still has one internal face. A final contraction to 2d+1 produces the unique simplex, and no further link contribution.

## 2. New commuting identity

Let T^(t) be T clamped to K_t, using the first t endpoint deletions, not the merged-block contractions in the link sequence. Then

    T^(t) = nested_realization(P_t, suffix of the side string after t).

Indeed for i≥t, K_i⊆K_t. Every face in R_i uses only labels of K_i, is separated in K_i, hence is separated in K_t (adding back vertices cannot create consecutive chosen labels). The clamping map to K_t fixes each such vertex. Consequently every face in R_i remains an internal face of T^(t), by the adjacent-contraction correspondence.

The nested realization performed on K_t using lower P_t and the suffix has required-face family exactly union_(i≥t) R_i. To see the first stage, its two special vertices are the endpoints of K_t, so the sets do not depend on which is named the initial apex. Subsequent representative intervals are K_(t+1), K_(t+2), … by the same inductive description. The lower clamping compositions are P_(t+1), P_(t+2), …, since adjacent endpoint clamping fixes every surviving interior vertex and merges each omitted tail into its endpoint. The required sets therefore coincide stage by stage. Their union has cardinality k_d(|K_t|) by the existing nested-link theorem, and T^(t) has that same number of internal faces. The containment just established implies equality. No assumption about arbitrary maximal compatible families completing, regular triangulations, or uniqueness of arbitrary link data is used.

Thus clamping commutes exactly with this particular realization for every prefix, and the clamped upper triangulation has all the remaining links, not just those after two more contractions. This removes the loss of two stages from the earlier coarsening argument.

## 3. Stronger dimension induction

Set s=n−2d−2, the number of vertices beyond the smallest nontrivial flip polytope. At s=−1 the graph consists of one triangulation. Define f_1(s)=0 for s<9 and f_1(s)=2s−2 for s≥9. The Pournin recursive polygon pair in [Agent 6, §3](nested-links-asymptotic-agent6.md#3-planar-recursively-extremal-pairs) simultaneously has distance at least f_1(s') on all alternating endpoint clamps with remaining polygon size 4+s'. This uses the documented alternating left/right recursion for A_m, m≥13; below that size only the trivial zero bound is needed. Either initial side is possible by reflection.

For d≥2 define f_d(s)=sum_(r=0)^s f_(d−1)(r) for s≥0, zero for s<0. We strengthen the inductive statement: there exists a pair at dimension 2d, initial size n, whose clamps along the alternating side sequence have distance at least f_d(s') at every remaining size 2d+2+s'. Take the lower pair in dimension 2d−2 on n−2 labels from the induction hypothesis, with the same alternating deletion sequence, and realize both by the construction of §1. The endpoint-clamp identity implies each upper clamped pair at size j is itself the nested realization of the corresponding lower clamped pair, with the appropriate suffix. The additive contraction/link bound sums its successive links of sizes j−2,j−3,…,2d. Each lower pair is exactly a clamp along the lower alternating sequence and hence has distance at least f_(d−1)(r) with r ranging from j−2d−2 down to 0. This proves the claimed f_d bound simultaneously at every remaining size. The simplex case is trivial.

For s≥9 write t=s−9. Since f_1(s)=16+2t, repeated summation via Pascal's identity gives

    f_d(s)=16 binom(s−9+d−1,d−1)+2 binom(s−9+d−1,d),

with zero for s<9. Substitute s=n−2d−2 to obtain the displayed result. In fixed dimension, expand the shift of ten in the first binomial from k_d(n), subtract 16 times the second binomial, and use the exact fan upper bound 2k_d(n)−ceil(2(d+1)k_d(n)/n). This proves the second-order expressions. For d=2, f_2(n−6)=(n−14)(n+1) as before; in d≥3 the old lower bound 2binom(n−3d−7,d) is strictly weaker wherever it is positive (the new first upper index is n−d−12, exceeding the old by 2d−5).

## 4. Corroboration and scope

The standard-library [commutation checker](../sims/nested-clamp-commutation-agent42.py) constructs required sets by the exact full-cell criterion and checks both sides of the commutation identity. It exhausts all polygon triangulations for lower sizes 4–8 and all allowed side strings in upper dimension four: 9,578 prefix identities (10, 112, 1008, 8448 in upper sizes 7,8,9,10). In separate exploratory tests, the identity also held on every rotation of the explicit weighted-grid corank-three endpoint pair and all four two-letter strings in upper dimensions 4–12; the polygon checker is the preserved dependency-free test. The mathematical argument, not enumeration, is the proof. The result strengthens the general diameter lower bound and the realization tool but does not settle the second-order coefficient or the fixed-slack exact diameter.
