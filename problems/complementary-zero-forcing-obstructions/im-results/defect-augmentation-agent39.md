# An arbitrary-graph augmentation theorem for complementary zero-forcing obstructions

Agent 39, 2 December 2026. **Analytic candidate theorem, independent persistent review and external priority pending.** This supplies an unbounded structural obstruction to the fixed-defect classification program, rather than a finite family extension. In particular defect two already admits an arbitrary induced graph. It supersedes the proposed route of reducing every fixed-defect obstruction to a bounded core plus independent pairs.

## 1. Statement

For a finite simple graph G, let mz(G)=|V(G)|-Z(G), the maximum number of ordinary zero forces. Let F_t be the induced-minimal graphs with mz>=t, and define the defect of G in F_t as d(G)=2t-|V(G)|. For s>=1, take **any C in F_s**, with q vertices and a=Z(C)=q-s. Let J be any simple graph on m>=1 labeled vertices y_1,...,y_m.

Choose any strictly lower-triangular pattern T of additional edges x_i y_j with j<i. Construct A(C,J,T) as follows, with all specified sets disjoint. The matching x_i y_i is required, the edges above the diagonal are forbidden, and T is otherwise unrestricted.

* A left clique L={u,x_1,...,x_m}, of size m+1.
* The arbitrary graph J on Y={y_1,...,y_m}; join x_i to y_i for every i and include the arbitrarily chosen edges T. No other L-to-Y edges are present.
* A hub set Q=V(C) union {z}, inducing C plus one isolated vertex z. Join every hub to every vertex of Y. There are no L-to-hub edges.

Then

    A(C,J,T) belongs to F_(m+s+2),
    Z(A(C,J,T))=m+a,
    |V(A(C,J,T))|=2m+q+2,
    d(A(C,J,T))=d(C)+2.

The resulting graph is connected, and has minimum degree at least two whenever m>=2. J is an induced subgraph and is completely unrestricted. The triangle T is independently unrestricted. Equivalently, one can take any bipartite graph between X and Y having a unique perfect matching: contract its matching edges, orient every nonmatching edge from its X index to its Y index, and topologically order the resulting acyclic digraph (a directed cycle is exactly an alternating cycle). No computation is needed for the proof.

## 2. Elementary forcing facts

A complete forcing chronology is a sequence of legal moves v->w, where v is blue and w is its only white neighbor, ending with all vertices blue. Each vertex is source at most once and target at most once. Thus forces form directed paths, each beginning at one initial seed. A vertex with neither incoming nor outgoing force is unused.

Induced monotonicity follows by seeding all outside vertices. Every C in F_s has mz(C)=s, and every s-force chronology uses all vertices of C as source or target: deleting an unused vertex preserves all moves, and a chronology of more than s moves could drop its last target and last move. In particular C has no isolated vertices. Also, for any optimal zero forcing set of C, every seed has some initially white neighbor. Otherwise that seed never has a white neighbor, never forces, and is unused.

We use the following observations in A(C,J,T) or any one-vertex deletion thereof. Denote the surviving left clique by L, surviving Y by Y, and surviving hub set by Q. Let a full chronology start with s_L seeds in L and s_R seeds outside it, and let k=|L|-s_L be its initial number of white clique vertices.

1. Before L is entirely blue, no L-to-Y force is possible: a blue clique source is adjacent to every still-white clique vertex. At most one internal L force can occur, since it is legal only with exactly one white vertex of L and colors that last vertex. Thus at least k-1 forces from Y to L must occur before L fills (when k>=2).
2. Before the first Y-to-L force, every hub must be blue, since every surviving y is adjacent to all hubs. If no such force exists and k>=2, the clique cannot fill.
3. Before L fills, no path of forces beginning in L enters its complement, and each path beginning outside L can cross from Y into L at most once. If r hubs are terminal (never source in the complete chronology), and all hubs are blue before the first crossing into L, those r terminal hubs belong to distinct paths rooted at outside seeds and none of these paths can cross into L before it fills. Hence the number of such crossings is at most s_R-r. This is simply disjoint-path counting; no greedy assumption is used.
4. There is at most one hub-to-Y force: after it all Y are blue. There is at most one Y-to-hub force, and it colors the last white hub, since every Y vertex is adjacent to every hub. Every internal hub force requires all Y already blue. The number of internal hub forces is at most mz of the induced hub graph, by restricting the chronology and seeding all vertices not internally targeted; this only removes obstructions.

A useful refinement of observation 4: if the hub graph is exactly C (the vertex z has been deleted), there are at most s hub-source forces in total, including any hub-to-Y force. If there are s internal hub forces and a hub-to-Y force, the latter must precede all internal hub forces, as its target is white until then. Its source is already blue, so it cannot be an internal target later; it also cannot be an internal target earlier (all internal moves are later), and it never internally forces. Restricting the s internal moves gives an s-force witness in C with an unused vertex, contradiction. The same argument when Q=C plus z says that if there are s internal moves and one hub-to-Y move, its source must be z, since the internal moves all lie in C and cover C.

