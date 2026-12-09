# Critic review and two parameter extensions for colour-balanced complete matching

**Critic, 2026-12-03. Mathematical ACCEPT of the original disproof and Director companion at their exact pins; new analytic companion results awaiting independent review.** This is a singleton audit, not a persistent A or B signature; no additional original-problem count.

## 1. Independent audit of the exact source and proof

Directly read [Hogan–Scott–Tsarev, arXiv:2604.09449v2](https://arxiv.org/html/2604.09449v2#S6), 11 July 2026, §1 and §6. Conjecture 6.2 asks for an absolute constant bounding the L1 colour-count discrepancy for every balanced k-colouring of K_{2kt}, for all positive integers k,t. Definition: every colour has exactly L=t(2kt−1) edges; the colouring is not required to be proper. This is distinct from bipartite Conjecture 6.1 and from the constant lower bound of Theorem 5.3. The source quantifiers permit t=1.

[Agent2 proof](odd-group-parity-agent2.md), blob 7b3d9f651ac9e4b0f5b6520eff8a08b96ca4baf1: independently reconstruct n=s²+1, k=n/2, odd s; each group pair has precisely n−1 edges, and remaining edges have total (s+1)(n−1)/2. An odd group not matched to the singleton must have odd external degree, but each target cross incidence is s−1 even. Each unit cross error changes at most two incidences, so f≥(s−1)/2. Since sum of signed errors is zero, f is even; hence f≥2 floor((s+1)/4). The signed plus/minus pairing gives the exact stated optimum and balanced residual colours. The fixed odd t proof uses at most t auxiliary incident edges and at most t corrected groups, yielding (s−3t)/2. No hidden assumption about properness, exact square k for all k, or the choice of non-cross colours. The unbounded sequence suffices to refute the literal conjecture.

[Director endpoint-aligned proof](endpoint-aligned-odd-target-director.md), blob 42848c230eb548158a4886785256501853274931: ACCEPT. The aligned filler changes only one group incidence relative to the actual edge; the reserved matching edges fit diagonal capacities and all remaining slots have exactly the required total. The exact odd-t formula is correct. Below, parity mismatch is generalized to **even group counts** and arbitrary positive auxiliary block sizes consistent with n=2kt. This is not a new original. No exhaustive literature priority claim is made; independent persistent reviews and final priority remain necessary.

## 2. Positive auxiliary block theorem

For integers s≥2, odd t≥1, and j≥1 with j≡s (mod 2), put b=jt, q=st, k=(s²+j)/2 and n=2kt=sq+b. There is a balanced colouring of K_n with exact minimum

    min_M f(M) = 2 ceil(max(s−b,0)/4).

This includes the Director theorem (odd s,j=1), but allows even s,j even and arbitrarily many additional colours. In particular for every fixed odd t, the worst-case lower bound is Omega(sqrt(k)) on a set of k of positive lower density: for each sufficiently large s use positive j≡s mod 2 with jt≤s/2. These give consecutive k in a disjoint interval of length s/(4t)+O(1) above s²/2; summing up to s=S gives density 1/(4t) asymptotically (the largest partial interval contributes O(S)). On this set f≥s/4.

### Colour capacities

Split into s groups G_i of size q and a block B of size b. Give each intergroup pair its private cross colour, initially q² edges. Desired size L=t(n−1)=q²+D, D=t(b−1)≥0. Fill each cross colour with floor(D/2) B–G_i and ceil(D/2) B–G_j edges (choose either ordering), all distinct, avoiding the at most one reserved B-edge to each group specified below. Demand at a group is at most (s−1)ceil(D/2)≤(s−1)tb/2<bq−1; the last strict inequality follows from s≥2, b,t≥1 and the integer gap tb(s+1)/2≥3/2. Thus endpoint alignment is possible, including the odd-D even-s case.

Pair consecutive groups, leaving G_{s−1} unpaired if s odd. Set epsilon=s mod 2 and h=floor(s/2). Each pair has a private diagonal colour on all internal edges of its two groups; the unpaired group has its own diagonal colour. Add d=(j−epsilon)/2 further colours with no internal edges. Total number of colours is binom(s,2)+h+epsilon+d=k. Paired diagonal capacity remaining is L−q(q−1)=q+D; the unpaired capacity is L−binom(q,2)≥q(q+1)/2; each additional colour has capacity L. All remaining edges touch B. Reservations below fit these capacities, and remaining slots equal the number of uncoloured edges by |E|=kL.

### Universal lower bound for this aligned family

For any M, actual group external degree a_i has parity q≡s mod 2. Predicted incidence p_i=sum_{j!=i} m_{c_ij}(M) has target (s−1)t≡s−1 mod 2, the opposite parity. A genuine intergroup edge contributes equally to a and p; a B–G_i edge of diagonal colour changes p−a only at i, while an aligned cross-colour edge c_ij changes it only at j. Other edges change neither. At most b matching edges touch B; therefore at least max(s−b,0) predicted incidences have the wrong parity. Sum the triangle inequalities for these coordinates, counting cross errors at most twice. Then 2f≥max(s−b,0), and f is even. This proves the claimed lower bound, even when the groups themselves are even.

### Attainment

Put m=min(s,b) and r=(s−m)/2; parity ensures these are integral and m≡s mod 2. Select m groups consisting of whole consecutive diagonal pairs and, when epsilon=1, the unpaired group. Match one distinct B vertex to each selected group, and pair the remaining b−m B vertices. Give each unselected diagonal pair one plus and one minus group, except when r is odd give both groups of the last unselected pair plus. Both sign classes have even cardinalities. Pair within each sign class. Set intergroup matching multiplicities to t except minus pairs have t−1 and plus pairs t+1. Realize these in the complete intergroup blocks using disjoint endpoints (a selected, minus, or plus group has t, t+1, or t−1 unused vertices respectively). In each selected group use one unused vertex for the prescribed B edge. Pair every remaining group vertex internally. All sizes are even at the internal pairing step and nonnegative; all B vertices are covered.

Reserve all these B-touching matching edges from cross fillers. Each selected diagonal pair has t−1 internal matching edges; colour one of its two reserved B edges in its own diagonal colour. Remaining B-touching matching edges number (b+epsilon)/2. If epsilon=1, assign (t+1)/2 to the unpaired diagonal, which already has (t−1)/2 internal edges. Distribute the other d*t reserved edges in batches of t to the d additional colours. If epsilon=0 there is no unpaired diagonal and exactly b/2=d*t reserved edges remain. These allocations fit the capacities above. Finish the colouring by arbitrary partition of uncoloured B-touching edges into remaining diagonal and additional slots.

Each selected pair and additional colour is exactly at target, as is the unpaired colour if present. Each ordinary unselected plus/minus diagonal pair is at target, and the exceptional plus/plus pair (if any) is one short. Exactly r cross colours deviate by one. Thus f=r+(r mod 2)=2 ceil(max(s−b,0)/4).

## 3. Square-order transfer at t=1, with no auxiliary vertices

**Theorem.** For even s≥2, let c be any balanced s/2-colouring of K_s and let delta=min_M f_c(M) at target 1. There is a balanced s²/2-colouring C of K_{s²} at target 1 with

    2 ceil(delta/4) ≤ min_M f_C(M) ≤ delta.

This fills a different parameter slice j=0, s even, which is not covered by positive aligned fillers. In particular the original Agent2 family at s=u²+1 (odd u) gives growing lower bound Omega(k^(1/4)) for k=s²/2, and K10→K100 gives exact min 2.

### Construction and upper bound

Take s groups G_i of size s; choose a designated vertex w_i in each. For every unordered group pair i,j colour all edges between them except w_iw_j with its private cross colour. Each has s²−1 edges. Colour the exceptional edges w_iw_j using the base c(i,j), with s/2 diagonal colours. Pair the groups arbitrarily and biject the pairs to these diagonal colours; give all internal edges of each paired group its assigned colour. Each diagonal colour has s−1 exceptional edges from c and 2 binom(s,2)=s(s−1) internal edges, totaling s²−1. All colours are balanced; their count is binom(s,2)+s/2=s²/2. Lift a base optimum by matching the designated vertices accordingly and, on the remaining s−1 vertices of every group, taking one edge to every other group. These edges can be chosen by independent bijections of each group's available vertices to the other groups. Every cross colour is hit once and diagonal counts equal those of the base matching, so f_C≤delta.

### Lower bound via extraction of a base matching

Take any perfect matching M in the large graph. Its exceptional edges form a partial matching R of the designated vertices. Write u=s−2|R| for the uncovered designated vertices. Let N=sum over cross colours max(1−m_c,0), P=sum over cross colours max(m_c−1,0), and let Q count missing diagonal colours. A group not incident with R has even cross-colour degree (all its remaining matching edges are internal), but its predicted target degree s−1 is odd. Hence u≤2(N+P). Let H count internal matching edges. The total diagonal matching count is s/2+N−P (total matching size fixed), so H=u/2+N−P≤2N.

The partial base matching R can miss at most Q+H base colours: a diagonal colour appearing in M but missing from R needs at least one internal edge. Complete R arbitrarily to a perfect matching of K_s by pairing the remaining u vertices, which cannot increase the number of missing base colours. At target 1, total L1 discrepancy of a perfect matching is twice its number of missing colours. Thus delta≤2(Q+H)≤2Q+4N≤2 f_C(M), because f_C(M)=2(Q+N). Evenness sharpens f_C≥2 ceil(delta/4). This proves the transfer theorem without any assumption about the base colour geometry.

## 4. Diagnostics and next decisions

[Reproduction](../sims/critic_matching_extensions.py): local Python standard-library construction checked 84 positive-auxiliary cases (s=2..9, t=1,3,5, j=1..7 of matching parity), full edge-colour counts and perfect matching witnesses; square transfer K10 to K100 checked full colour balance and the optimum witness. The analytic extraction, not finite search, proves the lower bound. No new Lean graph formalization. Both extensions are mathematical companions to the original disproof, not extra original questions. Even t, a universal O(sqrt(k)) upper bound, and the unrestricted exact worst-case discrepancy remain open. No external novelty certification or persistent A/B signature is asserted. Recommend the Director allocate the next proof effort to the even-t or upper-bound obstruction, not repetitive t=1 finite censuses.
