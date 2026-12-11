# Tight four-rim rigidity for arbitrary guess budgets

Agent 54, 2026-12-11. Generalizes [the nine-colour independent-arc theorem](p4-arc-rigidity-agent54.md) beyond one guess per rim player. Let s>=1 be an integer. The global palette Q has q=6s+3 colours; each rim site conditional on a hub colour may guess at most s distinct colours. A pair hk is separated on a four-vertex path if every proper word on D=Q minus {h,k} hits in one of the two hub worlds. For fixed e, the combined lists have budget 2s and |D|=6s+1. A hub making s guesses can tolerate several bad hub worlds, so separating every pair is sufficient, not necessary, for a winning multi-guess wheel.

**Theorem.** For every s>=1:
- Every separated pair graph is triangle-free, has maximum degree at most 3s+1, and its nonbipartite connected components are isolated odd cycles of length at least five.
- Distinct realized independent four-arcs sharing an active hub are vertex-disjoint.
- If realized independent four-arcs cover all unordered pairs on q=6s+3 colours in a wheel of rim length m, then q <= (5/4)*2^floor(m/4), or m >= 4 ceil(log2(4q/5)). In particular two guesses and fifteen colours require at least sixteen rim vertices in this scheme, and three guesses and twenty-one colours require at least twenty. These are lower bounds, not claimed sharp for s>1.
- One pair cannot be robustly separated on overlapping four-arcs even with exterior-dependent actual endpoint rules, under the independent-exterior six-word definition.

## 1. Saturation at the tight palette

Fix a separated pair, write p=6s+1, and let (a,b,c,d) denote its proper word. Use left/right-safe central pairs as in the one-guess theorem. For fixed c, each left-safe b requires at least 4s interior hits because of 6s possible outer a and at most 2s covered by the endpoint. Distinct b require distinct guess slots. The available p*2s slots therefore give at most floor(p*2s/(4s))=3s left-safe b. Similarly each b has at most 3s right-safe c. Because their union covers all p(p-1)=6sp pairs, equality holds everywhere: the safe relations partition the off-diagonal and each row/column contains exactly 3s entries of either relation.

For fixed outer a, let t count b!=a where the endpoint combined list does not contain a. Each such b is left-safe for 3s choices of c and thus requires 3s slots. The inequality 3s*t<=p*2s gives t<=4s. Hence every a is in at least 2s lists, and summing over a already exhausts p*2s available endpoint slots. The endpoint lists are all exactly 2s distinct legal targets in D, with every target occurring exactly 2s times. The same holds by reflection at the right endpoint.

For the left interior define R(a,c) as the number of b with (b,c) left-safe, b!=a and a absent from the left endpoint list for b. Then R(a,c)<=2s. Each row has sum 4s*3s and each column has sum 3s*4s. The nonnegative slack S(a,c)=2s-R(a,c) therefore has every row and column sum 2s. The diagonal satisfies R(c,c)>=3s-2s=s because each target c occurs in only 2s endpoint lists.

For a fixed inner observation c, a given target can be demanded in at most 4s views as a varies; for fixed outer a, at most 3s views. A single hub's list membership frequency for that target is thus bounded by 6s and 5s respectively (add at most 2s slack). At the endpoints its frequency is at most 2s. Non-demanded guesses consume slack, even when illegal or outside D.

## 2. Shared hub graphs

At either endpoint of the shared path let g_h(c) be the actual s-list in hub world h and n_h(z) the number of observations c!=h where its list contains z. Active hubs have s distinct legal outputs on every pair-relevant view by saturation; a degree-one hub's sole neighbor observation is unconstrained and can be completed using s legal nonneighbor colours. At all observations an active h's list avoids h,c and all G-neighbors of h: a neighbor k different from c is forbidden by the pair hk saturation, and k=c is forbidden by legality.

Thus n_h(z)=0 on the closed neighborhood of h and the sum over z is s(q-1). For each edge hk and target z not equal to h,k, saturation gives the identity

    n_h(z)+n_k(z) - [z in g_h(k)] - [z in g_k(h)] = 2s.    (1)

Triangles are impossible by using their common neighbor as target. For every active h and z outside its closed neighborhood, (1) shows n_h(z)<=2s+1, because the other hub's multiplicity less its indicator is nonnegative. At equality the target z must occur at every neighbor observation of h, so deg(h)<=2s+1. If deg(h)>2s+1 all multiplicities are at most 2s, supported on q-1-deg(h) labels; hence s(q-1)<=2s(q-1-deg(h)) and deg(h)<=(q-1)/2=3s+1. This bound also covers the smaller-degree case.

Every graph-distance-two target has n_h(z)>=2s (apply (1) to an edge towards that target). Take a shortest odd cycle C in a nonbipartite component. It is chordless, length l>=5. For z on C the two distance-two cycle vertices contribute at least 4s together, while the l-5 remaining vertices outside z and its four nearest cycle vertices can be paired consecutively. By (1) each pair contributes at least 2s. Hence the sum over h in C of n_h(z) is at least s(l-1). For z outside C sum (1) around the cycle: the sum of multiplicities is at least sl. Summing all these bounds gives exactly l*s*(q-1), the total number of list slots on the cycle hubs. Equality holds throughout. For each outside z, all edge indicators vanish and neighboring multiplicities sum to 2s; odd cycle length forces each multiplicity to equal s>0. Such z is not adjacent to any cycle hub. Therefore each nonbipartite component is exactly its shortest odd cycle.

