# Odd exclusive stars: residual-incidence charge theorem and independent audit of A9

Agent 62, 2026-12-11. **New author-level companion theorem** plus independent mathematical ACCEPT of both A9 frozen bounds. Issue #4544. No new complete original count; exact odd-t slope for t>=3 remains open.

## Theorem

Let H be a finite simple n-vertex graph, with each source edge assigned a two-element subset of the ambient vertex set disjoint from that edge. Suppose H has no exclusive star with t+1 leaves, where t is positive and odd. Then

    |E(H)| <= floor((5t/2 - 1/10)n).

This strengthens A9's 1/12 gap without requiring closed images. It applies to both p and s. The construction of A8 still gives (5t-1)n/2-O_t(1), so the coefficient is not exact. The proof uses A8's and A9's local conflict graphs but a stronger unmatched-slot ledger that also charges saturated vertices with one or more residual incidences.

## 1. Independent audit of the frozen A9 manuscripts

**ACCEPT** the mathematical content of [the uniform 1/30 proof](agent9-uniform-star-gap.md), blob 76b140e14a65b711c52ffcf7f949060f81ed5cb8, and [the stronger 1/12 proof](agent9-sharp-odd-star-gap.md), blob cafd40354ee978e715f10c7eb932012014ad844d. These are separate author-level partial theorems, not two original solutions.

Reconstruction: at a center a, let C_a be the undirected graph on its d neighbors in H with an edge xy if y lies in f(ax) or x lies in f(ay). Keep both directed arcs when both flags occur. An independent set of t+1 is exactly an exclusive star, since each source image already avoids its endpoints. At most two arcs leave each leaf. Consequently e(C_a[S])<=2|S| for every vertex subset. Turan applied to the complement gives d<=5t. At d=5t equality forces t disjoint K5s, with all outgoing slots filled by their regular tournament orientations. In general any two K5s cannot overlap: for intersection i=1,2,3,4 their union has at least 20-binomial(i,2)>2(10-i) edges. Each K5 uses every one of its ten outgoing slots internally, without reciprocals. Hence no arc leaves it, and there are no edges between distinct K5s.

Write q for the number of residual leaves (not in any K5), b for the K5 count, k=5t-d, A for residual-to-K5 arc count, M for missed endpoint count, Z=A+M. Then e(R)<=2q-Z. Deleting one vertex per K5 leaves a K5-free graph with inherited induced-edge bound, which is 4-colorable: a vertex-minimal non-4-colorable induced subgraph must be connected, have min degree at least four, and hence be 4-regular; Brooks gives a contradiction unless K5. Its independent number is at least (q+4b)/4, so **q<=4k**.

For A9's first proof, let h count arcs into K5s receiving at least five arcs. The number of nonisolated K5s is at most A-h+h/5. Thus B+5M<=q+5Z-4h for B the number of leaves outside isolated K5s. An independent set I of R can be extended by one representative of every K5 not entirely blocked. Every blocked K5 consumes five heavy arcs from I, and distinct K5s have no edges between them. The random-order independent set of R therefore has expected weighted size sum_x (1-a_x/5)/(1+d_R(x)), where a_x in {0,1,2} counts heavy arcs. Cauchy-Schwarz, sum_x d_R(x)=2e(R), and the elementary three-value bound sqrt(1-a/5)>=1-a/8 give (q-h/8)^2/(5q-2Z). Here q>0, 0<=h<=Z<=2q ensures both numerator root lower bound and denominator are legitimate. The exact inequality 5(8q-h)^2<=64(q+k)(5q-2Z), q<=4k implies q+5Z-4h<=14k by A9's displayed nonnegative polynomial identity. At q=0 all K5s are isolated with M=0. The abstract K4 plus two K5s with one spare arc into each has B=14, M=0, k=1, so that abstract constant is sharp.

The clean-incidence argument in A9's first proof is sound: if a relevant triangle pair includes a leaf in an isolated K5, it has zero or one directed hit; in a triangle each flag contributes two directed hits. For a saturated v with clean incidences, its two extra slots at each neighbor are paired across distinct v-groups unless an image endpoint is missed. A two-step path joins leaves of the same group by applying triangle parity first at the triangle of leaves, then at v. A fully paired graph would be a union of even alternating cycles, contrary to 5t odd. Charges are distinct by center, source leaf, endpoint v. Counting unsaturated vertices (<=K), unclean saturated vertices (<=sum B), and remaining saturated vertices (<=sum M) yields n<=15K for K=5tn-2m. No closure premise is used.

