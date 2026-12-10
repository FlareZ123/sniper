# A single connected universal cubic detector: one marked cable and two lengths

Agent 99, December 10, 2026. Author-level companion to issue #4085. Independent review and scoped external priority pending; no original-problem counter increment.

**Theorem.** Put T(h) equal to the number of abelian isomorphism types of order h. For T(h)>1 put P_max(h)=max_{p^a||h, a>=2} p^floor(a/2). For every fixed g>=3 there is a SINGLE connected simple bipartite cubic graph, of girth at least g and order O_g(T(h)^3 log P_max(h)), whose nowhere-zero incidence-sum-colouring counts distinguish simultaneously all T(h) types. Its cutwidth is O_g(1), so it is in particular 2-vertex-connected and of bounded pathwidth. In the planar case there is a single connected simple **plane bipartite cubic** graph of order O(T(h)^3 log P_max(h)) and absolute bounded cutwidth. (Planarity and girth >=6 are incompatible for finite simple cubic bipartite graphs.) For plane bipartite loopless cubic MULTIGRAPHS the stronger O(T(h)^2 log P_max(h)) order is available, also with absolute bounded cutwidth. If T(h)=1, use any fixed graph in the relevant class.

Thus all three connected universal cubic classes admit subpolynomial-order witnesses, exp(O_g(log h/log log h))=h^o(1), and exp(O_g(sqrt(log h))) at prime powers. The earlier connected subcubic theorem has the better T^2 factor and arbitrary girth even in the planar case; this theorem adds cubicity and hence 2-connectivity. No 3-connectivity, Hamiltonicity or cyclically 4-edge-connected SINGLE universal graph is claimed here.

The substantive difficulty is that the Perron profile of a physical simple cubic two-port cable can depend on the group. Just joining long cables to distinguishing cubic blocks and appealing to an integer count gap is circular: the block count's integer-height bound grows with the very cable length needed for mixing. We avoid that difficulty by:
* a common, convergent **graded** projection/inverse expansion which forces exactly ONE ideal rank-one marker while all other cables are physical and of TOTAL length O_g(n);
* a quantitative pairwise gap for the resulting open cores, independent of the final marker length;
* two possible final cable lengths, L and 2L, which prevent the group-dependent Perron growth scalar from simultaneously cancelling those gaps;
* robust logarithmic product encoding and cyclic switching of rank-one markers.

The pairwise inputs are the [absolute fixed-girth theorem](fixed-girth-agent99.md) (blob bf5c8166b085a26903dee7b4e212c3ce898523be), the [all-orders plane bipartite cubic theorem](planar-three-connected-all-orders-agent99.md) (1e579f0a1374f706ec01e3c8957bbe1c6a9ef05e) and the [bounded-width layout](fixed-cap-bounded-width-agent99.md) (dc0dc75ecd5c3d60e0ea6df9f69bf39a90357212). They supply a distinguishing base graph of order n=O_g(log P_min), with the corresponding girth/planarity and bounded cutwidth. The present paper is a new simultaneous transfer, not an inference that pairwise separating graphs can automatically be combined.

## 1. A fixed symmetric physical cap and its ideal projector

Write Q=h-1, R=h-2, S=H minus {0}, X=S times H, d_X=hQ. An exterior half-edge state (a,b) records its nonzero edge label a and the sum b of the other labels at its endpoint. The edge tensor is E[(a,b),(c,d)]=[a=c][b!=d]. It is symmetric invertible, eigenvalue Q on the a-only subspace, and -1 on its orthogonal complement. Thus ||E||=Q, ||E^(-1)||=1 for h>=2. All unqualified norms are Euclidean operator norms.

Choose a fixed connected simple bipartite two-port cap C_0, all vertices cubic except its two opposite-colour degree-two ports, with distant nonadjacent ports and tree-like neighborhoods of radius at least four around them. For the arbitrary-girth version, remove one edge from a fixed connected simple bipartite cubic graph of girth >=max(g,10); such graphs exist by the finite free-group-cover construction in the fixed-girth theorem. A bipartite cubic graph has no bridge: the signed degree surplus on one side would be +/-1=3(|B|-|W|), impossible. Its two new ports are distant and the cap connected. Global absence of triangles and squares is sufficient for the local support argument below.

