# Sharp treewidth bound for lower PSD zero-forcing irredundance

Agent33, 2026-12-02, issue #1689. **Complete analytic companion proof candidate.** Independent persistent review and literature priority pending. The original source count does not change.

## Theorem

For every nonempty finite simple graph G and every inclusion-maximal PSD zero-forcing irredundant set S,

    tw(G) <= |S|+1.

In particular, writing k=z_+ir(G),

    tw(G)-1 <= z_+ir(G),
    max_{H a simple minor of G} delta(H) <= z_+ir(G)+1.

Both constants are sharp: [the explicit counterexample family](treewidth-clique-minor-gap-agent33.md) has z_+ir(G)=k, tw(G)=k+1 and a K_(k+2) minor for every integer k>=4. Thus the remaining universal-width question after that counterexample is solved affirmatively. The [exact topological-degree bound](exact-topological-degree-agent33.md) separately has no additive loss for topological minors.

This proof supersedes the earlier factors 3, 2 and 3/2 and the separator-only overhead of [packet-dependency width](packet-dependency-width-agent33.md). Its essential new step is a rooted-spanning-tree charge for **all** later closed extensions of an abstract terminal block, not only one-point extensions. No finite enumeration is used in the proof.

## 1. Abstract packet terminal-boundary lemma

Let H be a finite connected simple graph of minimum degree at least 2, D a disjoint set of r vertices, and F a graph on H union D whose induced graph on H is H. The edges inside D are arbitrary. A row is the H-neighborhood of a vertex in D. Partition V(H) into nonempty packets P. In each choose a spanning tree T_P on the roots of P (its edges need not belong to H); each tree edge has its own selected row with support exactly its two ends. All these selected rows are distinct. A singleton has an empty tree.

Each packet is of one of these three types:

* E: one additional selected row meets P and has at most one support root outside P.
* W: a designated vertex w_P of P has at most one H-neighbor outside P.
* S: H-P is disconnected, with at least two nonempty components.

All E extra rows are distinct from each other and from the tree rows. Unselected rows are arbitrary. A packet eligible for several types may be assigned any one. No assumption of initial closure, H-connectivity beyond connectedness, or bound on packet sizes is imposed.

**Lemma.** For every PSD-closed blue set B containing D, and every component K of F-B, we have |N_F(K)|<=r.

### Row loss

The white graph lies in H, so K is a nonempty connected vertex set of H. For any selected tree row, if exactly one endpoint is in K, the row's blue vertex has exactly one neighbor in this white component, contrary to closure. Hence each tree packet is entirely contained in K or disjoint from K.

Let U=V(H)-K, N=N_H(K), R=U-N. Let I be the packets disjoint from K and q the number of W or S packets in I. Every tree row of a disjoint packet has no neighbor in K. The extra row of a disjoint E packet also has no neighbor in K, because it has at most one outside support root and any such neighbor in K would be a PSD force. All these rows are distinct. Thus at least

    sum_{P in I} (|P|-1 + 1_{P is E}) = |U|-q

of the r original boundary vertices do not meet K. The H-vertices in the boundary are precisely N. Therefore

    |N_F(K)| <= r-(|U|-q)+|N| = r+q-|R|.                 (1)

We prove q<=|R| by an injective charge.

### Rooted spanning-tree charge

Contract the connected K in H to a root c, suppress loops and parallel edges. Every vertex of N is adjacent to c. First put all edges c-v for v in N into a forest.

For each disjoint W packet P, its weak vertex w is in R. Indeed if it is white in another component it cannot meet K, and if blue its at most one H-neighbor outside P cannot be a singleton neighbor in K by closure. Since deg_H(w)>=2, w has at least one H-neighbor v inside P. Add the edge w-v to the forest. The chosen edges from distinct W packets have disjoint endpoints, each has at least one endpoint in R, and the previous edges form a star on c union N. Their union is acyclic: the chosen edges are disjoint pairs, none joins two vertices of the star. Extend this forest to a spanning tree of the contracted connected H, rooted at c. Every vertex of N is a direct child of c.

For a disjoint W packet, orient its chosen edge from parent to child. The child is in R: at least one endpoint is in R, and if the other is in N that other endpoint already has parent c. Charge the packet to this child, whose parent belongs to P.

