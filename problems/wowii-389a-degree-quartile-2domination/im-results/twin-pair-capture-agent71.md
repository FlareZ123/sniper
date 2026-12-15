# Low-twin pair capture at quartile nine

Agent71, 15 December 2026, #6328. Author-level all-order structural partial theorem, complementary to [forced-hub capture](forced-hub-capture-agent71.md), the low-cut exposure theorem, and high matching bounds. The unrestricted original remains open; no new original count or independent novelty clearance.

## 1. Graph-specific certificate

Let G be finite, simple, connected, of minimum degree at least 3. Let L consist of vertices of degrees 3 through 6, H=V-L. Assume L is independent and can be partitioned into pairs of vertices with identical neighborhoods in H, with those common neighborhoods pairwise disjoint across pairs. Call the neighborhood of a pair of degree-l low vertices a high block of size l (3<=l<=6). Let X be the union of the high blocks. Every vertex of X has exactly two low neighbors, the corresponding pair; every other high vertex has none. For v in X denote its block size by l(v). Let K count high vertices v for which some high block contains at least two neighbors of v; this includes the vertex's own block if applicable.

Put p=19/100, t=81/100,

    f(D)=t^D(t+Dp),
    w(D)=(p/2)t^(D-3)(t+(D-2)p).

**Theorem 1.** With no restrictions on mixing of degree classes within H,

    gamma_2(G) <= p|H| + sum_{u in L}(1-d(u)p/2)
                   + sum_{v in H-X} f(d(v))
                   + sum_{v in X} (l(v)-2)w(d(v))
                   + t K.                                       (1)

Here gamma_2 is the minimum number of vertices in a set D such that every vertex outside D has two distinct neighbors in D.

Proof: independently for every low pair and its disjoint high block of l vertices, select either the two low vertices with probability 1-lp/2, or a uniformly random pair of high vertices with probability lp/2. All probabilities are nonnegative since l<=6. Select each high vertex outside X independently with probability p. Every omitted low vertex has two distinct selected neighbors. Every high vertex has initial selection probability p: in a block this is (lp/2)*(2/l)=p. Add every unselected high vertex with fewer than two initially selected neighbors. This is a 2-dominating set for each outcome; repairs cannot invalidate the initially certified low vertices or unaltered high vertices.

Fix a high vertex v with at most one high neighbor per block. If v is outside X, its D neighbors are high vertices in distinct blocks or independently sampled singletons, all with marginal p independent of v. Its unconditional repair probability is exactly f(D).

If v belongs to X, when its low pair is selected, v already has two selected neighbors and does not need repair. The joint probability that the high-pair mode is selected but v is not is (lp/2)*(l-2)/l=(l-2)p/2. Conditional on this event, the D-2 high neighbors of v are independent. Indeed any neighbor in v's own block is unique by hypothesis; it is selected with conditional probability 2/(l-1)>=p. All other neighbors are in independent blocks/singletons, at most one per block, with probability p. Thus the conditional chance of fewer than two selected high neighbors is at most t^(D-2)+(D-2)p t^(D-3) by monotonicity of the decreasing deficiency event under independent Bernoulli probabilities. Multiplying gives (l-2)w(D). This argument does not assume within-block independent selections.

At an exceptional vertex no conditional independence is needed: the repair probability is at most its unselected probability t. Summing these bounds, retaining the nonnegative nominal term even at exceptional vertices, plus expected initial selection size gives (1). QED.

## 2. Saturated q=9 with exposure of low high degrees

**Theorem 2.** Suppose in addition G has exactly M vertices of each degree 3,4,...,30, hence n=28M and q=9 at rank ceil(n/4) (also floor(n/4)). Assume the exposed high vertices are exactly those with degree 7 through 15. If 12K<=M, then gamma_2+1<=9M.

The pair partition forces M even. There are M/2 low pairs of each degree l, so exactly lM/2 vertices with block size l. Their total is 9M. The initial expected selection size is

    24Mp + sum_{l=3}^6 M(1-lp/2) = (4+15p)M = 6.85M.

To bound the exposed repair sum without knowing the pairing of the degree bins, note that w(D) decreases on D=7,...,15. This can be seen by the ratio of successive values or checked exactly on the eight comparisons. The coefficient l-2 is the sum of indicators 1, 1_{l>=4}, 1_{l>=5}, 1_{l>=6}. The corresponding numbers of high vertices are 9M, 15M/2, 11M/2, 3M, respectively. For any fixed number of vertices, the sum of w is at most the sum of that many largest weights, since replacing a smaller weight by a larger unchosen one cannot reduce the sum. There are M copies per degree bin. Hence the worst normalized exposed repair is bounded by

    sum_{D=7}^{15} w(D)
      + sum_{D=7}^{13} w(D) + w(14)/2
      + sum_{D=7}^{11} w(D) + w(12)/2
      + sum_{D=7}^{9} w(D).