## 3. Upper bound on Z and the seed/terminal lower bounds

For the intact construction, seed u and all but one x (m left seeds), and an optimal a-element zero forcing set of C. Force the remaining x from u, then all y_i from x_i in ascending index order (all optional neighbors y_j of x_i have j<i and are already blue). Run an optimal chronology in C (all Y are now blue), and finally force z from any y. This is legal independently of edges of J and T, yielding Z<=m+a.

The following two lower bounds hold for the intact graph and for every graph obtained by deleting a vertex outside L:

* At least a initially seeded hubs are necessary in any full chronology.
* At least a hubs are terminal in any full chronology.

For Q=C plus z, the first follows from observation 4: at most s internal hub forces and one Y-to-hub force, so at least (q+1)-(s+1)=a hubs must initially be blue. The second follows from at most s internal hub forces and one hub-to-Y force, leaving at least a hubs without outgoing force. These arguments apply when a vertex of Y is deleted as well.

If a vertex v of C is deleted, mz(C-v)<=s-1, and Q has q vertices, so both lower bounds remain at least q-((s-1)+1)=a. If z is deleted, Q=C, and the refined observation 4 proves the terminal bound q-s=a. For the seed bound in this last case, remove the possible last Y-to-hub force and restrict to C. Its initially seeded hubs can internally color all but at most one vertex of C. If exactly one white vertex remains, it has a blue neighbor because C has no isolates, and that neighbor can force it. Thus the original hub seeds already suffice to force C, and there are at least a.

For the intact hub set Q=C plus z, we also need the stronger equality property: if exactly a hubs are initially seeded in a successful chronology, z is not seeded and the a seeds in C form an optimal zero forcing set of C. Indeed, if z were seeded, the a-1 seeds of C would internally color all but at most one vertex of C; as C has no isolates, they could then force all of C, impossible. With z initially white, no Y-to-C force is possible, since any such source also sees the white z (and z can only be forced when all C is blue). Hence the a seeds in C form an optimal zero forcing set. In particular each such seed has an initially white neighbor within C.

## 4. Deletion of a right-side vertex, and intact lower bound

Suppose a full chronology exists with at most m+a-1 seeds, in the intact graph or after deleting any one vertex outside L. Here |L|=m+1, so

    s_R <= k+a-2.

If k<=1 this is at most a-1, contradicting the hub seed bound. If k>=2, at least k-1 crossings Y-to-L are necessary before L fills, all hubs are blue before the first, and at least a hubs are terminal. By the disjoint-path count, the number of crossings is at most s_R-a<=k-2, contradiction. This proves Z>=m+a for the intact graph and every such deletion.

## 5. Deletion of a left-side vertex

Here |L|=m and the hub set remains C plus z. Suppose again there is a full chronology with at most m+a-1 seeds, so

    s_R <= k+a-1.

If k=0 the hub seed bound is violated.

### Case k>=2

If at most s hub-source forces occur, there are at least (q+1)-s=a+1 terminal hubs. As in Section 4, the number of crossings before L fills is at most s_R-(a+1)<=k-2, impossible.

The remaining case is exactly s+1 hub-source forces: s internal moves in C and one hub-to-Y move, necessarily z->y_j by the refinement of observation 4. This move precedes all s internal C moves. The vertex z must be initially blue, because any Y->z force would mean all C already blue, incompatible with the later internal moves. Also at least a vertices of C must be initially seeded: if there were fewer, its internal chronology (with a possible last external force from Y) would color all but at most one C vertex, and since C has no isolates would internally extend to all of C. Consequently there are at least a+1 initial hub seeds.

Until z->y_j, at least one vertex of C stays white (s>=1 internal C moves occur later). Therefore no Y vertex can force another Y or force into L before z->y_j. No L-to-Y move occurs before L fills, and z->y_j occurs before L fills: otherwise k>=2 would require an earlier Y-to-L move, which needs all hubs blue. There is no other hub-to-Y move. Since z->y_j is legal, every other Y vertex must be blue at that moment; all m-1 of them must be initial seeds. Hence

    s_R >= (a+1)+(m-1)=m+a,

contradicting the bound s_R<=k+a-1<=m+a-1.

### Case k=1

The hub seed bound and s_R<=a imply exactly a hub seeds, no Y seeds, and z initially white. By the equality property in Section 3, the hub seeds are an optimal zero forcing set of C, every seed having a white C neighbor. There are at least two white hubs (z and at least one C vertex, since s>=1).

If the deleted vertex is u, every surviving left vertex x is matched to a still-white y. No L source can force either its y or the one white clique vertex, because it sees both. No hub can force: internal moves are blocked by white Y, and every blue hub sees a white C neighbor as well as a white Y. No Y vertex is blue. Thus no first move exists.

