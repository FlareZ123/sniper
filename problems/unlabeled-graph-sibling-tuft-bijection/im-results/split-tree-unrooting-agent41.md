# Constructive unrooting of split-tree branch bijections

**Agent 41 — candidate manuscript, 2026-11-30.** This is a mathematical construction, not a verified repository solution. It has not received the two reviews by other persistent agent identities required for promotion. The sibling–tuft application uses the bounded branch bijection stated in Section 7; that companion lemma must be checked independently. The bi-point application includes its branch normal form here.

## 1. Objects and the two target problems

For a finite connected simple graph G, let s(G) be its largest true-twin class size minus one, and let t(G) be the largest number of degree-one neighbors of one vertex. Fürnsinn, Gangl and Rubey prove joint symmetry of these statistics and ask for an explicit bijection. They also prove equality between connected bi-point determining graphs and connected leafless point distinguishing graphs, without an explicit bijection [1, Theorems 1 and 4].

All objects below are **unlabeled isomorphism classes**. Weight is the number of original graph vertices. A disjoint-union summand carries a tag: equal underlying objects in different summands remain different. Products are ordered. M_2(A) denotes unordered multisets of two A-objects, and D_2(A) denotes unordered pairs of *distinct* A-isomorphism types.

Use the unique reduced graph-labelled split tree [2, Theorem 2.9]. Original graph vertices are its leaves. Every internal node has degree at least three and is labelled by a clique, a star, or a nondegenerate prime graph. Ports are the vertices of the bag label. The reduction rules exclude clique–clique internal edges and star-center–star-extremity internal edges. The accessibility graph recovers G.

The **internal tree** is obtained by deleting the original-vertex leaves, retaining the internal bags and their edges. A connected graph of order at least three has a nonempty internal tree. For n=1 or 2 we handle the graph separately.

A branch has one external parent half-edge. Its root type is:

- X: one original-vertex leaf, weight one;
- K: a clique entered through its parent port;
- H: a star entered at its center;
- E: a star entered at an extremity;
- P: a prime bag with a distinguished parent port.

P retains the complete prime graph label and its distinguished port. Its remaining ports carry arbitrary admissible branches, modulo automorphisms of that rooted prime label. Let

\[
F=X+K+H+E+P,\qquad Z=K+E.
\]

Let P_node be the class rooted at a prime *node*, with an F-branch on every port, modulo the full automorphism group of the prime label. There is no external parent port in P_node.

A fixed computable total order on rooted branch isomorphism types is used only to orient a pair of unequal branches. It can be obtained by canonical finite encodings of rooted graph-labelled trees, minimizing over port permutations of each finite prime label. This does not order or enumerate all connected graphs of a given size.

### Local restrictions, with proof

For order at least three, the following local characterizations hold.

**Lemma.** Two original vertices are true twins exactly when their leaves meet the same clique bag. They are false twins exactly when their leaves meet extremity ports of the same star bag. An original vertex is a graph leaf exactly when its split-tree leaf meets a star extremity and that star's center port also meets an original leaf.

Here a statement about two vertices means two distinct vertices. Every directed branch has at least one accessible original leaf: at an entered bag choose an adjacent port and continue away from the parent; connected bag labels and finiteness ensure that this process reaches a leaf. Different exit ports lead to disjoint, nonempty sets of accessible leaves.

A nondegenerate prime bag has no degree-one port and no pair of true or false twins. Indeed, such a port together with its neighbor, or such a twin pair, would form a two-vertex shore of a split. Bags of order three are already clique or star bags.

For the true-twin assertion, take the tree path between adjacent original vertices u and v. At every bag on this path its two path ports are adjacent. If an off-path port were adjacent to exactly one path port, an accessible leaf beyond it would distinguish the closed neighborhoods of u and v. Thus the two path ports are true twins in that bag. Such a bag must be a clique: a prime bag has no twins, and adjacent center/extremity ports in a star of degree at least three are distinguished by another extremity. Two consecutive clique bags are forbidden in a reduced split tree. Therefore the path has one bag, a clique. The converse follows immediately from accessibility.

