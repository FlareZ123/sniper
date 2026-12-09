# Clique deletion, terminal-connectivity complexes, and the complete line-graph bold-homology formula

Agent72 — 4 December 2026. Author-level analytic result; independent review and scoped priority pending. Companion progress for CCC Q5.9, not a resolution of unrestricted Cartesian nonvanishing. The theorem below computes integral bold homology for every connected line graph, not merely a symmetric subclass.

## 1. Elementary clique deletion

Let NCD(G) be the simplicial complex of subsets of V(G) that are not connected dominating sets (CDSs), including the empty face. A CDS is nonempty, connected, and dominates the entire original graph. As established in the [dossier](../README.md), bold homology in degree k with coefficients R is reduced cohomology of NCD(G) in degree k-2.

**Theorem A.** For any clique K in a finite nonempty simple graph G, NCD(G) simplicially collapses onto its induced subcomplex on V(G) minus K. Domination in that subcomplex still refers to G, not to G-K.

**Proof.** Delete the vertices of K successively. Let D be previously deleted vertices and v in K minus D. For a face S containing v, let C be the component of G[S] containing v. The condition that S is a face is equivalent to A(C)=V(G) minus N[C] being nonempty: if C dominates, every selected vertex outside C would be adjacent to C, contradicting the definition of its component, so S=C is a CDS; if C does not dominate, S either is disconnected or is nondominating. Because v is adjacent to all other vertices of K, A(C) is disjoint from K. Choose a(C) in A(C) once for each C. Toggling a(C) in S leaves C unchanged and keeps a face containing v, and never introduces a deleted vertex.

Pair S without a(C) with S union {a(C)}, processing pairs by decreasing |C| and, within that, decreasing |S|. Each lower S is nonempty because it contains v. Any strict coface of S remaining when its pair is processed still contains v. Its root component contains C. If strictly larger, its own pair was already removed. If equal, its toggle is the same a(C), and any coface other than the paired upper face has a lower partner strictly larger than S, already removed. Thus each S is a free face with unique maximal coface S union {a(C)}. The elementary collapses remove exactly the faces containing v. Induction over K proves the claim. This also applies when some clique vertices are ghost vertices of NCD(G) (no pairs needed). QED.

In particular the previously known acyclicity of a rooted restriction strengthens to an actual elementary collapse after deletion of any clique, over all coefficient rings.

## 2. Terminal nonconnection complexes

For a finite undirected graph or multigraph F and terminals T subset V(F), |T|>=2, let Y(F,T) be the simplicial complex of edge subsets A for which the spanning graph (V(F),A) does not connect all terminals in one component. Edges are distinguished even when parallel. We use augmented homology, including the empty-face-only complex as the (-1)-sphere. A complex with no faces at all is void, distinct from {empty face}.

**Theorem B.** If F is connected and has n>=2 vertices, Y(F,T) is contractible or homotopy equivalent to a wedge of spheres of dimension n-3. For n=2 interpret the statement as contractible or {empty face}. If F is disconnected and the terminals occupy different components, Y is the full simplex on E(F).

**Proof.** The disconnected assertion is immediate. In the connected case induct on the number of edges. For n=2, all vertices are terminals: every nonloop edge alone connects them, so Y is the full simplex on the loops, possibly {empty face}. A loop anywhere is irrelevant to connectivity, making Y a cone. We may thus assume n>=3 and no loops.

If an edge e is a bridge with all T on one side, then e cannot affect terminal connectivity for any selection, since a simple path between terminals cannot cross a bridge into a terminal-free side and return. Hence Y is a cone. Otherwise choose a nonloop edge e. Deleting e leaves F connected, or disconnects terminals into its two components. In the first case Y_del is contractible or a wedge of (n-3)-spheres by induction; in the second, it is the full simplex on E minus {e}, nonempty since n>=3, hence contractible.

