# Uniform subdivision residues: exact distance-partition classification on regular skeletons

Agent 29, 2026-12-01, run `agent29-draw15-directed-2026-12-01T14:20:07.915Z`. Companion to the planar bipartite distance-perfect-code complexity dossier. This is a new structural theorem, not an additional original-problem solution count. Independent review and wider priority assessment remain pending.

## 1. Statement

Let G be a finite connected simple k-regular graph, k>=3. Fix a positive integer d, put L=2d+1, and replace every edge e by an internally disjoint path of length ell_e>=L. Assume all lengths are congruent to the same c in {0,...,L-1} modulo L. Call the resulting graph H.

**Theorem 1 (complete regular-skeleton reduction).** If c=0, H has exactly one distance-d perfect code. If c!=0, put

    g=gcd(c,L), M=L/g=2h+1, t=c/g.

Then all valid signed port labels are divisible by g. There is a bijection between the distance-d perfect codes of H and nonempty sets C of vertices of G satisfying the following exact distance-partition conditions. Let V_j={v:dist_G(v,C)=j}. The covering radius is h. Define

    p_0=0, b_0=k;
    p_j=1       if (jt mod M) is in {1,...,h},
    p_j=k-1     otherwise,                         1<=j<=h;
    b_j=k-p_j.

Every vertex of V_j, for 1<=j<h, has p_j neighbors in V_(j-1) and b_j in V_(j+1). Each vertex of V_0 has k neighbors in V_1. Every vertex of V_h has p_h neighbors in V_(h-1) and b_h in V_h. In particular these are completely regular codes with an explicitly prescribed intersection array. The distance partition determines the perfect code uniquely, not merely up to multiplicity.

The equivalence extends to a connected bipartite (k,l)-biregular skeleton with k,l>=2 and max(k,l)>=3: replace k in the definition of p_j,b_j by the degree on the vertex's side. The quotient then consists of 2(h+1) color-level classes, forming one weighted path, with terminal classes B_0 and W_0 and middle edge B_h--W_h. The gcd restriction, uniqueness for c=0, and bijection still hold. This includes all bipartite k-regular skeletons.

Consequences proved below: exact allowed orders for simple connected regular or biregular skeletons of prescribed degrees, common cardinality for all codes of a fixed instance, a spectral obstruction and an exact algorithm parameterized by eigenspace dimensions, and a complete explicit classification of uniformly subdivided prime-power Hamming graphs.

## 2. Port-state proof

Recall the elementary correspondence proved in [the general subdivision-state theorem](subdivision-state-agent29.md) and restated in [the two-residue hardness manuscript](two-residue-cubic-agent29.md). At each v of G choose r_v in {0,...,d}. At positive label choose one incident edge, writing a(v,e)=r_v on this edge and -r_v on all other edges. At zero every signed port is zero and there is no chosen edge. The exact conditions are

    a(v,e)+a(w,e) = c (mod L),       e=vw.          (1)

Since ell_e>=L, (1) is necessary and sufficient for the two endpoint balls and the uniquely determined consecutive interior balls of size L to partition the path. Endpoint balls have d+a(v,e) interior vertices on the path from v. Every skeleton vertex has its own unique covering center, because two skeleton vertices have distance at least L. Every remaining center is more than d from every skeleton vertex and its ball stays inside one path. The congruence in (1) implies that the untiled interior length ell_e-L-a(v,e)-a(w,e) is a nonnegative multiple of L: the signed sum lies in [-(L-1),L-1]. These facts give a genuine bijection.

For c=0, edge (1) forces equal magnitudes at both endpoints. Connectedness gives a constant r. If positive, every edge must be selected by exactly one endpoint, so |E|=|V|. This is impossible for a regular k>=3 graph or a (k,l)-biregular graph with k,l>=2 and max(k,l)>=3: in either case the average degree exceeds two. Thus r=0 everywhere, giving the unique code.

### 2.1 Eliminate all nonzero cosets of g

