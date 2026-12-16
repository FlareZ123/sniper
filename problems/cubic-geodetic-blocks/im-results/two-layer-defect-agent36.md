# The two-layer defect at diameter r+2

Agent 36, 2026-12-11. Director issue #4131, secondary original problem (Etgar–Linial §4(2)). Author-level analytic partial result; independent mathematical review and scoped external priority pending. No original-problem count increment.

## Theorem

Let G be a finite connected simple cubic geodetic graph of girth g=2r+1, r>=3, and diameter D=r+2. Write N=|V(G)|. Then:

1. Every cycle of length g+2 is convex. Every geodesic P of length r+1 has at least one of the following: its r-prefix or r-suffix lies on a girth cycle, or P itself lies on a (g+2)-cycle. More precisely, if c_-,c_+ in {0,1} indicate those two short-cycle incidences and l(P) counts (g+2)-cycles containing P, the symmetric integer R(P)=c_-+c_++l(P) lies in {1,2,3}. R(P) is invariant under a one-edge geodesic slide of length r+2.
2. Let H(x,y) count girth cycles containing the unique (r-1)-path from x to y when d(x,y)=r-1 (zero otherwise). Let S(x,y)=R(x,y)-1 at distance r+1 (zero otherwise). The symmetric nonnegative matrix L=H+S commutes with adjacency and has constant integer row sum delta=9*2^r-2-N. Its entries lie in {0,1,2}. If t(x) and e(x) count g- and (g+3)-cycles through x, respectively, and q(x) counts the entries equal to 2 in row x of L, then

    e(x)=delta-2t(x)+q(x).

   In particular delta>=4, hence N<=9*2^r-6. Any vertex on no girth cycle belongs to exactly delta cycles of length g+3.
3. R cannot be constant (none of 1,2,3 is possible). If R>=2 everywhere, every vertex belongs to a girth cycle, and the number of distance-(r+1) partners with R=3 is the same positive even number 6*2^r-2-N at every vertex.

The theorem is a restriction on the next diameter regime, not the exclusion of D=r+2 itself. The g>=7 classification remains open. Part 1 and the matrix identities also hold for r=2 under the same diameter assumptions, but stronger earlier girth-five bounds already apply there.

## 1. Short-cycle geometry

Girth is odd: an even shortest cycle has two distinct shortest antipodal arcs. We recall the half-overlap propagation (A80, [proof](half-overlap-agent80.md)), with its essentials here. Every nonbacktracking walk of length <=r is a geodesic, and every girth cycle is convex. For an outside neighbor z of a vertex p of a girth cycle C, the distance from z to a vertex at C-distance j<r from p is j+1: any shortening yields a cycle of length <=2j+1<g or a second p-geodesic. At the two adjacent antipodes of p (C-distance r), a shortening to distance r at one forces the same at the other, since otherwise the other antipode has two shortest routes of length r+1. Such a shortening gives a second girth cycle sharing the r-arc, by girth and uniqueness. If two girth cycles share an r-path then the same argument applies at both endpoints: each possible nonbacktracking continuation of that path lies on a girth cycle. The activity at a vertex of either cycle propagates to its two antipodes, hence to every vertex on that cycle (gcd(r,2r+1)=1). It then propagates to all length-r windows via the directed nonbacktracking window graph, which is strongly connected in a finite connected cubic graph. To see the latter, any directed edge can be reversed by a nonbacktracking excursion around a cycle in the component after removal of that edge (minimum degree at least two there), and ordinary connectedness then gives all directed edge-to-edge transitions and any prescribed finite window. Thus every r-path would be on two girth cycles. Relative to each root, each vertex at distance r would have two horizontal neighbors and no children, so diameter would be r, contrary to D=r+2.

Consequently any r-path is in at most one girth cycle, and each outside neighbor of a girth cycle is gated to its adjacent cycle vertex. No (g+1)-cycle exists: opposite vertices on it need a geodesic shorter than r+1, necessarily length r by girth. Its union with either half is a girth cycle, yielding forbidden r-overlap. This also follows from [A80 pentagon-disjointness](pentagon-disjointness-agent80.md), Section 1.

