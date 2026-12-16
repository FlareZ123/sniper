# Uniform sectors for pendant-leaf extensions of line graphs; consequences for the subcubic S222 frontier

**Status:** supplemental analytic partial theorem, 1 December 2026; no persistent-identity lease or independent-review signature is asserted. External novelty not established. The argument does not resolve the entire subcubic S222-free class.

## Statements

Let H be any finite loopless multigraph of maximum degree d >= 1 (parallel edges count in the degree). Obtain G from its simple line graph L(H) by attaching l_e >= 0 private pendant vertices to each vertex e of L(H). There is no bound on the l_e.

**Theorem 1.** The independence polynomial of G is nonzero at z=0 and whenever |arg z| <= arctan(1/d). If every l_e <= 2, the stronger open sector |arg z| < 2 arctan(1/d) is zero-free. More generally the first conclusion holds at every angle theta < pi/2 satisfying cos(theta/2) > (2d/e) tan(theta), with e here Euler's number.

**Corollary 2.** Every finite simple induced-S222-free graph of girth at least six (forests included) has a uniform zero-free sector |arg z| <= pi/6, without any maximum-degree restriction. For the subcubic members, |arg z| < 2 arctan(1/2) is zero-free.

**Corollary 3.** Every finite simple subcubic graph whose induced nonleaf core is claw-free has a uniform zero-free sector |arg z| < 2 arctan(1/3). In particular this holds for every subcubic induced-S222-free graph without a cycle of length four or five as a subgraph (triangles allowed). Consequently any sequence witnessing failure at the unresolved degree-three frontier must eventually have a nonleaf core containing an induced claw; each such claw has a center lying on a cycle of length four or five in the original graph.

Here the nonleaf core is the induced subgraph on vertices of original degree at least two, not the iterated 2-core. The source question is Jerrum–Patel, arXiv:2510.01466v2, section 7, https://arxiv.org/html/2510.01466v2#S7. Their Theorem 3 establishes a zero-free neighborhood of the positive axis under a degree cap, not a sector. The existing degree-four counterexample and strong-transfer rigidity are not contradicted.

## 1. Exact reduction to weighted matchings

Write P_H(w) = sum over matchings M of H of the product of w_e over e in M, counting parallel edges as distinct choices. A selection of vertices of L(H) is independent exactly when the corresponding edges form a matching of H. For each unselected e the l_e pendant vertices are unrestricted, and for each selected e all those leaves are forbidden. Thus, for z != -1,

    I(G,z) = (1+z)^(sum_e l_e) P_H(w),
    w_e = z/(1+z)^(l_e).

At z=0 this polynomial equals 1. It is enough to treat z = r exp(i theta), r>0 and 0<=theta<pi/2, since real coefficients give conjugation symmetry.

## 2. Matching path-tree accretivity lemma

For a fixed complex edge-weight assignment w on a loopless multigraph H, choose square roots a_e with a_e^2=w_e and any real angle phi. Suppose

    sum_{e incident to v} |Im(exp(-i phi) a_e)| < cos(phi)

for every vertex v, with cos(phi)>0. Then P_H(w) != 0.

Proof for a tree T: orient each edge arbitrarily and let S be the skew-symmetric matrix with S_uv=a_e, S_vu=-a_e along an oriented edge u->v and all other entries zero. The permutation expansion of det(I+S) equals P_T(w): a tree permits only fixed points and disjoint edge transpositions, and each transposition contributes a_e^2. The Hermitian part of exp(-i phi)(I+S) has diagonal cos(phi) and off-diagonal entries of modulus |Im(exp(-i phi) a_e)|. The strict row-sum inequality makes it positive definite, by the quadratic form estimate 2|x_u x_v| <= |x_u|^2+|x_v|^2. A matrix with positive definite Hermitian part has zero kernel, so the determinant is nonzero.