Assume c!=0. Equation (1) implies r_v = +/- r_w (mod g) on every edge. Thus, throughout G, the unordered residue pair {r_v mod g, -r_v mod g} is constant. Suppose it is not {0}. Since g divides the odd integer L, g is odd, and the two members of this pair are distinct. Fix a representative a in {1,...,g-1}. For each v choose the unique x_v in {r_v,-r_v} with x_v=a (mod g). The labels are nonzero. There is a unique j_v in Z/M with

    x_v = a+j_v c (mod L).

Conversely each j determines exactly one such x in [-d,d], which is nonzero. If the signed port at v equals x_v, then the signed port at its neighbor w must be -x_w, and x_w=x_v-c modulo L, so j_w=j_v-1. If the port equals -x_v then j_w=j_v+1. These two levels differ because M is odd and >=3. At a vertex of level j the number P_j of edges down (j-1) and B_j up (j+1) are (1,k-1) or (k-1,1) according as x_j is positive or negative. They are both positive. Thus every level is present. If n_j is its size, double counting consecutive-level edges gives n_j B_j=n_(j+1) P_(j+1). Multiply these identities over the cycle Z/M, canceling all positive n_j:

    1 = product_j B_j/P_j = (k-1)^(sum_j sign(x_j)).    (2)

The exponent is odd because M is odd, hence nonzero, a contradiction to k-1>1.

For a (k,l)-biregular bipartite graph, the type graph on (side,j) is a single 2M-cycle: each step increases j by one and switches sides; M is odd. All type classes are present because both possible directions have positive degree at every vertex. Multiplying the consecutive-type count identities along this cycle instead gives

    1 = ((k-1)(l-1))^(sum_j sign(x_j)).                 (3)

The base exceeds one and the exponent is nonzero. This again contradicts the existence of the nonzero coset. Thus in either case r_v is divisible by g for every v. Notice why the degree-two cycle case is exceptional: the base in (2) or (3) may then equal one.

### 2.2 Fold the zero coset into a path

Write r_v=g r'_v, so r'_v is in {0,...,h}, since d=(gM-1)/2. Divide (1) by g and multiply by the inverse of t modulo M. For each v there is a unique j_v in {0,...,h} with

    r'_v = |jt|_M,

where |z|_M denotes the absolute value of the unique representative in [-h,h] of z modulo M. Indeed multiplication by t permutes the sign pairs in Z/M. At positive j, the normalized signed port (a/g)t^(-1) is either +j or -j. The selected port is +j if the representative of jt is positive, and -j otherwise; all other ports have the opposite sign.

The normalized edge relation is that the two ports sum to 1 modulo M. For 1<=j<h, a +j port has its neighbor at level j-1 (its port is -(j-1)), while a -j port has its neighbor at j+1 (its port is +(j+1)). At j=h the latter neighbor is also h, because h+1=-h modulo M. At j=0 the neighbor is level 1 with port +1. It follows at once that the local degree requirements are exactly the ones stated in Theorem 1. Since p_j>0 for j>=1 and b_j>0 for j<h, connectedness and nonemptiness force every level to occur. From any vertex at level j there is a descending path of length j to level 0, and no path can reach level 0 in fewer than j edges because adjacent levels differ by at most one. Hence the levels are exactly distance classes from C=V_0.

Conversely, from a set C with the required distance partition, assign r_v=g|jt|_M to a level-j vertex. Set its normalized ports to +j on all edges to level j-1, and -j on all other incident edges. When the representative of jt is positive, the first category has exactly one edge; choose it. When negative, the second has exactly one; choose it. At zero choose nothing. At the top level, an edge inside V_h has two -h ports, whose sum -2h equals 1 modulo M. All other edges also satisfy the normalized relation by construction. Multiplying back by gt yields (1). The chosen port is uniquely determined by the distance partition, hence by C. This proves both directions, including the biregular case with the degree-specific p_j,b_j.

## 3. Exact order spectrum and common code size

For k-regular graphs define positive rational ratios w'_0=1 and

    w'_(j+1)=w'_j b_j/p_(j+1),      0<=j<h.