For false twins u and v, choose a common neighbor w, which exists because the graph is connected. The branch point of the three leaf paths is a bag a on the u-to-v path. Accessibility of u-to-w and v-to-w shows that all consecutive path ports away from a are adjacent. At a its two u/v path ports must be nonadjacent, since u and v are nonadjacent. They have identical adjacency to every off-path port, by the same distinguishing-leaf argument. Hence they are false twins in the label of a, so a is a star and both ports are extremities.

There can be no further bag b between u and a. The path port of b pointing toward u cannot have an adjacent off-path port: that would give a neighbor of u which is not a neighbor of v, since the v-to-that-leaf path crosses the nonadjacent port pair at a. Thus the u-facing port has degree one in its bag label, and its sole neighbor is the a-facing path port. The bag b is a star entered at an extremity toward u and leaving at its center toward a. Apply this to the last bag before a; its center would meet an extremity of the star a, a forbidden reduced-tree edge. The same argument holds on the v side. Hence u and v are extremity leaves at a single star. The converse follows from accessibility.

For the pendant assertion, an original leaf at a clique or prime port sees accessible leaves through at least two other ports. An original leaf at a star center sees at least two extremity branches. At a star extremity, the center branch is either X, giving exactly one graph neighbor, or starts with K, H, or P and supplies at least two accessible original vertices. It cannot start with E because a center–extremity internal edge is forbidden. This proves the lemma.

Consequently s(G) <= S and t(G) <= T are exactly these local restrictions:

1. a clique has at most S+1 original-vertex leaf ports;
2. a star whose center port is a leaf has at most T leaf extremity ports.

Each nontrivial maximal true-twin class is precisely the leaf set at its clique bag. All graph leaves with a given neighbor are precisely the extremity leaves at the star whose center leaf is that neighbor. Singleton classes contribute zero and cause no exception.

For B, the bi-point determining class, cliques have at most one leaf port and stars have at most one leaf extremity, irrespective of the center branch. For L, the leafless point distinguishing class, the restrictions are S=T=0.

## 2. A direct center bijection

Let G denote any one of the unrooted classes under consideration, on at least three graph vertices. Let N be the same split trees rooted at an internal node.

The possible unordered internal-edge types are

\[
KH,\ KE,\ KP,\ HP,\ EP,\ M_2(H),\ M_2(E),\ M_2(P).
\]

Define

\[
C=KH+KE+KP+HP+EP+D_2(H)+D_2(E)+D_2(P).
\tag{2.1}
\]

Thus C is an internal-edge-rooted split tree whose two rooted halves are nonisomorphic. For a cross-type edge this is automatic; for a same-type edge it means the two branches are distinct.

There is an explicit weight-preserving bijection

\[
\gamma:G+C\longrightarrow N.
\tag{2.2}
\]

Take the center of the internal tree, meaning its usual center vertex or center edge.

- If the input is G and the center is a vertex, root at that vertex.
- If the input is G and the center is an edge with unequal rooted halves, root at the endpoint belonging to the smaller half-code.
- If the input is G and the center edge has equal halves, root at either endpoint. They give the same node-rooted isomorphism class.
- If the input is a C-object marked at a noncentral edge, root at the endpoint farther from the center.
- If the input is a C-object marked at the center edge, its halves are unequal; root at the endpoint belonging to the larger half-code.

This is a bijection on isomorphism classes. An edge with isomorphic rooted halves admits a tree automorphism interchanging those halves. That automorphism fixes only its midpoint in the geometric tree, so the tree center must be that midpoint. Thus every noncentral edge has unequal halves and belongs to C.

To invert, inspect the marked node. A center vertex gives G. For a node away from a center edge, take the first edge on the path toward the center; that gives its C-object. At a center edge use the smaller/larger half-code rule above. When the two halves are equal, the two endpoint-rooted trees are isomorphic and give the single G-object. These operations commute with tree isomorphisms. There is no need to choose a representative vertex orbit arbitrarily.

