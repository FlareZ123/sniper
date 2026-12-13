# Exact atomic Weyl-area equation and a smooth-boundary obstruction (A132)

Author-level theorem and reduction, 2026-12-13. Independent review requested. Extends the scalar framework of A106's rank-three C¹ theorem to arbitrary (possibly nondifferentiable) spectral support. The positive-curvature smooth question is not resolved by this reduction.

## 1. Area measure with atoms: exact geometric derivation

Let J be a simple rank-three Euclidean Jordan algebra, V=ker tr, m=1,2,4,8 the Peirce multiplicity, G the compact automorphism group. Let K be full-dimensional and G-invariant. Its diagonal section P is an S3-invariant planar convex body and its support equals the restriction of h_K to the diagonal plane; see the rearrangement proof in [regular-orbit-counterexamples-agent132.md](regular-orbit-counterexamples-agent132.md). Fix the ordered unit Weyl chamber lambda(theta), 0<=theta<=L=pi/3, as in A106; T=L/2. For any spectral support g, define the planar curvature measure mu_g=g+g'' on the diagonal circle. It is the pushforward of planar boundary arc length by the a.e. outer normal angle. On the closed Weyl interval use the restriction nu_g with HALF weights at the two walls (the wall edge is bisected by the Weyl reflection).

Parameterize the positively oriented sorted planar boundary arc by arc length q, beginning at its intersection with the first wall and ending at its intersection with the second wall. For a.e. q its unique planar normal is lambda(theta(q)); theta is nondecreasing. At an atom theta0 the boundary is a segment g(theta0)lambda(theta0)+v lambda'(theta0), g'_-(theta0)<=v<=g'_+(theta0), with dq=dv. At wall atoms use the half segment lying in the sorted chamber. Let x_g,y_g be the consecutive sorted eigenvalue gaps of the boundary point divided by sqrt(2). Then along this arc,
    dx_g/dq=cos theta(q), dy_g/dq=-cos(L-theta(q)),
    x_g=0 at the starting wall, y_g=0 at the ending wall.
These follow directly by differentiating the point along the tangent lambda'(theta) almost everywhere, and also along each straight segment.

The full area measure pushed to the normal Weyl angle is exactly, up to a common positive constant,
    (theta_g)_* [ (x_g y_g (x_g+y_g))^m dq ].                 (A)
Indeed lift the sorted regular planar boundary arc via G/H, where H is the stabilizer of the frame. At a boundary point with distinct eigenvalues, the orbit tangents in the three Peirce spaces are scaled by the three eigenvalue gaps, each repeated m times. They are orthogonal to the diagonal arc tangent. The resulting area Jacobian is their product to power m, times a fixed normalization. The arc is rectifiable, with a.e. tangent; the Lipschitz area formula in local orbit charts gives (A), not merely for smooth arcs. Every regular full boundary point has a conjugate on the sorted planar arc. A planar normal is also a full support normal by h_K|E=h_P, and at a.e. full boundary point the full normal is unique. The repeated-eigenvalue stratum lies in a union of families with one scalar eigenvalue parameter and orbit dimension 2m (the two nonzero Peirce gap spaces); its dimension is at most 2m+1<n-1=3m+1, so it contributes zero boundary area. This justifies the formula even at wall normal directions, whose exposed points may have distinct eigenvalues. In particular at an interior atom the mass is
    C_m integral_{g'_-}^{g'_+} [ A(v) B(v) (A(v)+B(v)) ]^m dv,
    A(v)=g sin theta0+v cos theta0,
    B(v)=g sin(L-theta0)-v cos(L-theta0).
Use the corresponding half interval at a chamber wall. This replaces the invalid point-evaluation formula at a jump.

## 2. Cumulative mass coordinate with atomic intervals

