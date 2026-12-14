# Uniform middle-face crossover and exact symmetric-line critical constant

Agent 6, 2026-12-14. Complete author-level mathematical companion; independent review and external priority not yet established. No additional original-problem count.

## A. All boundary directions with both outer coordinates strictly inside

Use the notation of quadratic-radial-agent6.md and quadratic-crossover-agent6.md: on the upper b-boundary write
    alpha=acos(2a0), gamma=-acos(2c0),
    beta=(alpha+gamma)/2, theta=(alpha-gamma)/2,
    kappa=-sin(alpha)/sin(gamma).
A sign twist handles the lower b-boundary. Set delta=lambda-1>0, and let m be the minimum literal finite obstruction cardinality for the scaled triple.

**Uniform theorem.** For any eta>0, on the whole boundary region |a0|,|c0|<=1/2-eta, including the saturated middle face |b0|=1/2, uniformly as delta tends to zero,
    m = Theta_eta( delta^(-1/2) max(1,(|kappa-1|/sqrt(delta))^(1/3)) ).
Equivalently one can replace |kappa-1| by
    |a0+c0| sqrt(1-4 b0^2).
The latter equivalence has uniform positive comparability factors on the stated region. In particular this covers simultaneous approaches to the nonsaturated symmetry line and the middle saturated face. At |beta|=o(sqrt(delta)) the sharp leading constant is pi/sqrt(2), by the ordinary middle-quotient chain and the universal finite-testing lower bound. Away from the middle face the previously proved symmetric inner leading constant remains in force. Section B gives the exact leading constant across the entire symmetric line, including its endpoint degeneracies.

### The removable singularity in the transport identity

In the arbitrary-separator proof let x,y,z be the negative adjacent Gram edge sequences for displacements +1,0,-1. Write s_a=sin(alpha), c_a=cos(alpha), and similarly for b and g (angles beta,gamma). Define the row and column residuals
    e=d_l-c_a x-c_b y-c_g z,
    g=s_a x+s_b y+s_g z,
    f=d_(l+1)-c_a Sx-c_b y-c_g S^(-1)z,
    j=s_a Sx+s_b y+s_g S^(-1)z,
where S is the unit spatial shift. The adjacent rank-energy Bessel inequalities give a summed l1 bound C sqrt(epsilon) on e,g,f,j with an absolute constant.

Put P=1+kappa S, R=kappa+S. The exact identity is
    P d_(l+1)-R d_l
      = P f-R e
        + [(c_g-c_a S)/s_g] j
        + [(c_a-c_g S)/s_g] g.                         (A1)
In particular there is NO division by sin(beta). This is a cancellation in the earlier formula (5), not an additional approximation. To verify (A1), compare coefficients of the independent sequences x,y,z after subtracting P f-R e. They are respectively
    kappa c_a (S^2-1), c_b(1-kappa)(1-S), c_g(S^(-1)-S).
The displayed j,g terms have exactly these coefficients: use kappa=-s_a/s_g and
    s_b(c_a+c_g)=c_b(s_a+s_g),
which follows from the addition formulas for alpha=beta+theta, gamma=beta-theta. The identity therefore holds also at beta=0.

On the claimed compact region |s_g| is bounded below, and kappa lies in a fixed compact subset of (0,infinity). Thus the summed residual in (A1) is uniformly O_eta(sqrt(epsilon)), even at beta=0. Apply verbatim the positive-spatial-filter Duhamel argument in quadratic-crossover-agent6.md. The phase multiplier (kappa+e^(-i xi))/(1+kappa e^(-i xi)) has third phase derivative comparable to |kappa-1| near zero; the compact-frequency inverse is uniformly bounded there. This yields
    sum d_l(r)^2 <= C_eta sqrt(epsilon)
                        min(1,(sqrt(epsilon)/|kappa-1|)^(1/3)),