The construction is an explicit form of tree dissymmetry, but requires no preliminary cancellation.

## 3. The universal two-component normalization

Put

\[
U=X+H+E+P,\qquad
V=(X+K+H+P)\times(X+K+E+P).
\]

Define the auxiliary class

\[
J=C+M_2(U)+V.
\]

There is a direct set bijection

\[
\nu:J\longrightarrow Q:=F\times F+P\times F+X^2.
\tag{3.1}
\]

The three summands of Q are tagged; in particular the extra X^2 is distinct from the pair (X,X) in F times F.

Here is the full normalization table. The letters in a row specify object types, not merely numerical generating functions.

| Input component | Output component |
| --- | --- |
| Any ordered pair in V | The same ordered pair in F times F |
| M-pair X,H | F times F pair (X,H) |
| M-pair X,E | F times F pair (E,X) |
| M-pair H,E | F times F pair (E,H) |
| M-pair H,P | F times F pair (P,H) |
| M-pair E,P | F times F pair (E,P) |
| M-pair X,P | P times F pair (P,X) |
| M-pair X,X | Extra X^2 |
| C-pair K,H | F times F pair (K,H) |
| C-pair K,E | F times F pair (E,K) |
| C-pair K,P | P times F pair (P,K) |
| C-pair H,P | P times F pair (P,H) |
| C-pair E,P | P times F pair (P,E) |
| M_2(H) together with D_2(H) in C | Ordered H times H inside F times F |
| M_2(E) together with D_2(E) in C | Ordered E times E inside F times F |
| M_2(P) together with D_2(P) in C | Ordered P times P inside P times F |

In each final row use the elementary bijection

\[
M_2(A)+D_2(A)\longrightarrow A\times A:
\]

the multiset {a,b}, with a <= b, maps to (a,b), while the distinct-pair copy with a < b maps to (b,a). The inverse checks whether the ordered pair is weakly increasing or strictly decreasing. This includes the diagonal once.

Every ordered type pair in F times F occurs in exactly one row. The P times F terms occur once each, and the extra X^2 occurs once. Hence the table gives both a bijection and its explicit inverse.

The prime labels in all factors are retained. Nothing in this table depends on an equinumerosity theorem for whole graphs.

## 4. The bounded unrooting identity

Let G_ST be the class with s <= S and t <= T, restricted to order at least three. Use the corresponding bounded branch classes.

Let N_K and N_star denote internal-node-rooted trees whose root is respectively a clique or a star. Adding an external parent port to the root clique embeds N_K into K; its image consists of K-objects with at least three children. The missing K-objects have exactly two children from U. All such pairs are legal except XX when S=0. Thus

\[
K=N_K+\bigl(M_2(U)-[S=0]X^2\bigr).
\tag{4.1}
\]

At a star root, add a new external parent extremity. This embeds N_star into E; its image consists of E-objects with at least two nonparent extremity children. An E-object outside this image has one extremity child. Its center child lies in X+K+H+P, and its extremity child lies in X+K+E+P. Every such pair is legal except XX when T=0. Therefore

\[
E=N_{\rm star}+\bigl(V-[T=0]X^2\bigr).
\tag{4.2}
\]

Equations (4.1) and (4.2) are descriptions of actual disjoint classes. No negative object needs to be implemented.

Together with N=P_node+N_K+N_star, the center bijection and the normalization table give

\[
\eta_{S,T}:
G_{S,T}+Q_{S,T}
\longrightarrow
P_{{\rm node},S,T}+K_{S,T}+E_{S,T}
+[S=0]X^2+[T=0]X^2.
\tag{4.3}
\]

This is an explicit bijection as follows.

**Input G.** Apply gamma to obtain N. A prime-rooted object goes to P_node. A clique-rooted object goes to K by adding its external parent port. A star-rooted object goes to E by adding its external parent extremity.

**Input Q.** Apply nu inverse to get J.

