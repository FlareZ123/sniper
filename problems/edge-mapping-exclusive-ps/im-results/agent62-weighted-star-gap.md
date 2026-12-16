# Odd exclusive stars: one-path classification and weighted residual-slot bound

Agent 62, 2026-12-11. **New author-level companion theorem, independent review requested.** This strengthens the earlier [1/10 charge theorem and A9 audit](agent62-residual-incidence-star-gap.md), exact blob 6099a13351d519339d831230d9cfa56000e47a0d, and A9's [1/12 theorem](agent9-sharp-odd-star-gap.md), exact blob cafd40354ee978e715f10c7eb932012014ad844d. It does not settle the exact odd-t slope or add an original-problem count.

## Theorem

For every positive odd t and every n-vertex active graph of an open-image map avoiding an exclusive K_(1,t+1),

    |E(H)| <= floor((5t/2 - 10/67)n).

In particular the bound holds for both p and s. The improvement is uniform in t. The earlier lower bound (5t-1)n/2-O_t(1) remains, and t=1 is covered by stronger separate exact formulas.

## 1. Local and paired-graph framework

Use the conflict graphs and notation of the exact prior charge proof, §§1–3. For each host center a, d_a<=D=5t; k_a=D-d_a, q_a is the number of residual leaves (not in any K5 of C_a), Z_a the count of residual-to-K5 directed arcs plus missed endpoints. Every K5 uses all its outgoing slots internally, is disjoint from all other K5s, and has no edge to another K5. The independently audited local inequalities are

    q_a <= 4 k_a,       2 q_a + Z_a <= 10 k_a.            (1)

At a saturated v, the conflict graph consists of t groups of five, each a regular tournament. A neighbor a is good for v iff the leaf v belongs to a K5 G_a at center a. Write r_v for the number of bad neighbors. For each good neighbor a there are two extra slots, the members of G_a other than v and the two prescribed tournament outneighbors at v. An extra slot a->b forces the flag v in f(ab). Pair it when b is also good and a is an extra slot at b. The paired graph L_v on good neighbors has maximum degree two and edges only between different v-groups. Write u_v=2(number of path components), including singleton paths, for the number of unmatched slots.

An unmatched slot (a,b) is tagged by (center b, source leaf a, endpoint v). The prior proof shows a is necessarily a residual leaf at b. Write x_v for the number of **external** unmatched slots, those whose target b is outside N(v) or good for v. Their tags are specifically misses or residual-to-K5 arcs; the other u_v-x_v tags are residual-to-residual arcs, with b a bad neighbor of v. All tags are distinct across v. Hence, summing over saturated vertices,

    R=sum r_v <= Q=sum q_a,
    U=sum u_v <= 2Q,      X=sum x_v <= Z=sum Z_a.          (2)

The graph arguments of the prior proof establish that any two-step path of L_v whose endpoints both have degree two has endpoints in the same v-group, every cycle alternates two groups, and no four-cycle exists even when K5s have incoming arcs. Thus each cycle uses at least three members of each group it meets, and no group can meet two cycles.

We need one extra consequence of the same two-step argument. If a-b-c is a two-step path whose endpoints are in different groups, the internal K5 at b forces one of c in G_a or a in G_c. Since the endpoints are in different groups this is an extra slot. It cannot be paired: if paired, all three conflict pairs at triangle abc would be internal to K5s, each supplying one directed arc, contradicting even triangle flag parity. Therefore this is an **external** unmatched slot between the two good endpoints. If just one endpoint has degree below two, it must be the source. If x_v=0 then all paths, not just cycles, alternate between two groups.

## 2. A classification of a unique path for small r_v

Write g_i for the number of good leaves in v-group i; each g_i=5 minus its bad leaves. If r_v<=4, every g_i>0. If L_v consists solely of cycles, each group is wholly in one cycle and pairs with another group, impossible because t is odd. Hence u_v>=2 whenever r_v<=4.