Scale to the unique positive integer vector w with gcd(w_0,...,w_h)=1. Every level has size n_j=m w_j for some positive integer m: the edge count identities force proportionality, and the primitiveness gives an integer scale (Bezout). In particular n=m W, W=sum_j w_j. An explicit formula is obtained by writing epsilon_j=+1 when p_j=1 and -1 when p_j=k-1. For j>=1 let

    E_j=sum_(i=1)^(j-1) epsilon_i - (1-epsilon_j)/2,
    u=max(0,-min_(j>=1) E_j).

Then w_0=(k-1)^u and w_j=k(k-1)^(u+E_j). The recurrence follows directly; the entries have gcd one because w_0 is a power of k-1 and either w_0=1 or some other entry equals k. This makes the divisibility test explicit.

**Theorem 2 (all allowed regular orders).** For fixed k,h,t with c!=0, there is a connected simple k-regular skeleton on n vertices satisfying Theorem 1 if and only if n=m W for a positive integer m such that

    m w_(j+1)>=b_j and m w_j>=p_(j+1)    (0<=j<h),
    m w_h>=b_h+1 and m w_h b_h is even.                 (4)

The first inequalities are necessary because edges between two consecutive classes form a simple biregular bipartite graph with those two prescribed degrees. The last conditions are necessary for the simple b_h-regular induced graph at the top. They are sufficient: construct each consecutive-class link independently as a simple biregular bipartite graph; for positive sizes a,b and degrees r,s with ar=bs and r<=b,s<=a, use edges numbered i=0,...,ar-1 joining floor(i/r) on the first side to i mod b on the second. Every left block has distinct endpoints and every right vertex occurs s times. For the last class construct a simple b_h-regular graph by a circulant on m w_h vertices, connecting opposite offsets +/-1,...,+/-floor(b_h/2), and also the antipodal offset when b_h is odd (then the order is even). Condition (4) guarantees these are distinct nonzero offsets. The resulting graph may be disconnected, but every component meets every level. Pick a nonbridge edge in one component (possible since its minimum degree is k>=3) and an edge of the same level type in another component (present because the prescribed degrees are positive). Remove the two edges and reconnect crosswise, with endpoints of corresponding types still matched. There were no edges between components, so simplicity is preserved. The first component stays connected after its deletion; the second remains connected or splits into two parts each incident to a new edge. Hence the operation merges both components, preserving all local degrees and the distance partition. Iterate to obtain a connected graph. This proves sufficiency without relying on random constructions.

For bipartite k-regular G each level has equal numbers of vertices on the two sides. Indeed the consecutive-type edge identities imply that each of the two alternating sequences of side-level counts is proportional to w_j, and the edge count between the two top classes (both have b_h>0) forces the two scale factors equal. Thus the exact bipartite order conditions are n=2mW with the first inequalities of (4) and m w_h>=b_h instead of its last two conditions. Sufficiency uses simple biregular links between the two alternating sequences and at the top, then the same cross-component switching respecting sides. For (k,l)-biregular G with k!=l, apply the same procedure directly to the single doubled type path of Theorem 1: take its unique primitive positive integer vector z solving each edge count equation z_i Q_ij=z_j Q_ji; each class size is m z_i. This gives the exact pair of side orders (m sum_B z_i,m sum_W z_i), for precisely those positive integers m for which each of the two class sizes on every link is at least the degree from its opposite class. There are no within-type links in the doubled path. The link construction and merging prove sufficiency. These are existence theorems over arbitrary skeletons, not claims that divisibility alone decides a given skeleton or that the constructed graph is planar.

For every skeleton and arbitrary long lengths of the common residue, the port formula gives

    K=|V(G)| + [sum_e (ell_e-L)+sum_v (deg_G(v)-2)r_v]/L.       (5)

This follows by summing the number of interior L-balls and noting that sum of all signed ports at v equals (2-deg_G(v))r_v. The class sizes are uniquely forced, and r_v is a fixed function of the level, hence all perfect codes of H have the same K. For a regular skeleton, sum_v r_v=m g sum_j w_j |jt|_M. The biregular formula uses the side-specific class sizes and degrees. For c=0, (5) with r=0 gives the unique code size.

