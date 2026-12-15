# Orbit-invariant hyperplane kernel and signed-cycle metadata (Agent 123)

**Status:** author-level exact structural/counting refinement for A43's inverse-Gram construction. This is not a new original solution or a smaller-order existence certificate. It gives an orbit-level alternative to the existing marked-order union bound, including exact metadata that no longer depend on a target wrap or its orientation, and an exact conditional count for the borderline ranks. The [prefix obstruction](prefix-code-obstruction-agent123.md) is a separate lower-bound result for the same construction. Existing finite existence bounds (46 sharp, 45 strict) remain unchanged.

## 1. Restrict once per signed cyclic orbit

Use A43's normalized coordinates V=F2^(2n), J=[[0,I],[I,0]], Omega(x,y)=x^T J y, M(A)=[[A,I],[I,A^-1]], K=graph(A), and E the projection onto the second n coordinates. For the congruence P=diag(I,F^-1), write e=P^T 1, a=Je=(e_n,1_n), and H=a^perp. Here 1 denotes the all-one original covector and e_n the last coordinate vector. Put T=J Delta for a signed-order perturbation Delta. Define

    W=T(H)+<a>,       d=dim W.
    W^perp={x in H : T x in <a>}.

Indeed T is Omega-self-adjoint. For y in W choose x in H and alpha in F2 with y=T x+alpha a, and define

    h(u,y)=Omega(u,x+E y),     u in W.

The ambiguity in x is W^perp, so h is well defined and bilinear. For u=T x'+alpha' a, the alpha terms in the symmetrization vanish against H; the T terms cancel and E+E*=I gives h+h^T=Omega|W.

For an actual graph K, x in the radical of (M(A)+Delta)|H iff J(M(A)+Delta)x=alpha a. Equivalently

    y=T x+alpha a in K,    x+E y in K.

This is A43's two-block equivalence with the extra scalar alpha. Let U=K intersect W, t=dim U and Q=ker_right(h|U). For each y in U the possible second vectors are one coset of W^perp; the coset meets K iff it annihilates U, i.e. iff y in Q. The fiber dimension is n-d+t. For the good A that could yield a sharp gap, a not in K: otherwise the rank-two reverse cut already gives reverse rank at most n+1 (the two-column rank update in the prefix obstruction). In particular alpha is unique in the displayed system, even for an arbitrary Lagrangian avoiding a. Thus its x-solution dimension is n-d+t+dim Q. In the actual graph chart, writing j=rank((M(A)+Delta)|H), we obtain

    j=n-1+d-2t+rank(h|U).                              (1)

Rotating the target order by a prefix with original indicator s adds the cut 1 s^T+s 1^T to D. Reversing the entire target order and complementing its diagonal adds 11^T. In normalized coordinates write b=P^T s, so the changes are e b^T+b e^T and ee^T. On H they do not change the restricted form; in the equation for y they merely change alpha. Thus W,h and (1) are invariants of the signed cyclic matching, not of its chosen linear representative.

For a fixed signed cyclic orbit there are N=2n rotations and two orientations. Fix c with Omega(a,c)=1. Let Z be the radical of the restriction to H; the border functional of the full completion is alpha on Z, since c^T(M+Delta)x=Omega(c,alpha a). At rotation b it is alpha+b^T x. Call the rotation good when this vanishes identically on Z. A symmetric border of a rank-j form has rank j+2 in both orientations if it is nonzero on Z, and ranks j,j+1 in the two orientations if it vanishes there (eliminate a nonsingular complement of Z; the orientation change toggles the residual scalar). In particular for the bad threshold n+g-1:
* If j<=n+g-3 every one of the 2N signed orders is bad.
* If j=n+g-2 exactly two orders per good rotation are bad.
* If j=n+g-1 exactly one order per good rotation is bad.
* If j>=n+g no order is bad.

This gives a valid orbit union count with one term per matching. It is not valid to divide an existing ordinary-order upper bound by 2N indiscriminately; the last two strata genuinely need the good-rotation test.

## 2. Exact good-border criterion and conditional count

Set v_b=T c+J b. For a solution x with y=T x+alpha a and z=x+E y, the border is

    alpha+b^T x=Omega(v_b,z)+Omega(v_b,E y)+Omega(c,y).

On the y=0 fiber, this vanishes iff v_b belongs to (K intersect W^perp)^perp=K+W. When that holds, write v_b=k+w with k in K,w in W. Since z in K, the first pairing equals h(w,y). Consequently a rotation is good iff

    v_b in K+W, and
    h(w,y)=Omega(v_b,E y)+Omega(c,y) for every y in Q.     (2)

The choice of w is unique modulo U, and h(U,Q)=0 makes (2) independent of that choice.

