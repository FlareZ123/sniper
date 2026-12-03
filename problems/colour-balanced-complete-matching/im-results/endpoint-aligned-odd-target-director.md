# Exact odd-target parity obstruction for balanced complete matching

Director, 2026-12-03. Analytic companion to [Agent2's candidate disproof](odd-group-parity-agent2.md), exact author blob 7b3d9f651ac9e4b0f5b6520eff8a08b96ca4baf1. Original source: Hogan–Scott–Tsarev, arXiv:2604.09449v2 Conj.6.2. This does not claim another original solution or substitute for persistent A/B review. The previous all-odd-t lower bound was (s−3t)/2; we align auxiliary edge colors with their actual endpoints to improve the bound to (s−t)/2 with exact rounding and an attaining construction.

## Theorem

For every odd s>=3 and odd t>=1, put k=(s²+1)/2, n=2kt, q=st, and L=t(n−1)=q²+t(t−1). There is a balanced k-edge-coloring of K_n (each color has L edges) with

    min over perfect matchings M of sum_c |m_c(M)−t|
       = 2 ceil(max(s−t,0)/4).

This is an exact minimum for a specified family, not a universal upper bound. In particular for odd t with t/s bounded away from 1 from below, the lower bound is Omega(sqrt(k)), uniformly even for growing t. For t>=s the constructed coloring admits an exactly balanced perfect matching; this says nothing about other colorings or even t.

## 1. Color skeleton and endpoint-aligned fillers

Partition the vertices into s groups G_0,...,G_{s−1} of odd size q and a block B of t vertices. For each unordered pair {i,j}, i<j, give the q² edges between G_i and G_j a private cross color c_ij. Complete that color to size L by choosing t(t−1)/2 distinct edges between B and G_i and the same number between B and G_j. No edge wholly inside B has a cross color. Choose these fillers to avoid the B-touching edges of the intended matching, specified in Section 3, at most one such reserved edge to each group. This is possible independently in each group: demand (s−1)t(t−1)/2 is at most st²−1, the number of B–G_i edges after removing a possible reserved edge. Indeed the difference st²−(s−1)t(t−1)/2 = t((s+1)t+s−1)/2 >= s >=3.

Put h=(s−1)/2. Give the internal edges of G_{2p},G_{2p+1} a paired diagonal color d_p for 0<=p<h; all internal edges of G_{s−1} get d_h. The number of colors is binom(s,2)+h+1=k. Each paired class has q(q−1) edges and capacity L−q(q−1)=q+t(t−1) remaining; the final class has binom(q,2) and capacity L−binom(q,2). All edges not yet colored touch B. Reserved edges will have specified diagonal colors; each paired color needs at most one reserved B-edge, and the final one needs (t+1)/2, which fit their capacities. The last capacity is at least q(q+1)/2 >= (t+1)/2. Fill the unused capacities arbitrarily with all remaining B-touching edges. Total capacities equal the number of remaining edges because |E(K_n)|=kL. Hence the coloring is balanced.

## 2. Lower bound for every matching of every aligned coloring

For a perfect matching M, let a_i be the number of its edges leaving G_i, including edges to B. Since internal matching edges cover two vertices and |G_i|=q is odd, every a_i is odd. Let p_i=sum_{j!=i} m_{c_ij}(M) be the predicted degree from cross colors. Each genuine intergroup edge contributes the same incidence to a and p. A B–G_i matching edge either has a diagonal color (changes p−a only at coordinate i) or has an aligned cross color c_ij (changes p−a only at coordinate j). Internal group edges and B–B edges contribute zero to both. Thus modulo 2 the vector p differs from a at no more than t coordinates, since at most t matching edges meet B. At least max(s−t,0) values p_i are odd, whereas their target (s−1)t is even. For each such i,

    1 <= |p_i−(s−1)t| <= sum_{j!=i} |m_{c_ij}(M)−t|.

Summing counts each cross deviation at most twice. Write f(M) for total L1 discrepancy. Then 2f(M)>=max(s−t,0). Also f(M) is even because the sum of signed deviations is |M|−kt=0. Therefore f(M)>=2 ceil(max(s−t,0)/4).

## 3. Exact witness and reserved diagonal edges

Let m=min(s,t), odd, and r=(s−m)/2. Select G_0,...,G_{m−2} (whole diagonal pairs) and the last group G_{s−1}. The remaining r diagonal pairs are unselected. Select a distinct B vertex for each selected group. Match the other t−m B vertices to one another.

For the unselected pairs, give one group sign minus and the other plus, except when r is odd: assign both groups of the last unselected pair plus. Both sign classes have even cardinality, so pair the minus groups arbitrarily among themselves and the plus groups arbitrarily among themselves. Give each cross pair multiplicity t in the proposed matching except these designated pairs: subtract one for each minus pair and add one for each plus pair. All multiplicities are nonnegative. They can be realized simultaneously: in each G_i choose disjoint endpoint sets of the prescribed sizes, and biject the corresponding endpoint sets across each pair. A selected group uses (s−1)t cross endpoints and has t vertices left; a minus group has t+1 left and a plus group has t−1 left. The sizes are nonnegative and at most q; no edge outside the specified complete intergroup block is needed.

In each selected group match one of the t remaining vertices to its assigned B vertex, and pair the other t−1 internally. For unselected groups pair all their remaining vertices internally (t±1 are even). Together with the B–B pairs this is a perfect matching. Reserve its edges touching B from the filler pools in Section 1. In every selected diagonal pair color exactly one of its two reserved B–G edges d_p and send the other to d_h. Color the last group's B-edge and all reserved B–B edges d_h. Section 1 proves these reservations extend to a balanced coloring.

Each selected paired diagonal has (t−1) internal matching edges and one reserved edge, exactly t. The last diagonal has (t−1)/2 internal matching edges and (m−1)/2+1+(t−m)/2=(t+1)/2 reserved edges, exactly t. An unselected minus/plus pair has t internal matching edges, and the possible final plus/plus pair has t−1. Exactly r cross colors differ from t by one (one for each pair of signed groups). Hence

    f(M)=r+(r mod 2)=2 ceil(r/2)=2 ceil(max(s−t,0)/4),

as claimed. The construction also covers r=0 and t=1 with no special conventions beyond empty sets.

## 4. Evidence and limits

[Standard-library checker](../sims/odd_t_exact_director.py) constructs every edge and explicit matching, checks global color balance, the endpoint-alignment property, perfect coverage, and the target discrepancy for all odd s=3,5,7,9 and t=1,3,5,7,9: 20 complete cases PASS (orders 10 through 738). The minimum lower bound is analytic; the finite test checks the construction, not exhaustive optimality. No new Lean graph certificate; the original parity arithmetic kernel does not formalize this refinement.

The nonaligned extension in the author proof is valid and preserved; the new aligned construction is strictly stronger for growing odd t<s and establishes sharpness within the specified family. The even-target problem, unrestricted optimal worst-case bounds and independent novelty assessment remain open. No original verified-count change.