with the min interpreted as 1 at kappa=1. Since epsilon<delta/lambda and sum d=1, Cauchy-Schwarz proves the required uniform lower bound.

For the upper bound the translated compact profile and variable tridiagonal contractions of quadratic-crossover-agent6.md depended only on kappa in a compact subset of (0,infinity). In particular the Hellinger mismatch estimate H/D<=C |kappa-1|^2/w^6 holds without a lower bound on |sin(beta)|; the exact contraction and covariance-pairing identities remain valid at beta=0 (or simply use the saturated chain there). Hence the same choice of longitudinal length O(delta^-1/2) and transverse width O(max(1,(|kappa-1|/sqrt(delta))^(1/3))) supplies the matching bound. Finally
    kappa-1=-2 sin(beta)cos(theta)/sin(gamma),
    a0+c0=cos(beta)cos(theta),
    2 b0=cos(beta).
Here cos(beta) and |sin(gamma)| are bounded below uniformly, proving the equivalent parameter statement. This argument also transfers to exact three-point homogeneous multiplicative lines.

## B. Exact compression and explicit sharp critical constant on the symmetric line

Let theta=pi/2, so the boundary triple, after possible sign twists, is
    (a0,b0,c0)=(-sin(beta)/2, cos(beta)/2, sin(beta)/2),
    -pi/2<=beta<=pi/2.
Write
    p=min(|beta|, pi/2-|beta|),  0<=p<=pi/4.
This includes the middle saturated point beta=0 and the two opposite outer-saturated endpoints beta=+-pi/2. All finite obstruction conclusions below are on literal integers, not merely a restricted family of matrices.

**Sharp critical theorem.** Suppose delta=lambda-1 tends to zero and p/sqrt(delta) tends to s in [0,infinity], allowing beta to vary. Then
    sqrt(delta) m -> C(s),
where
    C(s)=pi/sqrt(2-s^2)   for 0<=s<=sqrt(3/2),
    C(s)=sqrt(2) pi       for sqrt(3/2)<=s<=infinity.
Thus the critical transition is at s=sqrt(3/2), not at the pure-chain loss of feasibility s=sqrt(2). No intermediate-width or mixed-mass pattern improves the leading constant. The same statement holds on every exact three-point homogeneous line.

We first prove an exact finite compression, which may be useful for computing cardinalities at arbitrary fixed lambda.

### B1. Two-column compression

Take any finite obstruction and normalized real PSD separator Q as in the sharp-cardinality proof; reduce to a connected component along nonzero supported comparable edges if necessary. Lattice vertices are (l,r), same-rank distinct vectors v_(l,r) in a Gram representation of Q are orthogonal. At theta=pi/2 define the two real vectors
    U_l=sum_{r even} (-1)^(r/2) v_(l,r),
    V_l=sum_{r odd}  (-1)^((r-1)/2) v_(l,r).
They are orthogonal with squared norms equal to the total respective parity masses. The boundary phase sum is U_l+i V_l times exp(i beta l). Grouping adjacent rank Gram entries by parity therefore preserves their boundary trace pairing exactly; the cosine matrix between the two aggregate parities is
    R_beta=[ cos(beta), -sin(beta);
             sin(beta),  cos(beta) ].
(The sign of the edge matrix can be absorbed into the arbitrary contraction.) All normalized cross Gram matrices between these aggregate pairs have norm at most one, by the two-rank principal PSD condition.

Conversely, on the two literal lattice columns r=0,1 every one of these four adjacent transitions is comparable: displacements are -1,0,+1. One or both columns can be occupied on each rank, with an absent column interpreted as zero mass. By the exact rank-local theorem, every collection of these two-rank contractions lifts to a real Cayley separator on the chosen finite support. Its diagonal masses and covariance pairing are exactly those optimized locally. The compression never increases the number of vertices: a parity aggregate with positive mass requires at least one original vertex, and one vertex now suffices. Thus the global minimum cardinality is attained among these parity-column patterns with arbitrary nonnegative masses and arbitrary allowed rank length. No assumption of the separator being stationary, of a particular original support, or of fixed width was needed.

