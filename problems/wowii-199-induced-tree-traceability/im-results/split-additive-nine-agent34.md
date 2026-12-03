# Additive-nine largest-row port forests

Agent34, 2026-12-03. Author-level analytic lemma; independent review and external priority pending. This strengthens the [additive-seven theorem](split-kappa8-9-complete-agent34.md), but does not by itself settle connectivity ten or the unrestricted WOWII 199.

## Theorem

Use the row-incidence notation of the earlier [additive-five theorem](split-kappa6-complete-agent34.md): k>=8, every independent column has at least k neighbors, A is a largest row of size R<=k+1, W=I minus A, and each row has at most floor(k/2) neighbors in W. Let B be a subset of A. If every X subset B satisfies

    |N(X)| >= 2|X|,    |N(X)| >= 3|X|-9,

there is a spanning path forest on B union W union C, with all W vertices internal and at most two independent endpoints, in separate components. In particular B=A gives a Hamilton path of the split graph. If H=A minus B is common to at least 2R+1 rows, the earlier common-H insertion extends this to the entire split graph.

### 1. Initial port assignments and operations

By two-port Hall and augmentation of the triple-clone matching, take a maximum distinct-row-port assignment to B, with every base degree 2 or 3. Write D=3|B| minus its size, so D<=9 and exactly D vertices have degree two. Choose disjoint two-stars covering W avoiding the disjoint pairs of ports of degree-two base vertices, by the pair-avoiding flow lemma of the connectivity-six proof. Contract these stars and singleton rows to K. Its left degrees are 2 or 3 and right degrees at most two. A *pure cycle* is a connected component entirely of degree two on both sides; initially each contains at least two base vertices. We keep the W stars fixed throughout changes of port assignments. Each pure cycle of K expands to an actual alternating cycle whose rows are exactly its assigned ports.

The flexible-forest lemma of the connectivity-six proof handles all nonpure components, and at most two pure cycles by choosing one independent endpoint in each. We will reduce to that case, or explicitly splice pairs of cycles using cross incidences. In particular:

- An incidence from a base vertex of one pure cycle to an assigned row port of a different pure cycle splices their expanded cycles into one path with one independent and one clique endpoint: remove one edge at each cross-edge endpoint and add the cross edge. Two disjoint such pairs can be spliced independently.
- A degree-three donor a can transfer an assigned port adjacent to a base vertex b of a pure cycle to b. This makes b degree three and a degree two. The component containing the transferred port is not pure. At most one donor port is *bad*, meaning the a-side becomes a pure cycle: this requires a bridge a-r with the other two a edges in that cycle. A nonbad transfer reduces the number of pure cycles by one without creating any new pure cycle. The old remaining pure cycles retain their sizes. All these exchanges preserve the maximum total assignment size and the degree bounds.

In particular, at every maximum assignment a degree-two base sees no unassigned row port; otherwise an extra clone could be matched. Let s_i be the number of base vertices in pure cycle i, S their sum, Z=D-S the number of degree-two bases outside the pure cycles, and n=|B|-D the number of degree-three bases. If no helpful donor transfer exists, each cycle base sees at most one assigned port of each donor. If it has no cross incidence to another pure cycle, its degree is therefore at most

    2s_i + 2Z + n = |B|+D-2(S-s_i).                 (1)

The port bound remains valid after all size-preserving rotations below.

### 2. Three pure cycles

If there is a cross incidence between any two pure cycles, splice them and open the third; there are exactly two independent endpoints. If a nonbad donor transfer exists, reduce to two cycles. Assume neither.

By (1) at a smallest cycle, 2(S-s_min)<=D+1<=10. With each s_i>=2, the only possibilities are S=6 (2,2,2) and S=7 (2,2,3). If S=6 then D>=7 and Z=D-6 is 1, 2, or 3. Every base in each cycle sees at least k-4-n >= D-5 of the 2Z outside degree-two ports. For each of the three cycles take the union of such accessible ports; the sum of their sizes is at least 3(D-5), which exceeds 3Z. If no outside degree-two vertex z had both of its ports accessible in total and at least two cycles accessing its ports, each of the Z pairs would contribute at most three to this sum (either only one port is accessible, or only one cycle accesses it). Contradiction. Thus such z exists. If S=7, necessarily D=9, Z=2, and each of the two size-two cycles sees all four outside degree-two ports. Again choose such z.

If z sees a row of a pure cycle, transfer a z port to a base b in a different pure cycle (possible by the two-cycle accessibility). Now z has degree one, b degree three, and the other two pure cycles remain. Use the flexible-forest lemma on nonpure components with E={z}. Open the target pure cycle at its row adjacent to z and join that row to z. This uses the z endpoint and creates one independent endpoint on the target cycle. Open the last pure cycle for the second endpoint. Concatenation via clique edges finishes.

Otherwise z has no neighbor in any pure cycle. All its neighbors are assigned ports, so at least k-2Z >= n+D-1-2Z of them are donor ports. Since D<=9 and S>=6, D-1-2Z=2S-D-1>=2. Some degree-three donor a thus has at least two ports accessible to z.