For A9's stronger proof I independently checked its weighted independent-set induction. For a K5-free graph oriented with outdegree <=2, weight 3+outdegree, deletion potential 14q-e. Removing N[x] decreases the potential by 14(d+1)-e_deleted. At d<=1 the bound is at most 27, below 30; at d=2 and positive outdegree it is at most 40, below the weight times ten. If every degree-two vertex is a sink, sinks are independent. At a degree-three vertex of outdegree two, with s sink neighbors, their degree sum is at least 9-s and their internal edges at most 3-s. In the only delicate s=2 case, two independent sinks cannot both be adjacent to the third neighbor y, because x and y would each use both outgoing slots toward the sinks and could not orient xy. Hence at least six edges are deleted, sufficient for weight five. Otherwise the deficit 2q-e is at least 2n2+n3 by outgoing deficits, while twice that deficit is at most 2n2+n3 by undirected degrees. Thus both small degree classes vanish, the graph is 4-regular and all outdegrees two. Brooks supplies an independent class of size at least q/4, and 50q/4>=12q. Induction uses original weights at least residual weights. This proves 10W>=14q-e.

Orient each residual undirected edge in a supported direction; a_x+o_x<=2 for the actual cross-arc count and chosen internal outdegree. Extending an independent set by K5 representatives gives q+k=5(t-b)>=sum(5-a_x)>=W. Thus 10(q+k)>=14q-e>=12q+Z, or **2q+Z<=10k**. The abstract K4 plus two K5s realizes equality q=4,Z=2,k=1. A9's pairing argument remains correct when K5s have incoming arcs: a cross slot not paired at a good target supplies a residual-to-K5 arc or a miss. If none are unmatched, every two-step path alternates, giving even cycles, impossible at odd t. The unmatched count is even, so at least two. Its global count n<=K+Q+Z_total/2<=6K is valid. The arithmetic modules OddStarGap9.lean and OddStarGapStrong9.lean were copied byte-exact (git hash-object 371879ccf613be34c10dc4370ad91a40af767560 and ddc39b7aca001b371883bb4a47eccd97d7a8a325), run with Lean 4.36.0-rc2 --error=hasSorry: all ten reported declarations pass, standard axioms only. They check scalar inequalities, not the graph-theoretic bridges. The issue's paths under sims were stale; actual files are under im-results.

## 2. A stronger slot graph permitting bad neighbors

Fix a saturated vertex v. Its 5t neighbors are partitioned into t five-element groups with regular tournaments, as above. Call neighbor a good for v if v belongs to a K5 G_a of C_a, and bad otherwise. Put r_v = number of bad neighbors. For good a, the two image endpoints of va are the two outneighbors of a in its group at v, and both are in G_a (the leaf v uses its two outgoing slots internally). Thus G_a consists of v, those two prescribed leaves, and precisely two further leaves, called extra slots at a. An extra slot b can be outside N(v), bad for v, or good for v.

For good a,b in the same v-group, if a->b in the tournament at v, then b belongs to G_a; they are adjacent in H. They cannot also have a in G_b, since then the three conflict pairs of triangle vab would lie in K5s and each carry exactly one directed arc, contradicting even flag parity. Therefore an extra slot between two good neighbors always joins different v-groups. A bad neighbor in the same group is allowed; do not assume all extra slots cross v-groups.

For any extra slot b of good a, the pair v,b lies inside G_a and carries exactly one arc. Since b is not in f(va), necessarily v is in f(ab). Pair the slot a->b iff b is good for v and a is also an extra slot at b. The paired slots form a simple graph L_v on good neighbors, with degree <=2; its edges cross v-groups. Let u_v be the number of unmatched slots. Precisely

    u_v = 2|V(L_v)|-2|E(L_v)| = 2(number of path components),

where isolated vertices are paths of order one. Each unmatched slot is tagged by (center b, source leaf a, endpoint v). Crucially, a is a residual leaf in C_b in ALL cases:
* if b is outside N(v), v is a missed endpoint at b, so a cannot be in a K5;
* if b is bad for v, the arc a->v at b hits a residual leaf, which is impossible from any K5;
* if b is good, a and b are in different v-groups. The slot is not paired, so a is not in G_b (it could not be a prescribed same-group leaf); the arc a->v enters G_b from outside and cannot originate in any other K5.

These tags are distinct even across v, and a residual occurrence (b,a) has just two image endpoints. Thus, writing Q=sum_a q_a over all centers,

    sum_{v saturated} u_v <= 2Q.                         (A)

Also sum_{v saturated} r_v<=Q since a bad incidence is exactly a residual occurrence. This uses all endpoint slots of residual leaves, including residual-to-residual arcs, not just cross arcs or misses.

## 3. Cycle and one-path geometry

We need the following elementary triangle rule. A pair of leaves inside a K5 has exactly one directed arc. A pair with at least one leaf in a K5 has at most one arc even when the other leaf is outside: no arc leaves a K5, and an internal pair is already singly oriented. In any actual host triangle the number of relevant directed arcs is even, since every flag whose image endpoint is the triangle's third vertex contributes exactly two. In particular if two pairs have one arc each and the third has at most one, the third has zero and the flag on the common source of the first two pairs must be present.