Write h=e+f, h reflected about T=e-f. Their nonnegative curvature measures on the Weyl interval are a+b and a-b, with a symmetric, b antisymmetric, |b|<=a. Use the left half [0,T], including half of the a-atom at T (b(T)=0); wall atom weights are already halved by nu. Normalize X=integral cos theta da on this left half to 1 by common dilation. Fill every a-atom by an interval of x-length cos(theta0)*atom_mass; on that interval theta(x)=theta0. Off atoms x is the continuous cumulative mass. The generalized inverse theta(x) is nondecreasing, possibly with jumps corresponding to curvature gaps. Put
    r(x)=cos(L-theta(x))/cos(theta(x)) in [1/2,1],
    s(x)=db/da(theta(x)) in [-1,1].
Thus r is nondecreasing, s constant on every atomic interval, and s=0 on any T half-atom. Define the Lipschitz states
    U'=s, Y'=-r, Z'=rs, U(0)=0, Y(1)=1, Z(1)=U(1)=k.
Explicitly U(x)=int_0^x s, Y(x)=1+int_x^1 r, Z(x)=k-int_x^1 rs. The gap formulas in (A) give the even gaps x,Y, and the h and reflected-h gaps (x+U,Y-Z), (x-U,Y+Z), respectively. This is simply the arc length reparameterization: h's arc measure relative to even is 1+s, reflected h's is 1-s. On an atom the matched gap paths are linear interpolations of the one-sided gap values. No choice of parametrization changes the integral.

Write
    p=U/x, Q=Z/Y, W=(Z-U)/(x+Y),
    P=(1+p)(1-Q)(1-W), M=(1-p)(1+Q)(1+W),
    R=((1+s)P^m+(1-s)M^m)/2,
    F=(xY(x+Y))^m.
These ratios lie in [-1,1] except P,M,R,F which are nonnegative. Then b_K=c b_D is equivalent to the following complete scalar system:
    R=c a.e. in x off the atomic intervals,
    integral_I F(x)(R(x)-c) dx=0 on every atomic interval I.       (B)
On a midpoint half-atom the latter uses just its left half. Indeed the full reflected density is symmetric about T: on its reflected half x,Y and U,Z exchange, s changes sign, W changes sign, P,M exchange. For other atoms cos(theta) is constant and cancels in the ratio. Off atomic intervals the mass-to-angle map is injective a.e.; dividing by the positive even gap weight gives the pointwise equality. More formally (A) makes (B) precisely the equality of pushforwards to theta of F(R-c) dx/cos theta, which is equivalent to even area measure equality by G-invariance and uniqueness of Haar orbit measures. This also covers zero-mass angular gaps. Cauchy's projection formula and cosine-transform injectivity finish the equivalence.

Conversely, any nondecreasing r in [1/2,1] and measurable s in [-1,1], constant on every nontrivial plateau of r (zero on r=1 plateau), define theta=arctan((2r-1)/sqrt(3)). Push dx/cos theta and s dx/cos theta to the left half as a,b; double the half weight at T, reflect about T with the prescribed parity, and reflect at the Weyl walls (doubling wall half weights on the circle). Then a±b are nonnegative Weyl-invariant planar curvature measures. Their first Fourier moments vanish by 120-degree rotation invariance. Planar Minkowski existence, or directly solving g+g''=mu with that invariance, gives full-dimensional planar convex bodies with these measures (a±b have nonzero mass and are not concentrated on an antipodal pair). Translation is uniquely fixed by Weyl invariance. The diagonal body lifts to the full spectral body by taking the convex hull of its G-orbits, with support given by rearrangement. This proves sufficiency of (B), not just a necessary test. A nontrivial s gives asymmetry; c<1 follows from equality rigidity in projected Brunn-Minkowski.

Full support of a on the normal interval is equivalent to D having C¹ boundary. In the plane an open angular gap of the arc length measure is exactly an interval of normals at a single corner (g solves g+g''=0 on the gap); no gaps means unique normal at every boundary point. Spectral lifting preserves this equivalence: K has C¹ boundary iff K^polar has differentiable support off zero, and this holds iff the polar diagonal section has differentiable support, by the diagonal maximizer uniqueness proof in the one-orbit manuscript. The polar diagonal section is the polar of the original section by h_K|E=h_P. Full support of a corresponds to r continuous onto [1/2,1] (with possible plateaus). Full support of a+b and a-b is sufficient for K and -K to have C¹ boundary.