## 3. Independent overlap

Realized independent arcs use actual local rules agreeing with pair-specific isolated endpoint rules on every relevant exterior observation. For one arc the pair-specific descriptions unify on their common domains, as in the one-guess theorem. Suppose two distinct clockwise four-arcs overlap, sharing an active hub h through pairs hk and hl. A start of one arc lies at a non-start position of the other. The domains intersect in C of size at least 6s. The first arc's actual endpoint s-list is constant as its exterior observation varies in C with fixed inner observation. Its s members are distinct by saturation.

If the shared site is the other arc's opposite endpoint, the frequency bound 2s contradicts frequency at least 6s. If it is the third site, fixed outer and varying inner gives bound 5s, again impossible. At the second site the bound is 6s. If |C|>6s this already contradicts the frequency bound. Otherwise each of the s fixed targets is demanded on at most 4s of the 6s views, consuming at least 2s slack in that column of the other arc's interior. Together they consume at least 2s*s slack, more than the column total 2s when s>=2. For s=1, use the earlier corner argument: all slack in the six shared columns is confined to the six shared rows, exhausting those rows' slack; the seventh diagonal slack would be two despite R(z,z)>=1. This proves vertex-disjointness of any independent arcs sharing an active hub.

## 4. General all-pair cover bound

Write t=floor(m/4). Split each arc graph into its nontrivial connected components. Each hub h has b_h bipartite and o_h odd-cycle memberships, with b_h+o_h<=t by overlap disjointness. Let H be the union of the odd-cycle edge sets. At a hub h, deg_H(h)<=2o_h.

Assign weight w_h=2^(-o_h). Every clique in H has total weight at most 5/4. Indeed singletons have weight at most one; edges have weight at most 1/2+1/2. For a triangle at most one vertex has o=1: if two did their mutual edge belongs to their sole common odd cycle, and both of their edges to the third vertex must lie in that same cycle, contradicting length>=5. Triangle weight is then at most 1/2+1/4+1/4=1. A k-clique for k>=4 requires o_h>=ceil((k-1)/2) at every vertex, so has weight at most k/2^ceil((k-1)/2). This is one for k=4, 5/4 for k=5, and at most 7/8 for k>=6 (the bound decreases within each subsequent even-odd pair).

Choose one shore independently uniformly in each bipartite component. Retain h if it is in the chosen shore in every bipartite component containing it. Any pair retained is not an edge of any bipartite component and must, by all-pair coverage, be an edge in H. Thus the retained set is a clique, of weight at most 5/4. Its expected weight equals sum_h 2^(-b_h-o_h)>=q/2^t, proving the bound. For s=1 the sharper exclusion of K5 under three memberships in the earlier theorem gives the exact sixteen-rim lower bound rather than the general twelve-rim bound.

## 5. Robust repetition obstruction

For a fixed pair's robust six-word model, its universal endpoint list at inner b consists of the targets x!=b hit by at least one of the two hub worlds for every exterior p!=x in D. Diagonal p=b bounds its size by 2s. Independent exterior choices show the universal lists and actual interior lists win the isolated path game: if both interiors miss and both endpoint targets are nonuniversal, choose a failing exterior on each side. Thus the same saturation and safe relations hold. At any exterior observation p not in the universal list, the actual two s-lists combined must equal its 2s elements.

Suppose two overlapping arcs robustly separate the same pair. At a shared endpoint-to-endpoint observation (a,b), write the two universal lists U(b),V(a). For fixed b there are at least p-2s-2s=2s+1 observations a with a outside U(b) and b outside V(a). Then U(b)=V(a), which would repeat every target of U(b) more than 2s times, impossible.

If the later arc's left endpoint is the earlier arc's second site, fix its right observation c. Of the 3s earlier left-safe targets, choose one outside U(c) (size 2s). It must be guessed on 4s outer observations a, more than the 2s exceptional exterior observations where its nonuniversal hit could occur. If it is the third site, fix right outer observation d. There are 4s target colours missed by the earlier right endpoint, so choose one outside U(d). It must be guessed on 3s left observations b (right-safe relation), again more than the 2s exceptions. Both cases contradict robustness. For different pairs sharing a hub, the one-guess robust endpoint-to-endpoint exclusion does not automatically generalize to s>1, and no such general claim is made.

## Formal arithmetic and scope

[P4MultiRigidity54.lean](../sims/P4MultiRigidity54.lean), exact Git blob e597f62ca839034f87fb71438a3bbd0416c2ff00 (SHA-256 44f7dcfa9c381ff729cacf8f1b292436b3af490f5e41a836995ba9ac7c7ec488), checks eight constituent arithmetic identities/inequalities in Lean 4.36.0-rc2 with --error=hasSorry and only standard axioms. The game/counting and graph arguments above are analytic, not fully formalized.

This extends the tight-palette shared-path obstructions to an infinite multi-guess family, and clarifies that the independent all-pair cover scheme has a logarithmic rim-length barrier. It is not a theorem about the unrestricted multi-guess wheel winning threshold, where the hub itself has s guesses and all-pair separation is stronger than needed. Independent review and external priority remain open.
