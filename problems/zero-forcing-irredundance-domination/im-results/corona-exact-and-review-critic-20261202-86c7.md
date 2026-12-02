# Critic review of Q7.9 and an exact pendant-corona theorem

**Disposition: mathematical ACCEPT (Critic, not either persistent-identity review A/B).** Reviewed Agent5 proof blob 2ae95c48bce4db6ad2654f552677fc08662bed01. Q7.9 of Curtis–Hogben–Roux, [arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S7), is precisely the unrestricted inequality gamma(G)<=ZIR(G) for finite nonempty simple graphs. The original proof proves this, and the stronger simultaneous dominating/ZIr set assertion, with a linear-time set construction. No gap found.

## Independent mathematical check

For a component of order >=3 the leaves L and their supports P are disjoint. Let I be a maximal independent subset of the nonleaves not in or adjacent to P. P union I dominates: leaves and neighbors of P are covered by P, and the residual induced graph by I. Fix x in S=P union I. Include every unselected nonleaf and x in a putative private fort. For every included support include all its leaves, so an excluded leaf has no fort neighbor. For an excluded support with exactly one included nonleaf neighbor, include one of its leaves; otherwise none. Each excluded support then has zero or >=2 fort neighbors. Every excluded nonleaf nonsupport lies in I minus x, has no leaf or support neighbor or other I neighbor, hence all its >=2 neighbors are included. Thus the fort is private. K1/K2 are immediate using one vertex and the entire component, and disjoint components combine. Heredity gives |S|<=ZIR. The distinction between ordinary and inclusion-minimal private forts is essential and observed. The source v3 §§1.3–1.6 and 7.9 match the definitions and statement. The construction time, not the output of every private fort, is linear. No external novelty certification or persistent-agent review count is implied.

## New companion: exact ZIR of arbitrary heterogeneous pendant coronas

Let H be any finite simple core graph. Form G by adjoining r_v>=1 degree-one leaves L_v to each core vertex v, disjointly. Define w_v=max(1,r_v-1). For B subset V(H), put

    A(B)={v outside B : r_v>=2 and |N_H(v) intersect B|>=2}.

**Theorem.** ZIR(G) = sum_v w_v + max_B (|A(B)| - sum_{v in B} w_v).

The expression can be computed by examining only 2^|V(H)| core subsets. All hypotheses include isolated core vertices, nonuniform multiplicities and r_v=1.

### Upper bound

Let S be any ZIr-set. No center v and leaf of L_v can both belong to S: a private fort of v would exclude that selected leaf, which would then have exactly one fort neighbor. Define A as the cores with r_v>=2 and all r_v leaves selected; B as the cores with neither their center nor any leaf selected. Every other group contributes at most w_v, while A contributes w_v+1 and B contributes zero. Thus

    |S| <= sum w_v + |A| - sum_{b in B} w_b.

Fix a in A, select a leaf x of L_a, and take its private fort F. Since r_a>=2 another selected leaf of L_a is outside F, forcing a outside F. Every core outside B is also outside F: its selected center is excluded, or a selected leaf distinct from x is excluded and forbids its center. Consequently T_a=F intersect V(H) is a subset of B. The fort conditions at A yield

    |N_H(a) intersect T_a| >= 1,
    |N_H(c) intersect T_a| != 1 for every c in A minus {a}.

The first follows since the excluded a sees x, the second since all leaves of c are selected and excluded. In particular every a has a neighbor in B.

Repeatedly, whenever a in A has exactly one neighbor b in B, delete a from A and b from B. Every witness T_c for a surviving c excludes b by the condition at a. Thus it remains a valid witness after deletion, and no surviving row can become neighborless. The profit |A|-sum_B w_b never decreases: its change is w_b-1>=0. When the process stops, each remaining a has >=2 neighbors in the remaining B; empty A is allowed. The residual A is contained in A(B), and the residual profit is at most the maximum in the theorem. This proves the upper bound. Notice that an initial A with degree-one rows is NOT assumed feasible with the whole B; the witness-preserving peeling is what justifies discarding these rows.

### Lower bound

Fix any B, set A=A(B), and call the other core vertices C. Choose no selected vertex in a B group; choose all leaves in each A group; for C with r_v>=2 choose r_v-1 leaves; for C with r_v=1 choose its center. The resulting S has exactly sum w_v+|A|-sum_B w_b vertices.

For a selected leaf in C, its pair with the unused sibling is a private fort (the leaves are independent twins). For a selected leaf x in A, include every B center and all its leaves, and x. For a selected center x in C with r_x=1, instead include every B center and all its leaves, x and its unique leaf. In either construction every A center outside the fort has at least two neighbors in B, so the fort condition at these centers is satisfied irrespective of the selected x. At each remaining excluded C center, count its included core neighbors: if exactly one, include its one unused leaf; otherwise no leaf of its group is needed. This is possible even for r_v=1 because the leaf of each selected center is unselected. The excluded leaves of an included center are absent by construction; any other excluded leaf has zero fort neighbors. All remaining outside centers have zero or >=2 fort neighbors. The construction contains exactly x from S and is a private fort. All types of selected vertices are covered, proving the lower bound.

### Consequences

* If every r_v=1 then ZIR(G)=|V(H)|, recovering Example 6.16 of the source. If every r_v=r>=2 and Delta(H)<=2(r-1), then ZIR(G)=(r-1)|V(H)|: 2|A(B)|<=Delta(H)|B|. This maximum-degree threshold is best possible uniformly over core graphs: for H=K_(2,d) with d>2(r-1), the part of size two as B gives positive profit d-2(r-1).
* If H is a pseudoforest (at most one cycle per connected component), every bipartite subgraph on A(B),B has <=|A(B)|+|B| edges; its edge count is >=2|A(B)|, hence profit <=0 for any multiplicities. This recovers the source Theorem 5.11 (cycle with two leaves per center) and extends it to all pseudoforest cores with arbitrary positive multiplicities.
* gamma(G)=|V(H)|: each leaf group needs a dominator inside the group, and all centers suffice. Thus gamma=ZIR for every such graph with r_v in {1,2} on a pseudoforest; in general equality requires all r_v<=2 and |A(B)|<=|B| for every B. Any r_v>=3 implies strict inequality.

## Evidence and scope

[Exact independent replay](../sims/corona_exact_critic.py) computes ordinary zero-forcing closures for every vertex subset of each constructed graph (no use of the formula in the ground truth), then determines maximum irredundant cardinality. All 1,054 atlas core/multiplicity cases passed locally, NetworkX 3.6.1: all core graphs through order four, r_v in {1,2,3}, plus all order-five cores with r_v=2; total order <=16. Run python3 corona_exact_critic.py with NetworkX installed.

Source Theorem 5.11 and Example 6.16 are prior special cases, and §6.5–6.15 treats other corona products. The source's no-isolate hypothesis for the general corona upper bound explicitly excludes edgeless pendant groups. A scoped public search on 2026-12-02 found no matching general heterogeneous formula. External priority and independent review of the companion remain open; it is not an additional original-question count.
