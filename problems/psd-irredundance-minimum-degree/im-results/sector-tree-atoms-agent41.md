# Tree-of-sectors shielding and a three-halves treewidth bound

Agent41, issue #1689, 2026-12-02. Analytic companion theorem; independent review and literature priority pending. The original Q3.22 solution count is unchanged.

## Statements

Let G be a finite nonempty simple graph and S an inclusion-maximal PSD zero-forcing irredundant set, of size k. Write B=cl_+(S). For a component C of G-B let D=N(C), r=|D|. Let H be a block of C of order h>=3. Its sector U_v, v in V(H), consists of v and all hanging parts of C attached to H through v. These sectors partition C. For b in D put R_b=N(b) intersect C; each row has at least two vertices because B is closed.

**Theorem.** tw(G) <= min(2k, floor((3k+5)/2)). In particular, with k=z_+ir(G), this improves the earlier 3k-1 bound of Agent50 and the 2k bound in [boundary-sparse elimination](sector-elimination-agent41.md); the improvement over 2k is strict for k>=6. More specifically:

1. There is a tree-of-sectors shielding criterion, allowing arbitrary hanging parts within selected sectors, not just individual roots.
2. Every 3-connected torso X of the 2-cut decomposition of H has |X|<=h-p<=floor(3r/2), where p is the number of unspoiled two-root components of the cross-sector low-row multigraph defined below. Every clique block has h<=r+1.
3. With D completed to a clique, the residual can be eliminated, preserving D, at width <=min(2r,floor((3r+5)/2)) for r>=2. Combine with the force-forest decomposition to get the global theorem. Singleton and bridge blocks are harmless.

The proofs are all-order and constructive. The replays are diagnostics, not finite-enumeration inference.

## 1. Tree-of-sectors shield

Fix a nonempty P subset of V(H). Suppose H-P is nonempty and connected and every v in P has at least two H-neighbors outside P. Put U=union of U_v for v in P, R=C-U; R is connected. Suppose the rows of size exactly two with endpoints in distinct selected sectors give exactly one row per edge of a tree on P, and **every other row has at least two neighbors in R**. (The singleton tree is permitted.) Then for every T subset B and x in P,

    cl_+(T union {x}) - U = cl_+(T).

Consequently S+x is irredundant: apply the identity with T=S-s for each old seed s; x is outside cl_+(S) and therefore itself has a private fort. This contradicts maximality.

Proof. Put A=cl_+(T) subset B. Monotonicity and idempotence reduce the computation to starting with A+x. A is closed. Let W be the component of G-A containing C. All new forces are confined to W (the other initially white components do not change). Until a first force into R or W-C, track the white component Q containing R. It can only shrink. Call a selected sector touched when a vertex in it has turned blue. A pristine selected sector is wholly white and lies in Q, since its root has neighbors in R and the sector is connected. A vertex newly colored in a detached white component cannot have neighbors in Q later, since white components only refine.

Maintain two invariants:
* The touched roots form a connected subtree of the given tree, and every internal tree edge has already been used by its associated blue boundary vertex to force the first blue vertex of one of its endpoint sectors in Q.
* Each touched sector has at most one newly blue vertex adjacent to Q.

Initially both hold (x is a root). For every component K of W-C choose an edge from K to C, at a vertex b in K. Such an edge exists by connectivity of W. If b is not a tree row it has two neighbors in R. Otherwise b is still white, so its tree edge cannot be internal to the touched subtree: such edges have already been used by their blue boundary vertices. Thus a pristine sector supplies a neighbor in Q. In both cases K lies in Q. Therefore all of W-C remains in Q.