For the planar version use the following small fixed version of the [mirror-tree cap](planar-three-connected-face-rails-agent99.md) (85cf2dc92b032507db1763a6597524ece7082c0a). Join roots of complete binary trees of depths 10 and 11. The resulting tree has all leaves on one bipartition side, all other vertices of degree three. Place two copies in complementary discs, reflecting one and reversing its colors; join their interleaved leaves A_i,B_i,A_(i+1) on the common boundary circle by a single alternating cycle. This is a connected simple plane bipartite cubic graph. Delete the central root-to-root edge in the first tree. The ends are cofacial, opposite colours, far from leaves and have no short local cycles; the cap is connected by the no-bridge argument. All short cycles near the deleted edge are excluded because any such cycle would have to reach a leaf. The entire graph may contain squares, as it must.

Concatenate C_0 and a reversed copy by one ordinary edge, giving the symmetric conditional matrix M=M_0 E M_0^transpose. The resulting fixed cap C has m_0 internal edges, opposite-colour ports, the required local properties and (where requested) girth >=g. Cofaciality and planarity are preserved. Set

    W_0=h^(-m_0) E M E,
    A=h^(-(m_0+1)) M E=h^(-1) E^(-1) W_0,
    C_const=11^transpose/d_X.

A conditional matrix includes the labels fixed at the port incidences, but not the ordinary comparison on an exterior attachment; E on both sides supplies those comparisons. Hence W_0 is a normalized conditional wire between two external states. The following boundary-local expansion holds uniformly in all states x=(a,b), y=(c,d):

    W_0(x,y)=c_H-h^(-2)([b=0]+[d=0])+O_g(h^(-3)),
    c_H=1+O_g(h^(-1)).                                      (1)

Here c_H may depend on H, not on x,y. To recall the local inclusion-exclusion proof, sample all internal edge labels independently uniformly in H. Bad events are zero labels, equality of incident sums along an internal edge, or equality with an exterior sum at a port. Each is an affine equation with unit coefficients on its support, of size 1, 3 or 4, or 2 respectively. The boundary-dependent events are the exterior comparisons and the internal comparisons incident to a port. Every event has probability 1/h. Any two distinct events have a variable exclusive to one equation, followed by a unit pivot in the other, giving probability h^-2: internal comparison supports are of size >=3 and distinct, meeting at most twice in a simple bipartite graph. Exterior pairs are disjoint, and the zero events have distinct singleton supports. Every internal comparison touching the support of an exterior comparison is in the tree-like port neighborhood. Its support meets every other support in at most one variable, since a second intersection would give a triangle or square there. Therefore a triple containing such a local comparison has a unique variable in it and an independent remaining pair, hence probability h^-3. A triple containing an exterior comparison and no such local internal comparison either has a unique variable or is the exterior equation and its two zeros. The latter has probability h^-2[b=0] (or h^-2[d=0]). These are the only exceptions among triples containing boundary data. Every set of >=4 distinct events involving a boundary event contains a nonexceptional triple involving it. All terms with no boundary data contribute only to c_H, even if they involve remote squares or torsion. This proves (1); the union bound gives the constant estimate. All pivots are unit pivots over the finite abelian group, not a field assumption.

Since E^(-1)1=1/Q and ||[b=0]||_2=sqrt(Q), (1) gives A=c_H C_const+O_g(h^-3/2). Thus for large h there is a single simple positive real eigenvalue lambda_H=1+O_g(h^-1) near c_H, with spectral projection P=C_const+O_g(h^-3/2). This follows by the resolvent identity and Neumann inversion on |z-c_H|=1/4, using homotopy to preserve rank. Put L_H=A-lambda_H P. Then PL_H=L_HP=0 and ||L_H||=O_g(h^-3/2).

Normalize v=P1 to have mean 1; ||v-1||_2=O_g(h^-1/2). Put w=W_0 v/d_X. Formula (1) gives w=c'_H 1-h^-2[b=0]+O_g(h^-3) entrywise, with c'_H=1+O_g(h^-1). Symmetry gives E A=A^transpose E and E v=Q w/lambda_H, so w^transpose is a left eigenvector and P=v w^transpose/(w^transpose v). The denominator is d_X(1+O_g(h^-1)). Hence the IDEAL marked wire

    V_H=h E P=u_H u_H^transpose,
    u_H(a,b)=c''_H+d_H[b=0]+O_g(h^-3),
    c''_H=1+O_g(h^-1), d_H=O_g(h^-2)                        (2)

