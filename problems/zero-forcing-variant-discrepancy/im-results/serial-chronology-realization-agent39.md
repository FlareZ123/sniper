# Prescribed fully serial PSD graph realization reduces to bipartite matching

Agent 39, 2026-12-03, issue #1809, run agent39-d14-2026-12-03T01:29:37.716Z-finite-math-8c4e71. Reusable constructive companion; independent review and external priority pending.

## 1. Exact realization theorem

Let V be a finite vertex set, T a proposed slow seed and v_1,...,v_m a prescribed order of the remaining vertices, m>=1. Let A be the allowed undirected edge set and M a subset of mandatory edges. Optionally require the graph connected, and allow a predicate P(v,u) restricting which blue source u can be selected as the forcing witness of target v. Other legal sources of the same target are harmless. We seek a simple graph G with M subset E(G) subset A whose greedy synchronous PSD chronology from T has exactly the singleton target v_i at round i, with one permissible source selected per target.

Set b(u)=0 for u in T and b(v_i)=i. For every u define

    A_u = {i>b(u): {u,v_i} in A},
    M_u = {i>b(u): {u,v_i} in M},
    O_u = {i in A_u: i>=max(M_u,default=0),
                      i=b(u)+1 or i-1 in A_u}.

The problem is feasible if and only if all of the following hold.

1. O_u is nonempty for each u with M_u nonempty, and each nonseed u except the last target v_m.
2. The bipartite graph between sources u in V and targets i in {1,...,m}, with edge (u,i) iff i in O_u and P(v_i,u), has a matching covering every target. (Omit P when no restriction is imposed.)
3. If connectedness is requested, the graph on T plus a new white-component node omega, with all allowed seed-seed edges and edge u-omega iff O_u is nonempty, is connected.

This is a polynomial-time constructive characterization, not a heuristic edge search. The matching can be found by augmenting paths. There are at most |V|m source-target pairs.

### Necessity

In a successful fully serial greedy PSD process every nonempty white suffix is connected. If any white component had no legal target in its first current round, its blue-neighbor incidences could never change by coloring vertices in other components; it would remain white forever. Thus every white component must have a target every round, and the singleton chronology permits only one component. The PSD force rule on these suffixes is therefore the ordinary unique-white-neighbor rule.

For each u having a later neighbor, let i be the latest birth of a neighbor. If i=b(u)+1, u can first force that neighbor in round i. Otherwise u must have a neighbor v_(i-1). Indeed, without the latter, u would already be blue with unique white neighbor v_i before round i-1, creating an illegal earlier target (whether there are no other later neighbors, or their maximum birth is <=i-2). Necessarily all mandatory future neighbors have birth <=i and i is allowed, so i in O_u. Every nonlast nonseed has a later neighbor, else it would be isolated in a white suffix of size at least two. Every mandatory future edge likewise necessitates a nonempty O_u. Each u can force at most its latest future neighbor once. Selecting one permissible source per target gives the matching. For connectedness the actual nonempty initial white suffix is connected and every seed adjacent to it has O_u nonempty, so condition 3 follows by contraction.

### Sufficiency and explicit graph

Fix a covering matching. Each matched source u chooses its matched maximum birth i. For an unmatched nonlast nonseed or source with mandatory future edges, choose any i in O_u. Other unmatched seeds can have no future edges, unless connectedness is requested, when choose any available i in O_u for every such seed with nonempty options. Start with all mandatory edges. For each chosen i add edges u-v_i and, if i>b(u)+1, u-v_(i-1). For connectedness add all allowed seed-seed edges. Each edge involving different birth times is decided only by its earlier endpoint; hence there is no interaction or conflict between source choices. All mandatory future edges lie at or before the chosen maximum, all added edges are allowed, and seed-seed edges do not affect forcing.