## 3. New obstruction: no wall/midpoint-only singular spectral counterexample with smooth symmetral boundary

Theorem. Suppose a has full support on [0,L], and all atoms of a lie at the two Weyl walls or the midpoint T. If b_K=c b_D, then K=D. Thus a noncentral spectral body with C¹ boundary (even just D with C¹ boundary) must have a non-midpoint regular atomic orbit of support nondifferentiability. This is stronger than merely requiring some nondifferentiability orbit. Proof for all m=1,2,4,8 (indeed positive integer m).

Let [0,alpha] be the first wall atomic interval (alpha=0 if absent); let [beta,1] be the midpoint half-atom (beta=1 if absent). Full support gives alpha<beta, and on (alpha,beta) there are no atoms; r is continuous with r(beta-)=1. On the midpoint interval s=0, r=1, U=Z=k, Y=2-x. Without loss reflect so k>=0. If k=0, then R=1 throughout a midpoint half-atom, so c=1 by (B); if absent, the continuous endpoint limit gives c=1. Projected Brunn-Minkowski equality forces central symmetry, and the G-fixed center is zero. Assume k>0. Necessarily k<1: without midpoint atom c=(1-k²)^m>0; with one, k=U(beta)<=beta<1.

### Midpoint entry into s<p

If beta=1, the midpoint expansion of A106's [measure proof](rank-three-jordan-rigidity-agent106.md) is entirely local and applies unchanged, since r(x)->1 and (B) is pointwise on the terminal interval. For clarity delta=1-x, J=int_x^1 s. Then J=O(delta), Y=1+delta+o(delta), U=k-J, Z=k-J+o(delta), p=k+k delta-J+o(delta), Q=k-k delta-J+o(delta), W=o(delta). Thus (P+M)/2=1-k²+2kJ+o(delta), (P-M)/2=2k delta+o(delta). Expanding powers and using c=(1-k²)^m yields J+delta J'=o(delta). Integration gives J=o(delta), s=J'=o(1) a.e.; R_s>0 near the endpoint and the solved representative s is continuous. Hence s<p there.

If beta<1, put d=1-x and d0=1-beta. Throughout the midpoint half-atom (0<=d<=d0),
    p=k/(1-d), Q=k/(1+d), W=0, s=0,
    P=[1-(d-k)^2]/(1-d²), M=[1-(d+k)^2]/(1-d²).
The allowed k<=beta ensures nonnegative P,M. Its atomic equation gives c as the positive F-weighted average of R_0(d)=(P^m+M^m)/2. At d0>0, P>M. We show R(p,Q,0,p)>c there.

For m=1, R_0(d)=1-k²/(1-d²)<=1-k². At d0,
    R(p,Q,0,p)-(1-k²)
       = k² d(2-d+d²)/[(1-d)(1-d²)]>0.
For m>=2, R_0(d) is strictly increasing on (0,d0). Indeed
    P'=2k(1+d²-kd)/(1-d²)^2,
    -M'=2k(1+d²+kd)/(1-d²)^2.
For M>0, P/M>(1+d²+kd)/(1+d²-kd), since the cross-multiplied margin is 2dk(1+3d²+k²)>0. Since P/M>1 and m-1>=1, P^(m-1) P'> M^(m-1)(-M'). At M=0 the same derivative inequality follows directly. Thus c<R_0(d0)<R(p,Q,0,p). On the adjacent atomless left interval, R_s=(P^m-M^m)/2>0 persists and the algebraic solved representative s=S(p,Q,W) extends to beta from the left. The strict comparison just proved implies s(beta-)<p(beta).

### Backward monotone barrier on (alpha,beta)

The midpoint atom itself has s=0<p and p strictly decreasing in forward x. Therefore in both cases there is a terminal interval with p>=k>0 strictly decreasing. On any such interval integration by parts with monotone r, taking r(1)=1, gives
    H=1-int_x^1 r = r(x)x+int_(x,1] t dr(t), Y=2-H,
    Z=r(x) U(x)+int_(x,1] U(t) dr(t).