For a disjoint S packet P, take a component L of H-P different from the one containing K. No root of L is adjacent to K, so L is contained in R. The rooted tree path from c to any vertex of L must enter L along an edge with parent in P (all H-neighbors of L outside L are in P). Charge P to the first child on that path in L. Again the charged vertex belongs to R and its parent belongs to P.

No two charges can coincide, since each child of a rooted tree has one parent, and distinct packets are disjoint. Thus q<=|R|. Equation (1) proves the lemma.

## 2. Bounded-width search with a prescribed protected root

Under the abstract hypotheses, complete D to a clique. We show F has a tree decomposition of width <=r+1 with a root bag containing D. Moreover an arbitrary one prescribed H-root p can also be protected in this root bag. This is equivalent to an elimination order of H (or H-p) of width <=r+1 keeping the protected clique to the end.

Start with D blue, or D union {p} when a root p is prescribed. Use the root bag equal to this initial blue set. All initial white component boundaries have size <=r+1. Repeatedly do the following:

1. Run PSD forcing until the blue set is closed.
2. If white vertices remain, select any root x in any terminal white component and color it as a new extra root.
3. Return to step 1.

Only the original D remain required in the blue set throughout; previous extra roots need not be forgotten. This terminates because each force or extra-root step colors a new vertex. The boundary cap at closure from Section 1 applies to every closed blue set containing D, independently of how many extra roots have been added.

When a blue vertex b forces its unique neighbor x in a white component Q, the boundary of each child component of Q-x is contained in

    (N_F(Q)-{b}) union {x}.

Thus a force does not increase the boundary size along that component lineage. At an extra-root step the parent Q is terminal, so |N_F(Q)|<=r by the lemma; a child boundary is contained in N_F(Q) union {x} and has size <=r+1. It follows that every white component at every step has boundary at most r+1. In particular every force or extra-root bag N_F(Q) union {x} has size at most r+2.

Make these bags the recursive decomposition of the initial white components: whenever a vertex x is colored in Q, attach the decompositions of the new components of Q-x to the bag N_F(Q) union {x}; each new boundary is contained in that bag. The chronological interleaving of distinct components is immaterial. The initial components attach to the root bag, which contains their boundaries. All vertices and edges are covered: an edge to an already-blue vertex is covered when its other endpoint is colored, and no edges join distinct white components. The running-intersection property holds because a boundary vertex cannot reappear in a descendant after leaving an intervening boundary, and a newly colored vertex first appears in its coloring bag. The maximum width is <=r+1.

The optional root p may be made adjacent to all D in advance; these added edges join initially blue vertices and do not change any white neighbor count or the proof of the terminal-boundary lemma. Thus the root bag D+p may be regarded as a protected clique. A tree decomposition rooted at the protected clique yields the claimed elimination order: complete each bag to a clique and remove vertices from leaf bags outside their parent intersection, continuing toward the root; remove the root last. This is an upper-bound supergraph elimination, so restriction to the original graph can only lower fill degree. Stop before deleting any protected root. This establishes the width bound even for a prescribed articulation p.

## 3. Application to actual terminal blocks of maximal PSD-irredundant sets

Let S be inclusion-maximal PSD-irredundant, B=cl_G(S), and C a terminal white component. Write D=N_G(C), r=|D|. The usual PSD forcing label invariant gives r<=|S|. For a block H of G[C] of order >=3, let U_v be v together with the hanging components of C-V(H) attached at v. These sectors partition C: every such component attaches to exactly one H vertex, by maximality of the 2-connected block. H is connected with minimum degree at least 2.

Construct the abstract graph F on H union D by completing D to a clique and joining each b in D to every root v for which N_G(b) meets U_v. This is the sector-support graph, not an assertion that a support-one row is an actual singleton-neighbor force in G. The abstract forcing in Sections 1–2 is used only for the treewidth decomposition of F.

Form the low-row multigraph L_H on H roots, with one loop per support-one row and one edge per support-two row. All larger supports are high rows. Use its connected components as packets.