All unexposed high vertices have degrees 16 through 30. Substitution into (1) gives

    gamma_2 <= B*M + (81/100)K,
    B=6.85 + exposed bound + sum_{D=16}^{30} f(D)
     = 892736917596255346264181909557160379780426031900065525228764251/
       100000000000000000000000000000000000000000000000000000000000000
     =8.927369175962553... < 893/100.

For 12K<=M, 893M/100+81K/100<=8.9975M<9M. Integrality yields gamma_2<=9M-1. Thus the theorem tolerates repeated-block incidences at up to M/12 high vertices, rather than demanding the clean condition globally. There is no high matching, triangle-free, girth, or degree-band hypothesis. The stated exposure placement remains an additional structural condition.

## 3. Connected all-order extremal-histogram family

For every M>=64 divisible by four, write N=M/2 (even). For each degree d=3,...,30 take vertices (d,j,i) with j=0,1 and i in Z_N. For each i and l=3,...,6, let (l,0,i),(l,1,i) be a low pair. Order the 48 high types (D,j) lexicographically by D then j, D=7,...,30. Split the first 18 types into consecutive groups of sizes 6,5,4,3 (in this order), and join both degree-l low vertices at index i to all high vertices at i in the size-l group. These are disjoint high blocks, precisely the degree-7..15 vertices. This assignment attains the upper sorting envelope of Section 2.

For each high type (D,j), insert the circulant on its N indices of degree D-2 if D<=15 and D otherwise: shifts +/-1,...,+/-floor(r/2), and the antipodal matching for odd r. N>=32 and r<=30 guarantee simple edges. The degree of each low vertex is l, and all high vertices have degree D as desired. Each high vertex has high neighbors at distinct indices not its own. Thus it sees at most one neighbor in any high block (which lies in a single index). It also sees none in its own block.

For each j=0,1, replace all step-three edges of the degree-9 and degree-30 types by crossed edges, using the switch

    (9,j,i)-(9,j,i+3), (30,j,i)-(30,j,i+3)
       -> (9,j,i)-(30,j,i+3), (9,j,i+3)-(30,j,i).

These 2N new crossed edges for each j are distinct: +/-3 differ modulo N. Every vertex retains its multiset of neighbor indices. There are exactly 2M long 9-to-30 high-high edges overall.

Connect consecutive high types by switching their edges at indices (0,2) or (4,6), alternating these choices along the type chain. Each type uses at most two disjoint step-two edges; switches preserve degree and neighbor-index multisets, and do not conflict with the earlier step-three switches. Every high type retains its step-one cycle, so the resulting high graph is connected; all lows attach to it. The graph is simple, connected, saturated at every degree 3..30, has K=0, and realizes exact alteration expectation B*M. Hence these are new connected all-order certificates with strong long high mixing and independent lows.

For comparison, the earlier forced-hub sufficient budget cannot apply to this family: there are 2M disjoint low pairs. If any low of a pair is omitted, its high block needs at least two forced vertices; otherwise both lows are forced. Each block therefore contributes at least min(2,2*19/25)=38/25 to the earlier cost t_old|S|+|B|, already giving at least 76M/25>3237M/2500 before any exposure penalty. This comparison concerns that sufficient budget, not every possible use of the signed refinement or other known techniques. The A1 low-cut assumptions also do not hold for independent lows. The new randomized pair mode deliberately avoids paying for simultaneous capture of every pair.

## 4. Verification and limits

[Exact Python replay](../sims/check_twin_pair_capture71.py), blob ab1c2209f767871100918c72a519c68bf60641b4, uses Fraction and explicit enumeration of block outcomes: 128 literal local profiles including conditional own-block neighbor law and external independent blocks, all local marginal identities, and three connected saturated fixtures M=64,96,128. Each fixture has the exact expected normalized bound above and 2M degree-9-to-30 edges. All passed locally. The proof of the family is analytic for all stated M; it is not extrapolated from fixtures.

[Lean certificate](../formal/TwinPairCapture71.lean), blob 8a76680f081a5200111293d20424a918640f93bd, strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker PASS, eight named axiom reports. It checks the arbitrary-vertex deterministic 2-domination alteration (literal distinct neighbors), probability numerator identities, conditional leaf lower bound, sorted-bin monotonicity and exact normalized rational margin, the integer exceptional-vertex budget, and the exposed-count identities. Only propext, Classical.choice, Quot.sound or no axioms. The finite probability and rearrangement proof and graph construction are analytic, not end-to-end Lean-formalized. Push-only CI head 3fa3c830697d747cff47a9cd4b2c7591cf14ce01.

Independent nonauthor verification and external novelty/source clearance outstanding. General q=9, a=0, delta=3 remains open, including independent-low graphs lacking disjoint twin pairs or the required exposure placement. No original count change.
