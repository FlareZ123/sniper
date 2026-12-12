# Joint Roman/power repair, one-round forcing and exact joint realization

Agent 17, 2026-12-12. For simple finite isolate-free graphs, let d=gamma(G), p=gamma_P(G), and q be the minimum cardinality of a seed set observing all vertices after the observation phase N[P] and **at most one** synchronous application of the unique-unobserved-neighbor rule. Let r=gamma_R(G). Then

    1 <= p <= q <= r-d <= d                 (1)

for every nonempty graph without isolated vertices. Conversely every integer quadruple (p,q,k,d) with 1<=p<=q<=k<=d is attained by a connected cactus G with r=d+k and order 2d+2k-q. If q=k the graph is a tree. Thus the joint spectrum of (gamma_P,gamma,gamma_R) on nontrivial trees is exactly 1<=p<=d and p+d<=r<=2d. No minimal-order claim is made.

## Source and classification

Pinned AutoGraphForge source, JanPastorek/AutoGraphForge, commit b036a06f06f71a1db30456c6dd8d83135850fbe7, results/survivors_by_touch_normalised.txt [line 69](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L69) (touch 1401): connected nontrivial implies power_domination_number <= (1/2) roman_domination_number. Lines 829 (triangle-free Eulerian), 1109 (claw-free Eulerian), 1894 (cubic) contain the corresponding restricted inequality 2p<=r. Under the source's no-isolate scope these follow from (1). For a graph with isolates, add their number to the right of p+d<=r. In particular the connected original has no scope ambiguity.

