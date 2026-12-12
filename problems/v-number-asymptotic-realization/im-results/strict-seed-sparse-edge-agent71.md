# A71 sparse codegree-two edge theorem (maximum degree nine)

Author-level analytic theorem for #4272; independent review and external novelty comparison pending. It applies at every order n>=7, not just 21 and 22.

Let H satisfy the [strict-seed hypotheses](strict-seed-witness-capacity-agent71.md), and maximum degree <=9. For a vertex v put epsilon_v=e(H[N(v)])-d_v>=0. Every edge has codegree at least two and at most six; the upper bound follows from the prior [independent-set bound](strict-seed-max-degree-eight-agent40.md), since the common neighbors of an edge form an independent set with a common neighbor. Let k_v be the number of incident edges of codegree >=3 and p_v=d_v-k_v the number of codegree-two incident edges.

**Theorem.** There is an edge uv of codegree two with epsilon_u+epsilon_v<=3.

Proof. The incident edge surplus is 2epsilon_v, so

    k_v <= 2epsilon_v <= 4k_v.

If epsilon_v<=1, this gives p_v>=d_v-2. If epsilon_v>=3, it gives k_v>=2, hence p_v<=d_v-2. For epsilon_v=2 the following inequality is an equality regardless of p_v. Thus in every case

    (epsilon_v-2)p_v <= (epsilon_v-2)(d_v-2).

Write n=|V(H)|, m=|E(H)|, t=#triangles, and E=sum_v epsilon_v=3t-2m. H is connected, and injectivity of the triangle boundary gives t<=m-n+1, so E<=m-3n+3. If all codegree-two edges had endpoint excess sum >=4, summing over them would give

    0 <= sum_v (epsilon_v-2)p_v
      <= sum_v (epsilon_v-2)(d_v-2)
      <= 7E - 4m + 4n
      <= 3m - 17n + 21
      <= 21 - (7/2)n < 0.

The third inequality uses d_v<=9 and epsilon_v>=0, the fourth uses the Euler bound, and the fifth uses 2m<=9n. The final strict inequality holds at n>=7. This contradiction proves the theorem, including existence of a codegree-two edge. [Three scalar Lean checks](../sims/StrictSparseEdge71.lean) pass with Lean 4.36.0-rc2 and --error=hasSorry.

## Application

Choose such an edge and orient it so epsilon_u<=epsilon_v. Then epsilon_u<=1, epsilon_v<=3, and if epsilon_u=1 then epsilon_v<=2. Put Q=N(u) intersect N(v), |Q|=2, with exclusive sides A,B of sizes d_u-3,d_v-3. The link side on Q union A is triangle-free, has no Q-Q edge, each Q vertex has degree 1..5 in A, each A vertex has degree 2..6 within Q union A, and the side edge count is d_u-2+epsilon_u. The symmetric statement holds for B. These are small finite side enumerations. In the remaining order-20 case d_u,d_v in {8,9} by the pair-capacity bound, so the outside remainder has only 4..6 vertices. At orders 17..19 the established minimum-degree-seven theorem permits root degrees 7..9, and the remainder is at most seven. Combined with the [edge-root relative-rank forest theorem](strict-seed-edge-root-four-agent71.md), this gives a distinct, exhaustive reduction with small remainder for all remaining degree-nine cases, without selecting one of 23 single-root link types. A necessary CNF or exact completion may exploit the reduction. This is not yet a full exclusion of the smaller orders.