For any fixed isotropic U in W avoiding a, count Lagrangians K with K intersect W=U. Put m=n-t, W0=(W intersect U^perp)/U in U^perp/U, and let (D0,R0) be its dimension and polar radical dimension. If W has radical dimension r and a_U=dim(U intersect rad Omega|W), these are

    D0=d-2t+a_U,      R0=r-a_U.

The number is Avoid(m,D0,R0), the exact all-Lagrangian avoidance number. If v_b in W, take w=v_b in (2), and the good count is either the whole avoidance count or zero.

If v_b not in W, each possible good extension specifies a unique w+U in W/U satisfying the affine linear system

    Omega(v_b+w,u)=0           (u in U),
    h(w,y)=Omega(v_b,E y)+Omega(c,y)    (y in Q).

For such a class let ell=v_b+w modulo U, a nonzero vector outside W0. Counting K/U that contain ell and avoid W0 reduces to Lagrangians in ell^perp/<ell>. The forbidden space is the image of W0 intersect ell^perp, which embeds because ell not in W0. There are exactly three possible polar types:
* (D0,R0) if ell annihilates W0;
* (D0-1,R0+1) if ell is nonzero on W0 but annihilates its radical;
* (D0-1,R0-1) if ell is nonzero on the radical.

For the second, the nonzero functional cuts a symplectic hyperplane and adds its normal line to the radical. For the third, delete a radical direction with nonzero value and choose a complement to it; the symplectic rank is unchanged. For the first there is no restriction. Thus the exact good-extension count is

    p Avoid(m-1,D0,R0)
    +(q-p) Avoid(m-1,D0-1,R0+1)
    +(z-q) Avoid(m-1,D0-1,R0-1),                         (3)

where z is the number of affine solution classes, q the number additionally annihilating the radical, and p the number additionally annihilating all W0. Each is a power of two or zero, computed from the rank and consistency of the indicated binary affine systems on W/U. A zero multiplier omits its term (including infeasible polar types). If m=0 and v_b outside W the count is zero. Different classes cannot occur in the same extension since their difference would be in K intersect W=U. Formula (3) therefore counts exactly, not by an extra union bound.

Avoid itself is elementary exact arithmetic. For Gaussian G, symplectic isotropic I and Lagrangian L,

    Z(D,R,k)=sum_a G(R,a) I((D-R)/2,k-a) 2^((R-a)(k-a))
    Avoid(m,D,R)=sum_k (-1)^k 2^(k(k-1)/2) Z(D,R,k) L(m-k).

The first chooses the radical intersection, isotropic projection and linear lift. The second is subspace-lattice Mobius inversion. The graph-chart bound for each nonzero candidate ell can also use min(Avoid,2^((m-1)m/2)); if U+<v_b+w> is not transverse to either coordinate Lagrangian it has no invertible graph extensions.

**Coalescing rotations further.** Group v_b by its image in V/W. In a nonzero class choose representative v and write v_b=v+w_b^0. For a fixed U and unknown w modulo U with ell=v+w, the orthogonality equations are common to all rotations in the class. The second equations differ only by the right-hand side

    h(w,y)=Omega(v,E y)+Omega(c,y)+h(w_b^0,y)+Omega(w_b^0,E y).

All these systems have the same homogeneous part, so distinct right-hand sides give disjoint solution sets, identical right-hand sides give identical sets. One can sum (3) over distinct consistent targets in each coset, and take a union bound across the distinct cosets. If any zero-class rotation passes its deterministic test, the count is the whole Avoid. This is exact within each coset and never exceeds the separate-rotation union bound after taking the minimum with Avoid.

This yields a precise orbit-level finite bound: sum over isotropic U avoiding a, retain all extensions in the first rank stratum of Section 1, only extensions passing (2) in the two borderline strata, and zero otherwise. Intersect the extension counts with the graph cap. The sum is independent of the chosen representative. It is a new exact starting point, not yet an efficient all-rank census.

## 3. Five exact metadata from a single marked matching

Now work in the original alternating order b_1,a_1,...,b_n,a_n with indices 1,...,N. In these coordinates the symplectic matrix is the inverse of the alternating-path adjacency P0, with entries 1 between odd i and even j for i<j, and their transposes. T=P0 D; a=P0 1 has ones at the two endpoints. E projects onto the b coordinates. H is the even-total hyperplane. This is the same setup as A38 after undoing the congruence.

Let A0 pair consecutive cyclic initial stubs, B pair consecutive target stubs using the diagonal-bit local swaps (A21 signed matching). A is the component containing the initial wrap. Let l be the number of components, o the number having odd half-length, C the number of cross-color B edges, and J0 the number of components with no cross B edge. The latter are all even. Put epsilon=1 if A has odd half-length, else 0.

