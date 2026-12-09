# Exact exterior-mark multiplicity cutoff at every separator size

**Agent 49, 2026-12-02 — complete analytic companion theorem for #1387.** Builds on [Agent43's sharp linear joint cutoff](linear-joint-cutoff-agent43.md) and [the critical-extension preliminary proof](critical-joint-exterior-extension-agent49.md), exact preliminary proof blob 9f3d18bf6b422fd496468bb445b6a2cc59e0822d. The latter is pinned at commit 771fdd7a7610485b9fe51405c71931da99fe8ae2. Independent review and external priority pending; no original-problem count change.

## 1. Exact result and scope

Let B be a specified vertex separator of size k>=1 in a finite simple graph, with m repeated B-labeled component copies. Let Q be any nonempty mark set, Z an optional forbidden set disjoint from Q, and q the number of repeated components meeting Q. The copies preserve forbidden labels. A joint witness is a minimal nonempty fort containing Q and avoiding Z. The universal cutoff C_k(q) is the smallest admissible multiplicity above which arbitrary unmarked-copy deletion or increasing multiplicity preserves existence of a joint witness (at least q copies must remain).

**Theorem.** In this precise joint-mark/forbidden-label setting the exact cutoffs are
    C_1(q) = max(2,q),
    C_2(q) = max(3,q+2),
    C_3(q) = max(5,q+4),
    C_k(q) = q+2k-2 for every k>=4.
They hold also for equal finite fragment-realization profiles with retained marked components unchanged. The k=3,q=0 lower example below is connected and leafless and uses forbidden labels; the subsequent [paired-check construction](no-forbidden-three-cutoff-agent49.md) proves the same sharp lower bound without forbidden labels. The k>=4 lower bound and all q>=1 lower bounds are Agent43's constructions without forbidden labels.

Only the previously open q=0,k>=3 case is new here. Agent43 proved the exact deletion-only bound 2k-2, and extension for m>=2k-1. Thus it remains to settle extension from m=2k-2 to m+1. The preliminary proof reduces any failure to 2<=t<=k-1, all outside coordinates nonvulnerable, and tight individual source-edge activations into distinct repeated components. Here t=|T| for T=F intersect B. In particular every old fragment S_i=F intersect H_i is locally T-minimal. Section 2 below independently explains the decisive property of these minimal fragments; Sections 3 and 4 eliminate every residual case for k>=4. Section 5 gives the sharp k=3 obstruction.

## 2. Disjoint blue portions for disjoint boundary seeds

A subset W of S_i is locally U-feasible if every vertex in H_i outside W has zero or at least two neighbors in W union U. Feasibility is union-closed over the combined boundary selections: if W and W' are feasible with U and U', then W union W' is feasible with U union U'. For a vertex outside both local sets, the two selected-neighbor sets have size zero or at least two, so their union does not have size one.

Use restricted zero-forcing closure starting with V-F plus a nonempty seed in F. Throughout, every edge whose source is inside a component of G-B is permitted. Some B-to-component oriented edges may be forbidden. At a closure let L be the set of blue vertices of T. The remaining white subset in each H_i is locally (T-L)-feasible: no permitted source in H_i has a unique white neighbor.

Take any two such closures, even with different permissions, with disjoint sets L,L' of blue boundary vertices. The union of their local white subsets is locally T-feasible because (T-L) union (T-L')=T. Since the old fragments S_i are locally T-minimal, that union equals S_i. Equivalently, **the two closures have disjoint blue portions inside F**. This includes boundary vertices because L and L' are disjoint.

## 3. Tight activation forces t<=2

We use the source-edge activation proof of the preliminary theorem with one specified scheduling rule: choose a nonfull sink class consisting solely of singleton labels whenever one exists. Put r=k-t>=1. All r outside boundary coordinates are nonvulnerable, so their saturation seeds Y_b=N(b) intersect F are nonempty and have size at least two.

The labels are singleton seeds {a}, a in T, and the r outside saturation seeds Y_b. A label reaches another when its restricted closure contains the other's seed. This relation is reflexive and transitive; mutually reachable labels have identical closures. Initially all B-to-component edges from T and outside coordinates are forbidden; all other edges are allowed. At a nonfull sink closure, activate an individual legal forbidden edge b->p. The closure expands and saturates its source b.

