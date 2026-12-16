# Locally uniform nonbacktracking returns: exact electrical/spanning-tree classification

## Theorem (Breen–Kempton–Knudson–Shumway, Question 1)

Let G be a finite connected simple graph of minimum degree at least two, n vertices, m edges, and degrees d_x. A nonbacktracking walk starts by selecting a uniform neighbor; subsequent steps choose uniformly among the neighbors other than the previous vertex. A graph is locally uniform if at each vertex v the mean positive return length conditioned on the first neighbor is independent of that neighbor (Condition 3.2 of arXiv:2510.06650v1).

Here is an exact characterization, involving only one weighted Laplacian of the original graph and no return-time computations.

* Every cycle is locally uniform.
* Every other such graph is locally uniform **if and only if**:
  1. no two adjacent vertices both have degree two;
  2. on each edge xy, with resistance R_xy = 1 - 1/d_x - 1/d_y and conductance 1/R_xy, the weighted effective resistance satisfies
     
     r_eff(x,y)/R_xy = 1/d_x + 1/d_y - 1/m.

Equivalently the weighted random spanning tree with probability proportional to the product of its edge conductances includes edge xy with precisely the probability on the right. All R_xy are positive under condition 1. The test is a single rational weighted Laplacian inverse and one scalar equality per edge. It is necessary and sufficient on the entire noncycle domain, not merely a sufficient family.

Consequences: no locally uniform noncycle graph has a bridge; at most one degree-two vertex lies on any maximal degree-two chain. For regular graphs, or bipartite biregular graphs, the characterization is precisely equiarboreality (every edge lies in the same number of spanning trees). In particular all connected strongly regular graphs qualify. There are infinite families of non-edge-transitive examples: the cyclic Latin-square graphs of even orders k>=6, proved below. Thus the examples need not be sporadic.

## Proof

### 1. Exclusion of adjacent degree-two vertices

Fix degree-two v in a connected noncycle graph. The directed arc NBRW is irreducible. For completeness, the arc transition matrix is doubly stochastic, so every reachable closed set has no incoming edges from its complement. Starting from any arc of a nonempty closed set, follow the deterministic continuation through degree-two vertices until reaching a branching vertex; such a vertex must occur in a connected noncycle graph. At a branching vertex, if it contains an incoming arc, it contains all outgoing arcs except its reversal, at least two. No incoming edges from outside implies all incoming arcs into that branching vertex are included (each can transition to at least one of the two included outgoing arcs), and hence all its outgoing arcs. Degree-two vertices then propagate both directions until every edge of connected G is included. This proves irreducibility.

The first-return port matrix at v is symmetric by path reversal and stochastic. Its diagonal entries equal p, with p>0: a same-port excursion exists by irreducibility (otherwise the two outgoing states of v form disjoint return classes, contrary to irreducibility). If v,w are adjacent degree-two vertices on the same chain, transport the target one step from v to w. Match the two ports left and right along the chain. For an excursion starting left and returning left, add the step w->v at the start and v->w at the end. For left-start/right-return, prepend w->v and delete the final w->v step; these are forced moves of probability one. For excursions starting right the inverse transformations apply. The bijections preserve probabilities and return ports. Thus p is unchanged, and the two conditional return means change by +2p and -2p, respectively. Their difference changes by 4p>0. They cannot both be equal at v and at w. Cycles, where p=0, have deterministic return lengths n. This proves necessity of condition 1.

### 2. The electrical flow for conditional return means

Assume no adjacent degree-two vertices. Fix target v. Let h_xy be the mean additional steps to hit v from directed state x->y, set h_xv=0; these are finite. For each x != v and each neighbor y write b_xy=h_xy, a_xy=h_yx and B_x=(1/d_x) sum_y b_xy. The first-step equation is

    a_xy = 1 + (d_x B_x - b_xy)/(d_x-1).

Put j_xy=b_xy-a_xy, rho_x=1/2-1/d_x, U_x=B_x+(d_x-1)/d_x. Elementary rearrangement gives

    sum_y j_xy = -d_x,
    (a_xy+b_xy)/2 = U_x + rho_x j_xy.

For interior edges xy (neither endpoint v), symmetry of the midpoint and j_yx=-j_xy give

    U_y-U_x = (rho_x+rho_y)j_xy.

For an edge xv to the target, let r_x = 1+h_vx be the conditional mean return length on choosing x first. Then b_xv=0, a_xv=r_x-1, and

    U_x = (rho_x+1/2)(r_x-1).

Consequently with U_v=0 these are exactly Kirchhoff current equations for injections d_x at every x != v, and total withdrawal 2m-d_v at v, with positive interior resistances R_xy=rho_x+rho_y, and target-edge resistances R_xv+1/d_v. The current x->v equals r_x-1. Existence and uniqueness of potentials modulo constants follow from positivity and connectedness.

Uniformity at v is therefore equivalent to equal target-edge currents, necessarily J_v=2m/d_v-1. If all these currents equal J_v, subtract J_v/d_v from every non-target potential. This changes no interior voltage differences and gives target-edge drops R_xv J_v: the same currents now solve Kirchhoff equations in the single base network R_xy. Conversely, if the base network gives equal target-edge currents J_v, add J_v/d_v to all non-target potentials to solve the modified network. Uniqueness proves equivalence. Thus locally uniform returns are equivalent to equal incoming current J_v along all edges incident to v, for **each** target v in this common base network.

### 3. Necessary edge identities