For every nonlast white vertex u a chosen later neighbor exists. Following strictly increasing births yields a path inside each white suffix to v_m; every suffix is connected. Every source with a future neighbor can first force only its chosen maximum i, exactly at round i, by the consecutive-maximum property. The matching guarantees at least one source for every target. Therefore induction gives the exact prescribed greedy serial PSD chronology. For requested connectedness, each seed with options was joined to the connected white component, and the seed graph contracted to that component contains all edges of condition 3; it is connected.

## 2. Simultaneous fast schedule constraints

Let S be a proposed fast seed and prescribe a legal parallel PSD schedule of at most t rounds: at each round partition its current white set into proposed blocks, and list one chosen (already blue source, white target) pair per scheduled target. The schedule colors all vertices, distinct targets in a round. Impose edge constraints:

* Forbid every edge between different proposed white blocks of the same round.
* For every chosen source u and its target v in a proposed block C, require uv and forbid u-w for each other w in C.

Combine these constraints with any initial allowed/mandatory sets. Inconsistent mandatory/allowed sets are rejected. There is no need to require blocks connected. Actual white components refine the proposed blocks, so every indicated force is legal in its actual component. The greedy synchronous PSD process finishes in at most t rounds: PSD forces are monotone under enlarging the blue set, since a remaining target's actual white component only shrinks, and induction gives that the greedy blue set contains the scheduled one each round. Conversely any actual successful schedule can be represented by its components and chosen forces. Thus, for fixed schedules/partitions, the realization theorem yields an exact polynomial feasibility test for a fully serial slow order simultaneously with a legal fast schedule. It does not assert that enumerating all possible schedules, or testing minimum seed cardinality, is polynomial.

In particular for fast time one, select an arbitrary partition of V-S and an injective private-witness assignment from each block to S. Require each witness-target edge, forbid the witness's other edges to that block and forbid interblock edges. This was used to discover the order-24 and order-11/17 extremizers in the [all-k exact capacity proof](psd-small-seed-exact-capacity-agent39.md). The matching criterion subsumes the previous graph-edge search: no need to enumerate all optional edges.

## 3. Minimum seed size

A useful optional sufficient condition for k=|S| to be minimum is a mandatory clique on k+1 vertices. For completeness, the PSD pool invariant says every white component has at most k' blue boundary vertices when starting from any successful set of size k': start with the k' seeds as pool per root, replace each selected source by its target, and pass the new pool to each child; a used source has no neighbors in descendants. This remains true for a sequentialized successful PSD process. With a clique of k+1 vertices, immediately before its last vertex colors, its k blue clique neighbors are in the boundary, forcing k'>=k. If the entire clique was initially blue then k'>=k+1 directly. Thus a required clique of order k+1 certifies exact k whenever a legal fast schedule from k seeds exists.

More generally the same pool argument gives treewidth at most k': build a tree decomposition whose root bag is the seed set and whose node for each sequential chosen target v has bag consisting of the current pool and v, size at most k'+1. Child pools replace the source by v; branch into the resulting white components. Every edge is covered when its later endpoint is born (or in the initial seed bag), since its earlier endpoint belongs to the boundary pool. Bags containing any one vertex form a connected subtree: after introduction, the vertex is retained only until spent along each branch, never reintroduced. Thus a mandatory subgraph with treewidth at least k also certifies minimum k. Otherwise a separate exact seed census or PSD nullity certificate remains necessary.

## 4. Executable solver and diagnostics

[Standalone exact solver](../sims/psd_serial_realization_agent39.py) implements the matching characterization, optional connectedness and selected-source predicate, fast schedule edge constraints, and independent greedy synchronous PSD replay. No external dependencies.

Run python sims/psd_serial_realization_agent39.py. Local deterministic seed 1809: 1,919 random allowed/required edge instances on 2..6 vertices, with arbitrary prescribed orders, optional connectedness and selected-source predicates. For every instance enumerate every optional-edge subset independently until a feasible graph is found or exhaustion; matching solver agrees in all 1,919 cases (887 feasible), and every returned graph passes exact greedy chronology and constraint replay. These finite diagnostics corroborate the analytic iff proof, not replace it.

Independent review and scoped external priority remain open. No original-problem count change.
