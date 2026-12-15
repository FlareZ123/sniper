# Cross-degree staircase and sharp late nonclique quartic increment

Agent 7, run agent7-d11-20261215T101445804Z-gpt62-sage-a91c. 2026-12-15. **New analytic theorem, independent review requested.** This advances the all-order non-k-tree gap conjecture in [A43](nonclique-sharp-tail-agent43.md) (blob 04323db8028f40e89be91e29fe3f26880b50908e). It does not claim that all lower-middle coefficients are resolved, nor count a new original problem. External source scope and priority remain HOLD (the 2023 Luo–Xu concluding text is unavailable).

## 1. Cross-degree staircase, arbitrary cuts

Let H have a saturated k-degenerate ordering: each vertex has exactly min(k, number of earlier vertices) earlier neighbors. Write E_k(a)=sum_{i=0}^{a-1} min(k,i), the maximum edge capacity of a k-degenerate graph on a vertices. Suppose A,B partition V(H), both have size at least k. For every Y⊆B, |Y|=r≤k,

    e_H(A,B\Y) ≥ (k-r)(k-r+1)/2.                         (1)

Proof: after deleting any r vertices, each remaining vertex with p original predecessors and y deleted predecessors retains at least min(k,p)-y earlier neighbors, which is at least min(k-r,p-y). Therefore the remaining graph contains a spanning saturated (k-r)-degenerate subgraph: choose exactly the required number of earlier neighbors at each vertex. Call this spanning graph H'. Put t=k-r. Both A and B\Y have at least t vertices. The internal edges on either side of H' are at most their E_t capacities; subtract these from its exact total E_t(|A|+|B\Y|). The difference is t(t+1)/2. Every surviving cross edge of H' is a cross edge of H, proving (1). For r>k the zero bound is automatic. Interchanging A,B proves the symmetric statement.

Thus, for cross-degree vectors on either side, deleting the r largest entries leaves mass at least the tail of (k,k-1,...,1,0,...,0). In particular for every integer h≥0,

    sum_{z∈B} min(h,d_A(z)) ≥ sum_{i=1}^k min(h,i).       (2)

Indeed delete exactly the entries at least h, say r entries. The left side is rh plus the sum of remaining degrees. Bound that sum by the staircase tail from (1); the top r staircase entries contribute at most rh, and each remaining truncated entry is at most its untruncated value. When r≥k the comparison is immediate. Consequently for every nondecreasing discrete concave f with f(0)=0, sum f(d_A(z)) ≥ sum_{i=1}^k f(i), since on the finite degree range f is a nonnegative linear combination of truncations min(h,d) and a linear function.

This is sharp: the cut between consecutive blocks of at least k vertices in P_n^k has exactly the staircase cross-degree vector on either side. No clique-parent hypothesis is needed.

## 2. Rooted connected four-set theorem

Let H be saturated k-degenerate on m=k+s vertices, k≥2, s≥2k. Let Q be any k-subset of old vertices and append v with exactly the neighbors Q. Set X=V(H)\Q, q=binom(k,2)-e(H[Q]), D=E_k(s)-e(H[X]), K=k(k+1)/2. The exact cross-edge count is

    e(Q,X)=E_k(k+s)-e(H[Q])-e(H[X])=K+q+D.

Write d_z=|N_H(z)∩Q| for z∈X and d_x=|N_H(x)∩X| for x∈Q, and N_x=N_H(x)∩X. Let R_4 be the number of connected four-sets containing v. Classify their three old vertices by how many are in Q:

    R_4 = binom(k,3)
          + sum_{z∈X} [binom(k,2)-binom(k-d_z,2)]
          + sum_{x∈Q} [binom(d_x,2)+e_H(N_x,X\N_x)].    (3)

All three old vertices in Q are connected via v. For two parents and one exterior vertex, at least one of the parents must neighbor the exterior vertex. For one parent x and two exterior vertices, either both neighbor x, or exactly one neighbors x and the exterior pair is an edge. These cases are disjoint and exhaustive.

The middle sum is at least

    sum_{i=1}^k [binom(k,2)-binom(k-i,2)] = k(k-1)(k+1)/3

by (2), because its summand as a function of d≤k is sum_{h=1}^{k-1} min(h,d).