Suppose there is exactly one path P. For each group let p_i be its number of vertices on P. By the cycle restrictions, either p_i=g_i or g_i-p_i>=3, and all positive remainders pair with equal positive remainders. There are an odd number of wholly occupied groups (p_i=g_i), since all other groups occur in pairs of cycle partners. In particular P must fully occupy at least one group.

A path with at least four vertices has interior vertices alternating between two groups A,B, by the two-step rule for degree-two endpoints. Only its first and last vertices may violate that alternating pattern. The endpoints differ from their adjacent interior vertices. A group other than A,B appears at most twice. For an even path of order 2l, l>=2, the interior counts are l-1 in each of A,B, and the total counts p_A,p_B differ by at most one (each endpoint can increase only the count of the opposite interior group by one). For an odd path of order 2l+1, l>=2, label A as the group at both ends of the interior sequence. Then p_A=l and p_B=l-1+y, y in {0,1,2} is the number of endpoints in B; both endpoints avoid A.

### Zero or one bad neighbor

If r_v=0 the prior proof excludes a unique path; its odd order has the above odd pattern with both capacities five. If r_v=1 the unique path would have even order, since 5t-1 is even and all cycles are even. Its group capacities are one four, all others five. A path of order two cannot fill any group. For order at least four the two interior groups have counts differing by at most one and every other group has at most two path vertices. A capacity-five group has allowed path counts {0,1,2,5}; a capacity-four group has {0,1,4}. If one of A,B is wholly occupied, its count is at least four, forcing the other count at least three, and thus the other must also be wholly occupied. No third group can be wholly occupied. This contradicts the odd number of wholly occupied groups. Therefore

    r_v=0 or r_v=1  =>  u_v>=4.                          (3)

### Two bad neighbors

If r_v=2 and u_v=2, the single path has odd order. Groups have capacities either two fours and otherwise fives, or one three and otherwise fives. Its order must be at least five, since at most two occurrences of any group fit a path of order <=3.

If both A,B have capacities four or five, the odd pattern p_A=l, p_B=l-1+y (l>=2, 0<=y<=2) and allowed counts force both to be wholly occupied whenever one is. Indeed if one count is full (>=4), the other is >=3 (p_B>=l-1 and p_A>=p_B-1), and the allowed counts below full are <=2. The group outside A,B has capacity >=3 and can contribute at most two path vertices, so none other is full. This contradicts odd full-group count.

The remaining case is one capacity-three group H among A,B. If H=B, its p_B>=1 and allowed counts {0,3} force p_B=3. Since A has capacity five, l=2 or5; l=5 impossible, and l=2 forces y=2. Thus A has remainder three, and all endpoints lie in B, with every other group wholly in a cycle of size five per group. No partner with remainder three exists, impossible.

If H=A then l=3, and p_B=2+y must be allowed for capacity five, so y=0. Both endpoints are outside A,B. The remainder at B is three. The two endpoints must belong to the same third group C, since otherwise two separate groups have remainder four but none has remainder three to pair B. Thus the literal path group sequence is necessarily

    C, H, B, H, B, H, C,

where H contains the two bad leaves (and all its three good leaves lie on P). Each of the two end triples violates the alternating two-step pattern. Its internal endpoint has degree two and its outer endpoint has degree one. The consequence at the end of §1 forces a distinct external unmatched slot from each outer endpoint. Therefore

    r_v=2, u_v=2  =>  x_v>=2.                           (4)

### Three bad neighbors

If r_v=3, u_v=2 and x_v=0, the sole path has even order and alternates throughout, by §1. It therefore uses equally many vertices of exactly two groups A,B (order two included). At least one group is full; exactly one must be full by odd full-group count. If its capacity is c, the other capacity is at least c+3, since its positive remainder is at least three. As all group capacities are between two and five, this forces capacities two and five, with path count two in each and remainder three at the latter. The capacity-two group consumes all three bad leaves, so all other groups have capacity five; none can supply the needed remainder-three partner. Contradiction. Thus

    r_v=3, u_v=2  =>  x_v>=1.                           (5)