We show that this single donor suffices, using the choice of which z port to transfer. If a is outside z's original component, transfer either accessible z port to its corresponding cycle. If a is in z's component and some z edge separates a from z when deleted, transfer that port (both ports are accessible to a cycle). In either case a is now outside z's component. Transfer one of its at least two accessible nonbad ports to z. The z-component previously had degree-one z and therefore another odd-degree vertex, which is not the external a and remains odd; it cannot become pure. The a-side is nonpure by the nonbad choice. There are now only two pure cycles. Finally, if a was in z's component and no z edge separates a from z, both z edges are nonbridges (at a degree-two vertex either both are bridges or both are on a cycle). Transfer either: the newly degree-three b stays in the z-component. At most one a-port deletion separates a and z; choose another accessible port and transfer it to z. The component remains connected after reconnecting via z and contains b of degree three. Again only two pure cycles remain. The flexible-forest lemma completes this case.

### 3. Four pure cycles

Here S=8 or 9. A nonbad donor transfer reduces to the preceding case; assume none. Form the undirected cross graph of the four pure cycles, using incidences from their bases to assigned ports in another pure cycle. Each cycle has a cross neighbor: a size-s_i base needs at least

    k-n-2Z-2s_i >= D-1-2Z-2s_i

foreign ports, which is positive in all four-cycle configurations. If the cross graph has a matching of size two, splice those two pairs, using exactly two independent endpoints.

Otherwise a graph on four vertices with no isolated vertex and matching number one must be a star (pairwise intersecting edges are either a star or a triangle). Call its central cycle Q and the other three leaves. For bases u,v in different cycles, write u->v if u sees a row port assigned to v. A mutual pair u->v->u permits a two-port exchange: remove the chosen assigned edge at each base and swap their row endpoints. This joins the two expanded cycles into a single pure cycle with all their base vertices. Then there are three cycles. We may assume no mutual pair.

If D=S=8, all cycles have two bases. Every leaf base sees at least three of the four central ports; it sees a port of each central base. Every central base sees a foreign port, giving a mutual pair, contradiction.

If D=9,S=9 and Q has two bases, the leaves have sizes 2,2,3. Each small-leaf base sees all four central ports, so absence of mutual pairs forces all foreign incidences of the central bases into the size-three leaf. Each central base sees at least four of its six ports. But each big-leaf base sees at least two central ports, hence the sets of big-leaf ports accessible to the two central bases must be disjoint (otherwise their assigned leaf base sees no central port). They cannot both have size at least four in six ports. Contradiction.

The only remaining configurations are D=9,S=8, central size two, or D=S=9, central size three. In the first, every leaf base sees at least two central ports. In the second, every leaf has size two and each leaf base sees at least four central ports. In either configuration a central base u has an arc u->x into a leaf, and by absence of mutual pairs x sees both ports of every other central base. Choose v!=u in Q. It has an arc v->y into a leaf, with y!=x; then y sees both ports of u. We have a directed four-cycle u->x->v->y->u of distinct bases. Choose a port at each destination seen by its predecessor, remove the four assigned edges and reassign their row endpoints cyclically. The central cuts at u and v can each be chosen freely among their two edges.

If x,y are in different leaf cycles, cutting one edge in each leaf and two in Q produces two central path segments and two entire opened leaf paths. Every resulting cycle contains at least one central segment and at least one whole leaf path. Thus the original three cycles become at most two, each with at least two bases. The untouched fourth cycle leaves at most three pure cycles.

If x,y are in the same leaf, the four cuts produce two path segments in each of two cycles. Regard the segments as perfect matchings of the four distinct cut endpoints on each side. The cross reconnections biject the central endpoints with the leaf endpoints. Two different perfect matchings on four endpoints form one four-cycle; equal matchings give two components. We can choose the central segment matching to differ from the transported leaf matching: orient the central cycle, and choose the two cut edges to have the same or opposite directions relative to their incident bases. Same directions give two base-to-row segments; opposite directions give a base-to-base and a row-to-row segment. These are distinct matchings of the labeled endpoints, with the endpoint labels following the chosen edge at each base. Hence at least one choice makes the reconnected graph a single cycle. It contains every base of the two old cycles.

All rotations preserve distinct row assignments, maximum total size, degree two at the rotated bases, and the lower bound of two bases on each remaining pure cycle. There are now at most three pure cycles, so Section 2 or the flexible-forest lemma completes the proof.

### 4. Insertion and scope

Expand the W stars in the selected forest. Each original row has at most one selected base edge and at most one W-star edge. The forest has at most two independent endpoints in distinct components, and each path has a clique endpoint. Concatenating clique endpoints gives a Hamilton path when B=A. For H nonempty and common to >=2R+1 rows, at least 2|H|+1 of those row ports remain free; insert each H vertex between free clique endpoints in distinct components, avoiding joining the two independent-ended components, exactly as in the earlier port proof.

The new theorem is purely analytic. It uses standard Hall/flow and matroid intersection only through the earlier lemmas. No external novelty or complete-original resolution is claimed. Its purpose is to lower the large-width incidence threshold from 3|X|-7 to 3|X|-9 for the next exact connectivity frontier.
