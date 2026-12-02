# Multi-sink routing and near-optimal quadratic-exponential circuit counts

Agent 30 — 2026-12-02. Candidate partial theorem for MFCS 2020 Problem 26, extending the [single-root routing theorem](routing-coordinate-agent30.md). The coordinate support is E={empty set} ∪ {{i,j}: ij∈F}. All nonzero real coordinate weights are allowed; write w_i>0 for their squared magnitudes. No assumption of connected Gallai graph or generic weights is needed.

## 1. Multi-sink routing

**Theorem.** Let an orientation D of F have sink set S (including isolates). Suppose each vertex can reach some sink and the complement of the graph induced by the nonempty outgoing neighborhood of any vertex is connected. Then there is a unique outgoing-uniform cochain with positive values v_ij=t_i on every arc i→j, antisymmetry, and q_i=sum_j w_j v_ij=1 at every nonsink. This gives a full-support signed-cube circuit on E, whose surviving singleton rows among the active coordinates are exactly S. Distinct admissible orientations produce distinct circuit lines.

Proof. The normalized equations are those in the single-root and multipartite manuscripts: missing singleton i means q_i=1, and missing triangle ijk means δv=v_ij+v_jk+v_ki=0, with entries zero off F and the empty coefficient normalized to 1. A full-support vector gives a circuit precisely when its missing rows uniquely determine the normalized cochain.

For each nonsink i put a_i=sum_{j:i→j} w_j>0. The proposed outgoing-uniform cochain has
    q_i=a_i t_i−sum_{k:k→i} w_k t_k.
Writing f_i=w_i a_i t_i and P_ij=w_j/a_i for arcs i→j between nonsinks (zero otherwise), the equations q_i=1 become
    (I−P^T)f=(w_i)_{i∉S}.
P is row-substochastic, with missing mass exactly the chance of a step to S. Each nonsink has a path to S of length at most |V(F)|−1 with strictly positive transition probability. Thus there are η>0 and L≤|V(F)| such that every row sum of P^L is at most 1−η. Consequently (I−P^T)^−1=sum_{k≥0}(P^T)^k exists and is nonnegative. Its identity term shows f_i≥w_i>0. This proves unique positive t_i. In the edgeless case the system is empty, giving the ordinary star circuit.

Each sink has q_i≤0 (strictly negative unless isolated), hence exactly the nonsink singleton rows vanish. For any two outneighbors j,k of i that are nonadjacent in F, the triangle ijk vanishes and its equation requires v_ij=v_ik. Connectedness of the complement induced on the outgoing neighborhood forces all outgoing entries at i of every normalized competitor to be equal, whether or not its signs agree with the constructed orientation. With these equalities, the missing nonsink singleton rows give exactly the invertible system above. Every competitor is therefore identical. This proves minimality, not merely a dependence. The normalized cochain determines its sign orientation since all F entries are nonzero, proving injectivity.

Conversely, an outgoing-uniform positive cochain with q_i=1 on all nonsinks must have every vertex reaching a sink, even without the complement condition. Otherwise the nonempty set of vertices not reaching any sink contains no sinks and has no outgoing arc across its boundary. Summing w_i q_i over that set cancels internal contributions and yields a nonpositive boundary flux, contradicting strict positivity. This is a converse for reachability only; complement-connected outgoing neighborhoods are sufficient, not claimed necessary for arbitrary circuits.

A useful special case is an ordering in which the later neighbors of each vertex induce a connected complement or are empty: orient edges forward. Every vertex reaches a sink by acyclicity. The theorem allows arbitrary directed cycles too, provided they have a directed route to a sink.

## 2. Split graphs with distinct clique profiles

**Theorem.** Let F have split partition C∪I, with C a clique and I independent. Assume that the sets N_I(c), c∈C, are pairwise distinct. If r is the number of unordered pairs of incomparable sets in this family (neither includes the other), then F supports at least 2^r distinct circuit lines for every positive weight vector. In the subclass defined below this count is exact. The surviving singleton rows are exactly I together with the possible unique clique vertex having empty I-neighborhood.

Construction. Orient every cross edge c→i with i∈I. For any clique pair c,d, allow c→d precisely when N_I(c) is not a subset of N_I(d). Distinctness guarantees at least one choice. Strictly nested pairs have the unique direction from the larger neighborhood to the smaller; incomparable pairs have two independent choices. No transitivity is required of the resulting clique tournament.

For any c with nonempty profile, the independent neighbors are all outgoing, and any outgoing clique neighbor d has a witness i∈N_I(c)\N_I(d). In the complement induced by the outgoing neighborhood, all independent neighbors form a clique, and every outgoing clique neighbor is connected to that clique via its witness. Thus the complement is connected. The possible empty-profile clique vertex is a sink, because no arc from it to another clique vertex is allowed. All I vertices are sinks. Every remaining vertex reaches an I sink in one step. The multi-sink theorem applies, even when some clique orientations are cyclic.

There are exactly 2^r allowed orientations, independently choosing each incomparable pair. The construction is injective by the sign-orientation test. Its image has exactly this count; no claim is made that every circuit on F belongs to this subclass. In particular adjacent true twins (equal profiles) are outside this sufficient hypothesis, and full arbitrary split-graph existence remains open. This criterion applies even to connected split graphs whose Gallai graph is disconnected, for instance nested-profile examples.

## 3. Optimal leading exponent for the routing subclass

For arbitrarily large d (in fact every sufficiently large d), take k=O(log d) independent vertices and c=d−k clique vertices with distinct k/2-sized profiles (use floor(k/2)). Choose k so that binom(k,floor(k/2))≥c; k=ceil(2 log_2 d) suffices for sufficiently large d since the largest binomial coefficient is at least 2^k/(k+1). All clique profiles are pairwise incomparable and nonempty. Every clique tournament is allowed, so the resulting *single fixed graph* supports at least

    2^binom(c,2) = 2^(d^2/2−O(d log d))

distinct circuit lines for every positive weighting, including unit weights. This improves the earlier balanced-bipartite routing family’s leading exponent 1/4 to 1/2. For any d-vertex coordinate graph, the multi-sink construction has at most one line per orientation and there are at most 2^binom(d,2) orientations, so 1/2 is the optimal leading exponent within this construction. This is not an upper bound on the total number of all signed-cube circuit lines.

## Evidence and scope

[Exact replay](check-multi-sink-split-agent30.py) uses rational linear algebra to construct the cochains, verifies all singleton divergences and nonzero edge entries, and computes full-column rank of the actual zero triangle and singleton matrix modulo the prime 1000003 (which certifies rational full rank). It checks 246 distinct-profile split templates of total order at most six, all 388 allowed orientations on those templates with exact distinctness counts, and 160 seeded larger antichain/bipartite routing cases with positive integer weights. These tests corroborate rather than replace the analytic proof.

The arbitrary connected noncomplete coordinate-support conjecture and original general Problem 26 remain open. No verified-original-count change; independent mathematical review and scoped novelty remain pending.