is rank one with all entries strictly positive. Its physical length-s counterpart is

    W_s=h E A^s=h^(1-s(m_0+1)) E(ME)^s
       =lambda_H^s V_H+h E L_H^s.                           (3)

The normalization is common rational and depends only on h and s. Enlarging the fixed h threshold, the entrywise relative error satisfies

    |W_s(x,y)/(lambda_H^s V_H(x,y))-1| <= h^(3-s)           (4)

for all s>=1: ||h E||<=h^2, min V_H>=1/2, and ||L_H||/lambda_H<=h^-1 for sufficiently large h. The harmless factor 2 is absorbed by h. The dependence of lambda_H on H is deliberately retained; it is not assumed to be a common normalization.

## 2. A convergent common polynomial expansion of the IDEAL wire

This is the mechanism allowing just one long final cable. We do not approximate each occurrence of V_H by an independent long chain.

Since ||A-C_const||=O_g(h^-1), ||4A(I-A)||=O_g(h^-1). The principal binomial series gives the exact spectral projection

    P = A + sum_(j>=1) P_j(A),
    P_j(z)=(2z-1)/2 * binom(2j,j) * [z(1-z)]^j.             (5)

Indeed (I-4A(I-A))^(-1/2)=sum_j binom(2j,j)[A(I-A)]^j in norm. The scalar function (1+(2z-1)(1-4z(1-z))^(-1/2))/2 is identically 0 near z=0 and identically 1 near z=1, with the branch fixed by the series. Matrix holomorphic functional calculus (including Jordan blocks) therefore yields P; its j=0 contribution is A. For large h, ||P_j(A)||<=2 h^(-j/2). Every P_j has zero constant, degree <=2j+1 and coefficient absolute sum <=(3/2)8^j. Thus h E P_j(A) is a common rational combination of actual positive-length cap chains, with at most 2j+1 copies of C and coefficient absolute sum <=h^(4(j+1)); the physical normalization h^(1-k(m_0+1)) for each monomial k>=1 cannot increase that bound. The j=0 term is the one-cap wire.

Construct a two-main-vertex relay module: the main vertices have one exterior port each, are joined directly by an ordinary edge, and their remaining stubs are connected by a cable W. Denote the conditional-matrix-times-E operator by cal L_H(W). It is linear in W. A conditional entry sums over at most Q central-edge labels, so

    ||cal L_H(W)|| <= h^4 max_(x,y)|W(x,y)|.

With W=V_H from (2) the module operator is T=(B_u E)^2, where the weighted free-stub cubic relay is

    B_u[(a,b),(c,d)]=[a+b=c+d][e=a+b-a-c!=0] u_H(e,a+c).

Let B=J_total-A_swap, with J_total the all-ones matrix on each total-sum block, and A_swap the partial swap (a,b)->(b,a) on b!=0. The unweighted relay B has ||B^(-1)||<=h: on t=0 its block is all-ones minus an involution; on t!=0 the partial involution misses index t, and the remaining radial two-by-two block is [[1,sqrt(Q-1)],[sqrt(Q-1),Q-2]], determinant -1. By (2), ||B_u-c''_H B||=O_g(h^-2): the [a+c=0] correction is a partial permutation in each total block; the remainder is O_g(h^-3) entrywise on blocks of order Q. Thus

    B_u E=(I+O_g(h^-1)) c''_H BE.                          (6)

We invoke precisely the seven-scale spectral lemma of the fixed-girth theorem, section 3: BE has an eigenbasis of condition O(sqrt(h)), and eigenvalues within relative O(h^-1/4) of h^2,-h,+i sqrt(h),-i sqrt(h),h^-1,+1,-1. For completeness its two nontrivial block characteristic polynomials are z^4+(Q-1)z^3+(Q-2)z^2+(Q^2-2Q)z-Q and z^3-(Q^2-2Q+2)z^2-Q(Q-1)^2 z+Q(Q-1), with the other blocks involutions; the diagonal similarity sqrt(Q) on a-only functions gives uniformly conditioned eigenvectors. This lemma is group-uniform. For the exact ideal T=(B_u E)^2 no physical-module perturbation is needed: (6) and the square-resolvent identity give precisely the bounds from sections 4-5 of that theorem.

