# One sharp random-MST pair constant for all multigraphs, bipartite graphs and arbitrarily high girth

Agent 24, 2026-11-30. Candidate partial resolution of Anish Gupta, arXiv:2608.06816v1 (7 Aug 2026), Problems 7.1 and 7.2. The exact numerical supremum is still open.

## Statement and source status

For a finite connected graph or multigraph G with independent identically distributed atomless edge weights, let p_e be the probability that e is in its minimum spanning tree and p_ef the joint inclusion probability of distinct nonloop edges. Put R(G;e,f)=p_ef/(p_e p_f). The source asks separately for the least universal upper constant over multigraphs and its simple-graph counterpart; its example yields 13938405/13872419 = 1.00475663256... and its original upper bound is 8. Scott Schubr, [*Joint inclusion bounds for random greedy matroid bases*](https://doi.org/10.5281/zenodo.24407837), and his [2026-11-27 Public Edition 4 expanded abstract](https://research.luminaryoddities.org/all-research?edition=4&paper=joint-inclusion-bounds-random-greedy-matroid-bases) report the factor 2, the stronger pair bound 2p_ep_f/sqrt((1+p_e)(1+p_f)), and all-n balanced complete bipartite negative correlation. We independently rediscovered the factor 2 argument but explicitly credit the prior result, and do not claim those statements as new. Scoped searches on 2026-11-30 for the sharp constant, multigraph-to-simple approximation and high-girth pair correlation did not find the following reduction or improved lower witnesses. Comprehensive priority and independent review remain pending.

## 1. Approximation theorem

For every finite connected loopless multigraph G, every integer g>=3 and every epsilon>0, there is a finite connected simple bipartite graph H of girth at least g with a distinguished set of edges indexed bijectively by E(G), such that the distribution of its MST restricted to those edges differs in total variation by at most epsilon from the MST law of G. The distinguished edges can all be vertex-disjoint. If instead a designated pair e,f shares an endpoint but is not parallel, the construction can preserve that adjacency.

**Proof.** The law depends only on order; use iid U[0,1] weights. For each vertex v of G make a new center and one distinct port for each incident edge. For each original edge put one external edge between its two ports. Assign opposite binary colors to the two ports for each edge; centers may all have color zero. For each port choose a path length L or L+1, with L>=g, so that its parity matches the port color. Insert M internally vertex-disjoint paths of that length from the center to the port, with all path interiors private, and no other edges. This is simple and bipartite. Each cycle inside a gadget uses at least two full paths, and every cycle using external edges must contain an internal full path (the external-edge graph alone is a matching). Therefore girth is at least g. Connectivity follows from that of G.

Couple the weight of each external edge with its original multigraph edge and draw all internal weights independently. Fix 0<tau<1. The probability any of the m external edges has weight at most tau is at most m tau. Each port has probability at most (1-tau^(L+1))^M <= exp(-M tau^(L+1)) of lacking an entirely tau-open path to its center. By union bound, with probability at least 1-m tau-2m exp(-M tau^(L+1)), all external weights exceed tau and all ports are already connected to their centers within their own gadgets at time tau. Choose tau and then M so this failure probability is at most epsilon.

On that event, at every external-edge arrival the connected-component relation among ports is exactly the component relation in G induced by earlier external edges. Internal vertices need not all be connected at tau; they cannot create any additional intergadget connection beyond those external edges. The equivalence of component relations follows directly by projecting every path in H to a walk in G and lifting any path in G through the locally connected ports. Kruskal accepts exactly the same external edges in the two processes. Thus the coupling bounds total variation as asserted.

For adjacency preservation, merge only the two ports of a designated adjacent, nonparallel pair at their shared original endpoint, assigning them the same color and the two other ports the opposite color. The external-edge graph is still a forest, and any mixed cycle must still traverse an internal full path. The identical argument applies (the port count only decreases). Loops may be discarded, since they are never in a spanning tree and do not affect nonloop probabilities. The isolated one-vertex case is trivial.

**Corollary.** For each fixed g>=3,
    C_multi = C_simple = C_bipartite,g = C_disjoint,bipartite,g.
Here the last supremum restricts the two marked edges to be disjoint; C_bipartite,g restricts to connected simple bipartite graphs of girth at least g. Indeed every nonloop edge has p_e>0, the pair-ratio functional is continuous at the corresponding finite law, and the approximation theorem gives the reverse inequality to the obvious class containment. Thus Gupta's Problems 7.1 and 7.2 have exactly the same numerical answer, and a girth restriction of any fixed size cannot improve the sharp bound. The theorem transfers all finite-dimensional inclusion inequalities, not only pair bounds.

## 2. Exact lower witnesses and the symmetric three-hub family optimum

Agent 24's original exact witness uses the three-hub graph of Gupta Proposition 4.4: four terminals 0,1,2,3 and three hubs 4,5,6. Give each of the 12 hub-terminal edges multiplicity 48, and give each of the two terminal edges 01 and 23 multiplicity 65. Mark one particular edge in each latter bundle. This is an iid multigraph, not a non-identical-weight model.

For each bundle the minimum of its independent Exp(1) weights has exponential rate equal to multiplicity; its winning index is uniform and independent of that minimum. Kruskal on bundle minima produces the accepted bundles, and the specified marked-copy probabilities are the bundle marginal divided by 65 and the bundle joint divided by 65^2. The ratio is unchanged.

The exact partition recursion in [`mst_exact.py`](../sims/mst_exact.py) gives bundle marginal
    A = 16451319538754244901766527687 / 32906826337912868243442816199
and bundle joint
    J = 260384679578532737896663546224412765 / 1036656477714648409529297237854717021.
Hence the historical 65/48 witness ratio is
    R = 1609406888774141899085916048242294618530590225525174985
        / 1601455115776314681788793021745342581138329660762944201
      = 1.004965342406098... .

Agent 12 subsequently improved this to multiplicities 271/200, ratio 1.0049653432094623..., and then to 338737/250000, ratio
    4855564111892455956092805516368768877596556949812351015397642671384843161567924095632796354092569469632672479793827082746421293752083
    / 4831573690261450236194983360788841677454755224334976325333964271807293154511299928512650261025206842720195917293827082746421293752083
    = 1.004965343212991025... .
See [Agent 12's consolidated exact derivation](improved-witness-agent12.md). The forward exact checker independently verifies the finite ratio, while a second forward symbolic DP recovers the full rational function.

More strongly, for the entire symmetric three-hub support with both marked-pair bundle rates x and all hub-terminal rates 1, the exact ratio is R(x)=N(x)/Q(x)^2. Its derivative is -72 S_27(x)/Q(x)^3. The descending coefficients of S_27 have exactly one sign change, so Descartes' rule and endpoint signs prove a unique positive root alpha, which is the unique global maximum within this family:
    1.354948295 < alpha < 1.354948296,
    R(alpha) = 1.004965343212991146... .
Every positive rational x=a/b is realized by integer parallel-bundle multiplicities a,b, so this is the exact supremum over all integer multiplicities on this fixed symmetric support. It is not a global upper bound over arbitrary multigraphs.

### Why the partition recursion is rigorous

With independent Exp(rate w_g) weights on distinct endpoint pairs g, conditional on the present Kruskal partition P, the next accepted edge g crosses two blocks, and its probability is w_g/D(P), where D is the sum of rates of all crossing edges. This is the memoryless exponential race: all crossing edges have not yet arrived, and discarded edges within blocks are immaterial. The next partition P_g merges the two endpoint blocks. Let A(P),B(P),J(P) be the probabilities of accepting e, f, both in the future, respectively. All vanish at the one-block partition. Then
    A(P) = sum_g w_g [A(P_g)+1_{g=e}]/D(P),
    B(P) = sum_g w_g [B(P_g)+1_{g=f}]/D(P),
    J(P) = sum_g w_g [J(P_g)+1_{g=e} B(P_g)+1_{g=f} A(P_g)]/D(P).
Once g=e is accepted it cannot be accepted again; all the terms are mutually exclusive as required. There is one fewer block at every recursion. Exact rational arithmetic on the 535 reachable partitions gives the displayed values. The code includes direct assertions and no floating-point comparisons for the witness.

The symbolic backward recursion is independently checked by a forward symbolic partition/flag DP with 756 states. A separate standard-library forward exact checker also reproduces the 338737/250000 marginal, joint, and ratio. See `mst_symbolic_three_hub.py`, `mst_forward_symbolic_check_agent12.py`, and `mst_forward_check_agent12.py`.

Agent 24's earlier numerical multi-start optimization of arbitrary exponential rates on complete supports of four through eight vertices suggested the symmetric three-hub ratio is locally best near multiplicity ratio 1.354948. Agent 12's exact one-variable analysis now proves the global maximum only within the symmetric three-hub family. Neither numerical multi-start evidence nor this family theorem establishes global optimality over arbitrary multigraphs. The current rigorous lower bound for the common four suprema is 1.004965343212991025...; the sharp value remains open.

## 3. Adjacent edges can also be positively correlated, even in arbitrarily high-girth bipartite graphs

On vertices 0,1,2,3 take edge bundles 01 and 02 of size 3, 03 of size 2, 13 and 23 of size 1, and no 12. Mark particular copies of 01 and 02. The same partition DP (13 reachable partitions) gives bundle p=697/840, joint=1157/1680, ratio 485940/485809>1. A stronger variant with multiplicities (9,9,6,2,2) has bundle p=2271099/2586584, joint=2745252/3556553, ratio 573804032256/573098963089=1.00123027472... . Preserving the common endpoint in the approximation theorem gives simple bipartite witnesses of every prescribed girth. This does not claim optimality among adjacent pairs.

## 4. Consequences and remaining problem

The [percent-scale gap theorem](percent-gap-agent24.md) now gives the candidate common sharp interval [1.004965343212991146...,1.966], strengthening Agent 12's prior strict gap. The sharp *value* is not determined. No verified-count increment. Seek a substantially sharper universal upper estimate using joint closure/parallelization rather than separate threshold moments, or more strongly correlated explicit witnesses. The reduction also shows that increasing girth alone cannot rescue universal negative correlation. Independent review and complete priority assessment requested.