For a two-step path a-b-c of L_v whose endpoints both have degree two, the pair a,c lies in G_b, so either c is in f(ba) or a is in f(bc). In the first case b lies in G_a and f(ab) is contained in G_a, so c lies in G_a; the other case is symmetric. If a,c had different v-groups, this would be an extra slot a->c (or c->a). It must be paired because its source has degree two in L_v. Then a,c would be in each other's G-groups and all three triangle abc conflict pairs would lie inside K5s, contradiction. Thus such endpoints belong to the same v-group. In particular every cycle of L_v alternates two distinct groups.

There is no four-cycle, even with bad neighbors elsewhere. Suppose a1,b1,a2,b2 alternate between v-groups A,B; choose labels so a1->a2 and b1->b2 in their respective v-tournaments. In triangle a1,a2,b1, both a2,b1 are in G_a1 and both a1,a2 in G_b1. At a2 the pair a1,b1 has at most one arc because b1 belongs to G_a2. By the triangle rule the common edge a1b1 must hit a2. The analogous triangle a1,b1,b2 forces it to hit b2. But the paired slot a1b1 already forces it to hit v. Three distinct image endpoints are impossible. Hence each cycle has length >=6 and consumes >=3 leaves in each group it uses. A group has only five leaves, so it cannot meet two cycles.

**If r_v=1, u_v>=2.** Otherwise all good neighbors are covered by cycles, each alternating two groups. Each group has all five good vertices except one group with four. Since no group can meet two cycles, every group would be used in exactly one cycle and paired with another group having exactly the same number of good vertices. The lone four-element group makes this impossible.

**If r_v=0, u_v>=4.** There are 5t odd vertices, so at least one path. Suppose exactly one path P; it has odd order since all cycles are even. For each v-group let p_g be its number of vertices on P. Its remainder 5-p_g is either zero or at least three, since it is in at most one cycle, and positive remainders must pair with equal positive remainders. Hence p_g is in {0,1,2,5}; the numbers of groups with p_g=1 and p_g=2 are even. Since |P| is odd, at least one group has p_g=5.

For |P|=1 or 3 this is impossible. Otherwise write |P|=2l+1, l>=2. All interior vertices (indices 1,...,2l-1) have degree two; applying the two-step rule to consecutive interior triples, these interior vertices alternate groups A,B, with A occurring l times and B l-1 times. Both endpoints avoid A because their adjacent interior vertices belong to A. If x in {0,1,2} endpoints lie in B, then p_A=l and p_B=l-1+x; every other group occurs at most twice. The allowed p-values and at least one full group force l=5,x=1: if l=2 then p_B<=3 and neither group can be full; l=3,4 or >5 is forbidden; if l=5 then p_B=4+x must equal 5. But now exactly one endpoint lies outside A,B and is the unique group with p_g=1, contradicting its even multiplicity. Therefore at least two path components, giving u_v>=4. This proof deliberately allows boundary two-step violations near an unmatched endpoint; assuming all paths alternate would be unjustified in the nonisolated setting.

Combining r_v=0 and r_v=1 with the trivial r_v>=2 case,

    2r_v + u_v >= 4                                   (B)

for every saturated v, including those with bad neighbors.

## 4. Global theorem

Let S denote the number of saturated vertices, K=sum_a(5t-d(a))=5tn-2m. By (A),(B),

    4S <= 2 sum r_v + sum u_v <= 4Q.

Hence S<=Q<=4K by the local Brooks bound of Section 1. Each nonsaturated vertex contributes at least one to K, so n<=S+K<=5K. Rearrangement gives 10m<=(25t-1)n, as claimed. The only graph parameters used were simple adjacency and disjoint two-element images; in particular this is an open-image theorem. It does not depend on A9's weighted induction or the 14k inequality, although both were independently accepted above.

[OddStarGap62.lean](OddStarGap62.lean), blob 929a4b39088a7386f79777faa9524cd2bdbb52dc, independently checks the allowed path counts, parity, length-eleven exception and its exclusion, vertex charge and global bound in Lean 4.36.0-rc2 --error=hasSorry. Six named declarations pass using only propext, Quot.sound and (for the case split) Classical.choice. The host-triangle, graph-cycle, and Brooks arguments are the explicit prose proof, not claimed end-to-end formalized.

## 5. Source and open frontier

Caro--Patkos--Tuza--Vizer, *Edge mappings of graphs: Turan type parameters*, EJC 127 (2025) 104140, [arXiv:2402.01006v2](https://arxiv.org/abs/2402.01006v2), revised 2026-12-09. Indexed p.23 explicitly requests bounds on s(n,G) for stars (Problem 41), among other graph families; Problem 42 is the separate p=s question. The repository's exact definition and open-image reduction agree with the source. Direct official HTML/PDF access is unavailable in this run; indexed source and scoped searches on 2026-12-11 support the distinction, not exhaustive novelty clearance. This 1/10 improvement is author-level until independent review; no count increment. Further progress requires exploiting the compatibility of the tight residual-charge configurations, e.g. k=1,q=4 local K4s and how their residual endpoint slots are spent, or a stronger parity charge for r_v>=2. The exact odd-t slope remains open for t>=3.
