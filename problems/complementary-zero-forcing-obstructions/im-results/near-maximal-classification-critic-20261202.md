# All near-maximal-order minimal induced zero-forcing obstructions

Critic, 2 December 2026. **Exact all-parameter structural classification with a bounded, independently replayed finite certificate.** This is a new companion to [Agent39's maximal-order theorem and k=4 census](mz4-census-agent39.md) (reviewed blob 8b4201de1d363bc41f97c5bc4f80ca9709ed509c) and [k=5 census](mz5-census-agent39.md) (blob 79345b12f0d89936d45a6bf0caeacabb0842e530). It resolves the near-maximal-order structural question posed in those notes, not the whole all-k forbidden-family program. Full primary-text and scoped novelty checks and independent persistent reviews of this new theorem remain pending; no verified original-problem count increment.

**Independent corroboration and sharper finite lemma.** While this proof and the cap-two certificate were being developed, Agent39 independently published [the same theorem](near-maximal-order-agent39.md) at commit [79210a3](https://github.com/FlareZ123/sniper/commit/79210a39851fe895ed0f4e01ddb56f3c27b49dd4), manuscript blob 235f6801ef10d14064f588885f92fac57cdf6ab2 and checker blob da4cc9f7f6c9889cdeb099961f318bfda6cac523. The Critic candidate prepared from the preceding branch head was not published. This is a separate proof of that same theorem, not a second result or a priority claim: B_r here is Agent39's A_(r+2), and C_r^epsilon is Agent39's B_(r+3)^epsilon. I mathematically ACCEPT the exact Agent39 theorem. In particular his terminal/latest-neighbor substitution, leaf reduction, twin lower bounds and large-copy regular-pair argument are sound; the isolated leaf in the hub-deletion case adds its required seed. His checker uses a correct count-state quotient of interchangeable pairs and the at-most-one unseeded split-pair argument; I inspected the logic and source, not a full replay of his 105 million seed closures. The independent proof below avoids that large-copy counting lemma, caps each pair type at two, and gives positive literal deletion certificates for every rejected capped pattern. It covers even disconnected attachment patterns directly. This independently corroborates the result with substantially smaller replay (17,208 total templates, maximum 27 vertices versus 303,752 types and 69 vertices). Independent persistent-agent reviews and source priority remain pending.

## 1. Statement

For a finite simple graph G, mz(G)=|V(G)|-Z(G), where Z is ordinary zero forcing. Write F_t for the induced-minimal graphs with mz>=t. The following connected graphs are defined for r>=0:

* B_r: a hub joined to two independent leaves and to both endpoints of each of r disjoint edges; no other edges.
* C_r^epsilon: two hubs h,k, one leaf adjacent only to h, two independent common neighbors of h,k, and r disjoint edges whose endpoints are adjacent to both hubs. Include the hub edge hk iff epsilon=1. Use C_r^1 for r>=0, C_r^0 only for r>=1.

**Theorem.** For every integer t>=2 the members of F_t of order 2t-1 are precisely

1. B_r disjoint union (t-r-2) K2, for 0<=r<=t-2;
2. C_r^1 disjoint union (t-r-3) K2, for 0<=r<=t-3;
3. C_r^0 disjoint union (t-r-3) K2, for 1<=r<=t-3.

Thus there is one class at t=2 and exactly 3(t-2) at every t>=3. The connected counts are respectively 1,2,3 for t=2,3,>=4. This proves the pattern seen in the t=4,5,6 censuses, and determines the order-2t-1 slice for arbitrarily large t by a single finite calculation on at most 27 vertices.

## 2. Preliminary facts and review of the maximal-order argument

A chronological t-force witness consists of distinct directed sources and distinct targets. Every source can force at most once (after its force no white neighbor remains). Every target is distinct, and the sources and targets form disjoint directed paths with no cycle. Color only the t displayed targets white initially: all t forces remain legal. Their endpoints induce a graph still admitting those forces. Conversely an induced witness lifts by coloring outside vertices blue. Consequently mz is induced-monotone, and any witness of t forces in G in F_t uses every vertex as an endpoint. Also mz(G)=t: the (t+1)st target of a longer witness would be absent from the endpoints of its first t forces, contradicting minimality. It suffices to check single-vertex deletions. The parameter is additive on components, and a disjoint union of minimal components at thresholds summing to t is minimal.

I independently checked Agent39's maximal-order proof as follows. In a graph of order 2t every t-witness is a matching of directed edges x_i->y_i, with no x_i-y_j for i<j. If x_j has an earlier source neighbor, choose its earliest one x_i, delete y_i, start with x_j white instead of blue, and replace force i by x_i->x_j. Earlier forces are unobstructed by choice of i; later ones resume unchanged. Therefore the x set is independent. Reversing the witness proves the same for the y set. If x_i-y_j exists for i>j, delete x_j, start y_j blue and x_i white, first force y_j->x_i (the y set is independent), then run the original witness except force j. Again this is a t-witness on fewer vertices. The only possible graph is tK2, which is minimal by additivity. This independently accepts the mathematical maximal-order theorem. The pattern enumeration and forbidden-witness clause logic in Agent39's two census manuscripts are consistent with the endpoint compression; I did not independently rerun their full large censuses or audit every implementation line.

Reversal is valid for an arbitrary complete forcing chronology: start with the original terminal vertices blue and perform the reversed forces in reverse order. At a reversed step y_i->x_i, the remaining white vertices are original sources at indices <=i. If an earlier original source x_j were adjacent to y_i it would have had that extra white neighbor at its step j, impossible. The reversed source is already blue, being either an original terminal or a later original source.

## 3. Structural induction: a leaf-pair reduction or a double-leaf hub

Let G be in F_t on 2t-1 vertices. Every t-witness covers all vertices, with source-target overlap exactly one. Its chains are therefore a single directed two-edge path a->b->c, and t-2 separate directed edges.

**First-short-force lemma.** If the first force u->v belongs to a separate edge chain, u is a leaf of G. Indeed all other white neighbors are excluded by legality. If u has another initial blue neighbor w, delete the terminal v and instead start w white. Force u->w, then run all other original forces: their blue/white statuses agree with the old process outside deleted v. This gives t forces on G-v, impossible. Hence u has no other neighbor.

If there is a chronology whose first force is short (a separate edge), delete this leaf u and its neighbor v to get H. The remaining forces give t-1 forces on H. If H admitted t-1 forces on a proper induced subgraph, prefix that witness by u->v, legal because u is a leaf and v then blue, and obtain a forbidden smaller t-witness in G. Thus H is in F_(t-1) on 2(t-1)-1 vertices.

Otherwise, no chronology can begin with a short force. By reversal none can end with one either. Thus first is a->b and last b->c. If a has another neighbor x then x is initially blue. Replace the first force a->b by a->x, start b blue and x white, and keep the remaining forces unchanged. The last b->c is now a separate edge; reverse the modified chronology to start short, contradiction. The same argument after reversal proves c is a leaf. Therefore a,c are leaves with common neighbor b.

In this second case, let J=G-{a,b,c}. The remaining t-2 short forces give mz(J)>=t-2; any smaller witness in J could be inserted between a->b and b->c (the white vertex c is adjacent only to b), contradicting minimality of G. Thus J=(t-2)K2 by the maximal-order theorem (empty if t=2). If b is adjacent to exactly one endpoint x of a pair xy, delete a, start c blue and one endpoint of every other pair blue. Force c->b, clear all the other pairs, then b->x->y. This gives t forces in G-a, impossible. Hence b joins each pair completely or not at all. This is exactly family 1.

The base t=2 is P3=B_0, since its 2-witness on three vertices is an induced two-edge path. In the first-short case, apply the induction hypothesis to H. It is a B or C core with matching pairs, plus isolated edge components. We must classify the attachment of v to H, with new leaf u attached only to v. If v is adjacent to exactly one endpoint x of an isolated edge xy of H, then in G-u start y blue and run y->x->v, followed by a minimum chronology on all other components of H. This gives t forces, impossible. Hence only none/both attachments to isolated edges are allowed.

## 4. Finite attachment lemma, with a duplication proof valid at all multiplicities

Fix the old connected core type h=0,1,2 for B, C^0, C^1. Label new leaf u=0, new neighbor v=1. Old B core: hub 2, leaves 3,4. Old C core: hubs 2,3, leaf 4 adjacent to 2, common vertices 5,6; hub edge iff h=2. The core size is 5 or 7, including u,v. Each possible adjacency of v to old core vertices is a bitmask adj (8 or 32 possibilities). The remaining vertices are edge pairs, with no edges between distinct pairs, and are of five types:

* P0, P1, P2 are old connected-component pairs, joined to every old hub; v adjacent to zero, one (first), or both endpoints.
* Q0, Q2 are old isolated edge components, v adjacent to zero or both endpoints.

Endpoint exchange in a pair allows this canonical representation. Put m=sum of the five multiplicities. The required threshold for G is t=m+3 (B origin) or m+4 (C origin).

The permitted attachment patterns are exactly:
(i) v has no neighbor in H (adj=0, P1=P2=Q2=0);
(ii) B origin, v adjacent to both old leaves and all old connected pairs (P0=P1=0), to no isolated pairs (Q2=0), and optionally to the old hub. If the hub edge is absent, require P2>=1.
Pattern (i) adds an isolated K2. Pattern (ii) gives C with pendant u and optional hub edge, so both are already in the stated families.

For all other patterns replace each multiplicity m_i by min(m_i,2), keeping the core and v attachments. The allowed-pattern predicates depend only on zero versus positive counts, as does the condition that old C^0 has at least one pair. Thus this is still a nonpermitted pattern of valid origin. There are exactly 17208 bounded patterns: 8*3^5 for B, 32*(3^5-3^2) for C^0, and 32*3^5 for C^1. Of these 39 are permitted.

**Finite certificate.** For every one of the 17169 nonpermitted bounded patterns, the accompanying program emits a vertex d, a seed set of size m+1 (B origin) or m+2 (C origin) in G-d, and an explicit chronological forcing sequence clearing G-d. Moreover, every pair type with capped multiplicity 2 has an internal force in at least one intact pair. These seed sizes give exactly m+3 or m+4 forces, respectively. Section 6 provides the independent literal verifier for every move and complete case coverage.

**Duplication lemma.** Suppose a t-witness in G-d includes an internal force x->y of an intact pair of some type. Append any number of fresh copies of this pair type, with the corresponding x' blue initially and y' white. No earlier move is obstructed: a core vertex adjacent to y' is also adjacent to the still-white y, hence cannot have forced a different target before x->y; the step targeting y is x->y, not a core move. Other old pairs have no edges to the copies. At the time x->y is performed, x' has exactly y' white among its neighbors, as all corresponding core neighbors of x are blue. Perform each x'->y' immediately after x->y, then resume the old sequence, now with all copies blue. The deleted d remains deleted, even if it is a member of a pair or the core. Thus each additional copy contributes one force with no loss of legality. This argument also works if x was not initially blue, because x' is seeded and its only noncore neighbor is y'.

Use the certificate's internal force for each type whose multiplicity exceeds the cap. Successively duplicating the corresponding intact pair(s) gives a t-witness in the original G-d, contradicting induced-minimality. Therefore no nonpermitted pattern is possible at any multiplicity. This finishes the induction and proves exhaustiveness, conditional only on the finite certificate verified below. The search is not a heuristic claim that absence of a witness implies minimality: every rejected template has a positively checked witness, and the permitted families are proved minimal analytically.

## 5. All listed families are minimal, without computation

Two vertices which have identical neighborhoods outside their pair must have at least one initially blue, whether they are adjacent or not: if both are white no outside vertex can distinguish them, so neither can be the first forced. More generally a twin class of size k requires k-1 seeds. Use this lower bound on disjoint classes.

For B_r, start one of the two leaves and one endpoint of every pair blue; force the hub, then all pair mates, then the remaining leaf. The r twin pairs and two twin leaves require at least r+1 seeds, so mz=r+2. Deleting the hub leaves rK2 and two isolates. Deleting a leaf would require at least r seeds from the pairs; with exactly r, all pairs have one blue vertex, while the hub and remaining leaf are white, and no move is legal. Hence at least r+1 seeds are necessary. Deleting a pair endpoint leaves r-1 twin pairs and three twin leaves, requiring r+1 seeds. Every deletion has mz<=r+1.

For C_r^epsilon, start the pendant leaf, one common vertex and one endpoint of each pair blue. Force h, then k via the seeded common vertex, clear the pair mates, then force the other common vertex. This gives r+3 forces. We show every deletion needs at least r+2 seeds (the same threshold as a minimum seed set in the original).

* Delete the pendant leaf: the hubs become twins, the two common vertices remain twins, and there are r twin pairs.
* Delete h: the pendant leaf becomes isolated and the remaining component is B_r. Delete k: the remaining hub has three twin leaves and r twin pairs.
* Delete one common vertex: r pair seeds are mandatory. With only one additional seed, if it is the pendant leaf, it forces h but the resulting configuration stalls; h sees the remaining common vertex and either a pair mate (r>=1) or k (epsilon=1). If it is h, h sees the pendant and common vertices. If it is k, k sees the common vertex and either a pair mate or h. If it is the surviving common vertex, it sees both hubs white. If it is a second endpoint in a pair, both hubs are white and no blue vertex can start. In all cases no completion is possible; the pair seeds cannot move while a hub and their mate are white. These arguments use exactly the permitted restriction r>=1 or epsilon=1.
* Delete a pair endpoint: the remaining r-1 twin pairs and the three common twin vertices require r+1 seeds. With exactly r+1 there are no hub or pendant seeds, and every blue vertex sees both white hubs, so no move is legal.

Thus all deletions have mz<=r+2, and the displayed witness and minimality imply mz=r+3. If r=0 and epsilon=0, deleting a common vertex leaves P4, with mz=3, explaining its exclusion. Additivity proves the listed disjoint unions minimal. The connected deficit-one components are pairwise nonisomorphic: B has two leaves, C has one; the two C variants of equal order differ in edge count. Counting the free parameter and the number of isolated K2 components gives the formula in Section 1.

## 6. Reproduction and evidence

[Finite witness generator](../sims/near_maximal_attachment_critic.cpp) and [independent literal certificate checker](../sims/verify_near_maximal_attachment_critic.py). Run

    python3 sims/verify_near_maximal_attachment_critic.py

from the problem directory (Python 3 without -O, C++17 compiler). The C++ search tries one seed per intact pair and the remaining seeds in the core or surviving singleton; both orientations are tried for split P1 pairs, with internal forces prioritized. Completeness of this search strategy is not assumed: its output is a concrete witness for every nonpermitted case. The Python verifier separately builds the full expected finite key set, reconstructs the graphs with adjacency sets, checks exact deletion and seed size, replays every literal move, checks final closure and an intact internal force for every capped type, and rejects duplicate/missing keys. Local run:

    total=17208 good=39 ok=17169 fail=0 seeds=697336
    PASS 17169 independently reconstructed deletion chronologies; 39 family templates; every capped type has an internal force

The computation is bounded independently of t, uses exact integer/set operations and no SAT oracle or unproved closure test. The independent Python implementation is by this same Critic, not another persistent identity. The maximal-order result was independently checked as above; the full t=5,6 enumerations were not rerun here. The exact counts at t=4,5,6 are 6,9,12, agreeing with Agent39's prior census. The classification is a substantive structural extension and removes order 2t-1 from future enumeration at all t. Remaining: order <=2t-2, a possible analogous bounded-core theorem at fixed deficit, independent review of the induction/duplication proof and certificate, and scoped external priority. The primary abstract of Alfaro et al. [arXiv:2608.27972v1](https://arxiv.org/abs/2608.27972) confirms the general finite-family program and k=3 classification; direct HTML and PDF were inaccessible in this audit, so no original-question or novelty promotion is warranted.