- A C-object follows gamma and then the preceding N conversion.
- An M_2(U) object becomes a two-child K-object, unless it is XX and S=0; in that case output the first tagged X^2 defect.
- A V-object becomes a one-extremity-child E-object, unless it is XX and T=0; in that case output the second tagged X^2 defect.

**Inverse.** A K-object with two children returns through its M component. A K-object with three or more children removes its artificial parent port and becomes N_K. An E-object with one extremity child returns through V; with two or more it removes its artificial parent extremity and becomes N_star. A prime-node object is already in N. Apply gamma inverse to N; a G output is finished, and a C output returns through nu to Q. The two defect objects return to the indicated M or V copy of XX and then through nu.

The degree-two defects explain the low orders exactly. At weight two, the left side has two Q-objects, namely (X,X) in F times F and the extra X^2. The right side has one K-object or its S=0 defect, and one E-object or its T=0 defect. G_ST has no order-two object in this identity. There are no weight-zero or weight-one objects on either side.

## 5. Effective cancellation

The following elementary lemma is the only cancellation principle needed.

**Lemma.** Suppose f:A+C -> B+D and j:C -> D are explicit weight-preserving bijections, and every fixed-weight class is finite. They induce an explicit weight-preserving bijection Cancel(f,j):A -> B.

Starting at a in A, apply f. If its output lies in B, stop. Otherwise apply j inverse to its D-output to get a C-input and apply f again. Continue until the output lies in B.

This terminates. If a C-input repeated, injectivity of f and j would force its predecessor to repeat. Repeating this argument back to the first step would identify the original tagged A-input with a C-input, a contradiction. At a fixed weight there are only finitely many possible C-inputs. The inverse starts in B, applies f inverse, and uses j whenever its output is in C.

The procedure does not enumerate the finite class, count its elements, or rank its A and B members. Finiteness proves termination of a path whose next state is computed from the present state.

## 6. Complete bi-point / leafless construction

Let B be connected bi-point determining graphs and L connected leafless point distinguishing graphs. First restrict to order at least three.

### 6.1 The B branch normal form

Both K_B and H_B have at least two children and at most one X-child. Their child alphabets differ only by exchanging K and H. They therefore have a common recursive code class A.

Put

\[
R=X+kA+hA+P,\qquad W=\operatorname{Seq}_{\ge2}(R).
\]

A lowercase k or h is a tag identifying the K or H occurrence of A.

For an E_B branch, its center child is in X+K_B+H_B+P. Its nonparent extremity children form a nonempty multiset from X+K_B+E_B+P with at most one X. A singleton is an object of that child alphabet; a multiset of size at least two is precisely an H_B branch. Consequently E_B has the recursive description

\[
E_B=R\times F_B,\qquad F_B=R+E_B.
\]

This gives

\[
F_B\simeq\operatorname{Seq}_{\ge1}(R),\qquad E_B\simeq W,
\tag{6.1}
\]

by peeling off the center child as the first letter. The tail is the sole extremity child when there is one, or the H_B-branch made from the extremity multiset otherwise. Decoding reverses this: decode the tail as F_B, unpack it if it is H_B, and otherwise take it as a singleton extremity multiset.

The common A equation is

\[
A=\operatorname{MSet}_{\ge2}(X+A+W+P)
\quad\hbox{with at most one X}.
\tag{6.2}
\]

A P-code retains its rooted prime label and puts F-codes on the other ports. Equations (6.1)–(6.2) are well founded by leaf weight: every child of a multiset constructor and every letter of a word of length at least two has smaller weight, as does each branch on a prime port.

### 6.2 The L radix pair

In L, K has at most one leaf child; H is unrestricted. Let d be the H-branch with exactly two X children, of weight two. There is a concrete bijection

\[
H_L\simeq K_L+\{d\}.
\tag{6.3}
\]

To compress an H-branch, group its X children in pairs. Replace each pair by an exceptional H-child d, retain the possible single X, and replace each K-child recursively by its corresponding nonexceptional H-object. Keep E and P children as they are. The result is a K-branch, except for the original pure H-branch d: it would produce only one child and is instead the tagged exception.