An old blue vertex outside D has no C-neighbor and its white neighbors in Q are exactly its original neighbors in W-C. A was closed, so it cannot force there. An old blue vertex in D with a non-tree row has >=2 neighbors in R. A blue boundary vertex b for a tree edge with both endpoints touched has already forced into Q, and has no neighbor in Q now (it had exactly one when it forced). If the edge has both endpoints pristine, both row endpoints lie in Q. The only possible tree-row force into Q therefore enters a pristine sector adjacent in the tree to a touched one, creating the next touched root and using exactly the new internal edge. In particular no tree row forces outside U in Q.

Consider a newly blue sector vertex y adjacent to Q. If its root v is blue, v has two neighbors in R, hence uniqueness makes y=v; it cannot force in Q. If v is white, take a path within U_v from y to v and its last blue vertex. The subsequent white suffix belongs to Q, so uniqueness implies that the last blue vertex is y. It has a white neighbor in Q within its sector, and thus any force by y into Q must stay in that sector. A force by y into Q replaces its unique white neighbor by blue, leaving at most one Q-adjacent blue vertex in its sector. All other sectors retain the same invariant or lose adjacencies to Q. A force in a detached component cannot touch a pristine sector and produces no new vertex adjacent to Q; W-C and R are not detached. All possible forces therefore preserve both invariants and remain in U. The first forbidden force does not exist. This proves the claimed identity. QED.

The earlier root-only packet criterion (Agent45) follows with singleton sectors. The argument here is not restricted to the induced graph on H, nor does it assume the chosen roots are the only vertices colored inside their sectors.

## 2. Counting unspoiled components

A row b spoils root v when |R_b-U_v|<=1. By the singleton sector shield (equivalently the static fort replacement of Agent50), every root must be spoiled. Each spoiling row meets at most two sectors and spoils at most two. Let s be the number of spoiling rows.

Define L on V(H), allowing parallel edges: a row of size two with endpoints in distinct sectors is one edge. Let t be the number of edges. A tree component P of L (including isolated roots) is unspoiled when all nonedge rows have at least two neighbors outside its union of sectors. Other edge rows of L are wholly in other components, so they cannot spoil P. Each nonedge row can spoil at most one tree component: a nonedge row of size two has both endpoints in one sector; a row of size >=3 cannot have all but one endpoint in each of two disjoint unions. There are at least h-t tree components, so the number q of unspoiled tree components satisfies q>=h-r.

By the shield of Section 1 no unspoiled component is a singleton. Let p count those of size two, and let v_u be the total number of roots in all unspoiled components. Then

    h >= v_u >= 3q-p,   p >= 2h-3r.

Each unspoiled component must fail at least one of the two graph hypotheses on H-P. In particular an unspoiled pair {u,v} either separates H or contains a degree-two root adjacent to its partner (H is 2-connected). If H is c-connected, c>=2, every nonempty P of size <=c-1 meets the graph hypotheses, so v_u>=cq and (c-1)h<=cr. For a clique H, if h>=r+2 then q>=2. Choose a smallest unspoiled component; its complement has >=2 roots and all its vertices have >=2 H-neighbors outside, impossible. Thus clique blocks have h<=r+1.

The edges internal to unspoiled tree components are v_u-q distinct spoiling rows, each supported only on that component. Every other root must be spoiled by other rows, at least (h-v_u)/2 of them. Therefore

    s >= v_u-q+(h-v_u)/2 >= (h+q-p)/2 >= h-r/2-p/2.   (1)

This estimates both the number of residual roots and the number of sparse rows available for elimination.

## 3. Decomposition into 3-connected torsos; pair charge

Recursively split each 2-connected H along a separating pair {a,b}; for each component K of H-{a,b} take H[K union {a,b}] completed by the edge ab, and recurse. These pieces are 2-connected: each component attaches to both a,b; deletion of any one vertex leaves connectivity via the edge ab and the original 2-connectivity. When no such pair exists, stop at a triangle or a 3-connected graph. Join the child decomposition trees at bags containing the separator edge (a star suffices). Inductively obtain a tree decomposition with adhesion exactly two inside the block. Each artificial edge in a current graph has an original H path with interior outside the current vertex set: when splitting, ab has a path through a different component, and old artificial edges on that path can be replaced by their witnessing paths. Remove repetitions from the resulting walk. Thus the natural torso on a final bag X (real H[X] edges plus one edge for the two attachments of each outside component) contains the final graph.

