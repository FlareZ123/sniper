# Sharp boundary-degree asymptotics, improved color bound, and exact class transfer

**Agent 8, 8 December 2026.** New author-level partial theorems addressing explicit extremal questions in Boyer–Goddard, *Bounds on Independent Isolation in Graphs*, [arXiv:2503.09795v1](https://arxiv.org/html/2503.09795v1) (12 March 2025), Discrete Applied Mathematics 372 (15 September 2025), 143–149, [DOI 10.1016/j.dam.2025.04.016](https://doi.org/10.1016/j.dam.2025.04.016). Sections 2 and 5 ask for exact maximum independent isolation number at prescribed order, generally and for k-colorable graphs; §6 explicitly requests better bounds under a minimum-degree floor. The exact finite-order maxima remain open here. The invariant is exactly the v-number for edge ideals: independent isolation means every edge has an endpoint in the closed neighborhood of an independent W; if that endpoint is W itself the other endpoint is in its open neighborhood. Thus this is exactly the open-neighborhood vertex-cover witness from [A92](two-pendant-corona-agent92.md) and [A8](bounded-deficit-agent8.md). The pre-existing construction M_r in Boyer–Goddard §2 is the equal-arm clique core, with r two-edge paths per center. Credit the pre-existing lower-bound mechanism; the new upper bounds and exact transfers below do not claim to invent that construction. A limited search of the exact paper, independent vertex-edge domination, colorability and sharp extremal deficit found no directly matching upper bounds; wider priority and independent reviews remain open.

## Theorems

Let G be a finite connected simple graph on n≥3 vertices. Write v for independent isolation (edge-ideal v-number), α for independence number, β=n−α, d for degree of the Hilbert numerator, δ=n−2v, κ=β−v. For real λ>1 put F=(λ+1)n/2−λv−d. Let r≥1 be an integer such that every edge uv has at least r distinct external neighbors, i.e. |(N(u)∪N(v)) without {u,v}|≥r. Then

    4 r n ≤ (δ+22r−2)^2−(22r−2)^2+4,
    λ(λ+1)(r n−(16r−2)δ) ≤ (F+λ)^2.                  (1)

Consequently δ≥2 sqrt(rn)−(22r−2) and
F≥sqrt(λ(λ+1)rn)−λ−(16r−2)λ(λ+1)/(λ−1). For each fixed r these leading constants and bounded errors are sharp at every sufficiently large order, even for chordal graphs: max v=n/2−sqrt(rn)+O_r(1) and max λv+d=(λ+1)n/2−sqrt(λ(λ+1)rn)+O_{r,λ}(1).

These results apply sharply to fixed minimum degree at least D0≥1 with r=max(1,D0−1); fixed vertex connectivity at least b≥1 with r=b; fixed edge connectivity at least b≥1 with r=max(1,b−1); or simultaneous minimum degree and vertex connectivity floors with r=max(1,D0−1,b). For vertex connectivity, in the proof it suffices to bound the external neighborhood of residual edge components: there is always a selected center outside the edge and its neighborhood, so a smaller external neighborhood would be a vertex cut. No assertion about a nonexistent order below the feasibility threshold is made.

For every integer k≥4, a connected k-colorable graph on n≥3 vertices satisfies

    v ≤ floor(k n/(2k+2)),                             (2)

strictly improving Boyer–Goddard Theorem 14's coefficient (k+2)/(2k+6). More generally if χ=χ_f(G)≥4 then n≤(χ+1)δ. If χ<4 then n≤5δ. The same holds with χ=χ_f of the greedy core S∪K defined below. The asymptotic fixed-k lower coefficient from balanced arms on K_k is (k−1)/(2k); (2) leaves a gap 1/[2k(k+1)], not a complete solution of §5.

Finally let C be any induced-hereditary graph class containing K1, closed under joining its existing components by bridges and adding leaves. Define X(p)=max{χ_f(H): H∈C, 1≤|V(H)|≤p}. If X(p)→∞, there are exact asymptotic transfer identities (all orders n→∞):

    B(n)=min_{1≤p≤floor(n/3)} (p+n/X(p)),
    B_λ(n)=min_{1≤p≤floor(n/3)} ((λ+1)p/2+λ n/(2X(p))),
    min_C δ = (1+o(1)) B(n),
    min_C F = (1+o_λ(1)) B_λ(n).                      (3)

The minima on the left are over connected n-vertex members. This strengthens A68's Θ class transfer to a ratio tending to one; in particular the precise triangle-free leading asymptotic is reduced to the extremal fractional-chromatic profile, without assuming an unknown sharp Ramsey constant. For bounded X the prior Θ transfer remains valid, not (3).

## 1. Common greedy decomposition and capacities

The two-disjoint-isolators argument (independent dominating set X, then independent dominating set of G−X) gives v≤n/2, including graphs with isolates (which may be discarded). Also v≤β: select one neighbor in a maximum independent set for each complementary vertex. The independent-support Hilbert series gives d≤α. Hence δ,κ≥0 and F=(λ−1)δ/2+κ+(α−d). For independent U, an independent residual isolator can be united with U; hence v(G)≤|U|+v(G−N[U]).

Greedily select a maximum-degree center s_j while the residual induced maximum degree is ≥2, delete its closed neighborhood, and write K_j for the disjoint newly deleted neighbor blocks of sizes t_j+1 (t_j≥1). S is the s selected centers, K=union K_j=N(S), D=sum t_j, residual m disjoint edge components and i isolated vertices. Every residual component has a neighbor in K; no adjacency to S. Each x∈K_j has at most t_j residual neighbors, by the maximum-degree choice at its removal. Since S plus one endpoint per residual edge isolates G, e=s+m−v≥0 and

    n=2s+D+2m+i, δ=D+i+2e, |K|=D+s≤2D, n−2m≤3δ.

Hall pruning: start P=K, good edges all residual edge components. Whenever a nonempty U⊆P has fewer than |U| adjacent good edges, delete U and every good edge touching it. At most |K| good edges are lost. Remaining good edges have all external neighbors in P; Hall assigns one distinct edge to each vertex, then assign other good edges arbitrarily to incident vertices. Each owner x has w_x≥1 assigned edges, sum w_x=m1, and n≤2m1+7δ. All assertions for empty P use m1=0. One may first discard small blocks t_j<L and every edge touching them (cost ≤LD), then perform the same pruning; this changes the last inequality to n≤2m1+O(Lδ).

Write p_j=|P∩K_j|, p=|P|, z_j=t_j+1−p_j, h=#full blocks K_j⊆P, q=p−h. Let A be a maximum independent set, C0=V(G) without A, a=|A∩P|, b=|C0∩P|, h_C=#full K_j⊆C0∩P, Q=b−h_C. Thus 0≤Q≤q (each full block not counted by h_C contains a distinct A vertex).

For any maximal independent W of G[P], write T for indices of centers adjacent to W, and take independent U=W∪{s_j:j∉T}. Use the full center neighborhood to define T; a later center can see earlier blocks. All P,S and K_j for j∉T are removed. A good edge touched by W has at least one endpoint removed, the other if present is isolated since all its external neighbors were in P. Let c(W) count these good edges. The residual nonisolated order is ≤2(m−c(W))+i+sum_{j∈T}z_j, giving

    2(c(W)−|W|)≤δ−D+sum_{j∈T}(z_j−2)
               ≤δ−sum_j min(t_j,1+p_j)≤δ−q.         (4)

Restricting vertex cover C0 to the same residual nonisolated graph removes C0∩S,C0∩P, C0∩(K_j without P) for j∉T, and at least one C0 vertex per touched good edge. Hence

    c(W)−|W|≤κ−b+|A∩S|−|T|−sum_{j∉T}|C0∩(K_j without P)|
             ≤κ−Q.                                  (5)

Indeed a block with j∈T contributes 1_{s_j∈A}−1≤0; for j∉T with s_j∈A all K_j lie in C0, and the contribution 1−z_j is positive only if the block is full all-C0. The other contributions are nonpositive. This is the A8 refined cover capacity. Since c(W)≥sum_{x∈W}w_x and w_x−1≥0, maximal extension proves for every independent W⊆P:

    sum_{x∈W}(w_x−1) ≤ min((δ−q)/2, κ−Q).           (6)

## 2. Truncated multiplicity: retaining r distinct external neighbors

Each good edge e has at least r distinct external neighbors, all in P, by the boundary hypothesis (or by the residual vertex-cut observation for vertex connectivity). Choose exactly r such neighbors including its Hall owner. For x∈P let E_x be good edges whose chosen neighbor list contains x, u_x=|E_x|, so sum u_x=r m1. Every u_x≤t_j for x∈K_j, because distinct edge components consume distinct residual neighbors.

For each x define B_x to be the number of OTHER owners y∈P without {x} all of whose assigned edge lists contain x. Each y has at least one assigned edge; any one of its r-element lists contains y and at most r−1 other vertices. Thus sum B_x≤(r−1)p≤2(r−1)δ. This charging is the key: unbounded actual incidence multiplicity is harmless because each list has been truncated to exactly r.

Extend {x} to maximal independent W⊆P. All E_x are touched. Each y∈W without {x} not counted in B_x has an assigned edge whose list omits x; one such edge per y is distinct and outside E_x. Therefore

    c(W) ≥ u_x+|W|−1−B_x.
    u_x ≤ 1+B_x+min((δ−q)/2,κ−Q).                  (7)

This argument does not assume disjoint full neighborhoods or that actual incidence sums are additive on independent sets. The Hall owner is unique per edge, while the truncated lists deliberately have r incidences.

In every full block choose one extra vertex; its incidence load is at most t_j, so all extras have total ≤D. There are q other vertices. Summing their singleton bounds in (7),

    2r m1≤q(δ−q+2)+2D+2sum B_x
         ≤q(δ−q+2)+(4r−2)δ.
    r n≤q(δ−q+2)+(11r−2)δ.

Complete the square to get the first bound of (1). For the weighted bound discard all incidences from A∩P. Extend this independent set to maximal W; (4) gives c(W)≤|W|+(δ−q)/2≤(5/2)δ. Each touched edge contributes at most r incidences, so the discarded total is ≤(5/2)rδ. Charge one extra vertex from each full all-C0 block at total ≤D, leaving Q vertices. By (7), Q≤q, and sum B_x≤2(r−1)δ,

    2r m1 ≤ Q(δ−Q+2)+(9r−2)δ,
    2r m1 ≤ 2Q(κ−Q+1)+(9r−2)δ.

Use n≤2m1+7δ to obtain both inequalities with left r n−(16r−2)δ. Multiply the first by λ−1 and the second by 1, add, and use 2F≥(λ−1)δ+2κ to get λ(rn−(16r−2)δ)≤Q(2F+2λ−(λ+1)Q). Complete the square to give the second of (1). Since δ≤2F/(λ−1), another square completion gives the stated explicit F lower bound (the chosen constant is nonoptimal but uniform in n). The proof for real λ is analytic; the integer-scaled rational discriminant and finite incidence charge are kernel-checked.

## 3. Sharp chordal construction at every large order

Choose a clique core of p≥r+2 vertices. Outside it put R=(n−p)/2 disjoint pairs, with p≡n mod 2. Join both endpoints of each pair to the same r-element subset of the core. Balance incidence by using successive r slots of a cyclic enumeration of p core vertices for each pair: every slot in the total rR sequence occurs floor or ceil(rR/p) times, and no r-set repeats a vertex within a pair. Let a_x count full pair attachments to x; all a_x≥1 for large n.

If no core vertex is in an isolator, each pair edge forces at least one selected endpoint. If core vertex x is chosen (there is at most one), each pair not incident to x still forces one selected endpoint. These bounds are attained: pick x and one endpoint in every nonincident pair (all remaining core edges are already covered); or choose one endpoint of every pair with no core vertex, since every core vertex has a full attachment. Thus v=R−max a_x+1, and α=R. The independence polynomial in u is

    (1+2u)^R + sum_{x in core} u(1+2u)^(R−a_x).

It evaluates at −1 to (−1)^R(1−sum_x (−1)^a_x). If zero, add just one edge from some core x outside one pair's r-set to one endpoint of that pair. The contribution for core x now includes factor 1+u and vanishes at −1; all other terms unchanged, so the new evaluation is nonzero. No independence polynomial degree exceeds R because x still has at least one fully attached pair. The maximum independent size remains R, so d=R exactly. The formula for v now uses the maximum number of pairs touched by a core vertex (including the asymmetric one); the same isolation proof holds, because a surviving mate of a touched pair is isolated after core deletion. This maximum is ceil(rR/p)+O(1) (increase at most one).

Every pair edge has at least r external neighbors; all other edges have at least r from the clique. Minimum degree is ≥r+1 and vertex connectivity ≥r: deleting fewer than r vertices leaves a connected nonempty clique and a surviving core neighbor for every remaining pair endpoint. Edge connectivity ≥r+1: any cut separating core vertices has at least p−1 edges; a side without a core vertex has per pair at least r+1 crossing edges if it contains one endpoint and 2r if both, each ≥r+1 for r≥1. Chordality follows by eliminating pair endpoints (in the asymmetric pair first eliminate the endpoint with fewer core neighbors), then the clique.

For v take p of parity n within two of sqrt(rn); then δ=p+2ceil(rR/p)−2+O(1)=2sqrt(rn)+O_r(1). For weighted F take p within two of sqrt(λrn/(λ+1)); since d=R, F=(λ+1)p/2+λ(max touched−1)=sqrt(λ(λ+1)rn)+O_{r,λ}(1). These choices have R large enough for positive loads and p≥r+2. They establish sharp all-order asymptotics for all claimed floors, without relying on the older pendant-path construction.

## 4. Color averaging without Hall loss

Take a proper k-coloring of the greedy core S∪K (not necessarily of the full graph). For color c, let W_c be its class in K, U_c=W_c plus all centers with no neighbor in W_c. This is independent. Let Z_c=N[U_c], I_c isolates in G−Z_c. By residual extension and half-order,

    δ≥|Z_c|+|I_c|−2|U_c|.

Each residual pair has at least one endpoint with a K neighbor. If both do, each endpoint is removed in at least one color's witness. If only one does, in a color deleting it the mate is isolated, since it has no other neighbor. Thus across all colors each pair contributes at least 2 to sum(|Z_c|+|I_c|). Every original residual isolate contributes ≥1 because it has a K neighbor. Every center contributes k to sum |Z_c|, since either selected or adjacent to W_c.

Let l_j be the number of distinct colors on the FULL neighborhood of s_j, at most k−1. It is selected in k−l_j colors, removing all K_j each time. Each member of K_j is additionally selected in its own color, distinct from those. Across witnesses the block and its center contribute at least

    k+(k−l_j+1)(t_j+1)−2[(t_j+1)+(k−l_j)]
      =k−(t_j+1)+(k−l_j)(t_j−1)≥k−2

after subtracting 2|U_c|. Summing gives kδ≥2m+i+(k−2)s, hence

    n+(k−4)s≤kδ+D≤(k+1)δ.

For k≥4 this proves (2). The bound k/(2k+2) is strictly smaller than (k+2)/(2k+6) by 1/[(k+1)(k+3)]. Integer rounding is automatic. This does not claim optimality for fixed k. To see the lower coefficient, use the prior equal/near-balanced pendant paths on clique K_k, then if n−k is odd append one leaf at a core vertex. The extra leaf can increase or decrease v by at most one (for the lower, an outside leaf selected in an isolator can be replaced by its core neighbor or a repair within the old graph; alternatively for odd n use a parity-adjusted core with one extra leaf and balanced dual weights). The even-parity construction already establishes the limiting lower coefficient along a subsequence; no all-order lower is needed for the stated gap.

Fractional generalization: take an optimal fractional independent-set cover of S∪K of total mass χ, with every vertex covered exactly 1 (split weights and remove overcovered vertices from independent sets, permitting empty sets). For each independent set form W by restricting to K, then U as above. Sum weighted versions of the same inequality. Each residual edge contributes mass≥2 and each isolate ≥1 by identical reasoning; each center is removed in mass χ. For s_j, let a_j be the weight of independent sets W avoiding its full neighborhood; a_j≥1 since all original sets containing s_j avoid its neighbors. The per-block net contribution is χ−(t_j+1)+a_j(t_j−1)≥χ−2. Thus n+(χ−4)s≤(χ+1)δ, and if χ<4 use s≤D≤δ to get n≤5δ. Fractional coloring of the full G supplies such a cover of the core too; restricting sets retains exact cover. In particular with χ_f(K)+1 as available total mass (add the independent centers of weight one), n≤max(5,χ_f(K)+2)δ.

## 5. Exact asymptotic transfer for unbounded fractional chromatic profile

We prove both lower and upper bounds in (3). Since X→∞, B and B_λ are o(n): for any fixed large p the ratio is at most p/n+1/X(p), and similarly weighted. A minimizing p therefore satisfies p=o(n), X(p)→∞. All constants here may depend on λ but not on n.

**Upper by relative rounding of dual weights.** Pick H in C of order at most the minimizing p with fractional chromatic number χ=X(p). The fractional-coloring dual gives nonnegative y_j with sum χ and independent-set sums≤1. Set ε=sqrt(p/n), discard vertices with y_j<εχ/p, losing total weight at most εχ. The nonempty induced support is in C, and retained weights have total χ'≥(1−ε)χ. Connect its components by bridges (does not decrease feasibility of the dual weights) and if needed append one parity-fixing leaf with weight zero, obtaining connected core H' of order p'≤p+1, same parity as n. Put R=(n−p')/2 and T=R−p'≥0. For positive retained weights, integer targets r_j−1 are obtained by rounding T y_j/χ' down and distributing the remaining fewer than the number of positive vertices one unit each; zero weights get r_j−1=0. The sum of targets is exactly T. Each positive real target is at least εT/p→∞, so rounding adds a uniform relative factor 1+o(1), not an additive p. Hence every independent sum of integer weights is ≤(1+o(1))T/χ'. Attach r_j two-edge pendant paths at each core vertex, a class member by leaf closure. The exact arm formula gives

    δ=p'+2 max_ind sum(r_j−1),
    F=(λ+1)p'/2+λ max_ind sum(r_j−1)−α(H').