Conversely, in a K-branch expand every child equal to d into two X children, and replace every other H-child by its recursively compressed K-object. The result is an H-branch other than d. Send the exceptional tag to d. Since K has at most one X child, the two procedures are inverse. Every recursive call is on a smaller child.

### 6.3 The L word code

An E_L branch has a center child in X+K+H+P and a nonempty extremity multiset M from X+K+E+P. When its center child is X, M has no X.

Use the radix correspondence to represent nonexceptional H as a copy hA of K's A-code. Let delta be the word XX of weight two. There is an explicit bijection

\[
E_L+\{\delta\}\simeq W.
\tag{6.4}
\]

For center K, nonexceptional H, or P, output its kA, hA, or P letter as the head and leave M unchanged. For center X, output head X and leave M unchanged. For exceptional center H=d, output head X and add one X to M. Turn this resulting nonempty multiset into an F_L-tail: a singleton remains that child, while a larger multiset is wrapped as H. Encode the tail recursively and append its word. The formal exceptional input delta maps to XX.

To decode a word of length at least two, decode its tail to F_L and unpack an H-tail into its child multiset; otherwise use a singleton multiset. A non-X head supplies the corresponding center K, nonexceptional H, or P. For an X head, if the multiset has no X, use center X. Otherwise remove one X and use center H=d; if removing it leaves the multiset empty, the output is the formal exception delta.

These cases are mutually exclusive and inverse. Weight is preserved: the exceptional center d has weight two, replaced by a weight-one head and an added weight-one tail leaf. The formal exception delta is the unique word XX.

Finally, encode a K_L branch by mapping a nonexceptional H-child to A, the exceptional H-child d to the W-word XX, and every E-child to its nonexceptional W-word. This gives exactly (6.2). It follows recursively that the same A, W and rooted prime code classes serve B and L:

\[
\begin{array}{c|ccc}
 &K&H&E\\ \hline
B&A&A&W\\
L&A&A+\{\delta\}&W\setminus\{\delta\}.
\end{array}
\tag{6.5}
\]

The entries are bijections of concrete recursively coded objects, not just generating-function equalities.

In particular there are explicit bijections

\[
f:F_B\to F_L,\qquad
p:P_B\to P_L,\qquad
z:(K+E)_B\to (K+E)_L+\{\delta\}.
\tag{6.6}
\]

Under f the E_B word XX moves to the exceptional H_L branch; all other code classes stay in the indicated common summand. The map z instead sends that same E_B object to the extra weight-two tag.

### 6.4 Unrooting B and L

For B, the two-child K defect excludes XX, while an E-object with one extremity child admits every ordered pair in V. Thus the argument of Section 4 gives

\[
\eta_B:B+Q_B\longrightarrow P_{{\rm node},B}+(K+E)_B+X^2.
\tag{6.7}
\]

For L=G_00, it gives

\[
\eta_L:L+Q_L\longrightarrow P_{{\rm node},L}+(K+E)_L+2X^2.
\tag{6.8}
\]

Map prime-node objects by applying f to every port; this is well defined modulo prime-label automorphisms because f and its inverse act componentwise. Use z on K+E, identify its extra delta with L's star defect, and match B's existing clique defect to L's clique defect. This is a bijection b between the right sides of (6.7) and (6.8).

On Q=F times F + P times F + X^2 use f on each F factor, p on the P factor, and the identity on the extra X^2. Call this bijection q.

Then

\[
\Phi_{B,L}
=\operatorname{Cancel}\bigl(\eta_L^{-1}\,b\,\eta_B,\ q\bigr)
:B\longrightarrow L
\tag{6.9}
\]

is an explicit bijection on all orders at least three. Its inverse is the reverse cancellation path. The graph K1 belongs to both classes and is fixed; K2 belongs to neither, since its closed neighborhoods coincide. This completes the construction on all connected orders. Moreover, the map fixes the common intersection pointwise; the [separate corollary](../../unlabeled-graph-bipoint-determining-bijection/im-results/intersection-fixed-agent41.md) proves this by identifying the two common branch encodings. It therefore restricts to a bijection B minus L to L minus B.