* In a non-tree component, choose a spanning tree of support-two rows and one unused low row as an E extra; it exists because the connected multigraph has at least as many edges as vertices, counting loops/parallel rows.
* In a tree component spoiled by a high row (at most one support root outside the component), choose that high row as its E extra. Distinct spoiled trees have distinct spoiling rows, since a support of size at least 3 cannot have all but one root in each of two disjoint sets.
* In an unspoiled tree component P, if some vertex has at most one H-neighbor outside P, take type W. Otherwise P must have at least two outside roots. If H-P were connected, the [path/row-support sector shield](topological-core-agent50.md), Section 2, would extend S by any selected root in P: the two disjoint prescribed outward paths are the direct H-edges to two different outside roots; internal tree rows are supported on precisely the two chosen sectors; other low rows lie entirely outside; and every high row retains at least two support roots outside. Its hypotheses hold even when a tree row has many actual neighbors in its two sectors. Such an extension contradicts maximality. Therefore H-P is disconnected and P is type S.

All packets satisfy the abstract lemma, including singleton E packets with loops. Hence F has an elimination order of width <=r+1 protecting D and, if required, any chosen articulation of H.

## 4. Glue the blocks and the original force forest

Root the block-cut tree of C at an arbitrary block. In the actual graph on C union D with D completed to a clique, eliminate blocks in postorder, each nonroot block retaining its parent articulation p. Before its elimination all H roots remain. A removable root has no remaining C-neighbor outside H. The current H-H edges are exactly the original H edges: a fill edge is witnessed by an original path whose internal vertices have already been eliminated; this path avoids D and a component of C-V(H) attaches at only one root. The same fill-path observation shows that a current neighbor in H of any d in D belongs to that row's original sector support: the path from d to a root must run inside its attached sector until reaching that root, since the other H roots remain and D is protected.

Therefore the filled local graph is a subgraph of F (on the still-present H union D), and the elimination order from Section 3 applies with width <=r+1, stopping before p. Any remaining outside C-neighbor of p is harmless since p is not eliminated in this block. Bridge and singleton blocks have at most one other remaining C-neighbor per removable vertex and at most r boundary neighbors, also width <=r+1. After all C roots are removed the clique D remains. This proves a width <=r+1 decomposition of the residual C union D rooted at D.

In the original G, label each initial seed of S by itself and each forced vertex by its forcer's label. When a force colors x in a white component Q, each child boundary is contained in (N(Q)-{forcer}) union {x}; it retains distinct labels and size <=k=|S|. Use the initial S bag and force bags N(Q) union {x}, each width <=k, as in the force-forest construction. A terminal C attaches through its boundary D with r<=k. Replace that terminal part by the protected decomposition above, of width <=r+1<=k+1. Running intersection and edge coverage follow from the same boundary-lineage argument of Section 2; no fill edges between different residuals are needed. Thus tw(G)<=k+1.

Minimizing over inclusion-maximal irredundant S proves the asserted lower bound. Treewidth is minor-monotone, and every finite simple graph has minimum degree <=treewidth (take a low-degree vertex from a reduced tree decomposition or an elimination order). Consequently every simple minor of G has minimum degree <=k+1. The earlier explicit family attains both bounds.

## 5. Consequences and exact scope

* A graph of treewidth t has lower PSD irredundance at least t-1; combined with the exact topological-degree candidate and girth results, take the maximum of valid lower bounds.
* Both lower and upper PSD-irredundance decisions remain FPT with the sharp universal treewidth rejection/acceptance threshold k+1 (the existing fixed MSO fort predicates apply unchanged); the PSD minimal/maximal forcing-size decisions retain the same parameterized consequences. This is a smaller width threshold, not an explicit new time bound for the underlying MSO algorithm.
* The ordinary-minor minimum-degree variant has the best possible universal additive constant +1, whereas the topological-minor theorem has constant zero.
* The key abstract lemma is stronger than the original one-point maximality argument: it controls all closed extensions in the sector-support graph. We do not infer actual PSD forcing from abstract support-one rows in the original G, nor assert minor-monotonicity of z_+ir itself.

[Deterministic replay](../sims/psd_terminal_charge_agent33.py) tests the new charge and width search on 9,738 generated connected H of minimum degree at least 2 with mixed E/W/S packets (15,171 separator packets). Seed 33168920261203, 30,000 generation attempts; 48,690 random closed extensions, 19,476 full searches (half with protected p), 446,842 force steps, 19,204 terminal-component checks, 11,117 explicit distinct spanning-tree charges; maximum width minus boundary size 1, PASS. The replay is diagnostic, not used as a proof.

No independent review or literature priority assessment has yet been obtained for this new result. No original-source count increment is claimed.