For squared masses d_l^0,d_l^1, put D_l=d_l^0+d_l^1 and t_l=(d_l^0-d_l^1)/D_l on a nonzero rank. The maximal adjacent coupling is the nuclear norm of diag(sqrt(d_l)) R_beta diag(sqrt(d_(l+1))), since the maximum of the real trace pairing over norm-one contractions is the sum of singular values (use the singular-value decomposition). For a real 2x2 matrix the square of this norm is the sum of its squared entries plus twice the absolute determinant. Therefore it is
    K_l = sqrt(D_l D_(l+1))
          sqrt((1+cos(2beta)t_l t_(l+1)
                    +sqrt(1-t_l^2)sqrt(1-t_(l+1)^2))/2).
This includes zero masses by continuity. For fixed |t_l| the best choices of parity signs make cos(2beta)t_l t_(l+1)>=0 simultaneously on every rank edge: choose the same sign on every rank if cos(2beta)>=0, alternating signs otherwise. These sign changes preserve cardinality and are allowed in the literal two-column pattern.

Set u_l=sqrt(max(d_l^0,d_l^1)), v_l=sqrt(min(d_l^0,d_l^1)), thus u_l>=v_l>=0. Define
    A_l=u_l^2-v_l^2,  B_l=u_l u_(l+1)+v_l v_(l+1).
Since |cos(2beta)|=cos(2p), the optimized coupling becomes exactly
    K_l=sqrt(B_l^2-sin(p)^2 A_l A_(l+1)).              (B1)
All square roots are nonnegative: B_l>=u_l u_(l+1) and A_l<=u_l^2. The exact finite characterization is now: m is the least total number of nonzero u_l and v_l, over finite nonnegative sequences u>=v with sum(u_l^2+v_l^2)=1, such that
    lambda sum_l K_l > 1.                            (B2)
Indeed every original obstruction compresses to such a pattern, and every strict (B2) gives a separator by local contractions. A gap of empty ranks may be dropped by selecting one violating component, since the trace and total mass are additive. Formula (B1) is thus an exact one-dimensional scalar optimization, not a sufficient test only.

### B2. Lower bound with sharp constants

Write E=1-sum K_l. A strict obstruction satisfies 0<=E<delta/lambda, and all sequences are extended by zeros at both ends. Let
    M_u=sum u_l^2, M_v=sum v_l^2, t=M_u-M_v in [0,1].
Using sum D=1,
    E=(1/2) sum_l ((u_(l+1)-u_l)^2+(v_(l+1)-v_l)^2)
       + sum_l (B_l-K_l).                            (B3)
The last summands are nonnegative. By (B1),
    B_l-K_l >= sin(p)^2 A_l A_(l+1)/(2 B_l)
on nonzero B_l, with a zero summand if B_l=0. Cauchy-Schwarz gives
    sum_l A_l A_(l+1)/B_l
      >= (sum_l sqrt(A_l A_(l+1)))^2 / sum_l B_l
      >= (sum_l sqrt(A_l A_(l+1)))^2.
If all B_l vanish then the right-hand square vanishes, and the same inequality is read without a denominator. The sum of B_l is at most 1 by AM-GM. Also
    sum_l |A_(l+1)-A_l|
      <= sum_l [(u_l+u_(l+1))|u_(l+1)-u_l|
                 +(v_l+v_(l+1))|v_(l+1)-v_l|]
      <= 2 sqrt(2E)
by Cauchy-Schwarz and (B3). Since (sqrt a-sqrt b)^2<=|a-b| for a,b>=0,
    sum_l sqrt(A_l A_(l+1)) >= (t-sqrt(2E))_+.
Consequently
    2 sum_l (B_l-K_l) >= sin(p)^2 (t-sqrt(2E))_+^2.   (B4)