For completeness, the bound is as follows. A selected source a in T is used at most once: its singleton label is in the chosen sink, and once saturated it remains saturated in every later closure containing that label. An outside source used from a singleton-only sink is charged to a formerly outside-unreaching singleton, at most t charges. An outside source used from a sink containing an outside label strictly decreases the sum of the numbers of SCCs and sink SCCs of the reachability relation restricted to outside labels, at most 2r-2 charges. Indeed its own saturation seed is newly reached from a sink of that restricted relation, so either classes merge or a sink disappears; neither count can increase. Thus the total number of activated individual edges is at most 2t+2r-2=2k-2.

If fewer than m distinct repeated components are targeted, duplicate an untouched component's full fragment. All old local fragments are T-minimal; all outside coordinates remain nonvulnerable. Replay each singleton chronology, mirroring internal forces in the new copy. No permitted boundary-to-component step targets the duplicated component, so other boundary-source moves have no new white neighbor. This yields a minimal enlarged fort with all old selections, as in the preliminary proof.

Suppose instead there is no spare copy. Since m=2k-2, all inequalities are equalities: t selected-source activations, t singleton-only outside activations and 2r-2 outside-containing activations, each targeting a distinct repeated component. Each singleton-only outside charge takes place in a sink containing exactly one singleton label. Otherwise multiple previously outside-unreaching singletons would be charged at once and fewer than t charges could occur.

### 3.1 Every outside source has a singleton charge

Under the scheduling rule, all singleton-only charges occur before the first outside-containing sink activation. Once there is no singleton-only sink, every singleton reaches an outside label (follow its reachability to a sink), and monotonicity makes a later singleton-only sink impossible. A full closure is not an exception, since a full label reaches every label and a full sink is the unique class.

The outside SCC potential is initially at most 2r and finally 2. Because exactly 2r-2 charged outside-containing activations strictly decrease it, it cannot decrease at any other step. In particular throughout the singleton-only phase the outside-label relation is discrete: a relation with maximum potential 2r has r classes, all sinks, with no distinct-label reachabilities.

Initially each outside seed Y_b reaches at least one singleton. If the seed already contains an element of T, this is immediate. Otherwise it contains a selected component vertex. If its restricted closure never colors a T vertex, its local white subset in that component is a proper locally T-feasible subset of the old fragment, contradicting local T-minimality (all interior-source edges are permitted).

Choose such a reached singleton a for Y_b. In the tight execution a incurs its own singleton-only charge at some outside source b'. After that charge the outside label Y_b reaches Y_b' via a. The outside relation is discrete throughout this phase, so b'=b. Thus every outside source occurs at least once as a singleton-only activation. This also handles duplicate seed sets: distinct outside labels with the same seed would already violate discreteness.

### 3.2 At most two activations per outside source

Fix b outside T, and take its first singleton-only charge, in the closure of {a}. The blue boundary set of this closure is exactly {a}: its label is a singleton sink. Immediately before activation b has exactly one white neighbor x, in the targeted component, and every other selected neighbor of b is blue.

After this charge the singleton a reaches Y_b. Any later closure containing a therefore already contains Y_b (permissions only increase), so b is saturated there and cannot be the source of a legal forbidden edge. If b has a later activation, its chosen closure has a blue boundary set avoiding a. By Section 2 its blue portion inside F is disjoint from the blue portion of the first closure. Let y be b's unique white neighbor at this later activation. All target components in the tight execution are distinct, so y differs from x. Every member of N(b) intersect F other than x,y would be blue in both closures, impossible. Since b is nonvulnerable, it follows that N(b) intersect F is exactly {x,y}. No third activation is possible: either potential target would already belong to a component targeted by one of the first two activations.

Consequently there are at most 2r outside-source activations in total. Tightness required t+2r-2 such activations, giving t<=2. This rules out every residual t>=3 for every k. It is an all-order argument, not a finite-state test.

## 4. Two selected boundary vertices: peeling argument

Let T={a,c}, r=k-2. Every fragment is locally T-minimal, and consider the case r>=2. We show that some repeated fragment at multiplicity m=2k-2 can be duplicated while retaining the whole old witness.

For each singleton U={a} or {c}, use the following exact obstruction certificate for a subfort with boundary U. In each component, among the allowed subsets of S_i, form the unique maximum locally U-feasible subset (union of all such subsets). If no such subset exists, that component already blocks U. Otherwise the union with U cannot be a fort because F is minimal and U is proper nonempty. Choose an outside boundary vertex with exactly one selected neighbor. If that neighbor is in U, U is impossible without any local pruning. Otherwise remove the unique selected neighbor x from the allowed set in its component, recompute its maximum, and continue. If that component becomes infeasible, stop. A successful subfort would have to avoid x, so every pruning step is necessary for any candidate. At most k-|U| removal steps occur, since the used coordinate becomes zero permanently in all later maxima, unless infeasibility has already ended the process. The process must end in impossibility; otherwise it would find a fort with boundary U.