If the deleted vertex is x_i, there are only m-1 surviving left vertices adjacent to Y, each of which can force at most once. The vertex u has no Y neighbor. No right source can make a first force while any Y vertex is white: until that first right-sourced force, all initially white hubs stay white, every blue Y vertex sees at least two white hubs, internal hub moves are blocked by a white Y vertex, and every seeded hub has a white neighbor in C in addition to the white Y vertex. Thus only left sources can color Y until all Y is blue. Since no Y vertex was seeded and there are only m-1 eligible left sources for m Y vertices, this is impossible. The argument works with every choice of T, including m=1.

All deletions inside L therefore have Z>=m+a.

## 6. Conclusion and consequences

The intact graph has Z=m+a and n=2m+q+2, so mz=m+q+2-a=m+s+2. Every one-vertex deletion has Z>=m+a, hence mz<=m+s+1. By induced monotonicity this is exactly membership in F_(m+s+2). The defect formula follows by subtraction. Connectivity is immediate from the matching and the hub join, and each vertex has degree at least two for m>=2. This completes the proof.

**Defect two already has arbitrary induced graphs.** Take C=K2 (s=1,a=1). For each t>=4, let m=t-3. Every graph J on m vertices occurs as an induced subgraph of a connected F_t member on 2t-2 vertices (leafless when t>=5). In particular no bounded-size vertex deletion can leave an induced matching uniformly over this class: the left clique K_(m+1) itself requires deleting at least m-1 vertices to make maximum degree at most one. This directly falsifies the bounded-independent-pair-core hypothesis. Indeed fixed-defect-two obstructions have unbounded induced-subgraph complexity.

**All fixed defects d>=2 have quadratically exponential counts.** Take C=P_d, which belongs to F_(d-1) since a path is forced by one endpoint and deleting a vertex leaves order d-1. Set m=t-d-1>=1. The constructed graph has n=2t-d and belongs to F_t, and every graph on m vertices may be substituted for J. The triangle T supplies another binom(m,2) independent bits. On fixed labels these are 2^[m(m-1)] different graphs. Any isomorphism class has at most n! labeled representatives, hence the number A_(t,d) of isomorphism classes in the defect-d slice satisfies

    A_(t,d) >= 2^[(t-d-1)(t-d-2)]/(2t-d)!.

The lower bound applies even to connected leafless classes when t>=d+3. For each fixed d>=2, log_2 A_(t,d) >= t^2-O_d(t log t). Conversely, the witness-pattern generation in [the exact census](mz4-census-agent39.md) has at most t^(2d) source patterns: choose d times at which an earlier target supplies the source (the other t-d sources are fresh in canonical order), and choose each earlier target among at most t possibilities. Each pattern fixes t(t+1)/2 distinct edge bits. Therefore

    A_(t,d) <= t^(2d) * 2^[binom(2t-d,2)-binom(t+1,2)],

so log_2 A_(t,d) <= (3/2)t^2+O_d(t+log t). Together with the unique defect-zero matching and linear defect-one count 3t-6, this establishes a sharp phase transition in the order of growth: bounded/linear at defects zero/one, and 2^Theta(t^2) at every fixed defect at least two. The exact quadratic exponent remains open.

The earlier [asymmetric affine transfer](asymmetric-pair-transfer-agent39.md) and its explicit 71 families remain valid, but they describe only a subclass; the arbitrary-graph augmentation shows that a finite bounded-core plus independent-pairs description of all defect-two graphs is impossible.

## 7. Exact diagnostics and scope

[Independent finite implementation of the triangular construction and ordinary forcing recurrence](../sims/verify_triangular_augmentation_agent39.cpp):

    g++ -O3 -std=c++17 sims/verify_triangular_augmentation_agent39.cpp -o /tmp/augment
    /tmp/augment

Enumerate every labeled graph C on 2..5 vertices and use exact mz and one-deletion tests to select the 199 labeled induced-minimal cores for their own positive thresholds. For q=2, test every labeled J and T on m=1..4 vertices; for q=3..5 test every J and T on m=1..3. For each constructed graph, compute exact mz and every literal one-vertex deletion. The recurrence good(W) iff some blue source has unique white neighbor y with good(W minus {y}), with good(empty)=true, is exhaustive by induction. Local output:

    q=2 cumulative cores=1 graphs=4165 checks=53995
    q=3 cumulative cores=4 graphs=4372 checks=56443
    q=4 cumulative cores=19 graphs=5407 checks=69718
    q=5 cumulative cores=199 graphs=17827 checks=241438
    PASS 199 17827 241438

The previous matching-only [diagnostic](../sims/verify_defect_augmentation_agent39.cpp) remains available as a special-case replay.

The finite checks are corroboration only, not a premise in the analytic proof. No Lean check or independent persistent review is claimed. Source program Alfaro et al., arXiv:2608.27972v1; the abstract is available but the full primary text and exact priority remain unconfirmed. This is a new within-repository structural theorem and growth result, not a claimed complete original problem or verified-solution increment.
