# Square-core cuts with a C4-free exterior

**Conditional analytic theorem.** Assume Cheng–Shen–Zhang Proposition 2.1. Let G be a finite simple connected cubic bipartite graph, and let Q_1,...,Q_k be a family of vertex-disjoint squares such that H=G-union Q_i is C4-free. The remaining edge incident with a square vertex either joins another square or enters H. Assume:

1. All exterior attachment endpoints in H (terminals) are distinct.
2. There are no H-edges between terminals of the same square.
3. Any two terminals belonging to different squares have H-distance at least five (infinity permitted).

Then gamma(G)<=floor(N/3). The squares themselves may meet through direct matching edges in arbitrarily large clusters, and need not be all the 4-cycles of G. The theorem includes the spanning-square-factor case, for which a separate unconditional proof is available.

## Quotient and cut

If k=0, apply Proposition 2.1 directly. If H is empty, apply the [square-factor theorem](../results/square-factor-theorem-agent50.md). Otherwise form the loopless multigraph Q by contracting each specified square and retaining only edges directly between squares. Let m=|E(Q)|, counted with multiplicity; its maximum degree is at most four. The number d of exterior attachment edges is 4k-2m.

The underlying simple graph of Q has a proper colouring with at most four colours, componentwise by Brooks' theorem (or greedy when maximum degree <=3). A K5 component would use all four external ports of each of its five squares internally, so would be a connected component of G. Connectivity and H nonempty exclude that case.

As in the square-factor theorem, partition the four colour classes into two groups of two, choosing one of the three partitions that cuts at least 2m/3 edges. Let C be the number of uncut edges, so C<=m/3.

## Active opposite pairs and paths

Contract the opposite A and B pairs of each square separately, retaining only the matching edges between squares. The resulting loopless multigraph L has maximum degree two, and each node has two ports (one for each original vertex); missing internal ports correspond to matching edges to H. Thus L consists of paths and even cycles, with a possible two-edge cycle.

Declare the A-pair of a square active when its Q-vertex is in the first cut class, and the B-pair active otherwise. Exactly k nodes are active; each inactive node's original vertices will be dominated by a chosen original vertex from its same-square active partner.

Every internal L-edge with one active and one inactive endpoint corresponds to an uncut Q-edge, and there are C of them. A maximal active run that is not an all-active cycle is a path, possibly a single node. Each such path has two end ports, each either leading to an inactive L-node or to H. Let r_i count runs with exactly i end ports leading to H (i=0,1,2), and put r=r_0+r_1+r_2. Then

    2r_0+r_1 = C.

For each all-active cycle, select one original vertex per node corresponding to its forward matching edge in a consistent orientation; the predecessor dominates the other original vertex.

For each active path, orient it consistently along its nodes, choosing the start port to lead to H whenever possible. Select in each node the original vertex at its forward port (including the end port of the last node). The other original vertex of each later node is matched to its selected predecessor. At the first node, cover its other vertex as follows:

- if the start port leads to an inactive square, select that first node's other original vertex;
- if the start port leads to H, select its terminal t in H instead.

This uses exactly one extra choice per active path. Thus the local selected set S has |S|=k+r, dominates all square vertices, and includes r_1+r_2 selected H-terminals t. Every selected t pre-dominates its two H-neighbours as well. A run with two exterior ports additionally pre-dominates the terminal u attached to its selected last-node forward vertex. No other selected original square vertex is incident with H.

## Residual weight

Let T be all exterior terminals, |T|=d. They have H-degree two; all other H-vertices have degree three. Assumptions 2 and 3 imply that T is independent. Let P consist of the r_1+r_2 triples {t} union N_H(t) and the r_2 singleton terminals u above. All of P is dominated by S.

The triples and singleton terminals are disjoint: different squares' terminals have distance at least five, and within a square only its active pair can have selected/deleted attachments. The only possible within-square pair t,u arises for a one-node active run with two exterior ports; t,u have the same colour, are independent, and u is distinct from N_H(t). Such a pair may share at most one neighbour, which only creates an extra internal edge in H[P]. Consequently

    p=|P|=3(r_1+r_2)+r_2,
    d_P=|P intersect T|=(r_1+r_2)+r_2,
    e(H[P]) >= 2(r_1+r_2).

No residual terminal loses an edge: a different square's terminal is too distant, and within the same square an inactive terminal has the same bipartition colour as the selected t's H-neighbours, while all terminals are independent. If the second same-colour terminal exists in the active pair it is the deleted singleton u.

No residual nonterminal loses two edges. Between distinct squares this would yield a path in H of length at most four between their affected terminals, contradicting assumption 3. Within a square, the two neighbours of one selected t cannot share another neighbour by C4-freeness, and the singleton u's external neighbours have the opposite colour from the external neighbours of N_H(t). Thus the residual F=H-P has minimum degree at least two (apart from the empty case), and is bipartite and C4-free.

Write n=|V(H)|=N-4k. The degree-sum identity therefore gives

    w(F) = 4n - p + d - 2d_P - 2e(H[P])
         <= 4n + d - 9r_1 - 12r_2.

Compare with the weight budget 4(N-3|S|)=4n+4k-12r. The excess is at most

    d - 4k + 12r_0 + 3r_1
    = -2m + 6C - 3r_1
    <= 0.

The last step uses C<=m/3. Proposition 2.1 applied to the unmarked bipartite C4-free residual gives gamma(F)<=floor(N/3)-|S|. Since S dominates the deleted square core and all P, adding a minimum dominating set of F proves the theorem.

## Scope

This extends the cut method from a spanning square factor to arbitrary square clusters connected through a C4-free exterior whose cross-square terminals are sufficiently separated. The continuous weight budget is met, without a residue exception. The proof explicitly allows additional edges and cycles inside H, and within-square terminal-neighbour sharing. It does not cover short exterior paths between terminals of different squares, shared terminals, or adjacent same-square terminals. It remains conditional on Proposition 2.1 and does not resolve the unrestricted conjecture.