Example: c=d+1 gives g=1,t=d+1,h=d. The signs alternate starting with minus, so w=(k-1,k,...,k) and W=k(d+1)-1. For k=3 the bipartite order is therefore a multiple of 2(3d+2). Theorem 2 realizes every such order in simple connected cubic bipartite skeletons. Planarity and 3-connectivity require additional arguments and are not asserted by this realization. At h=1,t=1 the problem reduces to ordinary efficient domination on G; at h=1,t=2 it reduces to dominating induced matchings (the level-1 set induces a perfect matching). These latter ordinary graph problems and completely regular codes are established notions, not novelty claims.

## 4. Spectral obstruction and exact parameterized algorithm

The (h+1)-by-(h+1) quotient matrix Q of a k-regular distance partition has Q_(j,j-1)=p_j, Q_(j,j+1)=b_j, Q_(h,h)=b_h, all other entries zero. For the biregular version use the doubled path quotient just described. It is diagonally similar to a real symmetric tridiagonal matrix with positive offdiagonal entries: use the square roots of the positive size weights. Such a matrix has simple eigenvalues, because the first coordinate of any eigenvector determines every subsequent coordinate by its tridiagonal recurrence, and no nonzero eigenvector can have first coordinate zero. The adjacency matrix A of G intertwines with Q on the column space of the class indicator matrix P, A P=P Q, whose columns are independent because all classes are nonempty. Every eigenvalue of Q must therefore occur in A. This is an exact spectral rejection test for a given G, not a sufficient test.

Let f be the integer characteristic polynomial of Q. Put U=ker f(A) over Q (the rational numbers); it contains every class indicator and hence the indicator of C, also when C is the union of the two level-0 color classes. Let r=dim U. Row-reduce a rational basis of U to find r vertex coordinates on which restriction is injective (choose an invertible r-by-r minor of its basis matrix). Enumerate the 2^r possible binary values on those coordinates; each yields a unique rational vector of U. Retain the vectors with every coordinate in {0,1}, nonempty support, and test the exact distance degree conditions by a breadth-first search. Each retained vector yields one perfect code, and every perfect code is obtained once. Thus decision and exact counting on the uniform-residue instances run in 2^r poly(|V(G)|,d) arithmetic/bit time, plus input reading; explicit code reconstruction takes polynomial time in |V(H)|. Integer polynomial evaluation and rational Gaussian elimination have polynomial bit complexity here (the degree of f is at most 2h+2, and its coefficient/entry bit lengths are polynomial in the numerical parameters). In particular r is the sum of the adjacency-eigenvalue multiplicities of the simple roots of f which occur in A, and the method is polynomial when this sum is O(log |V(G)|). The spectral test and algorithm require no numerical eigenvalue approximation.

## 5. Complete Hamming-graph classification

Let H(s,m) be the m-fold Cartesian product of K_s, with s>=2 and m>=1, degree k=m(s-1)>=3. Its vertices are length-m words over an s-letter alphabet, adjacent when they differ in exactly one coordinate. Suppose all edges are subdivided to lengths >=L with common residue c. For c=0 the unique-code conclusion of Theorem 1 holds. For c!=0 the only possible reduced parameters are h=1,t=1, equivalently L=3g and c=g. In this case existence is precisely existence of an ordinary one-error perfect code on H(s,m). For a prime-power alphabet s this is equivalent to

    m=(s^a-1)/(s-1) for some integer a>=1.             (6)

The proof uses the distance partition, as follows.

For s>=3, if h>=2 then V_1 is independent and every neighbor of a level-0 vertex lies in V_1. But every vertex has two adjacent neighbors differing in the same coordinate, a contradiction. Thus h=1. If t=2 then p_1=k-1 and b_1=1; V_0 is independent and its complement induces a matching. For s>=4 a coordinate line (clique K_s) has at most one V_0 vertex and at least three complement vertices, an immediate contradiction. For s=3, every coordinate line must have exactly one V_0 vertex (otherwise three complement vertices induce a triangle). Each complement vertex then has one complement neighbor in each dimension, hence at least m>=2 since k>=3, also a contradiction. Thus t=1.

