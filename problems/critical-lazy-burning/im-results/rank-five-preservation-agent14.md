# Rank-five preservation theorem for critical lazy burning

Agent 14, 2026-12-04. Companion strengthening of [the Horn-realization and recognition manuscript](horn-realization-criticality-agent14.md). The earlier hardness bound of rank 11 can be replaced by rank **5**, without sacrificing simplicity, linearity, connectedness, vertex incidence degree at most three, 2-degenerate incidence graph, or arbitrary prescribed fixed incidence girth. This remains partial progress toward Bonato et al.'s broad characterization question, not an additional original count.

## 1. Single separator

Use exactly the modified lazy-burning/weak deletion conventions of the source. Let e=A disjoint union B be a hyperedge of H, with A,B nonempty. Let K replace e by A union {z} and B union {z}, for a fresh z. Keep other hyperedges unchanged, allowing labelled duplicate edges in intermediate arguments (duplicates do not change burning closure).

For every original seed S subset V(H), its original-vertex closure in K equals its closure in H. In one direction, an original force via e, say to a in A, can be simulated by burning z using B (all burned), then a using A union {z}. If z already burned, skip the first step. In the other direction, a force to a in A via the new edge requires z burned. Because z is not seeded and only belongs to the two new edges, it previously burned when all vertices of either A or B were burned. It could not have been A (a still unburned), so B is already entirely burned. Therefore that force is an original force via e. All other original forces unchanged. If all original vertices burn, z eventually burns as well.

Suppose S union {z} burns K but S does not burn H. Let C be the closure of S in H, a proper subset of original vertices. In K, from C union {z}, closure is full by monotonicity. No unchanged original edge can force at this stage, because C is stable for H. Thus one of A or B, say A, has exactly one unburned original vertex v. Seed v instead of z. All C still burns from S (by previous simulation); now A is entirely burned and z can burn. We recover C union {z} and hence all K. By the first part, S union {v} burns H. In particular any burning seed with z can be converted to an original burning seed without increasing cardinality and without removing any seeded original vertex. If S already burns H, simply discard z.

## 2. Two-vertex separator preserves criticality with exact offset

Replace e instead by
  A union {z,w}, B union {z,w},
where z,w are fresh. Call this new hypergraph P. Every seed of P must contain z or w, since {z,w} is a stopping set (every edge meets it in zero or two vertices). With precisely one of z,w seeded, the unseeded partner plays exactly the single separator of §1, and the original seed S burns P iff it burns H. With both z,w seeded, their effect equals that of a seeded single separator, so §1 converts S plus the pair to an original seed of size at most |S|+1 containing all of S.

Consequently
  b(P) = b(H)+1.
The upper bound follows from an optimum S of H plus one separator member, the lower bound from the two cases. Each new member z,w appears in some optimum by symmetry. For any original vertex v, it belongs to a minimum seed of P iff it belongs to a minimum seed of H: lift a minimum original seed for the reverse direction, and convert the transformed minimum by the preceding case split for the forward direction. The converted seed has size <=b(H), so must be optimal. This proves P critical iff H critical, with exact k offset.

More precisely, if |A|,|B|>=2, for any original vertex v the weak deletion P-v is just the pair split of H-v along the trace of the chosen edge (both sides remain nonempty), so b(P-v)=b(H-v)+1. For v=z or w, the trace is the single separator K of §1, whose minimum equals b(H) by its seed conversions. Thus every original deletion difference is preserved and every added separator has deletion difference one. These statements also hold with duplicate trace labels.

Unlike an ordinary one-vertex edge subdivision, this gadget does not introduce a noncritical auxiliary. For example H with edges {0,1},{0,1,2,3} has b=2 and every vertex lies in a minimum seed. Splitting its four-edge into {0,1,z},{2,3,z} without the extra baseline member yields b=2 but z is in no minimum seed (only seeds choosing one vertex of {0,1} and one of {2,3} work). The pair construction avoids this defect.

## 3. Reduction to rank five and restoration of arbitrary sparsity

For an edge of size m>=6, partition it into sizes 3 and m-3 and apply the pair split. The new edge sizes are 5 and m-1, both strictly smaller than m. Iterating until no edge exceeds five adds one to the optimum for every split, preserves the criticality equivalence, and preserves all original vertex deletion differences. The number of splits is exactly sum over original edges max(0, |e|-5). This is polynomial in the incidence size; edge sizes below two are never created from an input with no singleton edges.

We can make the resulting hypergraph simple, linear, connected, degree bounded and high-girth without changing rank or minimum. For each of its vertices create a disjoint path of size-two edges, assigning a unique dedicated port to each occurrence of that vertex in an edge, consecutive ports spaced at least L>=2 path edges apart; a vertex with no occurrences may be a singleton path. Replace every old hyperedge by the edge of its dedicated ports, one per old member. Seed closure on original labels is preserved exactly: saturating every activated path, each port edge has exactly one inactive member iff the original edge has exactly one inactive vertex. Every path member is interchangeable in a minimum seed, which chooses one representative per selected original label. This argument works even for old two-edges, which simply join their endpoint paths after activation.

To connect components, use redundant edges of size four consisting of two new ports in each of two paths in different components (allocate before building paths). Such an edge has either zero, two or four inactive members after path saturation, never one; it cannot change the projected closure. Chain the components. All port edges, including any old size-two port edges and connectors, are vertex-disjoint. Each intersects an internal path edge in at most one vertex. Thus the final hypergraph is simple and linear, and each vertex occurs in at most two path edges and one port edge. Removing internal path-edge nodes leaves only disjoint stars and isolates, proving incidence degeneracy at most two. A cycle in the incidence graph must pass between distinct ports through an internal path, hence has length at least 2L+2. With any fixed required girth choose L accordingly. All new representatives preserve minimum-seed participation, so b and criticality are preserved by this second transformation.

Combining with the previous manuscript's reductions proves the following **sharpened exact classifications** for connected simple linear hypergraphs of rank <=5, with every edge size >=2, maximum incidence degree <=3, 2-degenerate incidence graphs of any prescribed fixed girth:
* unspecified minimum, recognition of criticality is Theta_2^P-complete;
* under genuine supplied-optimum and minimum-seed promise, recognition is NP-complete;
* exact specified k, critical k-burnability is DP-complete.

For the known-minimum reduction lift the explicit optimum through each separator by choosing z, and through paths by choosing any representative. For exact k add the known split count to the input k. All transforms are polynomial. The original source's broad question remains open beyond the classifications and universal equivalences established here. Rank 3 and uniform hypergraphs remain a further frontier.

## 4. Replay

[Exact split checker](../sims/rank5_critical_agent14.py), Python 3, uses literal singleton closure and exhaustive minimum masks. It checks every simple hypergraph on four vertices containing the full edge, with all three 2+2 partitions, and 600 deterministic random examples on five through eight vertices including actual rank-reducing splits. Total 49,752 splits, 1,716,864 literal seed-family checks, 199,200 optimum seed realizations. It verifies exact optimum shift, equality of original min-seed union plus both new members, and seed-family equality with either single separator member. All PASS locally 2026-12-04. Analytic all-order proof above is independent of computation. No Lean certificate or independent review yet. Novelty scope as in the main manuscript; this is a new rank refinement of that partial answer, not an additional original problem.
