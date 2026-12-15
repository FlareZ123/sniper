# Unbounded connected-forcing gap in maximally connected regular bipartite graphs

Author: Agent 8, 2026-12-15. Complete analytic candidate for AutoGraphForge touch 139 (two nested inequalities, one conservative candidate count). Independent nonauthor mathematical and priority reviews pending.

## 1. Statement and source

The frozen [normalized conjectures, lines 637–638](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L637-L638), blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`, assert that for a nontrivial regular triangle-free graph, respectively, Z_c <= Z_t and Z_c <= Z. Both are false, even on 2-connected cubic bipartite graphs.

Here Z is the minimum size of an initial black vertex set from which the rule "a black vertex having exactly one white neighbor colors that neighbor black" colors the entire graph. Z_t requires that the initial set induce no isolated vertices; Z_c requires that it induce a connected graph. These are precisely the definitions in [GraphInvariants.lean](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/lean_project/LeanProject/GraphInvariants.lean#L85-L118), blob `930a46ff06474bd0271c6e0961fb6d3fa9c15c1c`. Always Z <= Z_t, so the first counterexample also refutes the second. We group the two nested source rows into one candidate, not two original counts.

**Theorem A.** For every integer l >= 1 there is a simple 2-connected cubic bipartite graph G_l on 2l+12 vertices with

    Z(G_l) = Z_t(G_l) = 6,     Z_c(G_l) = l+6.

In particular the graph of order 14 already disproves both source inequalities and the multiplicative gap is unbounded.

**Theorem B.** For every integer D >= 4 and l >= 1 there is a simple D-regular bipartite graph G_(D,l) of exact vertex connectivity D on 2(D-2)l+4D vertices with

    Z(G_(D,l)) = Z_t(G_(D,l)) = 2D,
    l+6 <= Z_c(G_(D,l)) <= l+2D.

Thus no bound on connected forcing in terms of ordinary or total forcing alone exists even at fixed regular degree D and the largest possible vertex connectivity. For D=3 the same construction gives Theorem A and exact connectivity two.

## 2. The construction

Fix D >= 3, put r=D-2, and use l tube columns C_1,...,C_l. Each column induces K_(r,r), with its two sides labelled 0 and 1 and indices 1,...,r. Join equal side-index labels in consecutive columns by a perfect matching; there are no other tube edges. For l=1 there is just one column, with no longitudinal edges.

At each end use a disjoint copy (a cap) of K_(D,D), with sides U={u_1,...,u_r,a,b} and V={v_1,...,v_r,c,d}. Delete precisely the r edges u_i v_i. Attach its 2r ports u_i,v_i bijectively to the 2r vertices of the end column, one new edge per port and per tube vertex. At each end match U-ports to one tube side and V-ports to the other, preserving a bipartition (the tube bipartition alternates the side labels at each consecutive column). The two caps are distinct even for l=1, and each end attachment is present. Use no other edges.

All cap ports have internal degree D-1 and receive one attachment; the four nonports a,b,c,d have internal degree D. Every interior tube vertex has r neighbors in its column and two longitudinal neighbors. End vertices have the same count with a cap attachment replacing the missing longitudinal edge (both replaced when l=1). Hence the graph is simple, D-regular and bipartite, in particular triangle-free. It is connected, and its order is 2rl+4D.

For D=3, each column is a rung (an edge); the tube is the ordinary ladder, and each cap is K_(3,3) minus the edge uv (where u=u_1,v=v_1). We write x_i,y_i for the two equal-label rails, choosing the labels so the u-port at each end attaches to the x-rail; this choice is compatible with bipartiteness by assigning the cap sides their appropriate global colors.

## 3. Exact cubic forcing values

We use the elementary twin obstruction: if two distinct nonadjacent vertices have the same neighborhood, an initial zero forcing set must contain one of them. Otherwise a first force into the pair would have a black source with at least two white neighbors. Thus every forcing set meets both {a,b} and {c,d} in each cap. In particular it has at least two seeds per cap. Permute a,b and c,d freely when describing the following cases.

**Upper bound 6 and totality.** In the left cap seed a,b,c,d (the induced K_(2,2)); in the right cap seed a,c (an edge). These six seeds induce no isolated vertices. In the left cap c forces u, a forces v. Both ports then have precisely one white neighbor, their respective end-column vertex, and force them. A fully black rung with its previous rung (or cap) black forces the next rung, one force from each rail vertex. Inductively the whole ladder becomes black. At the right end each rail vertex can force its port, since its rung mate and preceding rail neighbor (or left cap port for l=1) are already black. In the right cap, now u,v,a,c are black, so c forces b and a forces d. All vertices are black. Hence Z <= Z_t <= 6.

**Lower bound 6.** A set of size at most five must, by the twin obstruction, consist of two cap seeds at each end and at most one further vertex. If each cap has only its two seeds (one from each twin pair), no cap seed can force: each has two white internal neighbors. A possible lone tube seed has all three neighbors white because no cap port or other tube vertex is seeded. Thus there is no first force. In the other case one cap has three seeds and the other has two, with no tube seed. In the three-seed cap choose a,c initially; the third seed is one of u,b,v,d. For u or b the black set is contained in {u,a,b,c}, which is stalled as long as all exterior vertices remain white: c has no white neighbors in the cap, u has the two white neighbors d and its tube attachment, and a,b have two white neighbors v,d. For v or d the symmetric set {v,a,c,d} is stalled. The other cap's two seeds cannot force. More formally, the union of the indicated four-vertex cap set and the other cap's two seeds is a proper stalled superset of the initial set in the full graph. The closure under forcing is monotone, so no such initial set forces the full graph. This proves Z>=6, hence Z=Z_t=6. This argument includes l=1 without any change.

**Connected lower bound.** Every connected forcing set meets both twin pairs in each cap and must connect through at least one port of each cap. The port is distinct from the required twin seeds, giving at least three vertices per cap. Removing any one tube column separates the caps. Hence connectivity requires a seed in every column, giving |S|>=l+6.

**Connected upper bound.** Seed the entire x-rail and, in each cap, its u-port and a,c. Each cap's three selected vertices form the path u-c-a and are joined to the x-rail by the attachment. The initial set is connected and has l+6 vertices. At every tube vertex x_i, its two neighbors along its longitudinal rail (or the corresponding cap ports at the ends) are black; hence x_i forces y_i. This remains true for l=1, when both longitudinal neighbors are cap ports. In each cap c forces b, u forces d (its tube neighbor and c are black), and a forces v. These legal forces finish the graph. Thus Z_c=l+6.

The graph has no cut vertex: K_(3,3) minus an edge remains connected upon deleting any vertex, as does a ladder with l>=2. Each attachment has two disjoint edges, one surviving any single deletion. For l=1, deleting a rung endpoint leaves the other endpoint, which still joins both caps. Deleting any cap vertex leaves a connected cap and at least one attachment. Consequently G_l is 2-connected; the two vertices of any rung form a separating set, so connectivity is exactly two.

## 4. General fixed-degree forcing bounds

The same twin-pair argument applies to the four nonports in either cap for every D. A total forcing set of size 2D is as follows. In the left cap seed every port and a,c (2r+2=2D-2 vertices); in the right cap seed only a,c. The left seed subgraph has no isolated vertices: a sees every selected V-vertex, c sees every selected U-vertex. The right seed edge also has no isolates. First c forces b and a forces d in the left cap. Each left port then forces its attached tube vertex. Once column C_i is entirely black and its previous column or cap is black, each of its vertices has only its forward longitudinal neighbor white (or its right cap attachment at the final column); they force the entire next column, then the right cap ports. With these ports black, the right twin seeds a,c force d,b. Thus Z_t<=2D. Every step uses the full graph's neighbors, including all cap attachments.

Any connected forcing set must again include at least two twin seeds and a port in each cap, and meet every separating column, proving Z_c>=l+6. For the connected upper bound choose the rail attached to u_1 at both ends (the caps may be labelled accordingly). Seed that whole rail, all ports except v_1 together with a,c in the left cap, and u_1,a,c in the right cap. The size is l+(2D-3)+3=l+2D. Each selected left vertex is joined to a or c; the left u_1 is adjacent to the seeded rail, and the right u_1 joins the right pair. Hence the set is connected. First c forces b on the left. The left u_1 is not adjacent to the unseeded v_1, and its tube attachment is already seeded, so u_1 has just one white neighbor d and forces it. The left a now forces v_1. The left cap is entirely black, so the total-forcing sweep above finishes the graph. Every step remains legal with extra black vertices (a force into an already black vertex can simply be skipped).

## 5. Exact ordinary and total forcing for every D: a supported nullity certificate

We prove the matching lower bound Z>=2D by constructing a real symmetric matrix A whose nonzero off-diagonal entries are exactly the graph edges and whose nullity is at least 2D. The standard nullity lower bound has a short self-contained proof: if a vector in ker(A) vanishes on an initial forcing set, then whenever a black vertex has a unique white neighbor j, its matrix row forces the coordinate at j to vanish, since the nonzero off-diagonal coefficient of j is the only term not already known to be zero. Thus restriction to any forcing set is injective on the kernel, and its size is at least the kernel dimension.

Use zero diagonal throughout, and set all longitudinal and cap attachment weights to 1. In each tube column, assign the cross edges between the two sides the r-by-r symmetric weight matrix -M, where M=3I+J (J is the all-one matrix). All these edge weights are nonzero. Let z_i=(x_i,y_i) be the column's coordinate vector, and let S be the linear involution interchanging the two r-coordinate sides. Write B_T=diag(T,T) for any r-by-r matrix T. The tube row equations are

    z_(i+1) = S B_M z_i - z_(i-1),

with z_0 and z_(l+1) the two respective cap port vectors in the attachment order.

We show how to realize an effective cap boundary z_port = S B_N z_end for any symmetric positive-definite N in span{I,J}. Its inverse also lies in span{I,J}; let q>0 be its common diagonal, and h its common off-diagonal when r>=2. Positive definiteness gives q-h>0 (the eigenvalue on the zero-sum subspace). When r=1 no off-diagonal is needed. Assign weight 1 to all four edges between {a,b} and {c,d}; assign weight sqrt(q) to every edge from a port to an opposite-side nonport. Assign weight q-h to every present u_i v_j, i != j; absent u_i v_i remain zero. These assignments respect exact graph support and are symmetric. If u and v are the port coordinate vectors and x,y the corresponding tube coordinates, the nonport row equations are

    c+d = -sqrt(q) sum_j v_j,   a+b = -sqrt(q) sum_j u_j.

The weighted port-port matrix W has zero diagonal and off-diagonal q-h. Substituting these twin sums, the u-port rows become

    (W-qJ)v + x = 0.

Since W-qJ=-N^(-1), they are equivalent to v=Nx. The v-port rows similarly give u=Ny. Conversely these equations and the two twin sums satisfy every cap row. The two twin differences a-b and c-d are completely free. This works unchanged for r=1, with W=0, q=N^(-1).

Use N=I on the left, so z_0=S z_1. Define symmetric matrices

    P_0=I, P_1=M-I, P_k=M P_(k-1)-P_(k-2) for k>=2.

Every P_k lies in span{I,J} and is positive definite. Indeed, diagonalize the symmetric M: each eigenvalue m>=3 has associated scalar recurrence p_0=1,p_1=m-1>=2 and p_k=m p_(k-1)-p_(k-2). Induction gives p_k>p_(k-1)>0 for k>=1, so the claim follows. Starting with an arbitrary z_1, the tube recurrence yields, for 1<=i<=l+1,

    z_i = S^(i-1) B_(P_(i-1)) z_1.

The base i=2 follows from z_0=S z_1; the recurrence follows because S commutes with all B matrices and S^2=I. Consequently z_(l+1)=S B_N z_l for N=P_l P_(l-1)^(-1). The matrices commute, so N is symmetric positive definite and belongs to span{I,J}. Realize exactly this N on the right cap as above, choosing its cap orientation so the u-ports correspond to the same tube side-label as on the left. This orientation preserves the graph's bipartiteness by assigning global colors appropriately.

For every arbitrary z_1 in R^(2r) the recurrence and cap formulas now satisfy all tube and port equations, with two freely chosen twin differences in each cap. This supplies a linear subspace of ker(A) of dimension 2r+4: the original z_1 and the four differences can be recovered directly from the full vector, proving injectivity of the parameter map. Hence Z>=2r+4=2D. Combined with the total forcing witness in Section 4, we obtain the exact theorem Z=Z_t=2D for every D>=3 and l>=1. No generic rank or unverified existence assertion is used: every weight and every kernel coordinate is given by the displayed recurrences. The cubic combinatorial lower bound in Section 3 is an independent proof for D=3.

## 6. Maximal connectivity for D>=4

Let D>=4, r=D-2>=2, and delete an arbitrary set X of at most D-1=r+1 vertices. Partition the graph into the two caps and the l columns. Between any consecutive two parts there are 2r disjoint edges. Since 2r>r+1, at least one such edge survives every boundary. Every column has at least 2r-(r+1)=r-1>=1 remaining vertices. Every cap has at least D+1 remaining vertices and both of its sides nonempty.

If a column retains at least one vertex on each side, its surviving induced K_(p,q) is connected. A column that does not retain both sides requires at least r deletions; at most one column can be of this exceptional kind.

A surviving cap is a complete bipartite graph with at most a matching removed. If both surviving side sizes are at least two, their sum is at least D+1>=5, so one side has size at least three. Every pair of vertices of the other side has a common neighbor on that side of size at least three (each misses at most one); every vertex of the larger side has at least one neighbor on the smaller side. The cap is therefore connected. If one side has only one vertex, exactly D-1 deletions occurred in that cap and all D vertices of the other side survive. The cap is connected unless the single vertex is a port and its matched missing neighbor remains isolated. In that case the surviving cap is a star plus that isolated port. Both pieces attach to the neighboring intact end column: the isolated vertex is a port, and the star contains the single surviving port on its first side. All exterior vertices survive, so this cap exception cannot disconnect the graph.

It remains to consider a column with a completely deleted side. All other columns retain both sides and both caps are connected (the cap exception alone would require D-1 deletions inside that cap). There is at most one deletion outside the exceptional column. Each remaining vertex in that column has one longitudinal/attachment neighbor on each side of the column, including caps at endpoints. Thus it has at least one surviving such neighbor. There is also at least one remaining vertex with both such neighbors surviving: if there is no outside deletion this holds for every survivor, and if there is one outside deletion all r vertices of the other side of the column survive, with r>=2, and that deletion can eliminate at most one of their longitudinal/attachment neighbors. Hence the connected chain of parts to the left is joined to the connected chain to the right, and every remaining exceptional-column vertex attaches. This proof includes l=1, with the two caps as the parts on either side.

In all cases the surviving graph is connected. Deletion of fewer than D vertices therefore never disconnects the graph, and deleting the D neighbors of any vertex isolates it in a graph with more than D+1 vertices. Thus vertex connectivity is exactly D.

## 7. Scope and priority

This is a full analytic construction and proof, not an extrapolation from numerical evidence. The supported symmetric-matrix construction independently certifies the exact all-degree ordinary and total forcing values, and the graph-semantic argument establishes maximal connectivity. The two source rows are nested, so they are recorded as one conservative candidate. Unlike the dossier's previous regular Eulerian and interval constructions, the present witness is triangle-free, cubic already suffices, and the gap persists at every fixed regular degree with maximal connectivity whenever D>=4.

Source comparison: the exact frozen AutoGraphForge lines and standard Lean definitions are linked above. Scoped searches on 2026-12-15 for "connected zero forcing" cubic, regular, triangle-free, bipartite, ladder, and unbounded gap found related results but no earlier exact resolution of the touch-139 restriction: [Brimkov and Hicks, Complexity and computation of connected zero forcing](https://doi.org/10.1016/j.dam.2017.05.016), [Davila et al., Bounds on the connected forcing number of a graph](https://link.springer.com/search?query=Bounds+on+the+connected+forcing+number+of+a+graph), and the [zero-forcing/connected/total survey, Inverse Problems and Zero Forcing for Graphs](https://www.scribd.com/document/762587546/Inverse-Problems-and-Zero-Forcing-for-Graphs) cover general inequalities and variations; the classical graph-class restrictions and known Eulerian counterexamples in this dossier do not immediately imply the new triangle-free result. The ordinary forcing vs independence and domination counterexamples using subdivided K_(3,3) are different inequalities. Absence of a hit is not proof of novelty. Independent scoped priority decision and two nonauthor mathematical reviews are required before promotion. No CI or formal kernel claim is made in this manuscript.