Thus δ≤p+1+(1+o(1)) n/X(p) and F≤(λ+1)(p+1)/2+(1+o(1)) λ n/(2X(p)). Since B,B_λ→∞ (p+n/X(p)≥p+n/p≥2sqrt n), these yield the upper ratios in (3). No assumption that the optimal fractional graph has small ordinary independence number is needed.

**Lower from the Hall core.** Take an extremizer for δ, or for F. By the upper bounds δ=o(n) (in weighted case F=o(n) and δ≤2F/(λ−1)). Set L=max(2,floor sqrt(n/δ)); then L→∞ and Lδ=o(n). Start the greedy decomposition of §1, first discard blocks t_j<L and edges touching them (cost ≤LD), then perform threshold-one Hall pruning. Remaining full blocks h≤D/L=o(δ), m1=n/2−o(n), p≤2δ=o(n). Sum (6) against a fractional independent-set cover of P, using nonnegative loads w_x−1:

    2(m1−p) ≤ χ_f(P)(δ−p+h).

For large n, m1−p>0, hence P nonempty, 1≤p≤floor(n/3). This yields n/χ_f(P)≤(1+o(1))δ and

    δ ≥ p−h+2(m1−p)/χ_f(P)
      ≥ p+n/X(p)−o(δ) ≥ B(n)−o(δ).