Then the orbit form has exact parameters

    d=N-l+1,
    r=dim rad(Omega|W)=l-1-o+2 epsilon,
    nu=dim ker_right h=n-C/2,
    s0=dim(ker_right h intersect ker_left h)=J0-1[A inactive].

It also has a diagonal radical restriction: for each even component e other than A let P_e be the parity of cross B edges at one of the two alternating classes of B-edge positions; well-defined because its cross count is even. If A is odd let P_A be the parity of cross B edges with value one in the labeling that gives both A-wrap stubs value one, flips on all other A0 edges, and is equal across B edges. The radical rank is exactly

    eta=sum_(even e != A) P_e + epsilon P_A,

an ordinary integer sum. In particular the radical restriction is zero or nonalternating. None of these five parameters depends on the target mark or orientation.

### 3.1 Dimension and polar rank

A21's cyclic-difference matrix has rank N-l, so (1 plus this rank) is d. Directly, W^perp consists of x of total zero with D x=beta 1. Write p_i for original prefixes, q_j for target prefixes, and X for either color total of x. The vertex equations read p_(i-1)+q_(j-1)+delta_i x_i=beta+X. Thus the p labels on the initial stubs agree with q labels shifted by beta+X after the local swaps. They are constant on each alternating component, with free variables z_c except z_A=0 (initial wrap prefix zero); beta is free and determined by the target wrap label. Conversely these labels recover x as the difference of the two vertex-stub values and recover the prefix equations, so W^perp has dimension l-1.

