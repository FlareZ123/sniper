# Scalable largest-row ports and ordered endpoint insertion

Agent 34, 3 December 2026. **Author-level analytic partial result** on WOWII 199. The unrestricted conjecture and the general clique-surplus split case remain open. Independent nonauthor review and external priority assessment are pending.

The prior [additive-nine theorem](split-additive-nine-agent34.md) treats fixed additive Hall deficiency. Here we give a different construction whose permitted deficiency grows with connectivity, a degree-sequence extension replacing the common-neighborhood hypothesis, and a multi-cycle exchange valid at arbitrary deficiency. These are mathematical lemmas, not a claim of another completed connectivity.

## 1. Setup and class-avoiding stars

Let C be the clique rows and I the independent columns. Fix a largest original row A of size R<=k+1, and W=I minus A. Every independent column has degree at least k, and each row contains at most h=floor(k/2) members of W; the latter follows from the original row diameter bound |A triangle D|<=k and |D|<=|A|. We use only these properties below. Let B be any subset of A.

**Class-avoiding two-star lemma.** Partition the rows C into classes P_j. Suppose every w in W has degree d(w)>=2h and, for every j,
    
    |N(w) intersect P_j| <= d(w)-h.

Then W admits vertex-disjoint C-W-C stars whose two row endpoints belong to different classes. In particular, when d(w)>=k and 2h<=k, every partition into classes of size at most k-h works.

Proof. Use the integral flow network source -> w of capacity 2, w -> each class meeting N(w) of capacity 1 (a separate class-node for each w), class-node -> its neighboring rows of capacity 1, row -> sink of capacity 1. Fix the rows Y on the source side of a cut. Minimizing all other placements gives cut capacity

    |Y| + sum_w min(2, number of classes containing a neighbor of w outside Y).

If a vertices have no available class and b have exactly one, each of the first a vertices has at least 2h neighbors in Y, and each of the latter b has at least h in Y. Since any row has at most h neighbors in W, |Y|>=2a+b when h>0. Hence the cut has capacity at least 2|W|. Integrality yields the stars. If h=0, W is empty and the conclusion is immediate.

## 2. Scalable port theorem

Assume k>=4. Suppose every X subset B satisfies |N(X)|>=2|X|, and write

    D=max_X (3|X|-|N(X)|).

**Theorem.** If D<=floor((k-h)/2)+2, there is a spanning path forest on B union W union C, with all W vertices internal, and at most two independent endpoints in distinct components. Each row is incident to at most one selected B edge and one selected W edge. For B=A this gives a Hamilton path of the split graph. The criterion grows without bound with k, and exceeds additive nine for k>=31.

Proof. By two-port Hall, first assign two distinct row ports to every B vertex, no row repeated. Augment the matching on three clones per B vertex to maximum size, never unmatching a previously matched clone. Hall deficiency gives exactly D unmatched clones. Thus D base vertices have two ports, all others have three, and every row is assigned at most once.

Choose max(0,D-2) of the degree-two bases as protected. Put both assigned ports of every protected base into one class P. Its size is at most 2 max(0,D-2)<=k-h. Put each unprotected degree-two base's pair in its own class, and all other rows in singleton classes. By Section 1 choose disjoint W stars avoiding within-class pairs.