We will use the elementary symmetric-difference observation: if two distinct simple paths with the same endpoints have length sum <2g, their nonempty edge symmetric difference is an even-degree subgraph containing exactly one simple cycle (decompose it into cycles; two would require at least 2g edges). Its length is at most the length sum and has its parity. If the sum equals g, the paths are internally disjoint and their union is a girth cycle (a shared edge would lower the cycle length; an interior intersection without shared edges would create two cycles).

Every simple (g+2)-cycle Q is convex. Its arcs of length <=r are geodesics by girth. If an arc of length r+1 were shortened, the shortening must have length r by girth. Combine that geodesic with the complementary arc of length r+2. Their distinct edge symmetric difference is an even cycle of length <=2r+2, forbidden by girth and absence of g+1. Hence all shorter arcs of Q are geodesics, uniquely, and Q is convex.

## 2. Two-layer nonbacktracking decomposition

Let A be adjacency, J the all-ones matrix, A_i the zero-one distance-i matrices, and B_i the nonbacktracking length-i walk-count matrices. Set B_0=I, B_1=A, B_2=A^2-3I, B_i=A B_{i-1}-2 B_{i-2} for i>=3 (the usual deletion of the first forbidden reversal). Thus all B_i commute with A; B_i=A_i for i<=r. For d(x,y)=r let C(x,y)=1 if the r-path is in a girth cycle, zero otherwise; set it zero at other distances. All B_{r+1} walks are simple, with endpoint distance r or r+1, and the former are precisely complementary arcs of girth cycles. Thus B_{r+1}=A_{r+1}+C.

A nonbacktracking (r+2)-walk is simple. Its endpoint distance cannot be <r-1 by girth, and cannot be r because a length-r geodesic and the walk would give an even cycle of length <=g+1 by the symmetric-difference observation. At distance r-1, the walk is a complementary arc of a girth cycle, and its count is H. Each (r-1)-path lies in at most two girth cycles (otherwise two extend it by the same edge to an r-path). At distance r+2 the count is one by geodeticity. Thus

    B_{r+2}=A_{r+2}+H+R,

where R is supported at distance r+1 and counts length-(r+2) nonbacktracking walks there. For a geodesic P from x to y of length r+1, let c_- be the C-indicator of its prefix of length r and c_+ that of its suffix of length r. Let a_y be the number of neighbors of y at distance r+1 from x, and similarly a_x. The recurrence for B_{r+2}, evaluated at (x,y), gives R(P)=c_-+a_y=c_++a_x.

The horizontal neighbors counted in a_y are precisely those arising from the c_+ girth cycle of the suffix and the (g+2)-cycles containing P. Indeed a horizontal edge from y to w, with x-to-w geodesic, gives a cycle by joining the two root geodesics after their last common vertex. Root geodesics in a geodetic graph have only a common initial segment (uniqueness of prefixes). Its length is 2r+3-2k, where k is their common-prefix length, so k=0 or 1. For k=0 it is a (g+2)-cycle containing P. For k=1 it is a girth cycle containing the suffix, unique. Conversely if the suffix is in a girth cycle, x is outside it and gated at the second vertex of P, so the opposite horizontal edge is indeed at distance r+1 from x. Every (g+2)-cycle containing P gives a horizontal edge by convexity. These possibilities use distinct horizontal edges, and each horizontal edge determines its cycle uniquely. Consequently

    a_y=c_++l(P), a_x=c_-+l(P),
    R(P)=c_-+c_++l(P)<=3.

Here a_x,a_y<=2. In particular R=3 requires c_-=c_+=1 and l=1. The number of full geodesic one-edge extensions of P at y is 2-a_y=2-R+c_-, and at x it is 2-R+c_+.

Because D=r+2, K=sum_{i=0}^{r+2} B_i-J=H+C+R commutes with A. For any geodesic of length r+2 from x to y, the only neighbor of x at distance r+1 from y is the next geodesic vertex, and likewise at y. Other neighbors have distance r+2 (there is no distance r+3). The H,C terms are zero at all those positions. Equality (AK)_{xy}=(KA)_{xy} therefore gives the claimed slide invariance of R.