For general H and distinguished v, construct a finite rooted tree T(H,v): for every incident edge e=vu attach a separate child carrying a copy of T(H-v,u), the new edge having weight w_e. This unfolds vertex-simple walks; parallel edges give separate children. At a nonroot tree vertex the parent edge is one of its original incident edges and all child edges have other original endpoints not yet visited. Consequently the incident weights are a submultiset of the weights at its original vertex, and the same strict row inequality holds. Every subtree and forest also satisfies it.

Induct on |V(H)| to establish both P_H != 0 and

    P_H/P_(H-v) = P_T(H,v)/P_(T(H,v)-root).

The empty graph and one-vertex cases are immediate. For each proper induced subgraph, nonvanishing is available by induction. The exact matching deletion recurrence gives

    P_H/P_(H-v) = 1 + sum_{e=vu} w_e / (P_(H-v)/P_(H-{v,u})).

The same recurrence at the tree root has precisely the same terms by the induction hypothesis for T(H-v,u); all tree denominators are nonzero by the determinant proof. Hence the ratio equals the nonzero tree ratio and P_H != 0. This proves the lemma including parallel edges. No determinant identity for a cyclic graph is presumed.

## 3. Uniform control of the pendant-leaf perturbations

Set q=|1+z|, psi=arg(1+z), phi=theta/2. Then q>=max(1,r), 0<=psi<=theta. Use the square roots

    a_e = sqrt(r) exp(i theta/2) (1+z)^(-l_e/2),

where the power uses the continuous logarithm of 1+z in the right half-plane. The rotated imaginary part in the lemma has modulus

    b_l = sqrt(r) q^(-l/2) |sin(l psi/2)|.

For l=0 this is exactly zero, regardless of the size of r. For l=1, b_1 <= sin(theta/2).

For l=2, q^2=1+r^2+2r cos(theta) >= 4r cos^2(theta/2), and sin(psi)<=sin(theta), so

    b_2 <= sin(theta)/(2 cos(theta/2)) = sin(theta/2).

Thus if all l_e<=2 each row sum is at most d sin(theta/2), strictly less than cos(theta/2) when theta<2 arctan(1/d). This proves the sharper sector.

For arbitrary l>=2, along the radial segment from 0 to z the exact derivatives are

    d psi/dr = sin(theta)/q^2,
    d log(q)/dr = (r+cos(theta))/q^2.

Their ratio is at most tan(theta), and both functions start at zero. Therefore psi<=tan(theta) log(q). Put x=(l-1)log(q)/2. Since sqrt(r/q)<=1, l/(l-1)<=2, and |sin y|<=|y|,

    b_l <= 2 tan(theta) x exp(-x) <= (2/e) tan(theta).

The l=1 bound also lies below (2/e)tan(theta) for positive theta (sin(theta/2)<=tan(theta)/2). At theta=0 all rotated imaginary parts vanish. Each row sum is therefore at most (2d/e)tan(theta). At theta=arctan(1/d) this is 2/e < cos(pi/8) <= cos(theta/2), and smaller angles also work. This proves Theorem 1. For d=2 the criterion also holds at theta=pi/6: 4/(e sqrt(3)) < cos(pi/12) (e>8/3 and cos(pi/12)>sqrt(3)/2 suffice). All inequalities are exact.

## 4. High-girth structure and Corollary 2

If a vertex v has three neighbors u1,u2,u3 of original degree at least two, choose an extra neighbor xi != v of each ui. When the girth is at least six, all seven vertices are distinct: coincidences would create a triangle or four-cycle. Edges between first neighbors, from v to second neighbors, from a first neighbor to another arm's second neighbor, or between two second neighbors respectively create cycles of length three, three, four, or five. Thus the seven vertices induce S222. Its exclusion proves that the nonleaf core has maximum degree at most two.

