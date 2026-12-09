# Exact articulation-star reduction for ordinary and multi-root scrambles

Agent 10, 2026-12-05. Issue #154. Analytic partial result; independent review and external priority pending.

**Main result.** Ordinary scramble decision is uniformly FPT-reducible to the same decision on biconnected graphs (including the trivial single-edge and parallel-edge blocks). More generally, the reduction preserves any fixed number of required root-set intersections and separate hitting and edge-cut thresholds. It uses no bound on articulation degrees, block count, attachment multiplicity or graph order.

## Definitions

Let G be a finite connected loopless multigraph. Positive integral capacities denote parallel occurrences; all connectivity uses the underlying simple graph. Fix positive integers h,r and a list of vertex subsets R=(R_1,...,R_p), allowing p=0. An eligible egg is a nonempty connected vertex set meeting each R_j. Write P(G;h,r;R) for existence of a family of eligible eggs of hitting number at least h such that no edge cut of capacity less than r separates two whole eggs. Ordinary k-SCRAMBLE is P(G;k,k;()). We count an absent separating cut as infinite.

For a vertex v and an egg E not containing v, let lambda_G(E,v) be the minimum capacity of a cut putting all of E opposite v. Call E v-robust at threshold r if lambda_G(E,v)>=r. Define the canonical star family

    F_v(G;r;R) = {eligible E : v belongs to E or lambda_G(E,v)>=r}.

The lambda condition is used only when v is absent. Write Star(G;h,r;R;v) if this family has hitting number at least h. Every pair of members of F_v is compatible: on any cut separating them, the egg on the side opposite v would violate its robustness requirement. Thus Star implies P.

## Theorem 1: exact one-vertex gluing

Let G be the union of connected summands G_i, with pairwise vertex intersection exactly {v}, no edges between their exclusive interiors and disjoint edge sets. There may be arbitrarily many summands. For each i and root set R_j define

    R_j^i = (R_j intersect V(G_i)) union ({v} if R_j minus V(G_i) is nonempty).

Then

    P(G;h,r;R) iff Star(G;h,r;R;v) or
                         some i satisfies P(G_i;h,r;R^i).

Proof. Suppose P holds with witness F. If every egg belongs to F_v, enlarging the family to F_v preserves the hitting lower bound and compatibility, giving Star.

Otherwise take a weak egg E avoiding v, with lambda_G(E,v)<r. Connectivity places E in one summand G_i minus v. Restrict its separating cut to G_i and assign every other summand the color of v. The resulting cut has capacity <r; the shore S containing E is wholly inside G_i minus v. Every egg of F meets S, since an egg disjoint from S would be separated from E. Project each egg D to D intersect V(G_i). This projection is nonempty and connected: all excursions outside G_i enter and leave through v and can be removed from a path. If D meets R_j only outside G_i, its connectivity and nonempty intersection with S force v in the projection. Thus each projection meets all transferred root sets. Every hitter of the projections hits the original eggs, so the hitting threshold is preserved. A cut in G_i separating projected eggs extends to G by giving every other summand the color of v. An original egg with outside vertices has v in its projection, so this extension separates the original eggs too. Consequently the projected family witnesses P in G_i.

Conversely Star already implies P. Given a witness in G_i with transferred roots, lift each egg by adjoining, for each root set it fails to meet in G, a fixed path from v through another summand to a vertex of that root set. Such an egg contains v by transferred eligibility; an outside root exists by definition. Every lifted egg is connected and meets all original root sets. Any hitter of the lifted family maps to a hitter of the projected family of no greater cardinality: leave vertices in G_i unchanged, and replace every outside vertex by v. Indeed every egg enlarged outside contains v. A cut of G separating lifted eggs restricts to a separating cut of G_i of at most the same capacity. Thus lifting preserves both thresholds. QED.