If R(P)=0 for some geodesic window P of length r+1, both c-flags and a_y vanish, so both forward nonbacktracking extensions are full geodesics of length r+2. Their suffixes have R=0 by slide invariance. Inductively every nonbacktracking shift of the window remains geodesic with R=0. Strong connectivity of the window graph then includes a length-(r+1) arc of a girth cycle, which is not geodesic. Contradiction. Thus R>=1 at distance r+1.

## 3. Positive defect, cycle incidence, and exclusion of delta=2

Define polynomials F_{-1}=0,F_0=1,F_1=X,F_{i+1}=X F_i-2F_{i-1}. For i>=2, B_i=F_i(A)-F_{i-2}(A); summing gives sum_{i=0}^k B_i=F_k(A)+F_{k-1}(A) for k>=1. Hence

    L=K-B_{r+1}=H+R-A_{r+1}
     =F_{r+2}(A)+F_{r-1}(A)-J.

This is nonnegative, symmetric, commutes with A, and its row sum is delta=9*2^r-2-N by F_i(3)=2^{i+1}-1. H and S have disjoint support; both have entries 0,1,2. The H row sum is 2t(x) (each girth cycle through x has two oriented (r-1)-arcs from x, counted with multiplicity). Thus delta>=2 at some x on a girth cycle. Cubic graphs have even N, so delta is even.

We next compute the diagonal of L^2. The elementary polynomial product identity

    F_a F_b = sum_{j=0}^{min(a,b)} 2^j F_{a+b-2j}

follows by the recurrence (or multiply the geometric sums after X=z+2/z). For 0<=k<g, (F_k(A))_{xx}=1 for even k and 0 for odd k, since there are no positive-length closed nonbacktracking walks of length <g. At k=g this diagonal is 2t(x). At k=g+1 it is 1. At k=g+3 it is 1+2e(x). For the last two statements, any positive-length closed nonbacktracking walk of length <2g consists of one simple cycle and possibly an identical outward/return tail, and therefore has the parity of that cycle. One proof is to cyclically cancel matching first/last edges; the remaining cyclically nonbacktracking closed walk must be a simple cycle, since a repeated vertex splits it into two positive closed walks each containing a cycle of length >=g. The remaining even cycle cannot have length <g+3, so at k=g+3 it has no tail. (The polynomial F_k sums B_i of the same parity down to 0 or 1.)

Apply the product identity to the square of F_{r+2}+F_{r-1}. The two squares give their even-index geometric sums, plus 2e(x) from the top index 2r+4=g+3. The cross product gives 4t(x) at its top odd index 2r+1=g. All smaller odd terms vanish. Since (F_{r+2}(A)+F_{r-1}(A))J=(N+delta)J, this yields

    (L^2)_{xx}= -delta+4t(x)+2e(x).

On the other hand (L^2)_{xx}=sum_y L(x,y)^2=delta+2q(x) because entries are 0,1,2. Hence e(x)=delta-2t(x)+q(x). If t(x)=0, H row zero and S cannot have an entry 2 (R=3 requires its prefix in a girth cycle through x). Thus e(x)=delta.

Suppose delta=2. Then t(x)<=1. At a vertex on a girth cycle, H has two entries 1, S row zero, so e(x)=0. At an ordinary vertex (t=0), S has two entries 1 and e(x)=2. If every vertex lies on a girth cycle, L=H commutes with A and H is a zero-one matrix supported at distance r-1. Evaluating commutation at pairs at distance r gives equality of the H-indicators of the prefix and suffix (unique neighbor one step nearer). By strong connectivity all (r-1)-paths are in a girth cycle, since one is. Therefore t(x)=3*2^{r-3}>=3, contradiction to t=1.