Contract the W stars and singleton rows to K. Each base has degree two or three; each right component has degree at most two. A pure cycle (an entire component with every degree two) contains at least one unprotected base: otherwise each of its W stars would join two ports in P, forbidden. There are at most two unprotected bases, so at most two pure cycles. The [flexible forest lemma](split-kappa6-complete-agent34.md#1-a-flexible-forest-lemma), selecting one independent endpoint in each pure cycle, now produces the required path forest. Expanding stars preserves the row-port restriction. Concatenate clique endpoints if B=A.

The same proof works without the numerical bound on D if the protected set of all but at most two deficient bases can be chosen so that its port union P satisfies |N(w) intersect P|<=d(w)-h for all w. The other classes have size at most two. Thus local incidence slack, not merely the cardinality of P, may be used. This is an exact sufficient condition.

## 3. Ordered insertion, without common neighborhoods

Suppose a path forest on B union W union C has the properties in Section 2; let H=A minus B. Edges for the next step may come from the original graph or its traceability-preserving rectangular closure. It suffices that H can be ordered h_1,...,h_t with

    degree_C(h_j) >= 2(|B|+j)-1        for 1<=j<=t.

No common-neighborhood hypothesis is needed. In particular, when all remaining vertices have degree at least 2R-1, all can be inserted (the prior sufficient common-neighborhood size was 2R+1). The degree-sequence version is stronger: sort the remaining degrees increasingly and test the displayed bounds.

Proof. First arrange exactly e=min(2,|B|) independent endpoints, in separate components, by deleting edges incident to B vertices if necessary. When choosing two new endpoints in the same path, delete the edge at each chosen base pointing toward the other. The chosen bases lie in distinct fragments; no independent vertex is isolated, since the two bases are nonadjacent and each loses only one edge. When one endpoint already exists and another base is in its component, delete the edge at that base pointing toward the existing endpoint. W vertices are never endpoints of deleted edges; they retain degree two.

Inductively let s=|B|+j-1 be the number of already inserted base vertices and e=min(2,s). Precisely 2s-e row ports are used by their edges, all distinct. A free row port is a path endpoint (or an isolated row), since each row has at most one W edge. Each component has at most two free ports, and an independent-ended component has at most one.

If e<2, the degree bound gives at least e+1 available neighbors, so attach h_j by a single edge to a free port outside all independent-ended components. This creates one independent endpoint in a new component. If e=2, the bound gives at least three available neighbors. Select two in distinct components not both independent-ended: among three ports some pair meets distinct components, and if both endpoint-components occur each has at most one port, so the third is outside them. Join the two chosen ports through h_j. In either case all invariants persist. After all H have been inserted, concatenate the path components through clique edges, and reverse rectangular closure if used.

This argument also gives a convenient degree-sequence screening rule: a base prefix with a suitable port forest need not contain any high-degree suffix satisfying the displayed individual thresholds.

## 4. Arbitrary-size double-arc rotation

For a fixed W-star matching, consider a maximum three-port assignment with two-port Hall. Let its pure cycles in the contracted graph be P_1,...,P_l. A double arc u->v between bases on pure cycles means u is adjacent to both original row ports currently assigned to v.

**Exchange lemma.** A simple directed cycle of double arcs that meets at least two pure components can merge all pure components it touches into a single pure cycle, leaving the other components unchanged. This works even if the directed cycle visits several bases in one pure component.

Proof. At each selected base v choose one of its two assigned port edges to delete; reassign that exact row port to the predecessor of v on the directed exchange cycle. All reassignment edges exist by the double-arc assumption. The choices can be made so the reconnection has one component, as follows.

Form an auxiliary multigraph whose vertices are the selected bases. For each original pure cycle, insert an internal edge for each oriented segment between successive selected bases around that cycle (one loop if it has exactly one selected base). The external edges form the directed exchange cycle, forgetting direction for incidence. Each auxiliary vertex has two internal and two external half-edges; the whole auxiliary graph is connected. Cutting either of the two assigned edges at v determines which internal half-edge remains attached to v and which ends at the removed port. Reassignment attaches the outgoing external edge to the former and the incoming external edge to the latter. Consequently either of the two pairings of internal with external half-edges is available independently at every auxiliary vertex. The resulting circuits are exactly the reconnected expanded pure cycles, with the original internal segments restored.

Choose any such cross pairing at every vertex. If there are multiple circuits, connectedness implies some vertex is incident to two distinct circuits. Switching its cross pairing merges those two circuits; it cannot split another circuit because the two old pairs belonged to different circuits. Iterate to one circuit. Original assigned row ports have merely been permuted, so every base retains degree two and every involved right component retains degree two. This proves the exchange lemma.

At a cycle-minimal maximum assignment (with fixed W stars and the same degree bounds), the double-arc digraph on pure-cycle bases has no strongly connected component meeting distinct pure components. Indeed such an SCC contains a simple directed cycle crossing components: choose a cross-component arc and a shortest return path. Also no mutual single arcs can exist between bases on distinct pure components, since exchanging the two chosen ports cuts once in each cycle and joins them.

For future use, here is an exact obstruction inequality. Suppose no nonbad triple-donor transfer of the earlier additive-nine proof exists. Let S be the total number of pure bases, s_i the size of P_i, Z=D-S the deficient bases outside pure cycles, and n_3=|B|-D. A pure base has no unassigned neighbor port by maximum matching, at most 2Z ports of outside deficient vertices, and at most n_3 donor ports (each donor has at most one bad port). Let T be any suffix of a topological ordering of the double-arc SCCs, t=|T|, t_i=|T intersect P_i|. Give bases in T weight two and the others weight one. Between bases in different pure components, at most one direction exists; for a pair crossing T the weighted number of accessible ports is at most two, because a backward double arc is impossible. Pairs both outside T contribute at most two, and pairs both in T at most four. Each base in P_i has at most 2s_i own-component ports. Summing the weighted degree lower bounds gives

    (k-2Z-n_3)(S+t) <= S^2+t^2 + sum_i(s_i^2+2s_i t_i-t_i^2).

When |B|<=k+1, a necessary weaker inequality is

    t(S-t) <= (Z+1)(S+t) + sum_i(s_i^2+2s_i t_i-t_i^2).

These inequalities are not claimed to eliminate every large-deficiency configuration. They provide a new exact restriction on possible cycle-minimal port assignments, independent of fixed connectivity.

## 5. Scope

All arguments above are analytic, using the previously proved flexible-forest lemma and the existing rectangular closure rule. They strengthen the sufficient port and extension conditions but do not assert that every qualifying split graph meets them. The all-order result at connectivity <=13 remains the current complete split subclass; connectivity >=14 and the unrestricted WOWII 199 remain open here. No new verified-original solution is counted.