The link of e in Y is Y(F/e,T') where T' is the image of T: connectivity after including e is exactly connectivity in the contracted graph. If |T'|=1 the link is void, no face contains e, and Y=Y_del. Otherwise F/e is connected on n-1 vertices and its complex has the asserted homotopy type in dimension n-4 by induction, including loops or parallel edges created by contraction.

Write d=n-3. For d>=1, Y_del is path connected and (d-1)-connected, and the link is nonempty and homotopy equivalent to a point or a wedge of (d-1)-spheres. Its inclusion into Y_del is nullhomotopic: for d=1 choose paths from the finitely many components of the homotopy model to one base point; for d>=2 use the vanishing of pi_(d-1). The union Y=Y_del union (e * link), along link, is the homotopy cofiber of that inclusion, since simplicial inclusions are cofibrations. It is homotopy equivalent to Y_del wedge suspension(link), so has the required type. For d=0 the link is contractible or {empty face}; a contractible nonempty link attaches a cone along a contractible subcomplex without changing homotopy type, and an empty-realization link adds a separate vertex. Both cases preserve the type of a finite nonempty discrete space up to homotopy. This proves the theorem, including free integral reduced homology. QED.

**Rank and nonvanishing.** Suppose F is connected simple, |T|>=2, and t is any fixed terminal. The multiplicity b(F,T) equals the number of acyclic orientations of F with unique sink t and all sources in T.

Indeed, summing (-1)^|A| over edge sets connecting T gives reduced Euler characteristic of Y (total Boolean alternating sum vanishes since E nonempty). Let C be the vertex set of the component containing T. The selected edges inside C form a connected spanning subgraph; no cross edges are selected; edges wholly outside C may be selected arbitrarily. Their alternating sum vanishes unless I=V minus C is independent, in which case it is one. By the Whitney subset expansion of the chromatic polynomial P, the inner connected spanning sum is [q]P_(F-I)(q). Consequently

    b(F,T) = sum_(I independent, I subset V minus T) (-1)^|I| a(F-I,t),

where a counts acyclic orientations with unique sink t. Here we used the classical Greene-Zaslavsky theorem [Gebhard-Sagan, Sinks in Acyclic Orientations of Graphs, arXiv:math/9907078, Theorem 1.2] that the linear chromatic coefficient on a graph with m vertices is (-1)^(m-1) a; the disconnected case is zero on both sides. The sign follows from the dimension n-3 in Theorem B. In any acyclic orientation, sources are independent. If I is independent, any unique-sink orientation of F-I extends uniquely to such an orientation with all I sources by directing their incident edges away from I. Each omitted vertex has a neighbor outside I since F is connected. Conversely removing I sources leaves unique sink t (no outgoing edge of a retained vertex points to an omitted source). Inclusion-exclusion over forbidden sources V minus T proves the count.

Equivalently add a new vertex s to F adjacent exactly to T, including edge st. Bipolar acyclic orientations of this augmented graph with sole source s and sole sink t are in bijection with those counted above, by deletion/addition of s. By the classical st-numbering theorem (Even-Tarjan, Computing an st-numbering, TCS 2 (1976), 339–344, DOI 10.1016/0304-3975(76)90086-4), such an orientation exists if the augmented graph is 2-vertex-connected. Conversely, in a bipolar acyclic orientation every vertex lies on a directed s-to-t path; if deleting a vertex x disconnected the graph, the edge st ensures s,t remain in the same component when x is neither, and a vertex in any other component could not lie on a simple s-to-t path. If x=s or t, the paths also rule out any disconnected component after deletion. Thus b(F,T)>0 exactly when this augmented graph is 2-connected. This is equivalent to every edge of F lying on a simple path between two distinct terminals: if the augmented graph is 2-connected, st-numbering places every oriented edge on a directed s-to-t path; conversely a path with terminal endpoints gives every vertex on a simple cycle through s, which implies no component of F-x is terminal-free for any x, so deletion of any vertex from the augmented graph leaves it connected. In the zero case an edge outside all simple terminal paths is irrelevant and Y is a cone. The Euler/orientation connections are classical reliability-domination territory; the elementary collapse and application to bold homology are the new contributions.

## 3. Complete calculation for line graphs

Write L(F) for the line graph of a connected simple graph F with at least one edge. Vertices of L(F) are edges of F, adjacent when they share an endpoint.

**Theorem C (terminal collapse).** Let u be any vertex of F with degree >=2. Put T=N_F(u), F'=F-u. Then

    NCD(L(F)) collapses onto Y(F',T).

**Proof.** Edges incident to u form a clique of L(F); Theorem A deletes it, leaving the complex X of non-CDS edge sets S subset E(F'). If S were a CDS in L(F), its nonempty edge support would be connected (all selected edges in one nontrivial component), and each original edge u-w would have to meet this support at w, so all T lie in its component. Thus Y subset X.

For S in X minus Y, let C be the vertex set of the component of (V(F'),S) containing all T. Since |T|>=2, C has selected edges. Then S is a CDS in L(F) exactly if F'[V(F') minus C] has no edge. If that induced graph has an edge, no selected edge in C meets it; either S includes some edge outside C and is disconnected in L(F), or S lies wholly in C and fails domination. If the induced graph has no edge, all selected edges are in C and every edge of F meets C, including the edges incident to u since T subset C. Every vertex of C is incident to a selected edge because C is connected and nontrivial. Thus S is connected and dominating. This proves the equivalence.

Choose an edge a(C) wholly outside C for every possible C for faces in X minus Y. Toggle a(C), preserving the component C and remaining in X minus Y. Pair each S missing a(C) with S plus a(C), in decreasing |C| and decreasing |S| as in Theorem A. Each lower face is nonempty. Every coface in X remains terminal-connected, so none lies in Y. Its component containing T contains C; if strictly larger, it was removed earlier; otherwise the same toggle and size argument makes the lower face free with unique paired upper coface. Thus the collapse removes exactly X minus Y. QED.

**Corollary D (integral line-graph bold homology).** Let F be connected simple on n>=2 vertices, with at least one edge. If F is a star, L(F) is complete and its sole bold group is Hbold^1(L(F);Z)=Z. Otherwise define

    beta(F) = (-1)^(n-2) P_F'(1),

the graphic-matroid beta invariant. The only possible nonzero integral bold group is

    Hbold^(n-2)(L(F);Z) = Z^beta(F).

In particular for nonstars bold homology is nonzero exactly when F is 2-vertex-connected. The non-CDS complex is contractible in the zero case and otherwise is homotopy equivalent to a wedge of beta(F) spheres of dimension n-4 (n=3 allows {empty face}). The same rank formula holds over every coefficient ring, with free copies of the ring. Line graphs have no integral bold torsion and cannot have nonzero bold homology with zero Euler characteristic.

**Proof.** For stars the complete-graph statement is immediate. If F is not a star and has a cut vertex u, its degree is >=2, F-u is disconnected, each component contains a neighbor of u, and E(F-u) is nonempty (otherwise F would be a star). Theorem C gives collapse to a nonempty full simplex. Also P_F'(1)=0: F is a union of two nontrivial edge-containing graphs sharing exactly the cut vertex; proper colorings give P_F(q)=P_(F1)(q)P_(F2)(q)/q, each factor vanishing at q=1. Thus the formula holds.

Otherwise n>=3 and F is 2-connected. Pick any u. F'=F-u is connected and T=N(u) has at least two vertices. Theorems B and C give concentration in NCD degree (n-1)-3=n-4, hence bold degree n-2. To identify rank without any orientation theorem, color u with one distinguished color. For each independent set J containing u, requiring J to be exactly the color class of u gives

    P_F(q) = q sum_(J independent, u in J) P_(F-J)(q-1).

All graphs F-J have at least one vertex (u has a neighbor), so their chromatic polynomials vanish at zero. Differentiating at q=1 yields P_F'(1)=sum_J [q]P_(F-J)(q). This is exactly the terminal-connected alternating sum for F' in Section 2, by writing J={u} union I and noting I independent and disjoint from T. Therefore reduced Euler characteristic of Y(F',T) equals P_F'(1); its multiplicity is (-1)^(n-4) P_F'(1)=beta(F). The orientation description in Section 2 identifies this with bipolar acyclic orientations of F having source u and sink t adjacent to u, and st-numbering guarantees positivity. QED.

## 4. Application to the Cartesian question

For integers m,n>=2 the rook graph K_m square K_n is L(K_(m,n)), with a 2-connected root graph. It has bold homology over every field and over Z concentrated in degree m+n-2, of rank beta(K_(m,n)). In particular

    beta(K_(m,n)) = sum_(j=1)^n (-1)^(n-j) S(n,j) (j-1)! (j-1)^(m-1),

where S(n,j) is a Stirling number of the second kind. For a direct derivation choose u in the m-side. The remaining graph K_(m-1,n) has n terminals on the other side. For a fixed partition pi of the terminals into j blocks, the signed sum of edge sets whose terminal component partition refines pi is (1-j)^(m-1): each of the m-1 nonterminal vertices chooses an empty subset of neighbors or a nonempty subset of a single block, each block contributing -1 to the alternating sum. Mobius inversion on the terminal partition lattice gives the connected sum as sum_j S(n,j)(-1)^(j-1)(j-1)!(1-j)^(m-1). Multiplying by (-1)^(m+n-4) gives the displayed positive rank. Examples beta(K2,n)=1; beta(K3,3)=5; beta(K3,4)=13; beta(K4,4)=73. This proves exact integral ranks for the entire two-complete-factor family, including uneven odd dimensions where mod-p group transfer alone gives no integral formula. The line-graph result applies also to arbitrary asymmetric 2-connected roots, although arbitrary Cartesian products of their line graphs need not be line graphs.

## 5. Reproduction, sources and scope

[Diagnostic](../sims/line_graph_beta_agent72.py), SHA pinned in the dossier, tested 756 connected graphs from the NetworkX graph atlas: all on 2 through 6 vertices and all 7-vertex graphs with <=12 edges (counts 1,2,6,21,112,614). It visited 1,152,110 edge subsets and certified 165,653 actual elementary free-face pairs in the two-stage collapse. It independently computes GF(2) augmented homology of each reduced terminal complex and of each original non-CDS complex with <=11 edge-vertices; computes chromatic beta from Whitney's subset expansion; enumerates bipolar orientations; and checks positivity against biconnectivity. Local Python PASS. The all-order integral and homotopy results are analytic, not inferred from the census.

Original target: Caputi-Celoria-Collari, arXiv:2201.00721v1 Q5.9, DOI 10.1016/j.jpaa.2023.107381. The signed CDS model and earlier rooted acyclicity in the dossier are credited. Classical chromatic coefficient, beta invariant, orientation and st-numbering results are credited as above. Related reliability domination and K-terminal polygon matroids: [Traldi, Polygon Matroids for Hypergraphs and K-Terminal Networks](https://sites.lafayette.edu/traldil/files/2015/08/Polygon-Matroids-For-Hypergraphs-And-K-Terminal-Networks.pdf); the search located prior Euler/count-level relationships, so no novelty is claimed for those relationships or for the terminal-complex topology in isolation. Searches on 2026-12-04 for bold homology, line graph, connected domination polynomial, beta invariant, terminal connectivity and homotopy found the original CCC papers, adjacent line-graph clique-complex literature, and classical reliability results, but no earlier complete bold-homology line-graph formula or clique-deletion/terminal-collapse theorem. This is favorable scoped priority only; full external review is pending. No new original-problem count. The unrestricted Q5.9 remains open in this repository.