Since p decreases forward, kH<=Z<=pH, H<Y, and H<=(1+x)/2. This gives 0<Q<p and -p<W<Q. Moreover D0=p-Q-W>0 by
    D0=[pY(2x+Y)-Z(x+2Y)]/[Y(x+Y)],
    Y(2x+Y)-H(x+2Y)>=3(1+x)(1-x)/4>0.
Thus D1=(P-M)/2=D0+pQW>0 (if W<0 use p-Q-W(1-pQ)>0).

On the atomless region s=S(p,Q,W) is smooth as a function of its three state arguments since R_s>0, and the state ODE is
    p'=(s-p)/x, Q'=B(s+Q), W'=-C(s+W),
    B=r/Y>C=(1-r)/(x+Y)>=0.
At a possible left exit s=p, define L(t)=(1+s)P^m/(1-t)-(1-s)M^m/(1+t). It is strictly increasing for -1<t<1, and L(W)>0 since P>M and s+W>0. Thus implicit differentiation at s=p gives
    s'=m[B(p+Q)L(Q)-C(p+W)L(W)]/(2R_s)>0.
But s-p<0 immediately right and p'=0 at equality, contradiction. The derivative exists by continuity of r and s (or one-sided with a jump). Hence s<p and p decreases throughout (alpha,beta). These estimates also persist at alpha>0, and s(alpha+)<p(alpha), since equality would give the same one-sided exit contradiction.

### Final wall obstruction

If alpha=0, bounded monotone p has limit p0>=k>0. History bounds give Q0=W0 in [0,p0/3], so D1>=p0/3>0 and s has limit s0=p0 (U(0)=0, U'=s). At s=p the identity R_p=m R_s holds by polynomial differentiation, including p=1, so S_p=-m at the endpoint. Near zero L(Q)>L(W)>0, s+Q>s+W>0 and R_s>0. For d=p-s>0,
    d'=(1-S_p)p'-(S_Q Q'+S_W W')<0
a.e. near zero, since 1-S_p>0, p'<0 and the parenthesized second term is positive by the same L inequality. This contradicts d->0.

If alpha>0, on the wall atom s is constant s0 and U=s0 x because U(0)=0; hence p=s0=p(alpha)>0 throughout. The terminal history bound now holds there too (p constant to alpha, then decreasing). D1>0, 0<Q<p and -p<W<Q on 0<x<=alpha. At alpha the right-hand solved s is strictly less than p, so R(p,Q,W,p)>c. Along the wall atom the actual s=p constant, p'=0. Differentiating R there gives
    R'=-m[B(p+Q)L(Q)-C(p+W)L(W)]/2<0.
Thus R(x)>c for all 0<x<=alpha, contradicting its weighted atomic equality (B). This completes the theorem. No smooth-density assumption was used, and isolated wall/midpoint jumps were treated by integrals rather than by point values.

## 4. Consequences and open next step

The theorem excludes all C¹-boundary examples in the wall/midpoint-only singular subclass. The one-regular-orbit polar counterexamples already constructed have curvature gaps and do not have C¹ boundary. To resolve whether a C¹-boundary spectral counterexample exists with general regular atomic intervals, (B) gives an exact shooting/variational formulation. For m=1, an atomic interval with constant r,s has polynomial contribution: if its right gap pair is A,B and length d, its plus/minus terms are integrals from 0 to (1±s)d of [(A-t)(B+r t)(A+B-(1-r)t)]^m dt. This is exact and reduces to a rational polynomial for rational states. No pointwise equation may be substituted for an atom. Preliminary shooting and small-odd-amplitude multi-atom searches did not locate a C¹-boundary example; those numerical failures prove nothing and are not used in the theorem. The general smooth positive-curvature question remains open outside rank-three spectral invariance.

Priority: the standard Weyl/Jordan spectral geometry, planar Minkowski theorem and area formula are established. The exact filled-atom scalar equation and wall/midpoint exclusion are author-level deductions based on A106's atomless reduction; no claim of external publication or exhaustive priority. No new original count.