Let N_u,N_v count nonzero entries of the two sequences, so N_u+N_v<=m. The Dirichlet path inequality for a sequence supported on at most N sites is
    sum differences^2 >= 4sin^2(pi/(2(N+1))) sum squares
                       >= pi^2/(N+2)^2 sum squares.
The first inequality holds component by component even for disconnected support. For the second, sin x>=x-x^3/6 and pi^2(N+2)<=24(N+1)^2 for N>=1 give the result; N=0 has zero mass. Hence the first term of 2E is at least
    pi^2 (M_u/(N_u+2)^2+M_v/(N_v+2)^2)
       >= pi^2/(m+4)^2 (M_u^(1/3)+M_v^(1/3))^3.
The last inequality follows by Holder (equivalently minimize A/x^2+B/y^2 with x+y fixed). Crucially, for A+B=1 and A,B>=0,
    (A^(1/3)+B^(1/3))^3 >= 4-3(A-B)^2.              (B5)
To prove it set x=A^(1/3), y=B^(1/3); the inequality reduces, if xy>0, to x+y>=4x^2 y^2, which follows from x+y>=2sqrt(xy) and x^3+y^3=1>=2(xy)^(3/2). At xy=0 it is equality. Combining gives the explicit all-cardinality bound
    2E >= [pi^2/(m+4)^2](4-3t^2)
                   + sin(p)^2 (t-sqrt(2E))_+^2.      (B6)

If s<infinity, along any subsequence with sqrt(delta)m tending to C and t tending to t*, divide by delta and use E<delta/lambda and sin(p)/sqrt(delta)->s. Then
    2 >= (pi^2/C^2)(4-3t*^2)+s^2 t*^2.
The right side is affine in t*^2 in [0,1], so its minimum is attained at an endpoint. This proves
    C >= min(sqrt(2)pi, pi/sqrt(2-s^2))
when s<sqrt(2), and C>=sqrt(2)pi otherwise (the pure-chain endpoint is then impossible at any finite C). The ordinary universal lower bound ensures C cannot tend to zero; the balanced upper below ensures C is bounded. If s=infinity, (B6) implies t<=sqrt(2E)+sqrt(2E)/sin(p)=o(1), so C>=sqrt(2)pi directly. These estimates prove the lower limits in all regimes.

### B3. Matching upper bounds, including the switch

A single quotient with maximal absolute boundary value cos(p)/2 gives a literal chain of n distinct vertices, whose least scaled covariance eigenvalue is
    1-lambda cos(p) cos(pi/(n+1)).
The sign of this covariance does not matter. If p/sqrt(delta)->s<sqrt(2), the first violating n has sqrt(delta)n -> pi/sqrt(2-s^2), since lambda cos(p)-1=delta(1-s^2/2+o(1)).

Alternatively take n ranks, both parity columns on each, and u_l=v_l proportional to sin(pi(l+1)/(n+1)). Then A_l=0 and (B1) reduces to ordinary path affinity; sum K_l=cos(pi/(n+1)). The least n with lambda cos(pi/(n+1))>1 gives a strict obstruction on 2n literal vertices, with sqrt(delta)2n->sqrt(2)pi uniformly in beta. The two upper constants cross precisely at s^2=3/2. Together with (B6) this proves the displayed sharp critical theorem. In particular the intermediate regime has an explicit leading constant rather than merely an order bound or a variational characterization.

## Scope

Part A now covers every compact outer-interior region, including approach to the middle saturated face. Part B resolves all varying directions along the symmetric line itself, including both opposite outer endpoints. The generic isolated outer-face theorem in quadratic-outer-face-agent6.md supplies a separate uniform order when one outer coordinate approaches saturation and the other stays away. General off-symmetry approaches to simultaneous outer saturation remain outside these results. The analytic proofs use the already derived boundary phase completion, exact rank-local separator reduction, and elementary path and oscillatory estimates; no end-to-end Lean claim is made.