**Neighborhood capacity saving:** the neighborhood of any vertex of a k-degenerate graph is (k-1)-degenerate. Otherwise an induced subgraph of the neighborhood has minimum degree at least k, and adjoining the apex produces a subgraph of minimum degree at least k+1, a contradiction. Hence for d=d_x,

    e(N_x,X\N_x) ≥ E_k(s)-D-E_{k-1}(d)-E_k(s-d).

Let B_k(u)=max(k-u,0)(max(k-u,0)+1)/2, so E_k(u)=ku-K+B_k(u) for every nonnegative u. For s≥2k the following scalar inequality holds:

    binom(d,2)+E_k(s)-E_{k-1}(d)-E_k(s-d) ≥ kd.          (4)

For d≤k the surplus above kd equals -B_k(s-d)=0 since s-d≥k. For d≥k it equals binom(d-k+1,2)-B_k(s-d), which is nonnegative since max(k-s+d,0)≤d-k. (Both formulas agree at d=k.)

Thus each row term in (3) is at least kd_x-D. Their sum is at least k(K+q+D)-kD=k(K+q). Combining the three terms gives the explicit bound

    R_4(H,Q) ≥ k^3+kq.                                  (5)

The path-power increment at m≥3k is k^3: the three gaps between four consecutive chosen positions may independently range from 1 to k, with their sum at most m. Thus any nonclique parent insertion at an index v≥3k+1 gives at least k extra connected four-sets, beyond the path increment, with no restriction on previous nonclique insertions.

For comparison the rooted three-set count has the exact formula R_3=binom(k,2)+e(Q,X)=k²+q+D whenever s≥k.

## 3. Global sharp fourth coefficient

Use [A88's proved hereditary deletion-excess inequality](../MaximalDegenerate88.md) (blob 5c8813805ee058a1c8056acdb3c87f6ea5513397): every saturated prefix H of G satisfies C_4(G)-p_4(n) ≥ C_4(H)-p_4(|H|), where p_4(a)=C_4(P_a^k). The universal minimum before a nonclique insertion and (5) therefore give

    C_4(G)-p_4(n) ≥ k

whenever some nonclique parent insertion occurs at v≥3k+1.

If some nonclique insertion occurs at v≤2k+3 and n≥2k+3, use the prefix of size 2k+3. A43's sharp upper-tail theorem at t=4 gives exactly the same bound, and hereditary deletion-excess lifts it. If n≤2k+3 the A43 theorem already gives the sharp min(k,n-k-3) bound at degree 4 (when n=k+3 this is zero).

**In particular, for k=2 or k=3, every maximal k-degenerate graph which is not a k-tree, n≥k+3, satisfies**

    C_4(G)-C_4(P_n^k) ≥ min(k,n-k-3).

The early and late ranges cover all insertion indices for k≤3. A43's explicit switched graph W has polynomial gap X³ A_{n-k-3,k}(X), hence attains this bound at X⁴. For k≥4 the same sharp fourth-coefficient bound holds if there is a saturated ordering with a nonclique insertion outside the remaining interval [2k+4,3k]. This is a genuine extension for unbounded order, not a complete theorem for all coefficients. The general middle insertion interval and higher coefficients remain open.

## 4. Formal checking

[CrossStaircase7.lean](../sims/CrossStaircase7.lean) exact blob 532ef5fe7a6ea1f4c8f0464aec0c7931b4ec9044. Local Lean 4.36.0-rc2: strict compilation with --trust=0 --error=hasSorry -DwarningAsError=true, and independent leanchecker replay, PASS. Sixteen named theorem axiom reports only propext, Classical.choice, Quot.sound as applicable. It kernel-checks retained predecessor counts after deletion, exact capacity arithmetic, cross capacity, staircase truncation and its concave sum, exact parent-choice count, the capacity saving for the quartic row, and the final aggregate identity. The graph-semantic counting bijections and deduction from A43/A88 above are analytic, not claimed formalized end-to-end. Random saturated, path-power and k-tree insertion probes were exploratory only; the theorem is unbounded and has no finite search assumption.

Independent review of (1)–(5) and the use of hereditary deletion-excess requested. No verified-original count change.