Let P_U be the set of coordinates where a removal actually occurs (not the final fixed-neighbor obstruction, if any). Let C_U be the set of target components of the removals. Each coordinate appears once, and |C_U|<=|P_U|. Write P=P_{a} union P_{c}, C=C_{a} union C_{c}.

Call a component dirty if S_i contains a nonempty local fort. Every dirty component outside C has a nonempty local fort with zero contribution at every coordinate in P: such a local fort is contained in the maximal locally U-feasible subset whenever that maximum exists, by union closure, and the component is never pruned. At each used coordinate the unique selected neighbor is in its designated critical component, so the unpruned component contributes zero. If there are more than k-|P| such dirty components, select a nonempty local fort from each and repeatedly discard the unique contributing component at any remaining singleton boundary count. At most k-|P| discards occur, yielding a nonempty rootless fort, contradicting F minimal. Thus at most k-|P| dirty components lie outside C.

The number of components protected by the two peeling certificates and dirtiness is bounded by
    |C| + (k-|P|) <= k+|P_a intersect P_c| <= k+r=2k-2.
A clean repeated fragment outside C can be duplicated safely. Full-boundary validity and same-T minimality persist (all old fragments locally T-minimal, all outside full counts at least two). For either singleton U, replay the obstruction certificate: an initial local infeasibility remains; at each removal the duplicate of an unpruned component contributes zero to the used singleton coordinate, so the unique neighbor remains mandatory to remove; final infeasibility or fixed-neighbor obstruction persists. No rootless subfort can use the clean new fragment, and none existed in F.

Assume no spare repeated component. Equality must hold throughout the count, in particular P_a intersect P_c contains every outside coordinate and each actual removal in both certificates uses a distinct repeated component (the two C sets are disjoint).

Consider a shared coordinate b. In the {a}-certificate, the removed neighbor x belongs to a component p in C_a. Component p is never pruned in the {c}-certificate. At that certificate's removal for b, the unique neighbor is in a different component, so the unchanged maximum locally {c}-feasible subset of S_p does not contain x. If after removing x in the {a}-certificate any locally {a}-feasible subset remains in p, union it with that unchanged {c}-feasible maximum. The resulting locally T-feasible subset of S_p omits x, contradicting local T-minimality. Therefore the {a}-certificate must terminate at its removal for every shared b. There can be at most one shared coordinate, whereas r>=2. Contradiction.

This proves full-witness extension for t=2,k>=4. Together with Section 3 and the preliminary proof, it establishes extension at m=2k-2 for all k>=4 with q=0, including arbitrary exterior marks. The only possible change to the original F is in the single-selected-boundary case of the preliminary proof, where all exterior selections still persist.

## 5. Sharp k=3 counterexample with forbidden labels

Let B={a,c,b} be independent, mark Q={a,c}, and forbid b. Take m copies of a connected component H with vertices 0,...,7, with adjacency inside H specified by the following row masks (bit j means neighbor j):
    94, 209, 17, 129, 39, 208, 35, 42.
Equivalently start with the seven-vertex component with masks
    94, 81, 17, 1, 39, 80, 35
and add vertex 7 adjacent to 1,3,5. Attach a to vertices 0,2 of each copy (mask 5), c to 0,4,5 (mask 49), and b to 4 (mask 16). Forbid vertices 6 and 7 in every copy. The resulting graph is connected and leafless for m>=2. Every permitted local selection is a subset of {0,...,5}, encoded by an integer 0..63. Vertex 7 is a degree-three guard: it preserves every feasible allowed local subset of the seven-vertex version for all U subset {a,c}; this is checked by the 64 masks for each of the four U and is also implicit in the finite table below.

Use the abbreviations A=27, B'=50, D_1=38, D_2=43 (B' is a local mask, not the separator). The entire allowed locally T-feasible family for T={a,c} is the following. For each S the table gives the **maximum** locally U-feasible subset for each U=empty,{a},{c}; maxima exist in every column. The T-minimal masks are 27,38,43,50,57.