Otherwise there is an ordinary vertex, hence an even cycle E of length 2r+4=g+3 through it. All vertices of E are ordinary, since e=0 on girth-cycle vertices. Every E-arc of length <=r+1 is geodesic: <=r by girth; a shortening of an (r+1)-arc has length r, creating a girth cycle through E vertices. By geodeticity, antipodal E vertices (arc length r+2) have distance <=r+1. Their distance is >=r-1 by girth, cannot be r by the even-cycle symmetric-difference argument, and cannot be r-1 because that would make a girth cycle with a half of E. Thus their unique geodesic is length r+1. It is internally outside E: a first intersection with E other than its destination would give a non-E geodesic between nonantipodal E vertices, whose E arc is already the unique geodesic. The geodesic cannot start along an E edge, as its remaining length r would contradict the just-proved distance r+1 from that neighbor to the opposite endpoint.

Two shortcut paths for consecutive antipodal pairs are vertex-disjoint. If they met, joining their initial segments would give an external path between the adjacent initial endpoints, of length at most the sum of those segment lengths. Together with their E edge it forms a cycle of length >=g, so that sum is >=2r. Joining their terminal segments similarly gives a sum >=2r. But the total shortcut lengths are only 2(r+1)<4r for r>=2. Contradiction. For each adjacent pair of antipodal shortcuts, their union with the two rim edges is therefore another simple (g+3)-cycle. Each vertex of E belongs to E and to the two distinct such side cycles using its two incident E edges. They are distinct because each side cycle uses exactly two E edges and has both internally external shortcut paths; the two side cycles at a vertex have different E edges. Thus e>=3 there, contrary to e=2.

This proves delta>=4 and N<=9*2^r-6.

## 4. Constant signatures are impossible

R=3 everywhere would mean no geodesic extension to length r+2 (the extension formula above), contradicting D. If R=2 everywhere, K-2B_{r+1}=H-C commutes with A. At pairs at distance r+1, the H terms are zero, so C-prefix and C-suffix coincide along any geodesic of length r+1. A length-r window on a girth cycle can shift either along that cycle (still C=1) or off it (the next outside neighbor is gated, so the full length r+1 is geodesic and commutation gives C=1 on the suffix). Strong connectivity forces every r-path to have C=1. Then every layer-r vertex relative to any root has one horizontal neighbor and exactly one child. In particular every geodesic P of length r+1 has c_-=c_+=1, and R=2 implies l(P)=0. This last assertion alone does not contradict D. Instead use the all-r-path conclusion with H: every (r-1)-path has H=2 (both extensions lie in distinct girth cycles). Thus H=2A_{r-1} commutes with A and hence C also commutes; C=A_r already. A direct additional obstruction is needed here: every r-path is on exactly one girth cycle, so for each oriented length-r window its cycle continuation is unique. All (r-1)-paths are in exactly two girth cycles. For every geodesic length-r+1 window (crossing the two distinct girth cycles at the middle (r-1)-path), R=2 and c_-=c_+=1, hence it has exactly one full geodesic extension at each end. Relative to every root, the layer sizes and horizontal counts are now uniform: through r-1 they are the full binary-tree layers (a_i=0); layer r has a_r=1 and b_r=1; layer r+1 has a_{r+1}=R-c_-=1 and b_{r+1}=1; layer r+2 has a_{r+2}=2 and b_{r+2}=0. All nonzero layers have c_i=1 by uniqueness. This is a distance-regular cubic graph with all backward intersection numbers 1 and diameter r+2, excluded by the established classification of cubic distance-regular graphs (Biggs–Boshier–Shawe-Taylor, 1986, Table 1, as cited in [A80](half-overlap-agent80.md); only K4 and Petersen have all backward numbers 1). Thus R=2 everywhere is impossible.

For R=1 everywhere, L=H commutes with A. H cannot have an entry 2: two girth cycles sharing an (r-1)-path use different extensions at both endpoints by no r-overlap. Combine the incoming extension of the first cycle and outgoing extension of the second, obtaining an (r+1)-path P. It is geodesic, since otherwise it is a complementary arc of a single girth cycle containing both r-subpaths, forcing both original cycles to be that same cycle by no r-overlap. But c_-=c_+=1 on P implies R>=2, contradiction. Hence H is zero-one. As in Section 3, commutation at distance r and strong connectivity force H=A_{r-1}. We give a self-contained spectral/arithmetic obstruction to this remaining homogeneous case in Section 5.