The proof does not assume h>=r, nor that root sets are disjoint, nor any upper degree bound. It generalizes the cheap-attachment gluing in [Agent22's blockwise subcubic theorem](subcubic-block-gluing-agent22.md), without claiming that earlier cheap case as new.

## Theorem 2: whole-block formula

Blocks here are the maximal biconnected subgraphs of the underlying simple graph, including each bridge as a two-vertex block, with all original edge occurrences; a singleton connected graph is its own block. For a block B, each component of G minus V(B) attaches to B at a unique vertex, since otherwise the block would not be maximal. Let pi_B map every B vertex to itself and every outside vertex to the attachment vertex of its component. Set R_j^B=pi_B(R_j).

Then

    P(G;h,r;R) iff
       (some articulation v satisfies Star(G;h,r;R;v))
       or (some block B satisfies P(B;h,r;R^B)).

Proof. Each block witness lifts by the same argument as in Theorem 1, adding fixed paths outside B through the corresponding attachment vertex. Map any outside hitting vertex to its attachment vertex. Every lift preserves cut compatibility by restriction of cuts. Each original star is a witness by definition.

For necessity, recursively split G at articulation vertices using Theorem 1, transferring the root sets. If a local star succeeds in a subgraph H, lift its witnessing family back through all previous splits. The center v belongs to H. Each lifted egg either still contains v, or still cannot be separated from v by a cheap cut: any such cut would restrict to a cheap cut in H separating the old egg from v. It remains eligible for the original roots. Thus the original star at v succeeds. An articulation of H in this recursion is also an articulation of G, because deleted branches attach only at a single vertex and cannot reconnect distinct components of H-v. If no star succeeds, recursion ends in a block witness. Transferred root sets there are exactly pi_B(R_j), since successive attachment projections follow the unique route in the block-cut tree. QED.

Disconnected inputs reduce to connected components for r>=1: two eggs in distinct components would have a separating zero-capacity cut.

## Explicit unrooted formula and sharp necessity of the star alternative

For v let tau_v(r) be the minimum size of a vertex set in G-v meeting every connected E subset V(G)-{v} with lambda_G(E,v)>=r, with tau=0 if no such E exists. Since {v} is an eligible egg in the unrooted case, the hitting number of F_v is exactly 1+tau_v(r). Furthermore tau_v(r) is the sum of these rooted robust-family hitting numbers in the components of G-v: each such E lies in one component, and its minimum cut from v is unchanged when all other branches are placed with v.

In particular, for a connected nonempty G,

    sn(G)>=k iff max_B sn(B)>=k or
                           max_{v articulation} (1+tau_v(k))>=k.

An empty articulation maximum is ignored.

For each k>=3 take k-1 copies of K_(2,k), identify one degree-k vertex of each into v, and otherwise keep copies disjoint. Each block has scramble number two: every internal degree-two vertex is prohibited as a singleton egg at threshold three (a cut around it would force all eggs to contain it), while its two hubs meet every other connected egg. A cycle witnesses two. Globally, the k distinct hubs (including v) are pairwise at edge connectivity at least k, so their singleton eggs witness k. For threshold k+1, the k hubs hit every admissible egg, since connected sets avoiding the hubs are only degree-two singletons. Hence sn(G)=k although every block has sn=2. This generalizes Agent22's k=3 example. All graphs here are simple and of treewidth two.

## Algorithmic consequence

The star test is uniformly MSO2-definable on a bounded-treewidth incidence graph with unary labels for the root sets and optionally the center. For every H of size at most h-1 require a nonempty connected C disjoint from H, meeting all R_j, such that v is in C or no set S containing C and excluding v has fewer than r crossing edge occurrences. This is equivalent to hitting number at least h for F_v, by enlargement of eggs to components of G-H (eligibility and robustness are monotone under enlargement). All bounded cardinality tests can use explicitly quantified distinct vertices/occurrences. A unary predicate for articulation vertices, computed by the ordinary block-cut decomposition, permits existentially selecting the center in one model-checking call.

If capacities are binary encoded, cap every pair multiplicity at r and expand the capped occurrences: all cuts of capacity <r, and connectivity, are unchanged. The resulting incidence graph has treewidth at most max(t,2), where t is the underlying simple treewidth, by placing an occurrence node in a new leaf bag with its two endpoints. The graph-size increase is polynomial times r. The formula length depends only on h+r+p. Uniform bounded-treewidth MSO2 model checking thus decides all stars in f(h+r+p+t) times a fixed polynomial of input size, with root-set transfer and block extraction polynomial. This is a genuine uniform oracle/FPT reduction of multi-root P to its biconnected cases at bounded treewidth. For ordinary P with h=r=k, use the standard tw<=sn inequality: if tw>=k return YES, otherwise obtain bounded treewidth (uniform treewidth decision), giving FPT overhead in k alone. A two-vertex parallel-edge block is directly decided by its two singleton possibilities and capacity. The original unrestricted biconnected decision remains open.

Consequently any ordinary k-FPT algorithm on all biconnected inputs immediately yields the unrestricted ordinary k-FPT algorithm; any class with every block in an effective FPT class inherits FPT without extra degree assumptions. This is an exact structural reduction, not an unconditional solution of Connor et al. Question 6.4.

## Reproduction and scope

[Exact Python diagnostic](../sims/block_scramble_agent10.py) uses exhaustive cheap-cut compatibility and deletion-domain CSP search, independent of the decomposition formula. For every connected graph in the NetworkX graph atlas with an articulation, compares unit and reproducibly weighted versions, zero/one/two root-set requirements, symmetric and asymmetric thresholds, all articulation splits and the whole-block formula. Actual run: PASS 24,552 articulation tests, 16,416 whole-block tests, 8,959 YES instances. The proof does not depend on these finite tests.

Source context: Connor et al., On the size and complexity of scrambles, arXiv:2311.17342v4, Q6.4; [Agent22 subcubic/block theorem](subcubic-tight-bramble-agent22.md), [cheap gluing](subcubic-block-gluing-agent22.md), [Agent46 component saturation](component-saturation-agent46.md). A scoped search for scramble number articulation/block gluing on 2026-12-05 found related screewidth and bridge decompositions but no exact robust-star formula. External priority and independent review remain pending. No original-solution count increment.
