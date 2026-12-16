# Absolute logarithmic distinguishing order at any fixed girth

**Theorem.** For each fixed integer g>=3 there is a constant C_g, independent of the order, exponent and primary ranks of the finite abelian groups H,K, such that any two nonisomorphic groups of equal order h have different nowhere-zero incidence-sum-colouring counts on a connected simple bipartite cubic graph of girth at least g and order at most C_g log P_min(H,K). Together with the existing unrestricted lower bound, the minimum order in this class is Theta_g(log P_min). Every resulting graph is bridgeless and has no cut vertex. No 3-connectivity or planarity for g>=6 is asserted (the latter is impossible by Euler's formula).

The proof is a new separating transfer from connected bipartite cubic loopless multigraphs of order N to simple bipartite cubic graphs of girth at least g and order O_g(N), uniformly for all sufficiently large h. It is not an exact linear-combination identity at that size: common rational approximations to the integer counts have error <1/4. The small-h regime uses the earlier fixed-girth colored-prime-cover existence theorem. The starting multigraph detector is the [face-balanced theorem](face-balanced-planar-bipartite-cubic-agent99.md). For the final geometric expansion we use the argument of [the absolute logarithmic planar theorem](absolute-log-planar-bipartite-cubic-agent99.md), with a new gadget and new spectral analysis. Independent review is requested; no new original-problem count is claimed.

## 1. A fixed high-girth cap with a uniformly nearly separable long-chain weight

Write S=H\\{0}, Q=h-1, R=Q-1, X=S x H, n=hQ. A half-edge state (a,b) records the nonzero edge label a and the sum b of the other labels at its endpoint. The ordinary edge tensor E on X has entries [a=c][b!=d] on states (a,b),(c,d). It is invertible, self-adjoint, with eigenvalue Q on the a-only subspace A and -1 on A^perp. All norms below are Euclidean operator norms unless specified. Constants in O_g are independent of H.

Fix a connected simple bipartite cubic graph of girth at least max(g,6); such graphs exist for every fixed g. For completeness, start with K_{3,3}, choose a spanning tree, and take a finite regular voltage cover separating every nontrivial reduced fundamental-group word represented by a closed nonbacktracking walk of length <max(g,6). There are finitely many such words. For a reduced nonempty word of length l in a free group, its successive steps along the path 0,1,...,l prescribe partial permutations for the generators, consistently and injectively: at an intermediate vertex a conflict would require two adjacent inverse letters. Extend these partial permutations to permutations of the path vertices. The word moves 0 to l. Taking the product of these finite permutation representations and restricting to the image gives one finite quotient separating all the words. The resulting connected regular cover preserves simplicity, bipartiteness and cubic degree, and contains no shorter cycle. This constructs a fixed graph, independent of H.

Delete an edge to obtain a two-port cap with opposite-color degree-two terminals. It stays connected because a bipartite cubic graph has no bridge (degree balance on either side of a bridge is impossible modulo 3). The terminals are at distance at least g-1. Concatenate a copy of the cap and a reversed copy by an ordinary edge, giving another cap whose conditional matrix M is symmetric: if the first matrix is M0, the new one is M0 E M0^t. This cap has two nonadjacent degree-two terminals, all other degrees three, and girth at least max(g,6). It has a fixed number m0 of internal edges. Write W=E M E and W0=h^(-m0) W.

**Uniform entry expansion.** There is an integer q, depending only on the fixed cap, such that on all states x=(a,b), y=(c,d),

    W0(x,y) = c_h - h^(-2)([b=0]+[d=0]) + O_g(h^(-3)),
    c_h = 1 - q/h + binom(q,2)/h^2.                       (1)

Indeed, sample the m0 internal edge labels independently uniformly in H before enforcing nonzero labels and comparisons. The bad events are: one internal label zero, one equality of endpoint incidence sums on an internal edge, or one equality with an exterior incidence sum at a terminal. Every bad event is one affine equation, with coefficients +/-1 on its support. The supports have size 1 for the zero events, size 3 or 4 for internal comparisons (the shared edge cancels), and size 2 for each of the two exterior comparisons. In particular the exterior equations are x1+x2=b and y1+y2=d, on the two pairs of terminal labels. Their supports are disjoint.

Any two distinct nonsingleton supports intersect in at most one variable. For internal comparisons on adjacent edges this follows from absence of triangles: they share just the third edge at their common endpoint, if it exists. For disjoint comparison edges a shared variable is an edge connecting their endpoint sets; two such connecting edges would create a triangle or quadrilateral. An exterior support meets any internal comparison support in at most one variable, since the incident comparison cancels one terminal label, and a nonincident comparison containing both would create a triangle. Thus all q single events have probability 1/h, and any pair has probability 1/h^2: solve a variable unique to one equation, then a variable with unit coefficient in the remaining equation. This argument works in every finite abelian group, not just fields.

Every triple containing an internal comparison has a variable unique to that equation (support >=3, intersection <=1 with either other equation), and hence probability 1/h^3 by the same unit-pivot argument. Among triples involving only exterior comparisons and zero events, the only exceptions are one exterior comparison and the two zero events for its own pair. Those have probabilities h^(-2)[b=0] and h^(-2)[d=0]. All other such triples have an equation with a unique variable and probability 1/h^3. Any set of at least four distinct events contains a nonexceptional triple: the two exceptional triples are disjoint, and the set cannot have all its triples exceptional. Its probability is bounded by h^-3. Inclusion-exclusion now proves (1), with remainder at most 2^q h^-3, uniformly even in the boundary labels and the group structure.

Let C be the orthogonal constant projection on X and 1 the all-ones vector. Put

    A_c = h^(-1) E^(-1) W0 = h^(-(m0+1)) M E.

Since E^(-1)1=1/Q and ||E^(-1)||=1 for h>=2, (1) gives A_c=c_h C+O_g(h^-3/2). In detail the rank-one term involving u(a,b)=[b=0] is bounded by h^-3||u||||1||=O(h^-3/2), its transpose no larger, and the entrywise remainder has norm O_g(n h^-3)/h=O_g(h^-2).

For all sufficiently large h there is exactly one eigenvalue lambda of A_c near c_h, simple, real, positive and equal to 1+O_g(h^-1). Its spectral projection P satisfies P=C+O_g(h^-3/2). These claims follow by integrating the resolvent on the circle |z-c_h|=1/4: the normal comparison has uniformly bounded resolvent there, the perturbation is O_g(h^-3/2), and Neumann inversion, homotopy and the resolvent identity give the projection estimate and its rank one. Real coefficients and simplicity give reality. The remainder A_c=lambda P+L satisfies PL=LP=0 and ||L||=O_g(h^-3/2). Choose its right eigenvector v with mean 1 by normalizing P1; then ||v-1||_2=O_g(h^-1/2), in particular v is uniformly bounded in sup norm. Define w=W0 v/n. From (1),

    w(a,b)=c'_H-h^-2[b=0]+O_g(h^-3),   c'_H=1+O_g(h^-1).   (2)

The constant c'_H includes the other terminal's averaged zero-indicator contribution. Symmetry of W0 gives E A_c=A_c^t E, and E v=(Q/lambda) w; hence w is a left eigenvector and P=v w^t/(w^t v). The denominator is n(1+O_g(h^-1)).

Concatenate k=16 copies of the cap with ordinary joining edges. Its effective edge tensor, normalized by the common rational scalar h^(1-k(m0+1)), is

    W_k = h E A_c^k
        = (h Q lambda^(k-1)/(w^t v)) w w^t + h E L^k.

The scalar is positive, 1+O_g(h^-1), and the last term has norm O_g(h^(2-3k/2))=O_g(h^-22). Absorbing the square root of the scalar into w proves the uniform entrywise representation

    W_k(x,y)=u_H(x) u_H(y)+O_g(h^-22),
    u_H(a,b)=c_H+d_H[b=0]+O_g(h^-3),
    c_H=1+O_g(h^-1), d_H=O_g(h^-2).                    (3)

The profile u_H is an analytic device, not a purported physically realizable one-port cubic cap. All normalizations of physical tensors themselves are rational and depend only on h and g.

## 2. A two-relay high-girth gadget approximating a squared operator

Take two main cubic vertices, each with one exterior port, connect them by an ordinary edge, and connect their remaining stubs via the long chain from Section 1. It is a connected simple bipartite two-port gadget, with all internal degrees cubic except the two terminals, which are opposite-color degree two. Each cycle wholly within the cap chain has girth >=g; a cycle using the main joining edge must use the long alternative path through the caps and therefore also has length >=g. The gadget size depends only on g. Normalize its conditional tensor by the same scalar as W_k, and call its operator (conditional tensor times E) T_g. Concatenating ell copies of the physical gadget realizes E T_g^ell, times a known common rational scalar. The main terminal vertices are adjacent, but will later occur in sufficiently long chains to force global girth.

Let J[(a,b),(c,d)]=[a+b=c+d], and A_swap[(a,b),(c,d)]=[a=d,b=c]. Since a,c are nonzero, the latter is a partial involution. B=J-A_swap is the unweighted free-stub cubic relay. On total t=a+b=c+d the remaining stub label is e=t-a-c, so its cavity sum is a+c. With the profile in (3), the weighted relay has matrix

    B_u[(a,b),(c,d)] = [a+b=c+d][e!=0] u_H(e,a+c).

It satisfies ||B_u-c_H B||=O_g(h^-2): the d_H term is supported on a+c=0 within each total block, a partial permutation of norm <=1; the O_g(h^-3) entry remainder has block size Q, hence norm O_g(h^-2). Also ||B^-1||<=Q+1. For a nonzero total, the partial involution in the block has one omitted index; on the zero-sum subspace on the other Q-1 indices, B is minus an involution. On the span of the omitted unit vector and the normalized sum of the others it is the matrix [[1,sqrt(Q-1)],[sqrt(Q-1),Q-2]], of determinant -1 and norm at most Q+1. For total zero the involution is full, and the constant and orthogonal subspaces give inverse norms at most 1 (Q>=3). Therefore, putting T0=B E and T_u=B_u E, we have

    T_u=(I+S_H)c_H T0,   ||S_H||=O_g(h^-1).            (4)

By (3) the rank-one main term of the long stub wire separates the two vertex weights, so gives exactly T_u^2. For each boundary pair, the error in the conditional count is at most Q times O_g(h^-22), since fixing the central edge label determines the two stub labels and states, with the remaining constraints indicators. Multiplying the entrywise bound by n and then by ||E||<=h gives

    ||T_g-T_u^2||=O_g(h^-18).                         (5)

This is the key high-girth substitute for the cube transfer. It is uniform in H and does not enumerate groups or assume any special primary structure.

## 3. Spectral analysis of the unweighted relay

We prove that T0 is diagonalizable with a uniformly bounded eigenbasis condition number after the similarity D=sqrt(Q) Pi_A+Pi_(A^perp), and that its eigenvalues lie near a fixed list of scales. Define the following functions on X, using any real function f on H with f(0)=0 and sum f=0:

    p=f(a), q=f(b), r=f(a+b), s=[b=0]f(a).

Direct summation of E and B gives

    T0 p=-Q q,
    T0 q=p+r-s,
    T0 r=-R r-s,
    T0 s=-q-r.

The radial functions 1,d=[b=0],e=[a+b=0] obey

    T0 1=QR 1+Q d,
    T0 d=(R-1)1+d+e,
    T0 e=R 1+d-R e.

In the respective ordered bases the matrices are

    M = [[0,1,0,0],[-Q,0,0,-1],[0,1,-R,-1],[0,-1,-1,0]],
    N = [[QR,R-1,R],[Q,1,1],[0,1,-R]].

Their characteristic polynomials, by determinant expansion, are

    P_M(z)=z^4+(Q-1)z^3+(Q-2)z^2+(Q^2-2Q)z-Q,
    P_N(z)=z^3-(Q^2-2Q+2)z^2-Q(Q-1)^2 z+Q(Q-1).       (6)

Choose an orthonormal basis of the (h-2)-dimensional centered functions f with f(0)=0. Distinct four-function blocks are orthogonal; they are also orthogonal to the radial block. To verify this, sums of products of any of p,q,r,s for f and g reduce to multiples of <f,g> or products of sum f, sum g, f(0), g(0). For example <p,q>=<p,r>=<q,s>=0, <q,r>=-<f,g>, <p,s>=<r,s>=<f,g>; the diagonal norms squared for unit f are h,Q,Q,1. The radial block norms squared are hQ,Q,Q, with <1,d>=<1,e>=Q, <d,e>=0. Thus the normalized Gram matrices within all the blocks equal I+O(h^-1/2), uniformly, and the displayed basis vectors are independent for large h. D preserves each block: it expands a-only functions by sqrt(Q), and the a-only projections of s,d,e are p/h,1/h,1/h, respectively. E, J and A_swap separately preserve the sum of all the blocks (use their definitions), and are self-adjoint, so its orthogonal complement is invariant under all three. That complement has E=-I, J=0, and A_swap^2=I: the a-only subspace, all total-only functions and all functions supported on b=0 are already in the blocks. Hence T0=A_swap there, with an orthonormal eigenbasis and eigenvalues +/-1.

For (6) use Q rather than h as the parameter. For P_M, rescaling z=Qt, z=sqrt(Q)t, and z=t/Q, then dividing by Q^4, Q^(5/2), and Q respectively, gives limiting polynomials t^3(t+1), t(t^2+1), t-1; the coefficient errors are O(Q^-1/2) or smaller. For P_N the scales Q^2,Q,1/Q, with denominators Q^6,Q^4,Q^2, give t^2(t-1), -t(t+1), 1-t, again with coefficient errors O(Q^-1) or smaller. On circles of radius Q^-1/4 around each of the indicated nonzero simple roots of the limiting polynomials, their magnitudes are bounded below by a fixed positive multiple of Q^-1/4, dominating the error. Rouche's theorem supplies one root in each disk; disjoint scales and the degrees 4 and 3 account for all roots. Consequently the M roots are near -h,+i sqrt(h),-i sqrt(h),h^-1, and the N roots near h^2,-h,h^-1, with relative errors O(h^-1/4). Each block has simple roots for large h.

For clarity we also establish conditioning, rather than assuming normality from these root estimates. In the normalized basis (p/sqrt(h),q/sqrt(Q),r/sqrt(Q),s), applying D to a vector with raw coordinates (x_p,x_q,x_r,x_s) gives coordinates

    (sqrt(hQ)x_p+(sqrt(Q)-1)x_s/sqrt(h), sqrt(Q)x_q,
     sqrt(Q)x_r, x_s).

For an M eigenvalue z, the equations give x_q=z x_p, x_s=-(Q+z^2)x_p, and x_r=(z+Q+z^2)x_p/(z+R) when z+R is nonzero. Near h^-1 choose x_s=1: x_p=-1/(Q+z^2), x_q=O(h^-2), x_r=O(h^-1); the first D-coordinate tends to 0 by cancellation and the vector tends to the fourth unit vector. Near either imaginary root choose x_p=1/h; z^2+Q=o(h), and the D-coordinates tend to (1,+/- i,0,0). Near -h choose x_r=1: the last eigenvector equation yields x_s=-x_p-1/z, and the second yields x_p=1/(z(Q+z^2-1))=O(h^-3). After dividing by sqrt(Q), the D-vector tends to the third unit vector. All choices are legitimate: the first two eigenvector equations force a nonzero x_p for any nonzero eigenvector, and at the large negative root the last equation shows x_r cannot be zero. The limiting vectors are mutually orthogonal in the complex Euclidean inner product; the normalized Gram matrices tend to I. Thus the eigenbasis and its inverse have uniformly bounded norms after column normalization.

In the normalized radial basis (1/sqrt(hQ),d/sqrt(Q),e/sqrt(Q)), the D-coordinates of raw (x_1,x_2,x_3) are

    (sqrt(Q)sqrt(hQ)x_1 + (sqrt(Q)-1)sqrt(hQ)(x_2+x_3)/h,
     sqrt(Q)x_2,sqrt(Q)x_3).

At the root near h^2 choose x_1=1. The last two eigenvector equations give x_2=O(h^-1),x_3=O(h^-3), hence the normalized D-vector tends to the constant direction. At the root near -h choose x_3=1 (nonzero by the last two equations); then

    (z-QR)x_1=(R-1)x_2+R,  (z-1)x_2=Qx_1+1.

Together these imply x_2=O(h^-1), h x_1 -> -1. Dividing the D-vector by sqrt(Q), the constant coordinate tends to 0 by cancellation and the vector tends to the third unit vector. At the small root choose x_2=1; x_3=1/(z+R)=O(h^-1), h x_1 -> -1 by the first equation, and the normalized D-vector tends to the second unit vector. These three limit directions are orthogonal as well. Orthogonality between blocks now proves the asserted uniform conditioning of D T0 D^-1 for every H and sufficiently large h, including arbitrary 2-torsion. In the original Euclidean norm T0 has an eigenbasis of condition number O(sqrt(h)), since ||D|| ||D^-1||=sqrt(Q). This completes the spectral lemma.

## 4. Five squared spectral clusters and resolvent estimates

The squared centers of the preceding eigenvalues form the five rational centers

    mu = (h^-2, 1, -h, h^2, h^4),
    rho=h^-1/16, r_j=rho |mu_j|.

On each circle |w-mu_j|=r_j, we will prove

    ||(w I-T_g)^-1|| <= C_g sqrt(h)/r_j,                (7)

and all eigenvalues lie in the union of the disks. The centers are distinct and disks disjoint for large h. For any square root z of w, let lambda run through the eigenvalues of c_H T0. If |lambda| and |z| are on the same scale, the root estimates above give |w-lambda^2| >= c rho |w|; for other scales the absolute difference is at least a constant times max(|w|,|lambda|^2). Using (z-lambda)(z+lambda)=w-lambda^2 and the upper bound |z+lambda|<=|z|+|lambda|, we obtain the uniform lower bound

    |+/- z-lambda| >= c rho max(|z|,|lambda|).

The eigenbasis bound from Section 3 implies, for either sign of z,

    ||(+/- z I-c_H T0)^-1|| <= C sqrt(h)/(rho |z|),
    ||c_H T0 (+/- z I-c_H T0)^-1|| <= C sqrt(h)/rho.

By (4), Neumann inversion preserves the first bound, up to a factor 2, for T_u and for the homotopy replacing S_H by t S_H, 0<=t<=1: the relative perturbation has norm O_g(h^-1 sqrt(h)/rho)=o(1). Since w=z^2 and z!=0,

    (w I-T_u^2)^-1 = ((zI-T_u)^-1+(zI+T_u)^-1)/(2z).

The bound is therefore O_g(sqrt(h)/(rho |w|))=O_g(sqrt(h)/r_j), uniformly along that homotopy. At its start the squared eigenvalues are inside the five disks, and continuity of roots with multiplicity (or the argument principle for the determinant) preserves the number inside each disk. Finally (5) perturbs the squared operator by O_g(h^-18). Even on the smallest circle the inverse bound is O_g(h^(2+1/2+1/16)), so a second Neumann inversion and homotopy give (7) for T_g and the required spectral confinement. This argument uses no normality or conditioning of T_g itself.

## 5. Uniform rational contraction with arbitrarily long minimum chain

Set scale exponents sigma=(-2,0,1,2,4). Define

    f_h(z)=product_j (1-z/mu_j)^(a_j),
    a_j=16(4+sum_(i<j)(sigma_j-sigma_i+1)a_i).

These are absolute positive integers (64,3136,104512,3500096,174951488), of sum D0=178559296. No attempt is made to optimize this degree. On the j-th contour its own factor base is rho. Each lower-scale factor base is at most 3h^(sigma_j-sigma_i), hence at most h^(sigma_j-sigma_i+1) for large h. The higher-scale factors have total absolute product <=2 for sufficiently large h, since their number with multiplicity is an absolute constant and each base is <=1+O(h^-1). The recursive choice gives |f_h(z)|<=2h^-4 on every contour. The Cauchy integral formula for polynomials of matrices (or its elementary Jordan-block proof) and (7) give

    ||f_h(T_g)|| <= O_g(h^-7/2).

The filter has rational coefficients common to all groups of order h. To force a sufficiently long chain on EVERY edge in every physical branch, choose integer ell0=max(g,3) and set

    F_h(z)=1-(1-f_h(z))^ell0,   P_h(z)=1-F_h(z).

Then F_h(0)=1 and P_h is divisible by z^ell0. By the binomial theorem and the last norm bound, ||F_h(T_g)||<=h^-1/4 for all sufficiently large h, uniformly in the group. Both polynomials have degree <=D=ell0 D0 depending only on g. In particular

    E = E P_h(T_g) sum_(k>=0) F_h(T_g)^k                 (8)

in norm. Every summand is a common rational combination of chains of the physical high-girth gadget, with length at least ell0 and at most D(k+1). The rational normalization of the gadget is simply incorporated into the coefficient of each monomial. It does not affect length or girth.

## 6. Total-degree truncation and the order theorem

For a connected bipartite loopless cubic multigraph G on N vertices with m=3N/2 edges, let Z_H(G) be its nowhere-zero count. Insert (8) on each edge. Retain all multiindices with sum k_e<=L=100N; denote the finite rational combination of physical graph counts by V_H(G). Since ||E P_h(T_g) F_h(T_g)^k||<=2h h^-k/4, the sum of absolute values of the discarded terms is at most

    h^(6N)(2h)^m sum_(K>L) binom(K+m-1,m-1) h^-K/4
      <= 2 h^(6N)(4h)^m h^(-(L+1)/8)
      <= 2 h^(9N-(100N+1)/8) < 1/4

for h>=256. Here the vertex tensor is a zero-one consistency condition on the three incident half-edge states, so at most |X|^(3N)<=h^(6N) entries are summed; stars-and-bars is bounded by 2^(K+m), and h^-1/8<=1/2. This also establishes absolute convergence. The coefficients in V_H are common to all groups of order h.

Each retained product uses at most D(L+m)=O_g(N) copies of the fixed-size gadget in total. Distinct edges and gadget copies have disjoint new vertices. Each graph is connected, simple, bipartite and cubic. Any simple cycle either lies wholly inside a single gadget, where girth>=g, or traverses a complete replacement chain of some original edge. Indeed a two-port gadget can be entered and left by a simple cycle only through its two distinct ports, and the connecting edges of a chain force traversal of the whole chain. Such a traversal uses at least 2 ell0+1 edges because the two terminals of every copy are distinct and adjacent, and consecutive copies are joined by one edge, including the two original endpoint attachments. Thus the cycle has length >=g. This also handles original parallel edges. Every branch has order O_g(N), irrespective of the coefficient sizes.

If Z_H(G)!=Z_K(G), their integer difference has magnitude >=1. The two approximation errors <1/4 imply V_H(G)!=V_K(G); at least one branch distinguishes them. This proves the claimed separating transfer for large h. Apply it to the face-balanced multigraph detector of order O(log P_min). All preceding thresholds depend only on g, so for the finitely bounded orders h below that threshold the existing [colored prime-cover theorem](linear-cubic-prime-covers-agent70.md) gives connected simple bipartite cubic fixed-girth detectors (even 3-connected), with its O_g(log P_min (log h)^s_g) bound uniformly absorbed into C_g. Equivalently, finitely many pairs at these orders and their known existence suffice for one C_g. There are no nonisomorphic pairs at h<=3. The unrestricted lower bound applies to this subclass, proving Theta_g(log P_min). The resulting graphs are automatically bridgeless, and a cut vertex in a connected cubic graph would force a bridge.

**Scope and verification.** The proof is analytic except for elementary polynomial/exponent arithmetic, for which the [exact checker](../sims/high_girth_transfer_agent99.py) independently checks (6) and the displayed filter multiplicities. It also checks ten literal cyclic/noncyclic group-state matrices and all 84 bad-event supports in a doubled Heawood cap, finding exactly the two exceptional triples. [Lean arithmetic](../sims/HighGirthTransfer99.lean) kernel PASS four ordinary declarations (propext, Quot.sound only), for the five filter exponent inequalities, degree sum, truncation tail and minimum chain length. No sampled eigenvalues, bounded-order rank experiments or unproven field assumptions enter the high-girth result. The proof uses the previously established compact multigraph detector and fixed-girth prime-cover existence for the finitely bounded h regime. It leaves absolute logarithmic order with simultaneous 3-connectivity open: every long two-port replacement chain introduces a 2-edge cut, and a separate multiport argument would be needed. Constants C_g and the order threshold are extremely coarse, and not numerically optimized. Independent mathematical review and scoped external priority remain pending.