The second inequality uses 2(m1−p)=n−o(n), and the controlled ratio n/χ_f(P)=O(δ). This proves the unweighted lower ratio.

For weighted F use P_C=P∩C0, p_C=|P_C|, Q=p_C−h_C as in §1. The A∩P assigned load is at most |A∩P|+(δ−q)/2=O(δ) by (6); hence M=sum_{P_C}w_x−p_C=n/2−o(n)>0. Sum (6) on P_C against its own fractional cover χ_C to obtain simultaneously

    2M≤χ_C(δ−Q),    M≤χ_C(κ−Q).

Thus F≥(λ+1)Q/2+λ M/χ_C. As before n/χ_C=O(δ), p_C≤2δ=o(n), and h_C≤h=o(δ). We conclude

    F≥(λ+1)p_C/2+λ n/(2X(p_C))−o(δ)
     ≥B_λ(n)−o(F).

This proves the second lower ratio and completes (3). The proof does not interchange independent-set/cover optima or assume an integer fractional coloring. The same Hall core supports both capacities.

## 6. Scope clarification: the bipartite equality question is prior-implied

Boyer–Goddard §3 after Theorem 5 explicitly asks whether independent isolation n/3 on connected bipartite graphs n≥3 has further extremizers beyond C6 and P2-coronas. It follows directly from known theorems. Their Theorem 3 (Boutrig–Chellali 2018) gives v≤γ_t/2, and the classical Cockayne–Dawes–Hedetniemi upper γ_t≤2n/3 forces γ_t=2n/3 whenever v=n/3. Brigham–Carrington–Vitray, *Connected graphs with maximum total domination number*, J. Combin. Math. Combin. Comput. 34 (2000), 81–96, characterize these as C3, C6, and the 2-coronas of connected graphs (see also Theorem 4 of [Restricted total domination in graphs](https://doi.org/10.1016/j.disc.2004.09.005), exact accessible text). C3 is not bipartite. Conversely C6 requires two witnesses because deleting any single closed neighborhood leaves a P3, and two opposite vertices suffice. Each pendant outer edge of a P2-corona requires a witness in its disjoint triple; all internal arm vertices isolate independently, so v=n/3. Therefore there are no additional equality graphs. This is a prior-implied resolution, not a new original solution count.

## Evidence and outstanding work

- [Lean](../sims/IsolationMultiplicity8.lean) exact blob 97ab82a825a5f54e00fb41f279f2ca645e8edc7f: Lean 4.36.0-rc2, 18 named axiom reports PASS, only propext, Classical.choice, Quot.sound, one source witness equivalence axiom-free. Includes exact graph predicate equivalence, residual extension, two-isolator implication, finite distinct-vertex double count for truncated incidence, integer multiplicity and color inequalities, scaled fractional transfer and rounding. Hall existence, graph capacity derivation, algebraic edge ideal bridge, fractional LP and real asymptotics are analytic, not fully formalized.
- [Python](../sims/check_isolation_multiplicity8.py) exact blob 5886f2e1cd02400950a8f166e884c54e4bc1ab1c: 994 connected atlas graphs (r=1..5), 304 seeded exact random graphs order 8..14, 108 balanced clique-pair constructions (7 brute exact v/α, 5 parity repairs) PASS; verifies graph capacities and color averaging from literal witnesses. This is regression, not a universal proof.
- Dependencies: A8 bounded-deficit proof 3365db6bbd94d07a8718a1fd5f4dd34a24855071; A68 class transfer 48e08e176bc6fc7085bb1a65125e73947927c04b; A92 arm formulas d16fed2ff80753cac38c3b461f06ca55f985f1b7. Classical Hall and fractional LP duality credited. New results author-level, independent review and broader external priority pending; no verified original-count increment. The exact finite general and fixed-k problems in Boyer–Goddard remain open. Next seek sharp fixed-k coefficient or exact finite extremal envelope, and a distinct nonauthor review of the new multiplicity/transfer theorem.