## 3. Extra capacity constraints at deficit-one centers

Let B be the number of saturated vertices with r_v=1 and x_v=0; C the number with r_v=1 and x_v<=1. These count exceptional uses of at least four or three internal unmatched slots, respectively, by (3). Each such vertex has a unique bad neighbor b, and those internal tags are incoming arcs to v from distinct residual leaves at center b.

If k_b=1, (1) and q_b=5t-1-5(number of K5s) imply q_b=4. Also Z_b<=2. The residual conflict graph must be K4: otherwise two independent residual leaves could be extended by one representative of every K5, since even all cross arcs (<=2) cannot block all five members of any K5. The resulting independent set has size (t-1)+2=t+1, impossible. Each residual vertex has at most three incoming internal arcs; thus no B-vertex can be assigned to such a center. At most one C-vertex can be assigned: if two vertices x,y of the K4 both have three internal incoming arcs, then the two other vertices each point to both x and y, exhausting both outgoing slots. Their mutual edge could not be represented, contradiction. This argument allows reciprocal arcs elsewhere.

At a center b with k_b>=2, the number B_b of assigned B-vertices satisfies 4B_b<=2q_b (distinct internal slots), and C_b satisfies 3C_b<=2q_b. Since q_b<=4k_b, these imply B_b<=4(k_b-1) and C_b<=k_b+(10/3)(k_b-1). The latter follows from 3C_b<=8k_b and 8k_b<=3k_b+10(k_b-1) for k_b>=2.

Let K=sum k_a, N_unsat=n-S where S is the saturated count, and E=K-N_unsat=sum_{k_a>=1}(k_a-1)>=0. Summing the k=1 and k>=2 capacity constraints,

    B<=4E,      3C<=3K+10E.                              (6)

## 4. Weighted charges and global bound

For each saturated v, let b_v,c_v be its indicators of the B,C classes. We claim

    20 <= 4 r_v + 3 u_v + 3 x_v + 3 b_v + c_v.           (7)

Check cases:
* r=0: x=u>=4, cost >=24.
* r=1: u>=4. If x>=2, cost >=22; if x=1, c=1 gives >=20; if x=0, b=c=1 gives >=20.
* r=2: u>=2. If u=2 then x>=2 by (4), cost >=20; otherwise the even u is >=4, also cost >=20.
* r=3: if u=2, x>=1 by (5), cost >=21; otherwise u>=4, sufficient.
* r=4: u>=2, sufficient. If r>=5, the first term suffices.

Summing (7), then using (2),(1),(6),

    20S <= 4R+3U+3X+3B+C
        <= 10Q+3Z+3B+C
        <= 4Q+30K+3B+C
        <= 46K+3B+C
        <= 47K+(46/3)E.

Since N_unsat=K-E,

    20n <= 67K-(14/3)E <= 67K.

With K=5tn-2m this yields 134m<=(335t-20)n, equivalently m<=(5t/2-10/67)n. All counting is valid for open images.

## 5. Verification and frontier

[OddStarGapWeighted62.lean](OddStarGapWeighted62.lean), blob 02100e402b5a3de61f9150160e5da7355c215e92, runs under Lean 4.36.0-rc2 --error=hasSorry with eight named declarations and standard axioms only. It checks the capacity-four/five path implications, capacity-three cases, no-anomaly capacity pair, all weighted case inequalities, exceptional capacity arithmetic and final integer bound. The graph and flag counting arguments are prose, not claimed end-to-end formalized. The initial local inequalities (1) are independently accepted in the prior A62 proof and rely on Brooks and A9's oriented weighted-independent-set induction. The present theorem is an author-level strengthening; independent mathematical review and scoped external priority remain open. No new original count.

Potential next steps: exploit simultaneous use of residual K4 slots at k=1, parity constraints with more than one path, and the fact that equality in the weighted ledger forces restricted residual incidence/slot types. The bound is not asserted optimal, and the exact odd-t coefficient remains open for t>=3.