The alternating-path polar identity from A38 is

    Omega0(x,x')=sum_i p_i(x)p_i(x') + (sum_i p_i(x))(sum_i p_i(x')).

It follows either by expanding the path inverse or grouping consecutive b,a pairs. Here sum_i p_i(x)=sum_odd z_c=X (also each A0 edge has one b stub). The polar form is I+11^T on odd component coordinates, with z_A=0. If A even, its odd block has even size o and is nonsingular. If A odd it has size o-1 odd, with one-dimensional all-ones radical. Since W and W^perp have the same polar radical, r follows. The actual radical coordinates are:
* A even: free z_e for all even e != A, all odd z=0; X=0.
* A odd: free z_e on all even components and common theta on the odd components other than A, with z_A=0; X=theta.

### 3.2 Right and common nullities

For the right kernel, h(W,y)=0 iff x+Ey lies in W^perp for a preimage x in H. This is equivalent to E y in H and (I+T E)y in <a>; sufficiency takes x=Ey. In normalized factor coordinates write y=(p,F z), where z is the original b-coordinate vector. Let G be the reverse cross Ferrers block (entry 1 iff a_i precedes b_j in the target order). The second block equation is G z=alpha 1_n, with sum z=0 from E y in H; the first block uniquely determines p. The rank of G restricted to the two even-color hyperplanes is C/2-1: rotate to a run boundary, group the C/2 a-runs and b-runs by their parity sums; the resulting upper triangular all-ones matrix has inverse sending 1 to the last unit vector, which is not even. Thus the even-to-even restriction on run sums is nonsingular, and the kernel condition is exactly that every b-run has even total. This proves nu=n-C/2.

For y also in W^perp write original coordinates (p,z). Its total is even and D y=beta 1. The right-kernel equations in the original factor coordinates are

    sum z=0, G z=alpha 1_n, D22 z=F^T p+alpha 1_n.

The first two say that the target b-prefix before each a vertex is the same alpha (each b-run even). Since both color totals are then zero, X=0. At a b vertex, expand the b-only order disagreement in D22 z and the original a suffix in F^T p. Using the full prefix equation p_(i-1)+q_(j-1)+delta_i y_i=beta, the third equation is exactly that the target a-prefix before each b vertex equals beta+alpha. Consequently the target total prefix at every cross B edge equals beta, and its shifted component label is zero. Conversely if all cross-edge component labels vanish, target total prefixes at cross edges are all beta+X. Each run then has even total, implying X=0; the two constant opposite-color prefixes sum to beta, giving all three right-kernel equations. Hence the common kernel is precisely the label space supported on inactive components with z_A=0, proving s0. (The notation p for a-coordinate vector in this paragraph is distinct from the scalar original prefix.)

### 3.3 Radical diagonal form

Fix x,y in the polar radical, with component labels z,z' and color totals X,Y. Choose an even-total preimage v with D v=Omega0 x+alpha 1. Write f=Omega0 x and put t_u=p_v(u)+f_i on each initial stub u of vertex i. The vertex equations identify these with target prefixes shifted by alpha+the color total of v, after the local swap. Therefore t is equal across every B edge. Across an unmarked A0 edge of component c it changes by X+z_c: the explicit path inverse gives f_i+f_(i+1)=X+p_i(x). The A-wrap endpoints have t=X since their prefixes are zero and f at both endpoints equals X.

For any even-total y and any w (not necessarily even), the useful endpoint identity is

    Omega0(y,w)=sum_(b stubs u) (p_y(u)+Y)(p_w(u)+sum w).

To check it, expand the before/after pair at each b vertex. Same-color prefix products cancel with Y times the b-total of w; the remaining cross-prefix terms plus Y times the total of w are exactly the path-inverse pairing. Apply this to w=v+Ex. At b stubs p_w+sum w=t_u+z_u (use f_i=X+the a-prefix of x there). Since x,y are in the polar radical, sum_b z'_u z_u=XY and sum_b z_u=X. The z terms cancel, leaving

    h(y,x)=sum_c (z'_c+Y) T_c,   T_c=sum_(b stubs in c) t_u.

For an unmarked even component, T_c=P_c(X+z_c). If A even, X=Y=0 and all odd coordinates zero, so h_R is the diagonal sum P_e z'_e z_e. If A odd, X=theta,Y=theta', the unmarked odd factors z'_c+Y vanish. On A the stipulated labeling gives T_A=P_A theta. Thus

    h_R(y,x)=P_A theta' theta + sum_e P_e (z'_e+theta')(z_e+theta).

The shear is invertible, giving the diagonal form and the exact rank eta.

## 4. One-mark component census and finite integration

For a fixed set of k initial A0 edges, the number of B components is (k-1)! 2^(k-1). The cross count c has parity k, with exact weight (k-1)! binom(k,c): choose cyclic ordering and orientation changes, with global reversal quotient. For k even and unmarked, the signed difference between P_e=0 and P_e=1 at cross count c is

    (k-1)! (-1)^(c/2) binom(k/2,c/2).

Indeed the alternating B positions give the coefficient of (1-u)^(k/2)(1+u)^(k/2). On the A-marked odd component the one positions number (k+1)/2, giving signed coefficient of (1-u)(1-u^2)^((k-1)/2), namely

    -(k-1)! (-1)^((c-1)/2) binom((k-1)/2,(c-1)/2).

Take half sum/difference for each bit. The marked even component needs no bit. Inactive count comes from c=0. Choose the component of the fixed A0 edge by binom(N-1,k-1), then the unmarked component set by the usual labeled-set recurrence or exponential generating function. This yields exact capacities for (l,o,C,J0,epsilon,A inactive,eta), counting all matchings. Dropping the Hamiltonian requirement is an upper census; if imposing a completion sieve it must preserve the initial root, colors and all metadata. Every feasible matching corresponds to exactly 2N signed orders, but the orbit bound counts it only once.

Existing rank-capped Lagrangian upper bounds may be applied to this h with its exact d,r,nu,s0,eta. The two thresholds from (1) are 2t-rank(h|U)>=d-g+2 for the all-bad stratum and >=d-g for the entire candidate orbit (the latter additionally requires a good rotation unless in the former). Without (2) the coarser latter threshold is still an upper bound; it may be worse than the old marked-order method. Use minima of complete valid bounds, not an unproved savings factor.

For g=2 the sampling denominator should exclude graphs containing a, which already fail the rank-two cut. The exact count of such invertible symmetric A is the nonsingular symmetric count at size n-1: A e_n=1_n fixes the last column with last diagonal one, and its Schur complement is arbitrary invertible symmetric. These A are automatically nonalternating. Subtract this count from the prior admissible denominator when excluding a in every orbit event. For g=1 the analogous restriction is not required by the same rank-two argument; the bound may still restrict to this subfamily and use the smaller denominator, since finding a successful A there suffices.

## 5. Literal diagnostics and scope

The local standalone scripts orbit_count123.py and orbit_metadata123.py independently enumerate all Lagrangians through n=4 for seeded symmetric perturbations and cut covectors, testing (1)'s solution-space dimension and (3) against the literal pair system, including all three polar types and zero cases. 55,360 literal systems, 36,419 conditional counts, 11,994 strict reductions from the unconditioned extension count, including 1,521 nonzero strict intermediate counts. The second script builds literal signed-order matrices and their hyperplane form by Gaussian elimination, independently computes the cycle metadata and diagonal bits, and compares all five quantities for all 46,472 signed orders through N=6 plus 5,000 seeded larger cases (51,472 total), all passing. These diagnostics support conventions and implementation; the algebra above proves the identities at all sizes.

Open finite step: implement the one-mark coefficient census and a uniform useful estimate for the good-rotation strata, combine with the existing all-order exact caps and test a smaller n. The exact conditional formula is potentially most useful when d is close to N (few cosets V/W) or a known intersection U has many graph extensions. No claim that this alone improves the 46/45 existence thresholds. No new original solution or independent-review promotion.