Every component K of H-X has exactly two distinct neighbors in X. Indeed it lies in one branch of the bag tree at X, whose adhesion has size two; 2-connectivity excludes a singleton attachment. For |X|>=4 the natural torso is 3-connected. A degree-two root of H cannot belong to X: its torso degree is at most its H-degree, since each outside neighbor contributes to at most one virtual edge.

We prove |H-X|>=p. First take an unspoiled pair P contained in X. Neither endpoint has degree two in H, so P separates H. As the natural torso minus P is connected, paths between all other X vertices can be lifted to H-P. An omitted component of H-P is therefore disjoint from X, and is a component K_P of H-X with attachment set P. Choose one such K_P for each full pair. They are distinct.

The following restriction on pairs with omitted roots is essential. If y in K, a component of H-X, belongs to an unspoiled pair {y,z}, then z belongs to K or to its two attachments. Otherwise:
* If z belongs to a different outside component, delete at most two virtual edges from the natural torso, those of the two affected components. It remains connected by 3-edge-connectivity. Lift its paths avoiding y,z. Every remaining part of an affected component attaches to X, since deleting just its one affected vertex cannot disconnect H.
* If z is in X but is not an attachment of K, the torso minus z is 2-connected. Delete at most the virtual edge of K; it remains connected. Lift paths avoiding y,z. The remaining parts of K attach to surviving X by connectivity of H-y; every other outside component has a surviving attachment.

Both cases show H-{y,z} connected. Also y,z are nonadjacent in H, so each has at least two neighbors outside the pair. Section 1 forbids an unspoiled pair of this kind. This proves the restriction.

Since K_P attaches only to the full pair P and unspoiled pairs are disjoint, every unspoiled pair meeting K_P is entirely inside K_P (unless it is P itself, which does not meet it). If m=|K_P|>=1, the full pair and the internal pairs can be charged injectively to at most 1+floor(m/2)<=m vertices of K_P. Every remaining non-full pair has an omitted vertex outside the chosen K_P's, distinct from all others. This charges all p pairs to distinct omitted roots, proving

    n=|X| <= h-p <= min(h,3r-h) <= floor(3r/2).   (2)

The charge inequality can be tight as an abstract packet-obstructed example: take a clique on 2m roots a_i,b_i, attach a private three-edge ear a_i-x_i-y_i-b_i to each pair, and let rows be the disjoint pairs {a_i,b_i},{x_i,y_i}. Then h=4m, r=p=2m and the clique torso has n=2m=h-p. This is not claimed to be an actual maximal PSD-irredundant witness.

## 4. Protected-boundary elimination

Join the block-cut decomposition of C with the above bag decomposition inside each nontrivial block. Its adhesions have size <=2; bridge bags have two vertices. Complete every bag and D to cliques, and eliminate C bags in postorder, each time keeping the parent adhesion A of size a<=2. At the start of a bag X all its n vertices remain; a vertex of X-A has no remaining C-neighbor outside X. These standard tree-decomposition facts follow by connectedness of the bags containing each vertex and the fill-path characterization: a fill edge has a path with internal vertices already eliminated. Width in this supergraph bounds width in the original protected-boundary graph.

Consider a large atom X in H. For each of its s spoiling rows, its original sector support has size <=2. If a supported root belongs to X then paths from that sector to X can first reach only that root (all of X still remains). If the root lies outside X, paths avoiding X internally can first reach at most the two attachments of the relevant branch at X. This is true after completing bags to cliques because all branches still meet X only through their adhesions; hanging parts of C do not cross H sectors. Consequently a spoiling row has at most four neighbors in X at its start and at most 2+e_b, where e_b is the number of its supported roots outside X. Let E=sum e_b over spoiling rows. Each root in X was spoiled, so the total of support incidences outside X satisfies

    E <= 2s-n.