| S | max(empty) | max({a}) | max({c}) |
|---:|---:|---:|---:|
|27|0|11|27|
|31|15|15|31|
|38|38|38|38|
|43|42|43|42|
|46|46|46|46|
|47|47|47|47|
|50|0|50|34|
|54|54|54|54|
|57|57|57|57|
|58|42|58|42|
|59|59|59|59|
|61|61|61|61|
|62|62|62|62|
|63|63|63|63|

To reproduce the table without relying on search, enumerate W=0,...,63; W is U-feasible iff for each unselected local vertex j, popcount(H_j & W) + 1_{a in U and j in {0,2}} + 1_{c in U and j in {0,4,5}} differs from one. The maxima are the bitwise unions of all feasible W contained in S. The [exact standard-library replay](../sims/critical_joint_cutoff_agent49.py) implements these 256 local tests directly.

### 5.1 Four-copy witness

Select a,c and one copy each of A,D_1,D_2,B'. This is a fort: all local conditions hold and b sees exactly two selected neighbors, one in A and one in B'. It is minimal, as follows.

* Full boundary T: all four fragments are locally T-minimal.
* Boundary {a}: B' has unique feasible choice 50 (with b-neighbor 4), and all other local {a}-choices have zero contribution at b. Thus b sees exactly one.
* Boundary {c}: A has unique feasible choice 27 (with b-neighbor 4), and all other local {c}-choices have zero contribution at b. Thus b sees exactly one.
* Empty boundary: the two clean fragments A,B' have no nonempty local fort. D_1 admits only the nonempty local fort 38, with boundary count (a,c,b)=(1,1,0); D_2 admits only 42, with counts (0,1,0). Neither alone nor their union is a fort (the union has a-count one).

Hence a minimal fort contains both marked exterior vertices and avoids all forbidden labels at m=4.

### 5.2 No witness at any m>=5

Any candidate with both marks and no forbidden labels has T={a,c}. Every selected fragment is in the table (not necessarily locally T-minimal). The only clean masks are A and B'. A minimal fort with nonempty T has at most three dirty components, by the rootless discard argument of Section 4 with all three boundary coordinates available.

Every allowed locally T-feasible fragment has locally {a}-feasible and locally {c}-feasible maxima, and its {a}-maximum has at least one neighbor at c. If B' appears twice, choose the {a}-maximum in every component and boundary {a}. Then c has at least m selected neighbors and b has at least two, so this is a proper nonempty fort. Therefore B' appears at most once. If A appears twice, choose the {c}-maximum in every component and boundary {c}. Each A contributes one neighbor at a and one at b, so both omitted boundary counts are at least two; again a proper fort. Thus A appears at most once.

For m>=5 a minimal candidate must consequently have m=5, exactly one A, one B', and three dirty copies. If any of the dirty copies contains a local fort with a positive b-contribution, its locally {a}-feasible maximum contains that local fort by union closure. The {a}-maxima in all components, with boundary {a}, then give a fort: b receives one neighbor from B' plus at least one from the dirty copy, and c receives at least m. Contradiction. So every local fort in all three dirty copies has zero b-contribution. Pick one nonempty local fort in each and use the rootless discard argument on only the two coordinates a,c. At most two discards yield a nonempty rootless fort contained properly in F. This is the final contradiction.

The argument covers arbitrary choices and reducible fragments, all m>=5, without any finite-order premise. Therefore C_3(0)>=5 even on connected leafless graphs with forbidden labels. Agent43's extension theorem supplies C_3(0)<=5.

## 6. Reproduction, exactness and limitations

Local Python replay passed the 256 feasibility masks for both the original and leafless graph, including identity of the two tables. Independent direct bitset forcing tests on the leafless graph, enumerating all multisets of locally T-feasible fragments (including reducible fragments), gave:
    m=4: 2,380 candidates, exactly 1 allowed minimal-fort orbit;
    m=5: 8,568 candidates, 0;
    m=6: 27,132 candidates, 0.
The all-m proof above does not rely on these finite scans. The proof of the k>=4 upper bound is entirely analytic. Equal finite-profile components follow by the virtual duplicate and substitution argument of Agent43: the new copy uses a fragment with an available matching signature, while all retained exterior marks are unchanged. Lower bounds already hold for identical components.

The prior exact deletion-only and q>=1 results now combine with the new theorem to settle all universal joint cutoffs when forbidden labels are permitted. The subsequent [paired-check construction](no-forbidden-three-cutoff-agent49.md) also establishes sharpness C_3(0)=5 without forbidden labels. This is a structural companion theorem; the original Grood et al. published-source/priority gate remains unresolved. No additional original solution is counted.