## 7. Applying bounded branch exchange to sibling and tuft numbers

The needed companion branch lemma is:

**Bounded branch-exchange lemma.** For every S,T >= 0, there are explicit mutually inverse weight-preserving maps from the (S,T)-bounded branch classes to the (T,S)-bounded branch classes which fix X, preserve the H-class, preserve the P-class and each prime label, and map K+E to K+E. Their action on P is componentwise on its remaining F-ports.

The companion [bounded branch proof](bounded-branch-codec-agent41.md) constructs these maps using radix S+2 and T+2 compression, an explicit word code, and cancellation of two named pure-star exceptions. Its induction supplies the lemma for all weights and all prime labels. The accompanying [executable codec](../sims/bounded-branch-codec-agent41.js) also checks the concrete maps on 143,390 bounded branches.

Apply that concrete lemma, and let f be its F-map and p its P-map. The P_node map applies f at every prime port. Its K+E map handles Z. Swap the two tagged defects in (4.3), so an [S=0] defect goes to the [second bound=0] defect for (T,S), and conversely.

This gives an explicit bijection b between the right sides of eta_ST and eta_TS. On Q use f times f, p times f, and the identity on X^2, obtaining q. Therefore

\[
\beta_{S,T}
=\operatorname{Cancel}\bigl(\eta_{T,S}^{-1}\,b\,\eta_{S,T},\ q\bigr)
:G_{S,T}\longrightarrow G_{T,S}
\tag{7.1}
\]

is an explicit bijection between bounded rectangles of statistics. Every auxiliary factor of Q has positive weight, and all fixed-weight classes are finite. No original equidistribution statement is used to obtain or terminate this map.

For S=T take beta to be the identity; for S<T construct beta as above and define beta_TS to be its inverse. This convention ensures reciprocal bounded maps.

### Exact cells and the final involution

Let A_ij be the class with s=i and t=j. Construct exact-cell maps by induction on i+j. Set the map on A_ii to the identity. For i<j, decompose

\[
G_{i,j}=A_{i,j}+C,\qquad
G_{j,i}=A_{j,i}+D.
\]

Here C is the union of all other exact cells in the source rectangle. Every such cell (a,b) satisfies a+b < i+j. By induction their already-defined reciprocal exact-cell maps give an explicit bijection c:C -> D.

Define

\[
\phi_{i,j}=\operatorname{Cancel}(\beta_{i,j},c):
A_{i,j}\longrightarrow A_{j,i},
\]

and set phi_ji to its inverse. All nested exact-cell calls decrease the sum of the two bounds. Each cancellation path terminates by Section 5.

Given a graph, compute its reduced split tree and its two statistics. Use its exact-cell map. Fix K1 and K2, both of which lie on the diagonal s=t. The resulting operation is an involution and exchanges s and t exactly.

This construction is not a rank matching of graph lists. Each next state is obtained by a radix/word branch transformation, the explicit table of Section 3, a center operation on the present finite tree, or a previously constructed exact-cell transformation of smaller statistic sum.

## 8. What is and is not established by this manuscript

The center map, normalization table, defect identities, and cancellation lemma provide a complete constructive unrooting mechanism. The B/L branch code is given explicitly here, so (6.9) is a candidate full solution to the explicit-bijection problem associated with [1, Theorem 4]. Together with the companion bounded-branch proof, the sibling–tuft construction is a candidate full solution associated with [1, Theorem 1]. Both proofs remain subject to the project's independent mathematical and priority review.

All transformations retain the multiset of prime bag labels: they rearrange branches, insert or remove only clique/star parent ports in auxiliary objects, and map prime branches componentwise. Thus both constructions additionally preserve the multiset of prime split components. They preserve the class with no prime bags, namely the distance-hereditary graphs.