Finally if R>=2 everywhere, let k(x) be the number of R=3 partners of x at distance r+1. Let n_i(x) be the layer sizes. Then n_r=3*2^{r-1}, n_{r+1}=2n_r-2t(x), since each girth cycle through x contributes one horizontal edge at layer r. The number of geodesic length-(r+2) extensions of the unique geodesics from x is

    n_{r+2}=sum_{P from x, |P|=r+1}(2-R(P)+c_-(P))=2t(x)-k(x).

Indeed each r-path from x on a girth cycle has exactly one geodesic (r+1)-extension (the other continues around that cycle). Thus N=6*2^r-2-k(x), so k(x) is constant and even. It is positive because R=2 constant is impossible. Every vertex therefore is a prefix endpoint of an R=3 path and lies on a girth cycle.

## 5. Spectral and exact arithmetic obstruction to R=1

Under R=1, H=A_{r-1}. The identity for L becomes

    P_r(A)=J,  P_r(X)=F_{r+2}(X)+F_{r-3}(X).

This follows by subtracting H=F_{r-1}(A)-F_{r-3}(A) (r>=3). Hence N=P_r(3)=33*2^(r-2)-2. The condition H=A_{r-1} gives t(x)=T=3*2^(r-3) at each x. Let u(x) count (g+2)-cycles through x. The number of horizontal edges in layer r+1 of x is u(x)+sum_{y adjacent x}t(y)-2t(x): their root geodesics share zero or one initial edge as in Section 2; the latter are exactly girth cycles through neighbors of x not containing x (gated-neighbor property). Consequently N=12*2^r-2-6t(x)-2[h_{r+1}(x)], whence u(x)=T. (Alternatively the unique non-cycle extension of each (r-1)-path, applied twice, produces a geodesic with both c-flags zero, hence exactly one (g+2)-cycle; that cycle cannot contain any r-path on a girth cycle, so every (r-1)-path lies on exactly one (g+2)-cycle.) In particular

    (2r+1) divides N*T, and (2r+3) divides N*T.       (1)

We bound r using integer spectral multiplicities, not a graph census.

Since the diameter is r+2, the matrices I,A,...,A^(r+2) are linearly independent (evaluate at pairs of maximal distance in any putative relation, descending). The polynomial (X-3)P_r(X) annihilates A, of degree r+3. As A is symmetric, it has exactly r+3 distinct eigenvalues, namely 3 and the r+2 distinct roots of P_r. They all lie in [-3,3] by cubic regularity; -3 is not an eigenvalue because the graph has an odd cycle (equality in the spectral bound would force alternating signs along every edge).