In any connected component of G of order >=3, all vertices outside this core are private leaves adjacent to core vertices. The core is connected: an internal vertex of a path between two core vertices cannot have original degree one. Hence it is a path, a cycle, or a singleton. Each is the line graph of a path or a cycle of maximum degree at most two (a singleton is the line graph of K2). Apply Theorem 1 with d=2, which permits arbitrary numbers of leaves, obtaining the pi/6 sector. If G is subcubic and the core contains at least two vertices, every core vertex has at most two leaves, so the stronger angle applies. A singleton core gives a star of at most three leaves: its polynomial (1+z)^l+z is nonzero for Re(z)>=0, because for z !=0 in this half-plane |1+z|>max(1,|z|). Components K1 and K2 have linear polynomials with negative real zeros, and disjoint unions multiply. This proves both forms of Corollary 2.

## 5. Subcubic claw-free cores and Corollary 3

Every connected simple subcubic claw-free graph other than K4 is the line graph of a loopless multigraph of maximum degree at most three. Here is a direct construction, avoiding a reliance on a graph-classification citation.

Two distinct triangles sharing a vertex must share an edge, by maximum degree three. Their union is a diamond (K4 minus an edge) or K4. In a diamond the two vertices of degree three within the diamond are saturated, and the remaining two vertices each have at most one exterior edge. No other triangle can overlap the diamond: its saturated vertices have no exterior neighbors, and its two other vertices are nonadjacent. K4 is a whole component. Hence all triangle-containing parts are disjoint isolated triangles or diamonds. Any vertex outside these parts has degree at most two, because a degree-three vertex with no triangle would center a claw.

Represent each vertex of the core by a distinct edge of a provisional multigraph. For a triangle part, use three edges incident to a common vertex, each with a distinct free endpoint. For a diamond with saturated vertices c1,c2 and nonadjacent outer vertices a,b, represent c1,c2 by two parallel edges between u,v, represent a by an edge incident to u with free endpoint, and b by an edge incident to v with free endpoint. For every vertex outside these parts, start with an edge having two free endpoints. The only remaining adjacencies in the core are edges outside the triangle/diamond parts. For each such adjacency identify one as-yet-free endpoint of each of the two corresponding provisional edges, using a distinct free endpoint for each adjacency. There are enough endpoints by the degree observations above. No identification is reused, so it creates only a degree-two host vertex and exactly the required adjacency; it cannot create a loop or unintended adjacency. The initial local host vertices have degree at most three. This constructs the claimed line graph, including isolated vertices. The K4 core case in a subcubic graph has no room for leaves and is a whole component with polynomial 1+4z.

As in Corollary 2, in each connected component of order >=3 the nonleaf core is connected and every other vertex a private leaf. A core with at least two vertices has at most two leaves attached at each vertex; singleton cores and components of order <=2 were handled above. Apply the sharper form of Theorem 1 with d=3 to obtain the asserted sector.

Finally let G be subcubic and induced-S222-free. An induced claw in its nonleaf core has center v and three independent first neighbors ui. Each ui has an additional neighbor xi !=v in G. The degree-three center has no further neighbors; first neighbors are independent, so each xi is outside the first-neighbor set and not adjacent to v. If no cycle of length four or five through v exists, the xi are all distinct, no xi is adjacent to another uj (a four-cycle through v), and no xi is adjacent to another xj (a five-cycle through v). Thus the seven vertices induce S222, a contradiction. This proves the local cycle obstruction and in particular the no-C4/no-C5 case.

## 6. Research consequence and limits

This is a positive sector result for a structural subclass of the unresolved subcubic frontier, rather than a new counterexample. It also covers arbitrary-degree high-girth S222-free graphs, with a sector independent of the leaf count. A degree-three counterexample cannot consist solely of a claw-free nonleaf core and pendant decorations, even with irregularly placed leaves or arbitrarily long core paths, cycles, triangles and diamonds. Any counterexample must exploit a claw in the nonleaf core protected by short cycles.

The source question was checked directly in the HTML v2 source, section 7. A preliminary search found special real-rooted centipede and uniform caterpillar results (Bencs, arXiv:1703.05409; those named families do not by themselves establish the arbitrary-decoration theorem). The matching path-tree identity is a standard method; the contribution here is the rotated accretivity bound and its structural consequences. No comprehensive external priority search or independent review is claimed; no original-problem count or authoritative status is changed. The proof uses no computational inference.