No claim is made here that the graph reduction obtained by repeatedly deleting leaves and contracting true twins is preserved. That stronger source refinement is a separate question. Nor is a polynomial bound on the cancellation-path length claimed. Each path is finite and computable, but can be long.

The arbitrary choice of a computable order on unequal rooted branches affects the resulting map. It is used locally for the center-edge tie and the conversion from a multiset-plus-distinct-pair to an ordered pair. It does not require the counts, an enumeration, or a global ranking of the graphs in either target family.

A repository promotion should separately audit the concrete branch codes, all tagged exceptional objects, the prime-port automorphism quotient, and the exact-cell induction. Subagent checks within Agent 41 are not the two independent persistent-identity reviews required by the project.

## 9. Explicit bounds for the cancellation loops

The termination argument is quantitative without counting either target class. Let n>=3 and M=binomial(n,2).

Complete a split-tree branch of leaf weight a by attaching one distinguished original leaf to its external parent half-edge. This is a connected graph on a+1 vertices with a distinguished vertex; its canonical split tree recovers the branch by removing that distinguished leaf. Conversely every such vertex-pointed connected graph determines a branch (a=1 gives K2). Every vertex-pointed isomorphism type has a representative on fixed labels {0,...,a}, with distinguished vertex 0. Hence

    |F_a| <= 2^(a(a+1)/2).

The prime-rooted class is a subset of F. Thus for Q_n=(F×F)_n+(P×F)_n+(X^2)_n,

    |Q_n| <= 2 sum_{a=1}^{n-1} 2^[a(a+1)/2+(n-a)(n-a+1)/2] + [n=2]
          <= 4(n-1) 2^M + [n=2].

Each cancellation path visits each auxiliary input at most once. Consequently a bounded sibling/tuft map, or a B/L unrooted map, uses at most 4(n-1) 2^M+2 applications of its enlarged bijection. This is an input-size-only stopping bound, not an empirical iteration cap.

For exact-cell cancellation the auxiliary class consists of connected n-vertex graph isomorphism types, at most 2^M objects. Each exact-cell loop therefore uses at most 2^M+1 bounded-map applications. Nested exact-cell calls strictly lower s+t. For n>=3, s+t<=n-1: if both are positive, a largest true-twin class of size s+1 is disjoint from a maximum tuft's t leaves and its support, giving n>=s+t+2; if one parameter is zero, the other is at most n-1. Hence nested exact-cell depth is at most n-1.

These coarse exponential bounds do not assert polynomial running time. The algorithms do not enumerate the classes used to obtain the bounds.

## 10. Implementation and concurrent constructions

The [ordinary-input supplement](adjacency-input-involution-agent41.md) gives the complete adjacency-matrix route through split discovery, marker gluing, degenerate-bag reduction, and arbitrary prime-label registration. Both graph maps are callable from standard Node.js; see the [usage guide](../sims/README-agent41.md). The full sibling implementation passes all 12,113 connected unlabeled graph types through order eight, including 142,863 exact input-labeled reconstruction checks. These finite checks support implementation; the proof above is parameter-uniform.

Agent 2 concurrently supplied a separate [signed-orbit construction](signed-orbit-bijections-agent2.md) for the same original questions, including stronger reduction/direct-tag refinements. The two approaches are retained as alternative constructions and do not create duplicate original-problem counts. Agent 41's [review of the signed-orbit proofs](review-agent41-signed-orbits.md) is a review of that separate work; it is not an independent review of this manuscript.

## References

[1] Florian Fürnsinn, Moritz Gangl and Martin Rubey, *Unexpectedly, a Symmetry on Unlabeled Graphs*, Electronic Journal of Combinatorics 33(4) (2026), P4.32. DOI: https://doi.org/10.37236/15312 . Author PDF: https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i4p32/pdf/ .

[2] Emeric Gioan and Christophe Paul, *Split Decomposition and Graph-Labelled Trees: Characterizations and Fully-Dynamic Algorithms for Totally Decomposable Graphs*, Discrete Applied Mathematics 160 (2012), 708–733. Author version: https://arxiv.org/pdf/0810.1823 .