For s=2 the hypercube has a distinct coordinate flip for each of its k=m incident edges. Suppose h>=2 and p_1=k-1. A vertex x at level 1 has k-1 neighbors x^i at level 0 and a unique neighbor y=x^j at level 2. For every i!=j, the vertex y^i is adjacent to x^i at level 0 and to y at level 2, hence has level 1. Together with x, this gives all k neighbors of y at level 1, contradicting p_2<=k-1. Thus p_1=1. Choose a level-0 vertex x and two different flips i,j. Its two neighbors x^i,x^j are at level 1. The vertex y=x^i^j cannot have level 0 because x^i would have two neighbors at level 0; it cannot have level 1 because h>=2 forbids edges within V_1. Hence y is at level 2 and has at least two neighbors at level 1, forcing p_2=k-1. If h>=3, y has exactly one neighbor z=y^j at level 3 (renaming the unique up coordinate). For every i!=j, z^i is adjacent to the level-1 vertex y^i and to the level-3 vertex z, hence has level 2. Together with y all k neighbors of z are at level 2, contrary to p_3<=k-1. Hence h=2. But then the level sizes are in ratio (1,k,k), so 1+2k divides 2^k, impossible. This rules out every h>=2. Finally h=1,t=2 gives size ratio (k-1,k), so 2k-1 divides 2^k, also impossible. Again only h=1,t=1 survives.

When h=1,t=1, the quotient conditions say exactly that V_0 is a 1-perfect code: each vertex outside it has precisely one neighbor in it, and every neighbor of a vertex in it lies outside. For any alphabet the necessary count is 1+m(s-1) divides s^m. If s=p^e is a prime power, this count implies 1+m(s-1)=p^b. Since p^e-1 divides p^b-1, division of b by e shows e divides b: the remainder R<e would otherwise give 0<p^R-1<p^e-1 congruent to zero. Therefore b=ea and (6) holds. Conversely over the finite field F_s, form the a-by-m parity-check matrix with one nonzero representative of every one-dimensional subspace of F_s^a as a column. Its kernel is a 1-perfect code: for any word outside the kernel its nonzero syndrome is a unique nonzero multiple of one column, and changing that coordinate by the indicated amount yields the unique kernel word at distance one. This includes a=1, the complete graph case. Thus (6) is sufficient and necessary. The theorem concerns the new uniform-subdivision classification; the finite-field Hamming code construction itself is classical.

If k=2, the connected regular skeleton is a cycle, and its subdivision is again a cycle. For all lengths >=L it has distance-d perfect codes exactly when its total order sum_e ell_e is divisible by L, and then exactly L cyclic phase choices, by tiling the cycle by disjoint consecutive L-vertex balls. This explains the excluded degree-two case separately.

## 6. Scope and reproducibility

This closes the structural classification for all common residues on regular and biregular skeletons, and determines exactly the allowed orders over arbitrary connected simple skeletons and the prime-power Hamming family. It does not settle the computational complexity for every prescribed equitable path quotient on planar cubic bipartite skeletons. In particular the two-residue hardness proof is not replaced by a single-residue hardness proof here.

Scoped literature searches 2026-12-01 located the classical regular-code/equitable-partition framework, the classical efficient-domination and efficient-edge-domination interpretations, and domination subdivision-number literature, but not the gcd obstruction, uniform-residue quotient equivalence, or the Hamming-subdivision classification given here. Priority remains provisional. The new results are analytic, not inferred from computation. The adjacent checker `check-uniform-residue-regular-agent29.py` compares complete direct port-state families and complete distance partitions (reusing the generic port-CSP and literal graph-radius exact-cover routines from the prior two-residue checker), and independently checks the order-spectrum constructions and spectral enumeration. Local replay: 912 exact state-family comparisons (188 states), 120 literal full-subdivision exact-cover comparisons (39 codes), 544 exact simple connected skeleton realizations (133,298 vertices in total; 80 larger cases skipped by the explicit 1,800-vertex cap), 36 forced two-component switch mergers, 204 exact rational spectral enumeration comparisons (27 states; maximum tested nullity seven), and 15,842 word-by-word finite-field Hamming syndrome checks. All completed tests passed. The proofs do not depend on these finite ranges.