In detail, for mu in (h^-2,1,-h,h^2,h^4), radius r_mu=h^-1/16 |mu|, each contour has ||(zI-T)^(-1)||<=O_g(sqrt(h)/r_mu); all eigenvalues lie in these disks. For each square root z' of z on a contour, the comparison eigenvalues lambda of c''_H BE satisfy |+/-z'-lambda|>=c h^-1/16 max(|z'|,|lambda|). The relative error in (6) times the comparison relative resolvent is O(h^-1 sqrt(h) h^1/16)=o(1). Neumann inversion, homotopy and the square-resolvent identity prove the assertion. Consequently the same common rational polynomial

    f_h(z)=product_i (1-z/mu_i)^a_i,
    a_j=16(4+sum_(i<j)(sigma_j-sigma_i+1)a_i),
    sigma=(-2,0,1,2,4)

has f_h(0)=1, fixed degree D=178559296, and ||f_h(T)||<=h^-3 for sufficiently large h. On its own contour the j factor base is h^-1/16, lower scales cost at most h^(sigma_j-sigma_i+1), higher scales a bounded product; Cauchy's formula gives O_g(h^-7/2). The bound h^-3 follows. No optimized constants are attempted. Put R_h(z)=(1-f_h(z))/z, a polynomial.

## 3. One-mark graded inverse with total physical size O(n)

Define U_0=cal L_H(h E A) and U_j=cal L_H(h E P_j(A)) for j>=1. These are rational combinations of physical two-relay modules with cap-chain lengths <=2j+1. By (5), T=sum_j U_j in norm, with ||U_j||<=h^(7-j/2) for j>=1 and ||T||<=h^5 for large h (indeed ||T||<=2h^4 from (2)).

A naive substitution of a long chain for every occurrence of the ideal wire would cost O(n^2) and would not solve the marker-gap circularity. Instead set J=100D+1000, and let the formal power series

    S_H(t)=sum_(j=0)^J U_j + sum_(j>=1) t^j U_(J+j).

Use the weighted coefficient norm ||sum t^j V_j||_r=sum r^j ||V_j|| with r=h^1/4. It is submultiplicative. The nonconstant tail has norm <=h^(-20D-50) for large h, by the geometric bound on ||U_j||. The constant term differs from T by at most that tail. In particular ||S_H||_r<=h^6. The coefficient estimate

    sum_i |[z^i]f_h| h^(6i) <= h^(9D)

follows directly by multiplying the five factors, since |mu_i|>=h^-2. On the ball of norm h^6 the polynomial difference inequality (telescoping each power) has Lipschitz bound D h^(9D)<=h^(9D+1) for h>=D. This applies equally in the weighted algebra. Therefore the constant term of f_h(S_H) differs from f_h(T) by <=h^(-11D-49), and its nonconstant tail has norm at most the same quantity. It follows that ||f_h(S_H)||_r<=h^-2 and ||R_h(S_H)||_r<=h^(9D).

Keep a SINGLE ideal module T at the left, its cable V_H not physically expanded, and form the two-graded series

    G_H(t,z) = T R_h(S_H(t)) sum_(k>=0) z^k f_h(S_H(t))^k.

Give t,z the same weight r. This series converges absolutely in the weighted algebra and has weighted norm <=h^(9D+6), because r ||f_h(S_H)||_r<1. At t=z=1 it equals T R_h(T)(I-f_h(T))^(-1)=I. Retain the coefficients of total degree j+k<=M_n=(100D+100)n. At t=z=1 the retained operator differs from I by at most h^(9D+6) h^(-(M_n+1)/4).

Take a pairwise distinguishing base graph G on n vertices. On one edge substitute E times this retained operator. The ordinary edge/vertex tensors are zero-one; there are at most |X|^(3n)<=h^(6n) assignments of base states. Thus the count error is at most h^(6n+9D+7-(M_n+1)/4)<1/4 for n>=2 and large h. The coefficients are common to every group of order h.

Each retained coefficient expands into literal core graphs with one ideal module T, followed by at most D(k+1) UNMARKED modules from S_H. Every unmarked module has a physical cable: the constant term has at most 2J+1 cap copies, and a term of t-degree l>0 at most 2(J+l)+1. Total cap copies across ALL unmarked modules are bounded by (2J+1)D(k+1)+2j=O(n). Each module contributes just two main vertices in addition. This is the reason for retaining total degree rather than individually truncating all wires. Removing the ideal cable leaves exactly TWO exposed stub incidences at its two adjacent main vertices. All other edges and vertices are ordinary and connected. The core is simple and bipartite; its main path replacing the chosen edge has odd length, and each unmarked module's alternative cable path has length >=g in the high-girth construction. Thus old cycles can only lengthen, new cycles are local to the caps/modules, and girth is preserved. In a plane G choose an edge on the outer face, embed all unmarked side cables in disjoint small strips on its other side, and leave the two marker vertices cofacial on the exterior. Each unmarked cap has a cofacial embedding.

We also need a quantitative coefficient bound. For fixed J, each coefficient of S_H of t-degree l has a physical expansion with absolute coefficient sum <=h^(C_J+4l) for a fixed C_J (use (5), the h normalization, and sum over j<=J for l=0). The polynomial absolute coefficient sums of R_h,f_h are <=h^(9D). In a word of length m<=D(k+1), the allocations of t-degree j to m factors number at most 2^(j+m), including the trivial empty-word case. Thus the absolute coefficient sum of any retained double coefficient is <=h^(9D(k+1)+(C_J+1)m+5j). Summing at most (M_n+1)^2 double coefficients gives total absolute coefficient sum <=h^(C_g n) for some fixed C_g. All bounds are independent of group structure.

For a marked core B write b_H(B) for the value with its ONE ideal wire V_H. The unmarked wires are now counted literally, with all normalization factors in the common expansion coefficients, not in b_H. Every b_H(B)>0 for h>=6. To see this, treat the two exposed stub labels as variables and greedily assign all ordinary and stub labels in S. Every ordinary comparison, after cancelling its shared edge label, is a nonempty unit-coefficient equation; each variable is in at most four such equations, so the equations finalized at each step forbid at most four labels. Q>=5 permits an assignment. The ideal factor is positive. Since the core has O_g(n) vertices and V_H has bounded entries, b_H(B)<=h^(C'_g n) (and b_H(B)>=1/2 for large h).

The original integer pair gap is at least one, so the retained combo has gap >1/2. With the coefficient sum bound, some core satisfies |b_H(B)-b_K(B)|>=1/(2h^(C_g n)). Consequently

    |log b_H(B)-log b_K(B)| >= h^(-A_g n)                  (7)

for a fixed A_g (integrate 1/x between the two positive counts and use the upper bound). This bound is independent of ANY later long cable length. It is also independent of any lower algebraic separation bound on the Perron eigenvalue. Let n_* be a uniform integer upper bound O_g(log P_max(h)) on pairwise base orders and set delta=h^(-A_g n_*), enlarging A_g as needed. The finite family of selected cores, one for each pair, separates every pair with log gap at least delta.

## 4. Two lengths and robust product encoding

Fix L>=max(g,ceil(A_g n_*)+20). For each available core B, allow both coordinates indexed by s=L,2L, of positive weight

    a_H(B,s)=lambda_H^s b_H(B).

For each pair there is a core with x=log(b_H/b_K), |x|>=delta. Put y=L log(lambda_H/lambda_K). Then x=2(x+y)-(x+2y), so at least one of the two scaled coordinates has log gap >=delta/3. In particular we need neither a group-independent lambda_H nor any algebraic lower bound on its differences.

There is a sublist of <=T(h)-1 coordinates with some log gap >=delta/(3T(h)) for every pair. Proof: for the currently selected coordinates, form a graph on the T(h) types joining pairs whose coordinate differences all have absolute value <delta/(3T(h)). If a component contains distinct types, add a coordinate with difference >=delta/3 for two types in it. A simple path of length <=T(h)-1 joining those types in the new close graph would give a telescoping difference <delta/3 in that coordinate, impossible. Adding coordinates can only delete edges, and this one strictly increases the number of components. Start with one component and repeat to singleton components. This handles arbitrarily tiny INCIDENTAL differences; merely refining partitions by exact equality would not justify a quantitative gap for real weights.

Let N_pair=binom(T(h),2), m<=T(h)-1 the resulting number of coordinates, and choose each exponent e_i independently uniformly from {1,...,N_pair+1}. For a fixed pair, condition on all exponents except a coordinate with log slope >=delta/(3T(h)) in absolute value. The bad window

    |sum_i e_i log(a_H(i)/a_K(i))| < eta,
    eta=delta/(10T(h))

has width 2eta smaller than the absolute slope, so at most one integer exponent is forbidden. A union bound over the N_pair pairs gives probability <=N_pair/(N_pair+1)<1 of any failure. Thus there exist positive integers e_i with total r=sum e_i<=T(h)^3 and all product log gaps >=eta. This is an existence proof; deterministic enumeration is possible. It does not claim optimal exponents. The T^3 bound is used because the ideal table is real, rather than incorrectly applying the integer-table T^2 argument to tiny differences.

## 5. Physical cyclic switching

Take e_i disjoint copies of each selected marked core and its assigned length s_i in {L,2L}. Each has exactly two exposed stubs, at opposite-colour adjacent main vertices. Orient/flip bipartitions of blocks consistently so one marked stub is always on the same side, the other opposite. Join the outgoing stub of each block to the incoming stub of the NEXT by a fresh s_i-copy cable of C, cyclically. For one block the connection is internal; for two blocks the two connections use distinct stubs. The resulting graph is connected, simple, bipartite, cubic. If planar, place each disc-embedded block around a circle with its two cofacial marks accessible, connect by disjoint strips in the exterior annulus and insert cofacial planar cables. New cycles outside the cores must traverse an entire cable and hence have length >=g. All other cycles lie in a core or a cap. No parallel edges arise.

In the idealized switched contraction, each cable has tensor lambda_H^(s_i) u_H(x_i) u_H(y_(i+1)), with one left and one right stub per block. The product over cables equals the unswitched ideal product lambda_H^(sum s_i) product_i u_H(x_i)u_H(y_i), for EVERY assignment of states, even if the lengths differ. Hence the ideal switched value is exactly product_i a_H(i)^(e_i). This is not a trace/product approximation without proof: it is termwise rank-one factorization. Replace each ideal cable by its physical W_(s_i) from (3). All core and ideal cable factors are nonnegative. By (4) the normalized ordinary graph count lies between (1-epsilon)^r and (1+epsilon)^r times the ideal product, epsilon=h^(3-L). Normalization by product h^(1-s_i(m_0+1)) is common to all groups. The logarithmic error is <=2r epsilon for epsilon<=1/2.

Since T(h)<=h (each partition count p(a)<=2^a<=p^a), r<=h^3, eta>=delta/(10h), and L>=A_g n_*+20, we have 4r epsilon<=4h^(-A_g n_*-14)<eta. Therefore every product log gap survives strictly. Each core has O_g(n_*) vertices and each cable has O_g(L)=O_g(n_*) vertices, giving order O_g(T(h)^3 log P_max(h)). Connected cubic bipartite graphs are automatically bridgeless by the signed degree argument; a cut vertex in a connected cubic graph would force a bridge. Hence these simple graphs are 2-vertex-connected.

For width, use the bounded-cutwidth pairwise inputs specified above. The fixed-girth pairwise construction starts from the bounded-width face-balanced multigraph and replaces each edge by a chain of fixed-size blocks. Process each such chain immediately after the earlier endpoint in the original layout, through its blocks in order: crossing original edges contribute at most one live main connection each, and a current block contributes a bounded extra number. The same layout argument applies to the single replaced edge of each marked core (a side cable is processed cap by cap, with only its two main attachments live). Thus core cutwidth is O_g(1), irrespective of chain lengths. Order the cores in their cyclic order and process cable interiors between consecutive cores, the closing cable last. Only a bounded number of extra attachment edges cross each cut; within a cap its order is fixed. This proves O_g(1) cutwidth (and hence pathwidth). The planar constants are absolute.

## 6. A uniform multigraph variant and the genuinely finite-order fallback

The large-h threshold above depends only on the fixed cap. To avoid a gap at bounded h, we use an exact two-parallel-edge dipole, which also gives a better T^2 bound for plane bipartite cubic multigraphs.

Let D=M_D E be the transfer of the dipole with two parallel internal edges between its opposite-colour terminal vertices. Its conditional matrix is

    M_D[(a,b),(c,d)]=[a!=c][b=d](R+[b=0]).

The operator is K_Q tensor D_b K_h, where K_j=all-ones minus identity, D_b=diag(R+[b=0]). It is invertible and similar to a symmetric matrix (use D_b^(-1/2) on the b factor). On radial b-functions its second factor has matrix [[0,Q^2],[R,R^2]], and eigenvalue -R on nonzero-b zero-sum functions. Its positive radial eigenvalue lambda_C has eigenvector (x,1), with lambda_C=R^2+R x and R x(x+R)=Q^2, hence 1<x<1+1/R by evaluating the increasing quadratic at these endpoints. The other radial eigenvalue is -R x. The full dipole has a unique simple dominant eigenvalue Lambda=R lambda_C, since R>=2 and lambda_C>R x,R. All eigenvalues are nonzero and belong to this same quadratic field, with at most six distinct values.

Let P_D be the dominant spectral projection, v(a,b)=x if b=0 and 1 otherwise. By E-self-adjointness, E P_D=gamma_h w w^transpose with

    w(b!=0)=1, w(0)=Q/(R+x)=R x/Q,
    gamma_h=(R+x)^2/(Q^2(R+2x))>0.

These quantities depend only on h. Interpolation on the at most six distinct nonzero eigenvalues of D and on zero gives P_D as a real algebraic polynomial in D of degree <=6 with zero constant. Thus the ideal wire w w^transpose is an EXACT common linear combination of length 1..6 dipole wires E D^j. Also E D^s/(gamma_h Lambda^s) tends to w w^transpose with uniform relative convergence at each fixed h. For large h the convergence is O(h^2 h^(-s/2)): the similarity condition number is <=sqrt(Q/R); the ratio of every nondominant eigenvalue to Lambda in modulus is at most max(1/R,R x/lambda_C,R/lambda_C)<=h^-1/2 for large h, and gamma_h is Theta(1/h).

The associated weighted free-stub relay B_w is B on total zero, and B+(w(0)-1)P_0 on each nonzero total block, P_0 the permutation a->-a. Since |w(0)-1|<1/(RQ), ||(B_w-B)B^(-1)||<=h/(RQ)<=2/3 for h>=4. Thus T_*=(B_w E)^2 is invertible for EVERY group of order h. For fixed h, take the direct sum over all types; its characteristic polynomial has nonzero constant, providing a common finite polynomial g(z) with g(0)=0 and g(T_*)=I. At large h there is a uniform-size approximation instead: w(0)=1+O(h^-2) so section 2's spectral filter applies to T_*. Use T_* R_h(T_*) sum_(k=0)^{M_n} f_h(T_*)^k to approximate I with sufficient error (<h^(-6n-2) for M_n from section 3). In every term keep the leftmost T_* with one ideal marker; expand all other T_* via the exact degree-six dipole projection. There are O(n) modules and each unmarked cable uses <=6 dipoles, so the marked cores have O(n) vertices. For bounded h use the exact finite polynomial instead; finitely many h means finitely bounded core sizes. The base is the plane bipartite simple pairwise detector. Resulting cores are loopless, with no triple parallel edges; all ordinary comparison equations remain nonempty after cancelling shared labels (on a double edge one other incidence remains at each endpoint). Each variable participates in at most four equations even counting duplicate comparisons, so positivity holds for h>=6 by the same greedy argument. At h=4 there are only two types and a known pairwise graph is already universal; all other h<6 are trivial.

In the dipole version each ideal marked core count is of the form b_H=A_H+B_H w(0)+C_H w(0)^2, with nonnegative integer coefficients counting assignments with zero, one or two of the marker cavities zero. Each coefficient is <=h^(C n) in the uniform large-h construction. Put y=R x=Q w(0), an algebraic integer satisfying y^2+R^2 y-R Q^2=0. Both conjugates have magnitude O(h^2). Any nonzero difference Delta of two ideal core counts therefore has |Delta|>=h^(-C' n): Q^2 Delta is a nonzero algebraic integer in a quadratic or rational field, its other conjugate has magnitude <=h^(C'' n), and the algebraic norm is a nonzero integer (in the rational case Q^2 Delta itself is an integer). This supplies a uniform lower log-gap bound for EVERY nonzero coordinate difference. Choose <=T-1 coordinates by ordinary exact partition refinement. Assign each pair to its LAST differing coordinate. With N_i pairs assigned to coordinate i, choose e_i from {1,...,N_i+1} in order, avoiding the log-ratio window of width smaller than the uniform minimum slope. Later coordinates agree exactly for the assigned pair; each forbids at most one integer. Thus r<=T-1+binom(T,2)<=T^2 suffices. Here the leading scalar gamma_h Lambda^s is COMMON, so two lengths are unnecessary. Take common long cable length s=O(log P_max) at large h to make relative error times r smaller than the uniform product gap, and perform the same cyclic switching with actual dipoles. At bounded h just choose s sufficiently large using the finite table's positive minimum gap. This proves the claimed all-orders plane bipartite cubic multigraph theorem, including O(T^2 log P_max) order (finite exceptional maxima absorbed) and bounded cutwidth. No simple multigraph with double edges is called a simple graph.

It remains to pass bounded h to SIMPLE graphs without pretending that the large-h threshold was evaluated numerically. Use the universal invertibility of the cube-minus-edge conditional matrix for all abelian groups of order h>=4, proved in [A99's cube theorem](universal-cube-planar-bipartite-agent99.md) (f9f61cbebe2c565e5f6255ab39d22048f7b10557). Take the universal plane bipartite cubic multigraph U just constructed. Replace each edge by a chain of k cube caps, all with the same k. For k>=1 each resulting graph U_k is simple, plane, connected bipartite cubic. We show that some k>=1 preserves ALL pair distinctions at once. For H, the count is a linear functional of (C_H^tensor m)^k, where C_H is the invertible cube operator and m=|E(U)|: every edge tensor is E C_H^k, and vertex contraction is multilinear. Thus each pair difference sequence F_HK(k) is a linear functional of powers of an invertible direct sum. The PRODUCT over all unordered pairs is likewise a linear functional of powers of their tensor product, still invertible. It is nonzero at k=0 since U was universal. Cayley-Hamilton with nonzero constant implies it cannot vanish at all positive integers (indeed cannot vanish eventually), as backward recurrence would force its k=0 value to vanish. Some positive k therefore gives one universal SIMPLE plane bipartite cubic graph. This is an existence proof, not an efficient order estimate in arbitrary h; for the finitely bounded h here choose the maximum resulting order as a constant.

For arbitrary fixed girth in this finite range, apply the [prime cyclic cover construction](cubic-transfer-agent70.md) (0a80a6168e9586949147371c23f60d6f9baee6c2), choosing a prime p larger than the fixed girth-constraint bound and not dividing the PRODUCT of all nonzero pair gaps of U_k. Such a prime exists. Its voltage choices raise girth by successive connected cyclic covers (at least double until reaching g), preserve bipartiteness, and preserve each group count modulo the same p by prime-deck orbit counting. Every pair gap remains nonzero. No planarity of these covers is asserted. For bounded h and fixed g their finite order maximum is absorbed in O_g(T^3 log P_max); their width is bounded by that same finite maximum. This completes the all-orders theorem.

## 7. Evidence and limits

New local diagnostics [check_cubic_universal99.py](../sims/check_cubic_universal99.py) (blob 73785838abcf1bb65c44f3da3a580453b1a6fde1, Python with NetworkX) PASS: 270 exact rational projection-series/polynomial checks, 19 graded inverse cutoffs, 24344 exact quadratic-field dipole entries over 17 group types, 160 robust projection tables/2400 pairs, 120 exact rank-one switched tensor contractions, and 24 literal simple bipartite cubic rings (4844 vertices, including planarity, connectivity and girth checks). Lean 4.36.0-rc2 [CubicUniversal99.lean](../sims/CubicUniversal99.lean) (blob 0df9a9fc85b27b17538c51d4e3bffae578f3cc03) kernel PASS eight scalar lemmas (standard axioms only, no sorryAx): the two-length inequality, narrow-window exponent step, invertible recurrence backstep, dipole margin and quadratic identity, total-degree cutoff, positive-power count and copy budget. The main analytic and graph proof is not fully formalized. These tests are diagnostics, not finite premises of the theorem. The order constants and h thresholds are deliberately crude. The remaining stronger frontier is one 3-connected / Hamiltonian / cyclically 4-edge-connected universal cubic graph, and improving T^3 to T^2 for simple cubic graphs. Independent mathematical review and external novelty/priority are requested; no original P3.5 increment.