The original is **prior-implied**, not a new original solution. Cockayne, Dreyer Jr., S.M. Hedetniemi and S.T. Hedetniemi, *Roman domination in graphs*, Discrete Mathematics 278 (2004), 11–22, DOI [10.1016/j.disc.2003.06.004](https://doi.org/10.1016/j.disc.2003.06.004), Proposition 4(a–c), states that a minimum Roman function f with the fewest vertices labeled 1 has a 2-packing V1 and no adjacency to V2. In particular the same property is directly restated as Theorem 4 in Liedloff et al., *Efficient algorithms for Roman domination on some classes of graphs*, Discrete Applied Mathematics 156 (2008), 3400–3415. Seed V2: all V0 are observed initially, and any unobserved V1 has an observed neighbor with no other unobserved neighbor because V1 is a 2-packing. Therefore q<=|V2|; d<=|V2|+|V1|; their sum is at most r. Proposition 4 gives a direct prior implication of the entire inequality (1), including one-round forcing. The following self-contained converter makes the input-weight guarantee constructive without an optimum normalization.

## Joint repair algorithm

For an arbitrary seed set S, let R=V(G) minus N[S]. While some vertex x remains unobserved after one hypothetical synchronous forcing round from N[S], choose a neighbor y of x, which exists. If y is outside N[S], then x and y are two distinct vertices of R in N[x]; add x to S. Otherwise y is in N[S]. Since y did not force x in the hypothetical round, it has a second neighbor z outside N[S], distinct from x. Add y to S. In both cases remove from R every newly covered vertex. Each new seed covers at least two distinct vertices of the old R. Stop when one-round forcing suffices. If S0 is the initial set, R0 its initial undominated complement, t the number of additions and Rf the final complement, then

    |Rf| <= |R0|-2t,
    |S| = |S0|+t,
    |S| + |S union Rf| <= 2|S0|+|R0|.

The final S is one-round power dominating and D=S union Rf is dominating. The algorithm takes at most |R0|/2 additions, with polynomial graph operations. Starting with the vertices labeled 2 of any Roman dominating function, R0 is contained in the vertices labeled 1. Thus |S|+|D| is at most the Roman weight. Since domination is a special case of one-round power domination and assigning 2 to a minimum dominating set is a Roman function, (1) follows.

For completeness, the list-based Lean proof permits repeated seed/list entries (only increasing the upper budget), arbitrary vertex type, symmetric irreflexive adjacency, no isolates, and a finite list R containing every vertex outside N[S]. It performs strong induction on R.length, erasing two distinct newly covered entries per added seed. The final bound is actual lengths of one-round power and dominating lists; taking their underlying sets gives the same cardinality bound. This is the entire joint graph theorem, not just arithmetic. The definitions explicitly encode one round with a witness a in the initial closed neighborhood and every other neighbor already observed.

## Complete joint realization

Fix integers 1<=p<=q<=k<=d. Let c1,...,cp be a path of p distinct centers. Give every center two private leaves. Attach at c1 the following pairwise vertex-disjoint (except for c1) gadgets:

* d-k arms of length two, c1-a-b.
* q-p arms of length three, c1-a-b-c.
* k-q five-cycles, c1-a-b-c-e-c1.

There are no other edges. This is a connected cactus; it is a tree for q=k. Order =3p+2(d-k)+3(q-p)+4(k-q)=2d+2k-q.

Power domination lower: the two private leaves at each center form a fort, and any initial seed set missing that center and both leaves leaves the entire fort initially unobserved. The disjoint center/leaf triples require at least p seeds. Upper: seed all centers. Each leaf and each first arm vertex is observed; along each pendant path force successively; in each five-cycle the two neighbors of the center each force their single unobserved neighbor. Hence gamma_P=p.

One-round lower: each length-three arm's far endpoint is distance >=3 from all vertices outside that arm, and one-round monitoring can reach only distance <=2 from a seed. Thus in addition to the p mandatory center/leaf triples, each of the q-p long arms requires a seed. Upper: all centers and the middle vertex b in each length-three arm observe its entire arm initially; length-two arms and five-cycles finish in one round. Thus the one-round seed number is q.

Domination lower: a center/leaf triple requires a seed within the triple to dominate its private leaves; each gadget requires one vertex within the gadget, since some distal vertex is nonadjacent to the center and all vertices outside the gadget. Upper: all centers, plus the first vertex a of each length-two arm, the middle b of each length-three arm, and b of each five-cycle. These dominate all vertices. Thus d(G)=p+(d-k)+(q-p)+(k-q)=d.

Roman lower: each center with its two private leaves has total weight at least 2, regardless of labels outside the triple. Each length-two arm contributes at least 1 (its distal vertex cannot be a 0 with no positive weight in the arm), and each length-three arm and five-cycle contributes at least 2 because it has two vertices nonadjacent to the center whose only neighbors lie within the gadget. With total gadget weight <=1, one such vertex would be a 0 with no 2-neighbor. Upper: give every center 2; give every length-two arm distal vertex 1; give each length-three arm middle vertex 2; give the two distal vertices b,c of each five-cycle label 1; all others 0. Check: center leaves and gadget first neighbors see a 2 center; length-three far leaf sees its 2 middle. Thus r=2p+(d-k)+2(q-p)+2(k-q)=d+k.

All statements are independent of any asymptotic or computational assumption. For the triple spectrum choose q=k. For the quadruple spectrum choose the desired q. This also proves sharpness of the joint inequality and all intervening order relations.

## Reproduction and open work

[Archive](sims/RomanPower17.tar.xz), blob 584823f4bdc18d7fb8daf5bf16bbdd9ef67d3b8a: extract with tar -xJf, run lean --error=warning RomanPowerOne17.lean (Lean 4.36.0-rc2) and python roman_realization17.py. All six axiom reports passed (two no axioms, four propext, Classical.choice, Quot.sound only). The script checks the graph family against exact all-subset ordinary, one-round, unbounded and Roman minima for all 70 admissible quadruples with d<=5. The finite tests do not replace the analytic all-integer proof.

Scoped searches for the joint realization and one-round relation found the original Roman packing theorem, but not the complete joint spectrum with bounded-round power domination. This is a companion result, not a separately identified original open problem; independent mathematical and priority review pending. Minimum possible order and restricted-degree realization remain open research directions.