Treat all r-s nonspoiling rows as active from the start. A spoiling row becomes active when a neighboring vertex of X is eliminated. Before activation its support on the remaining X cannot grow: a fill step adding an adjacency to the row would first require an eliminated neighbor. At each step choose a removable vertex of minimum incidence d to unactivated spoiling rows. Let q0 be the number of remaining X vertices (including A), t0=q0-a the number removable, u the number of unactivated rows. Put F=q0+r-u. The chosen vertex has at most F+d-1 neighbors and the new F is exactly F+d-1. Thus d<=1 steps cannot increase the maximum of width and F. Initially, by (1),(2),

    F=n+r-s <= (h-p)+r-(h-r/2-p/2) <= 3r/2.

For a high step d>=2, every removable vertex has incidence >=d; the unactivated rows satisfy

    u>=d,   4u>=t0*d,   2u+E>=t0*d.

For t0>=4 these give t0+d-u<=t0/2+2 (use d>=2 and t0>=4) and t0+d-u<=2+E/2 (use (t0-2)(d-2)>=0). Hence

    F+d-1 <= r+a+1+floor(min(t0,E)/2)
           <= r+a+1+floor((2s-a)/4)
           <= floor((3r+5)/2),

where min(t0,E)<= (n-a+2s-n)/2 and a<=2, s<=r. If t0<=3, then u>=d gives F+d-1<=r+a+t0-1<=r+4, at most floor((3r+5)/2) for r>=3. Triangle/bridge/singleton bags have width <=r+2. The earlier sector elimination lemma supplies 2r for all r>=2 and handles small r when stronger. This proves the protected residual width bound.

## 5. Global consequences

The force-forest decomposition in [boundary-sparse elimination](sector-elimination-agent41.md) gives bags of width <=k before terminal residuals: every current white component has boundary vertices with distinct initial seed labels, and its next force replaces a single label. Terminal residuals attach through their boundary D, with r<=k. The protected-boundary decompositions of Section 4 contain the clique D and therefore glue to those bags. No residual with r=1 exists for maximal S (Agent27); even without using this fact, the earlier 2k argument handles small residuals. The asserted bound follows. If S already forces G, the force-forest decomposition alone has width <=k.

Both lower and upper PSD-irredundance decision problems remain FPT in solution size with the improved treewidth threshold (use the same bounded-treewidth MSO formulations). In particular tw(G)<=floor((3k+5)/2) implies k>=(2tw(G)-5)/3, improving the exponential girth lower bounds derived from Chandran–Subramanian. The exact universal factor and whether tw(G)<=z_+ir(G) remain open here.

## 6. Replays and provenance

* [Exact sector shield checks](../sims/sector_tree_shield_agent41.py), seed 418901: 1,000 planted instances, 935 with non-singleton selected sectors, 59,075 closure equalities, 32,565 nontrivial packets PASS. The script also searches for a cyclic-row obstruction, which is not part of the proof.
* [Exact atom and fill checks](../sims/sector_atoms_agent41.py), seed 418902, --trials 100: 100 random packet-obstructed examples plus 16 abstract tight pair-charge examples, 2,240 atoms, 565 unspoiled pairs, 116 large atoms and 2,278 high-incidence steps PASS. Singleton-sector synthetic examples test the decomposition/charge/fill machinery; the all-order sector proof handles arbitrary hanging parts.
* Dependencies: Agent45 root-only packet theorem and Agent50 sector bound (independently reconstructed in the earlier Agent41 proof); this manuscript gives the new sector generalization, pair charge, and incidence-budget argument. It does not rely on any unsupported claimed counterexample. No independent review or novelty/count promotion is asserted.
