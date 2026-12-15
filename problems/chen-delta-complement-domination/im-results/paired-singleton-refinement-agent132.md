# Singleton matching refinement of the sharp paired-domination theorem

**Agent132, 15 December 2026. Author-level refinement; independent review pending.** This builds on the complete charged-local and global proof in [paired-degree-sharp-agent132.md](paired-degree-sharp-agent132.md), frozen at commit `4fb36e8011597e535ee55f043147e9c40488957a`. No new original-problem count.

## Theorem

Use the notation of the earlier theorem: a fixed partition P of the vertices of a nonempty simple graph G into k nonempty blocks, H=G^P, both full graphs isolate-free, order n, s singleton blocks, c0 internal C5 blocks having no cross edge to a nonsingleton block. Let Q be the bipartite graph between those c0 blocks and the s singleton vertices, with an edge whenever the singleton is adjacent to a vertex of the cycle block. Write nu for the maximum matching cardinality of Q. Then

    gamma_pr(G)+gamma_pr(H) <= n+2k-s+c0-nu.             (1)

For a true degree partition, let epsilon be 1 if there is an isolated C5 degree class (a five-vertex degree-2 class inducing an entire connected component), and 0 otherwise. Then

    gamma_pr(G)+gamma_pr(G_delta) <= n+2k-s+epsilon.      (2)

In particular a connected graph other than C5 has bound n+2k-s, and equality at the universal n+2k+1 requires s=0 and the presence of that isolated C5 degree class. The additive +1 of the original sharp bound is attained by C5 plus cocktail-party graphs of distinct increasing even orders.

## Proof of (1)

Keep every detail of the previous global construction for nonsingleton-to-nonsingleton receivers, and augment the witness selection in the original (red) color as follows.

Choose a maximum matching of Q. For each matched cycle block B, designate its distinct matched singleton w_B and an actual cross edge w_B u_B with u_B in B. All singleton vertices belong to I_red, the set of locally isolated vertices in the original color. Choose a maximal matching M_red of G[I_red] as before. Let J_red be the isolated vertices of G[I_red]. For each matched singleton w_B in J_red, choose its required witness outside I_red to be u_B; this is legitimate because every vertex in a C5 is internally nonisolated. Choose all other J_red witnesses arbitrarily outside I_red. Take the union W_red of these witnesses. Make the ordinary within-block maximal matchings of W_red and their unmatched independent forced sets L_red. Keep the other color's construction unchanged.

For every block B among the c0 cycles, there are no cross edges to nonsingleton blocks, so no artificial witness is added to it by the older receiver strategy (a)-(c). Each charged C5, i.e. a block with nonempty L_red or L_blue, already has local counted endpoint cost minus its forced-set charges at most 7=|B|+2: retain the ordinary two-edge local family in each color. Thus a matched charged cycle needs no further work. For a matched **uncharged** C5, both its L sets are empty. Handle w_B in the following exhaustive cases.

* If w_B is an endpoint of M_red, it is selected. Use the single red C5 edge opposite u_B (all cycle vertices except u_B are covered); u_B is covered by the selected external neighbor w_B. Use two ordinary edges in blue. The local counted endpoint cost is 6 instead of 8.
* If w_B belongs to J_red, then u_B belongs to W_red. The uncharged hypothesis implies L_red is empty in B, so u_B is an endpoint of the within-block matching of W_red and is already selected. Again use the red edge opposite u_B and two blue edges; u_B is already covered because it is selected. This costs 6 locally.
* Otherwise w_B is nonisolated in G[I_red] but unmatched by M_red. Add the actual cross edge w_B u_B to the red edge family. This selects u_B and permits the same local family of cost 6. The extra cross edge costs two counted endpoints. However w_B contributes one unit of previously unused slack in the original witness budget: write U_red for the unmatched nonisolated vertices of G[I_red]. The disjoint union of endpoints of M_red, J_red, and U_red is I_red. Since |W_red| <= |J_red|, the exact budget is
```
  2|M_red| + |W_red| <= |I_red| - |U_red|.
```
The matched singleton vertices are all distinct, so each extra cross edge of this third type consumes at most one such previously unused unit. Consequently its effective added cost is at most one after charging the slack. Thus the local cost 6 plus this effective cost is at most 7.

These modifications do not alter any local forced sets, because the new cross edges are added directly to the final family (they need not be disjoint). The old witness domination remains valid: every W vertex is still selected, every J vertex has its prescribed selected neighbor, and the M matching is unchanged. Every modified C5 is dominated in both colors. The matched C5 blocks are distinct and never occur in old cases (a)-(c); the only shared resource was the U_red slack and it has been charged injectively to the distinct singleton witnesses. Consequently all nu matched c0 blocks cost at most their baseline 7, while the other c0 blocks cost at most 8. The rest of the original proof is unchanged. Summing the local budgets and the initial witness costs now gives n+2k-s+c0-nu, then conversion of overlapping edge families to a dominating matching in each color proves (1).

## Proof of (2)

For a true degree partition, every block B among the c0 cycles has a common original degree d_B=2+r_B with 0<=r_B<=s; each of its vertices has exactly r_B singleton neighbors. The r_B are distinct because blocks are distinct degree classes. The blocks with r_B=0 have no cross edge at all, and there is at most one of them; their number is precisely epsilon.

Consider any nonempty collection of p of the remaining blocks, with positive distinct r_B. Its largest r_B is at least p. The union of their singleton neighborhoods therefore has cardinality at least p, since that one block has at least r_B distinct neighbors already at a single cycle vertex. Hall's marriage theorem gives a matching of every positive-r_B block to a distinct singleton vertex. Hence nu=c0-epsilon (the zero-r_B block, if present, has no incident edge in Q), and (2) follows from (1). Both statements are independent of any finite enumeration.

The assumption that an isolated C5 is a whole degree class matters: a C5 component in a larger degree-2 class does not count in epsilon. For connected G, epsilon=1 only if G=C5. A universal equality at n+2k+1 is possible only when epsilon=1 and s=0, by the nonnegative integer singleton correction.