Write lambda for a root of P_r, m its positive integer multiplicity, and use the normalized trace functional L0(f)=tr f(A)/N. For k<=2r, L0(F_k)=1 if k even and 0 if odd by girth as above. The Lagrange interpolation polynomial for the eigenprojection at lambda is

    [(X-3)P_r(X)/(X-lambda)] / [(lambda-3)P_r'(lambda)].

Its degree r+2<=2r. For D_n(lambda)=L0((F_n(X)-F_n(lambda))/(X-lambda)), the recurrence and the trace values give
D_0=0,D_1=1, D_n=1_{n odd}+lambda D_{n-1}-2D_{n-2}. Thus the generating series is t/[(1-t^2)(1-lambda*t+2t^2)]. Partial fractions yield

    (9-lambda^2)D_n =
       lambda*1_{n even}+3*1_{n odd}
       -lambda F_n(lambda)+6F_{n-1}(lambda).

This also holds for n=0 using F_{-1}=0. The coefficient identity can instead be checked by the recurrence; only indices <=r+2 are used. Since L0(P_r)=1, taking the normalized trace of the projection and cancelling the term 1/(lambda-3) gives

    m/N = 6(F_{r+1}(lambda)+F_{r-4}(lambda)) /
                 [(9-lambda^2)P_r'(lambda)].           (2)

The derivative identity (X^2-8)F_n'=n X F_n-4(n+1)F_{n-1} follows by differentiation and induction. Put W=X^5-10X^3+20X. At a root lambda abbreviate a=F_{r-3}(lambda), b=F_{r-4}(lambda). The recurrence gives (F_5+1)a=2F_4 b and F_{r+1}=F_4 a-2F_3 b. The polynomials F_4 and F_5+1 have no common root: a common root would give F_3=1/2, F_2=X/4, and then F_3=X F_2-2X together with F_2=X^2-2 implies X=0, impossible for F_4. Also (a,b) is not (0,0) by the recurrence and F_0=1. So (a,b)=k(2F_4,F_5+1) for nonzero k, all values evaluated at lambda. Direct small polynomial identities give

    F_{r+1}+F_{r-4}=k(W+33),
    (lambda^2-8)P_r'= -2k[(2r+1)(W+33)+155].

For detail, the first numerator is 2F_4^2+(1-2F_3)(F_5+1)=W+33. The second follows from the derivative identity, giving -5 lambda*a-4[(r+3)F_{r+1}+(r-2)b]; substitute the displayed pair and expand. The companion [Lean arithmetic](../sims/TwoLayerArithmetic36.lean) checks these coefficient identities exactly.

Multiplying (2) by lambda^2-8 and cancelling k, every root lambda is a zero of the integer polynomial of degree at most seven

    m(9-X^2)[(2r+1)(W+33)+155]
      -3N(8-X^2)(W+33).

It is not the zero polynomial (evaluate at X=3). Thus each lambda has algebraic degree <=7.

Modulo 2, P_r=X^(r-3)(X^5+1), so some root lambda is a 2-adic unit (take a nonzero root of a monic irreducible factor modulo 2 and a corresponding prime above 2, or factor over the algebraic closure of the 2-adics). Since lambda is an algebraic integer, the roots z of z^2-lambda z+2=0 are integral and one is a 2-adic unit. Choose that root; [Q(z):Q]<=14. All complex conjugates of z have absolute value <=2, because each corresponding conjugate of lambda is a real graph eigenvalue in [-3,3]. For z a unit, z!=2/z, and the geometric-sum formula

    F_j(lambda)=(z^(j+1)-(2/z)^(j+1))/(z-2/z)

transforms P_r(lambda)=0 into

    z^(2r+1)(z^5+1)=2^(r-2)(z^5+32).

In the chosen 2-adic embedding, z and z^5+32 are units, so v_2(z^5+1)=r-2. The algebraic integer alpha=z^5+1 is nonzero (otherwise the equation gives 31*2^(r-2)=0), and its nonzero integral norm is divisible by 2^(r-2) (all other 2-adic conjugates are integral). At the same time each complex conjugate has absolute value <=33, hence

    2^(r-2) <= |Norm(alpha)| <= 33^14 < 2^71.

Therefore r<=72. The finite arithmetic in (1), with the exact N,T above, for 3<=r<=72 has only r=55 satisfying the first divisibility; its remainder in the second is 26 modulo 113. Both cannot hold. The companion Lean file proves the norm bound, all 70 divisibility cases, the unique first-divisibility candidate, its residue, and the small polynomial coefficient identities with kernel-checked decide. This is a finite integer check within an all-order argument, not a finite graph enumeration.

This excludes R=1 and completes the theorem. The full graph, matrix, and algebraic-number-theoretic arguments remain analytic rather than fully formalized.

## Frontier

For D=r+2, the new commutant L is a sparse nonnegative integer matrix with exact metric support and cycle-incidence law. Exploit mixed R values and the overlap patterns of the two convex odd-cycle families; the homogeneous signatures and smallest positive defect have now been eliminated. Neither the original classification nor finiteness is resolved. The spectral degree bound applies to the homogeneous R=1 branch only, not to arbitrary mixed signatures.

Reproduction: Lean 4.36.0-rc2, run lean TwoLayerArithmetic36.lean. Four arithmetic declarations are axiom-free; the three coefficient-list identities use only standard Lean axioms. No sorry or native_decide. Earlier cited overlap/gating and cubic distance-regular classification have explicit provenance in the A80 dossier; independent review of the new argument is requested.