Let L be the symmetric weighted Laplacian of the base network, G=L^+ its pseudoinverse (zero on constants, inverse on their orthogonal complement), F=Gd, where d is the column degree vector. The potential for injection d-2m e_v is f^(v)=F-2m G e_v, up to a constant. For an edge uv the current from u to target v is I_uv^(v)=(f_u^(v)-f_v^(v))/R_uv.

If these currents equal J_v for every target, write the corresponding equation for the reverse target u and add:
    
    2m (G_uu+G_vv-2G_uv) = R_uv(J_v+J_u).

Since G_uu+G_vv-2G_uv is the effective resistance for a unit injection at u and withdrawal at v, this is precisely condition 2.

### 4. Sufficiency of all edge identities

Assume condition 2. Define s_uv = I_uv^(v)-J_v for every oriented edge uv. The edge identities imply s_uv+s_vu=0. Kirchhoff at target v implies sum_{u~v} s_uv=0. It remains to rule out nonzero circulation.

A direct substitution using the effective resistance identity yields

    R_uv s_uv
      = F_u-F_v - m(G_uu-G_vv) + m R_uv(1/d_u-1/d_v).

The final expression is itself a difference of vertex functions because

    R_uv(1/d_u-1/d_v)
      = (1/d_u-1/d_u^2) - (1/d_v-1/d_v^2).

Thus define Phi_x=F_x-m G_xx+m(1/d_x-1/d_x^2). We have R_uv s_uv=Phi_u-Phi_v. The zero-divergence condition says L Phi=0, so connectedness implies Phi constant. All s_uv vanish. This proves sufficiency by Section 2.

The spanning-tree interpretation follows from the weighted matrix-tree theorem: differentiating the grounded Laplacian determinant in conductance c_uv gives both Pr(edge in tree)/c_uv and (e_u-e_v)^T L^+(e_u-e_v), with grounded coordinates if one endpoint is the ground. It follows that Pr(edge in tree)=r_eff/R. In particular a bridge has inclusion probability 1, but 1/d_u+1/d_v-1/m<1.

### 5. Infinite non-edge-transitive families

On a regular or biregular bipartite graph the edge resistances and the degree-reciprocal sums are constant, so the criterion is uniform spanning-tree edge inclusion probability. The common probability must be (n-1)/m because each spanning tree has n-1 edges; this equals 1/d_u+1/d_v-1/m. Thus equiarboreality is necessary and sufficient in these classes.

A connected strongly regular graph has equal effective resistance on every edge: its adjacency A satisfies A^2=(d-mu)I+(lambda-mu)A+mu J. The algebra span(I,A,J) contains the Laplacian and its pseudoinverse, by polynomial interpolation on the finitely many distinct eigenvalues (invert all nonzero eigenvalues, send zero to zero). The diagonal entries and adjacent off-diagonal entries of its pseudoinverse are constant. Hence the graph is equiarboreal and locally uniform.

For each even integer k>=6 consider vertices (x,y,z) in (Z/kZ)^3 with x+y+z=0. Distinct vertices are adjacent exactly when they share one coordinate. The graph is connected and regular of degree 3(k-1). Adjacent vertices have k-2 common neighbors on their shared coordinate line, plus exactly two intersections of their other coordinate lines, for lambda=k. Nonadjacent vertices share no coordinate and have exactly six common neighbors, one for each choice of a coordinate of the first vertex and a different coordinate of the second. These intersections are distinct, since a vertex sharing two coordinates with either is that vertex. Thus mu=6 and the graph is strongly regular.

Every clique of size at least 5 is contained in a coordinate line. Indeed if three clique vertices lie in one line, an off-line vertex shares one of the two other coordinates with at most two of them, so cannot join the clique. If no line contains three clique vertices, a fixed clique vertex can have at most one neighbor in the clique along each of its three lines, giving size at most 4. Hence the size-k cliques are exactly the coordinate lines. Lines from the same coordinate class are disjoint, and lines from distinct classes intersect. Any automorphism permutes the three classes. Coordinate permutations are graph automorphisms, so after composing one we may assume it preserves all three classes. It then acts by bijections f,g,h on the three coordinates, with f(x)+g(y)+h(-x-y)=0 for all x,y. Subtract the constants f(0),g(0),h(0); setting x=0 and y=0 shows the adjusted maps all coincide with a common additive automorphism of Z/kZ. Thus all graph automorphisms preserve the additive order of the nonzero coordinate difference across an edge, up to the sign and permutation of coordinates. Edges with differences (0,1,-1) and (0,k/2,-k/2) have different orders. They cannot be in the same edge orbit. The graph is not edge-transitive, for every even k>=6, yet is locally uniform.

## Verification and scope

The attached exact-rational checker independently computes conditional return lengths from the killed arc chain, and the single weighted grounded Laplacian criterion. It checks all connected simple minimum-degree-two graphs through seven vertices in the NetworkX graph atlas: 583 graphs, 15 locally uniform, no disagreement. This supports but does not replace the analytic proof.

The original Q1 in §5 of arXiv:2510.06650v1 explicitly asks classification of all graphs satisfying Condition 3.2 and whether examples beyond edge-transitivity occur in infinite families. The theorem supplies an explicit graph-theoretic iff and an infinite family. It is not a forbidden-subgraph or isomorphism-list taxonomy, which the question does not specify. Independent review must assess both the exact proof and whether this scope fully answers Q1. Novelty clearance pending.
