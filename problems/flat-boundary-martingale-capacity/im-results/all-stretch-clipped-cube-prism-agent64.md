# All-stretch capacity of four-dimensional clipped-cube prisms

Agent 64, 2026-12-06. Author-level analytic result; independent mathematical review and scoped novelty pending. No new original solution count. Extends the three-dimensional [all-stretch theorem](all-stretch-clipped-prism-agent64.md) and [sharp transverse square theorem](sharp-clipped-square-gap-agent64.md) by a different three-dimensional simplex-sweep argument. The exact four-dimensional capacity below is not an assertion of exact untagged attainment in general dimension.

## 1. Complete theorem and three further geometric results

For 0<a<=1 and L>0 set
```
K(a,L) = { (x_1,x_2,x_3,z): |x_i|<=1, |z|<=L,
                              sum_i |x_i|+a|z|/L<=3 }.
k=sqrt(3), S=sqrt(3+(a/L)^2),
u=a^3/6, v=(3-S)*a^2/2,
A1=1-u, U=1-u/4, q0=2*A1/L,
C0=U/(3-v/3+q0/2)=volume(K)/area(boundary K),
F=v*(20+u)-54*u-q0*(60-6*u).
```
For the least boundary density cap Lambda of a martingale transport of uniform unnormalized volume,
```
Lambda = C0                       iff F<=0;
Lambda = H(delta_L) > C0           iff F>0,
H(delta) = N(delta)/(B(delta)+q0/delta),
N(delta) = 1-u+u*delta-u*delta^2/2+u*delta^3/10,
B(delta) = 3-v+2*v*delta/3-v*delta^2/6.
```
In the nonflat regime delta_L is the unique root in (0,1) of the sextic
```
-u*v*delta^6/60 + 2*u*v*delta^5/15
 +(-7*u*v/15+9*u/10)*delta^4
 +(2*q0*u/5+2*u*v/3-3*u+v/3)*delta^3
 +(-3*q0*u/2-u*v/3+3*u-2*v/3)*delta^2
 +2*q0*u*delta+q0*(1-u)=0.
```
For every a in (0,1], there is exactly one critical stretch L_c(a)>5, the unique solution F=0. All L<=L_c(a) are flat, all L>L_c(a) nonflat. The box a=0 is flat for every L, with Lambda=1/(3+1/L). The cap is also the infimum under deterministic untagged positional splits by A5's general equality-of-infima theorem; exact untagged attainment in this four-dimensional family is not proved here.

In the nonflat regime the symmetrized extremizing dual tests are positive multiples of the unique axial hinge (|z|/L-(1-delta_L))_+. Every optimal terminal law saturates the cap on both open outer slabs, and an optimal martingale cannot transport mass across their interfaces, up to null sets. The three large-stretch asymptotic regimes are given in Section 7.

The transverse results underlying the proof are independently useful. For b in [0,1], h=3-b, let
```
C_h=[-1,1]^3 intersect {sum_i |x_i|<=h},
BA=6-9*b^2/2+b^3,   BD=k*b^2*h/2.
```
For every continuous convex g>=0 with g(0)=0, the sharp inequality is
```
integral_C_h g <= T_3(b) integral_boundary C_h g,
T_3(b)=(BA+(h/k)*BD)/(4*(BA+BD))
      =(6-2*b^3+b^4/2)/(4*(BA+BD)).
```
For b>0 equality for nonzero g holds exactly for nonnegative linear combinations of the six coordinate one-sided hinges. At b=0 equality holds exactly for positively homogeneous nonnegative convex g (homogeneity along rays in C_h). The uniform sharp coefficient is the value at a unique critical b_* in (0,1), approximately b_*=0.8654, T_3(b_*) approximately 0.26725303, and rigorously T_3(b)<27/100 for all b.

Furthermore, the normalized volume of C_h is below the normalized uniform area of its axis facets alone in convex order; when b>0 the same is true of its diagonal facets alone. Thus any convex mixture of the two normalized facet-type laws dominates volume. In particular each restricted-facet capacity is exactly volume/allowed-facet-area, and the full surface is flat. These conclusions hold for all b in the stated ranges, not just small cuts.

## 2. A simplex-slice sweep

Work in the positive octant. The diagonal face sum x_i=h is the triangle of deficits 1-x_i>=0 with total b. The radial cone from 0 to that triangle has, at sum s=x_1+x_2+x_3 in [0,h], a uniform inner triangle U_s, the homothetic image (s/h) of the diagonal face. Its volume element after disintegrating by s is
```
dV_s = b^2*s^2/(2*h^2) ds,
```
since slice area is sqrt(3)*b^2*s^2/(2*h^2) and the coarea divisor is sqrt(3). Write w(s)=min(s-1,3-s) for s in [1,h]. Each of the three axis faces x_i=1 has area element w(s) ds after disintegration by s: the free-coordinate segment has length sqrt(2)*w(s), with coarea divisor sqrt(2). Let Y_s be the equal mixture of the uniform distributions on those three segments.

**Claim:** for every s in (1,h), U_s <=_cx Y_s. This includes arbitrary convex tests on the slice, not merely symmetric ones.

For 2<=s<=h, the full slice {x in [0,1]^3:sum x=s} is a triangle of deficits with total 3-s. U_s is its contraction about the centroid, with ratio b*s/(h*(3-s))<=1. Uniform volume on a regular triangle is dominated in convex order by uniform boundary length: the centroid-based radial integration bound is 2/3 times the boundary mean plus 1/3 times the centroid value, at most the boundary mean by Jensen. The full slice boundary is exactly Y_s. Contraction of a measure towards its barycenter decreases convex order (direct Jensen), so the claim follows.

For 1<s<2, U_s is a contraction about its centroid of (s/2) times the triangle X=1-D, where D is uniform on the deficit simplex sum D_i=1. Indeed the side scale b*s/h<=s/2. Construct a martingale from this larger triangle to Y_s as follows. Given D, choose i with probability (1-D_i)/2 and define D'_i=0, D'_j=D_j/(1-D_i) for j!=i. The event D_i=1 has zero probability and can be ignored. Then E[D'_j|D]=D_j since the two indices i!=j each contribute D_j/2. Also E[e_i|D]=X/2 for the standard coordinate vector e_i. Conditional on the chosen index i, the normalized remaining deficit pair is uniform on its unit simplex: under uniform Dirichlet(1,1,1), this normalized pair is independent of D_i, as follows directly by the change of variables D_j=(1-D_i)t; the index selection weight depends only on D_i. The index has probability 1/3 by symmetry. Thus Y_2=1-D' is uniform on the corresponding axis segment. Put
```
Y_s=(s-1)Y_2+(2-s)e_i.
```
It has exactly the desired uniform axis-segment law at sum s, and E[Y_s|D]=(s/2)X. The claimed dominance follows again by contraction.

## 3. Radial-moment matching and the exact sharp gap

For a facet at distance d from 0 in three dimensions, radial integration and g(tw)<=t g(w) bound the cone integral by d/4 times the facet integral. Equality forces homogeneity along all its rays. Axis facets have d=1; diagonal facets have d=h/k. For b=0 this immediately gives the theorem and all equality cases. Assume b>0 below, so h>=2>k.

For g=sum x_i on the positive octant, its axis and diagonal boundary integrals are BA and BD as above. Indeed each axis face loses from the full square the triangle of deficits with area b^2/2 and mean total deficit 2b/3; its full g integral is 2, its removed integral is (3-2b/3)b^2/2. The diagonal area is k*b^2/2 and g=h. Thus the claimed constant is the weighted radial ratio, and
```
T=T_3(b), c=T-1/4=(h-k)*h*b^2/(8*(BA+BD))>0.
```
To prove sharpness as an upper bound we redistribute the diagonal cone's radial *first moment* to axis segments, preserving all affine functions on the octant. The supply measure on s in [0,h] is
```
dM(s)=s dV_s=b^2*s^3/(2*h^2) ds,
M([0,t])=b^2*t^4/(8*h^2), M_total=b^2*h^2/8.
```
Under the uniform ray parameter on the diagonal face, g((s/h)w)/s is nondecreasing in s>0 by convexity and g(0)=0. Thus any coupling from M to an equal-mass measure on t>=s is a valid radial upper estimate, followed, for t in (1,h), by the sweep U_t <=_cx Y_t from Section 2. Transporting moment measure to the axis density 3*c*t*w(t) dt therefore contributes c times each axis-facet integral of g. Residual moment sent to t=h contributes its mass divided by BD times the diagonal-facet integral.

It remains to show that this prescribed axis moment demand can be met by upward transport. With I(t)=integral_1^t s*w(s)ds for t>=1 and zero for t<1, its cumulative demand is 3c I(t). For 1<=t<=2,
```
I(t)=t^3/3-t^2/2+1/6,
```
and I(t)/t^4 is increasing there by differentiating: the derivative numerator is -(t-1)(t^2-2t-2)/3. Its maximum there is 5/96<1/18. For 2<=t<=3, I(t)=3t^2/2-t^3/3-5/2, and t^4-18I(t)=t^4+6t^3-27t^2+45. Substituting x=t-2>=0 gives 1-4x+33x^2+14x^3+x^4>0 by completing the square. Consequently I(t)<=t^4/18 throughout [1,h]. Moreover
```
BA+BD >= 2*h^3/9:
BA+BD-2*h^3/9
 = b*(6+(-13/2+3*k/2)*b+(11/9-k/2)*b^2)>=0.
```
The latter follows using 0<=b<=1 and 5/3<k<2. Thus for t>0 the demand/supply cumulative ratio is at most
```
3*(h-k)*h^3*I(t)/((BA+BD)*t^4)
 <= (h-k)*h^3/(6*(BA+BD))
 <= (3/4)*(3-k) = kappa < 1.
```
Reserve the strictly positive fraction 1-kappa of M for direct radial transport to h. Match the rest kappa*M to the prescribed axis demand plus the remaining mass at h; their equal total masses and the cumulative inequality give a coupling supported on t>=s by the one-dimensional quantile coupling. The uniform ray parameter is independent of s and is retained under this coupling. The argument proves, without any symmetry assumption on g, that the diagonal cone integral is bounded by c times the total axis-facet integrals plus
```
(M_total-c*BA)/BD = (h/k)/4-c*BA/BD = T
```
times the diagonal integral. Add the original axis cone bound 1/4 to c, obtaining T uniformly on every facet. Reflect to all octants.

Every nonnegative homogeneous g affine on the octants attains equality. Conversely equality in the retained positive radial fraction and in the original axis cone bounds forces homogeneity on all rays, by continuity and nonnegative deficits. The positive prescribed axis demand density on (1,h) also forces equality between the U_t and Y_t averages for almost every t. Let t decrease to 1 through equality values, using continuity of the integrals: Y_t tends to uniform on e_1,e_2,e_3, while U_1 is a nondegenerate inner triangle of their simplex (b>0). The convex function g lies below its affine interpolant at these vertices. Equality of the averages, with U_1 having the same barycenter as the vertices, forces equality at an interior point, hence affinity throughout the simplex. Homogeneity extends affinity to the octant. Repeat after each sign change. Continuity along coordinate rays gives the six-hinge representation, with nonnegative coefficients by g>=0. This proves sharpness and rigidity.

For the exact uniform maximum, put N=6-2b^3+b^4/2, D=BA+BD. Then N'D-ND'=b R(b)/4, where
```
R(b)=(2-k)b^5+(6k-18)b^4+(36-12k)b^3
       +48b^2+(36k-216)b+216-72k.
```
R(0)=216-72k>0, R(1)=68-43k<0. The degree-four Bernstein coefficients of R' on [0,1] are
```
36k-216, 36k-192, 30k-150, 24k-108, 19k-74,
```
all strictly negative. Hence R has a unique root b_* in (0,1), the sharp uniform maximizer. For a useful exact bound, D is nondecreasing in k, and k>17/10. The polynomial (27/25)*D(b,17/10)-N(b) is
```
-b^4/2+1081*b^3/500-1053*b^2/500+12/25.
```
Its degree-four Bernstein coefficients on [0,1/2] and [1/2,1], respectively, are
```
[12/25,12/25,1569/4000,4549/16000,77/400],
[77/400,1611/16000,1/40,7/4000,9/250].
```
All are positive, so T_3(b)<27/100. Numerical locations quoted above are explanatory, not used in the proof.

## 4. Convex order with one facet type forbidden

### Axis facets alone

Let c_A=(1-b^3/6)/(3(1-b^2/2)) be volume/axis area, and c_cap=c_A-1/4. The ratio is independent of octant. For b>0,
```
c_cap>=b/6,  c_cap>=b^2/5,  BA>=5*h^2/8.
```
These follow from the exact identities
```
1-b^3/6-(1/4+b/6)*3*(1-b^2/2)
 =(1-b)^2/4+b^2/8+b^3/12;
1-b^3/6-(1/4+b^2/5)*3*(1-b^2/2)
 =3*(b^2-47/72)^2/10+2111/17280+b^2*(1-b)/6;
BA-5*h^2/8=(1-b)*(3/8+33*b/8-b^2).
```
In particular c_cap BA>=b^2*h^2/8=M_total. Define the axis moment capacity measure M_A on [1,h] by 3 c_cap s w(s) ds. We claim its every upper tail has at least the corresponding upper tail of the diagonal supply M. For s in [2,h], the ratio of supply density to 3s w(s) is b^2 s^2/(6h^2(3-s))<=b/6<=c_cap. For s in (1,2], the ratio b^2 s^2/(6h^2(s-1)) is decreasing and at 2 no greater than c_cap. Thus the upper-tail slack M_A([t,h])-M([t,h]) increases then decreases on [1,2], so its minimum is at an endpoint, both nonnegative (total capacity>=M_total at t=1, and pointwise bound on [2,h] at t=2). For t<=1 total capacity again suffices. This proves the claim.

Take the topmost submeasure of M_A of total M_total, by truncating at a suitable threshold. Its upper tail at each t is min(M_total,M_A([t,h]))>=M([t,h]). Upward quantile matching therefore sends all diagonal supply into this submeasure. The Section 2 sweep, with the original axis radial bound, proves integral_C g <= c_A integral_axis g for every nonnegative convex g vanishing at 0. For a general convex test f subtract any supporting affine function at 0. Both normalized measures have zero barycenter and equal mass, so the affine part cancels. This proves the normalized convex order with all diagonal facets forbidden. The b=0 case is the ordinary cube.

### Diagonal facets alone

For b>0 this follows directly from Efron's classical monotonicity theorem: for independent log-concave real random variables, the conditional expectation of a coordinatewise nondecreasing function given their sum is nondecreasing in that sum. See Saumard--Wellner, *Log-concavity and strong log-concavity: A review*, Statistical Surveys 8 (2014), Theorem 6.1, [full review](https://pmc.ncbi.nlm.nih.gov/articles/PMC4847755/) and [arXiv:1404.5886](https://arxiv.org/abs/1404.5886). Apply to independent uniforms on [0,1], after symmetrizing the convex test in coordinate signs. The restriction of the symmetrized test to the positive down-closed octant is coordinatewise nondecreasing, since each coordinate section is even convex. Extend it monotonically to the rest of the cube by taking the maximum over coordinatewise smaller points in the octant. The conditional uniform-volume slice at sum h is uniform diagonal area (the coarea divisor is constant); by Efron it dominates the average of all slices with sum<=h. Continuity of slice integrals at this interior level justifies using the precise h even if conditional expectations are defined only almost everywhere. Sign symmetrization preserves both integrals. Hence normalized diagonal area dominates normalized volume in convex order. This step uses Efron's established theorem, not a novel claim about monotonicity.

Both restricted-facet capacities now equal volume/allowed area by mass balance and convex order, and any mixture of the two normalized facet-type laws also dominates volume.

## 5. All stretches below 3/2 are flat

Use the exact nonnegative-convex-test dual for the boundary cap from A20/A64:
```
Lambda=sup_{f>=0 convex continuous} integral_K f / integral_boundary K f.
```
All volume and surface measures are invariant under sign changes and permutations of the three transverse coordinates. Symmetrize tests in signs. With t=|z|/L and b=a t, the horizontal slice volume divided by 8 is A(b)=1-b^3/6, its axis-side area per dz divided by 8 is 3(1-b^2/2), and its diagonal-side area per dz divided by 8 is S*b^2/2. Indeed the horizontal diagonal area per octant is k*b^2/2 and ambient side coarea factor is S/k. Thus p_side(b)=3-D*b^2, D=(3-S)/2, and the positive half-volume and total positive half-surface are proportional to L U and L*(3-v/3)+A1, respectively. This gives C0.

### Thin sector 0<L<=1/4

On the base cube Q=[-1,1]^3 put k_a(w)=min(1,(3-sum|w_i|)/a) and H_w=L*k_a(w); K is between the upper/lower graphs z=+/-H_w. The projected volume has density 2H_w relative to Lebesgue measure. The projected graph surface density is 2J(w), with J=1 on the flat part and sqrt(1+3(L/a)^2) outside it. For sign-symmetric convex phi on Q, phi is coordinatewise nondecreasing in absolute coordinates, k_a is coordinatewise nonincreasing, and J is nondecreasing. Under independent uniform positive coordinates, the elementary product-measure association inequality gives E(k_a phi)<=E(k_a)E(phi) and E(J phi)>=E(J)E(phi). The inequality follows from the one-dimensional identity 2Cov(F,G)=E[(F(X)-F(X'))(G(X)-G(X'))] and induction by conditioning. Thus normalized graph projection dominates normalized volume projection in convex order.

The other boundary pieces are axis sides. Their projected normalized law also dominates the projected volume. At fixed b the slice volume is dominated by its axis law by Section 4. For a sign-symmetric convex phi, the axis-law expectation E_axis(b) is nonincreasing in b: on each positive axis face its two free coordinates are uniform in [0,1]^2 conditioned on sum<=2-b, and Efron (or the explicit constant-sum segment coupling in two coordinates) gives this monotonicity. The ratio A(b)/(3(1-b^2/2)) is nondecreasing in b, since its derivative numerator is 3b-3b^2/2+b^4/4>=0. The normalized mixture in t of the volume-slice expectations uses weights A(b); the normalized axis mixture uses weights 3(1-b^2/2). Reweight the latter by the increasing ratio and apply the one-dimensional opposite-monotonicity covariance inequality to E_axis(b). This yields the claimed projected convex order. It follows that the whole projected normalized surface dominates projected normalized volume.

For a z-symmetrized f let phi(w)=f(w,0), g(w,z)=f(w,z)-phi(w)>=0. The projection comparison bounds the phi integral at cap C0. Convexity on each vertical interval gives integral_{-H_w}^{H_w} g dz <= H_w/2 times the sum of endpoint values; hence integral_K g <= (L/2) integral_boundary g since graph surface factors>=1. Finally C0/L=U/[A1+(3-a^2/2)L+(a^2/6)sqrt(3L^2+a^2)] decreases in L. At L=1/4, S<=sqrt(19)<9/2, so v>=-3/4, denominator A1+L*(3-v/3)<=29/16, and U>=23/24. Therefore C0/L>= (23/24)/(29/16)>1/2 throughout the thin sector. This proves flatness.

### Middle sector 1/4<=L<=3/2

For z>=0 set b=a z/L, A_z=A(b), p_side(z)=3-D*b^2, C=C0, and define
```
P(z)=[integral_0^z (A_u-C*p_side(u))du]/A_z,
Q(z)=z-P(z)=(L/a)*M(b)/A(b),
M(b)=3*C*b-C*D*b^3/3-b^4/8,
q(z)=Q'(z), p(z)=P'(z)=1-q(z).
```
The symbol A_u here denotes the slice volume factor at height u, not the constant a^3/6. P(0)=0, P(L)=C by total mass/area. The following three expressions are strictly positive uniformly for 0<=a<=1, 1/4<=L<=3/2 and 0<=b<=a:
```
Qnum=C*(3-D*b^2+b^3)+b^6/48-b^3/2,
Pnum=1+C*(D*b^2-b^3-3)+b^6/144+b^3/6,
Rnum=C*(S+3*b-b^3/2)+b^4/24-b.
```
Direct identities give q=Qnum/A(b)^2, p=Pnum/A(b)^2, and C*S-(a/L)*P(z)=Rnum/A(b). Their complete exact compact-region certificate is the accompanying Python interval proof. It starts with a in [0,1], L in [1/4,3/2], t in [0,1], b=a*t. It uses only rational interval arithmetic, with certified dyadic enclosures of square roots via integer isqrt. The code evaluates C=U L/[A1+(3-a^2/2)L+a^2 sqrt(3L^2+a^2)/6], encloses the three polynomials, certifies boxes only when all lower bounds are strictly positive, and recursively bisects uncertain boxes by cycling the three variables. The run completed with 2464 certified closed boxes, 2463 bisections, maximum depth 23 (hard failure at depth 45). Thus the inequalities hold on the entire continuous region; this is a finite exact certificate, not a sampled test. The b=0/a=0 limits are included in the inequalities; the box itself is handled directly.

Use the vertical full coordinate chord with probability p(|z|), giving a valid vertical martingale subtransport. On a column at w, the endpoint weight density per projected area is P(H_w) at each end, by evenness of p. It fills the end caps exactly at density C; on the diagonal facets its density per ambient area is P(z)/J, J=L*S/a. The residual diagonal density is nonnegative by Rnum>0. All axis side density remains C. At fixed z the source left over is q(z) times uniform slice volume. The vertical diagonal output mass per dz, divided by 8, is (a/L)*b^2 P(z)/2=-A_z'P(z). The defining identity (A_z P)'=A_z-C*p_side gives
```
q(z)*A_z=C*p_side(z)+A_z'*P(z).
```
Thus the residual side measure at this z has exactly the remaining mass. Its density is constant separately on the axis and diagonal faces when viewed with the horizontal surface measure (the diagonal coarea factor is S/k). It is therefore a convex mixture, after normalization, of the two dominating facet-type laws from Section 4. For every convex f on the slice, the remaining volume integral is at most this residual boundary integral. Integrate over z and add Jensen's inequality for the vertical subtransport. This proves integral_K f<=C integral_boundary f and hence flatness. This proof does not assert a one-round horizontal protocol or exact untagged four-dimensional attainment.

## 6. Exact axial reduction and sextic phase

For L>=3/2, C0>=1/(3+1/L)>=3/11>27/100. Indeed for L>=1, S<=2 and
```
U*(3+1/L)-(3-v/3+A1/L)
 =v/3-3u/4+3u/(4L)
 >=a^2/6-a^3/8>0
```
for a>0. For a sign-symmetrized convex nonnegative f, write phi(z)=f(0,0,0,z), g(w,z)=f(w,z)-phi(z)>=0. On each slice g vanishes at its center; Section 3 and side coarea >=1 imply integral_K g <=(27/100) integral_boundary g. End cap terms are nonnegative. Since the axial dual supremum is at least C0, the full dual reduces exactly to axial tests. The strict gap also proves that every symmetrized nonflat extremizer has g=0.

An even nonnegative convex phi is a constant plus nonnegative mixtures of absolute hinges. The constant ratio is C0. Integrating a hinge with threshold 1-delta in t gives H(delta) in Section 1: the volume factor is 1-u t^3, the side factor 3-v t^2, and the boundary has additional atom A1/L at t=1. Integrate the polynomials against (t-(1-delta)) on [1-delta,1] and divide numerator and denominator by delta^2/2. H tends to 0 at delta=0 for finite L. Cross multiplication at delta=1 gives
```
N(1)*(3-v/3+q0/2)-(1-u/4)*(B(1)+q0)=F/120.
```
The derivative numerator delta^2*(N'*(B+q0/delta)-N*(B+q0/delta)') is the displayed sextic, with value -F/60 at delta=1.

Here is a uniqueness/flatness proof which does not assume the denominator convex (unlike the earlier planar-transverse prism). Let r=1-delta and for any C>0 define
```
G_C(r)=integral_r^1 (t-r)[1-u*t^3-C*(3-v*t^2)]dt
            - C*(A1/L)*(1-r).
```
The hinge ratio at r has numerator minus C times denominator G_C(r). Its second derivative is D_C(r)=1-3C+C v r^2-u r^3, whose derivative is r*(2C v-3u r). In particular D_C is unimodal and its nonnegative set is an interval. Always G_C(1)=0, G_C'(1)=C*A1/L>0. At C=C0, G_C'(0)=0 by mass balance. The derivative G_C' can decrease, then increase, then decrease; starting at zero and ending positive, it has at most one transition from negative to positive and no positive-to-negative transition. Thus the maximum of G_C on [0,1] is at an endpoint. Its value at 0 has the sign of F. It follows that the flat regime is exactly F<=0.

For any stationary hinge ratio with 0<r<1, set C equal to that ratio. Then G_C(r)=G_C'(r)=0. If D_C(r)>=0, the unimodality property makes G_C' on [r,1] nondecreasing then nonincreasing (possibly one part empty), so its minimum is at an endpoint, nonnegative. Since G_C'(1)>0 this contradicts G_C(1)-G_C(r)=0. Hence D_C(r)<0 and the stationary ratio is a strict local maximum (its second derivative is D_C(r) divided by the positive hinge denominator). Every stationary point is such a strict maximum, so there is at most one. For F>0, H(1)>C0 and the derivative in r at 0 is positive: G_C'(0)=(C-C0)*(total side+atom)>0 at C=H(1). Since the ratio tends to zero at r=1, a maximum exists strictly inside. This proves unique sextic root in (0,1) in the nonflat regime and the exact value formula. Strict transverse gap and uniqueness of the hinge maximum give the symmetrized extremizer statement. Equality in the dual cap and Jensen inequalities then forces cap saturation where the hinge is positive and no crossing of its two slab interfaces.

Finally at fixed a>0, v increases strictly with L and q0 decreases strictly; F increases. At L=5, u<=1/6, v<=2/3, q0>=1/3, so F<=121/9-59/3<0. At infinity
```
F_infty=a^2*((3-k)*(20+a^3/6)/2-9*a)>0,
```
since k<2 and a<=1. Hence L_c(a)>5 exists uniquely for every a>0. The proof in Section 5 covers all stretches below 3/2, where this F is also negative by monotonicity. Together the two sections exhaust every L>0.

## 7. Exact three-regime large-stretch laws

Fix a>0, put v_inf=(3-k)*a^2/2, B0=3-v_inf, A1=1-u, and
```
W0=3*u-u*v_inf/3-2*v_inf/3
   =a^2*(a/2-(3-k)/3-(3-k)*a^3/36).
```
There is a unique a_* in (0,1) with W0=0: the bracket is strictly increasing, negative at zero and positive at one (k>21/13). Numerically a_* approximately 0.89596357. Let H_inf=N/B with v replaced by v_inf and q0=0, continuously extended to delta=0. Define Lambda_inf=max_{0<=delta<=1} H_inf(delta).

If a<a_*, W0<0, and
```
Lambda_inf=A1/B0,
delta_L ~ A1*sqrt(2/(-W0))*L^(-1/2),
Lambda_inf-Lambda ~ [2*A1*sqrt(2*(-W0))/B0^2]*L^(-1/2).
```
If a=a_*, let W1=-A1*v_inf/3<0. Then
```
Lambda_inf=A1/B0,
delta_L ~ (2*A1^2/(-W1))^(1/3)*L^(-1/3),
Lambda_inf-Lambda ~ [(3/2)*(-W1)^(1/3)*(2*A1^2)^(2/3)/B0^2]*L^(-2/3).
```
If a>a_*, H_inf has a unique maximizer delta_inf in (0,1), a simple stationary root of N' B-N B'=0, and
```
Lambda_inf=H_inf(delta_inf),
delta_L=delta_inf+O(L^(-1)),
Lambda_inf-Lambda ~ [2*A1*N(delta_inf)/(delta_inf*B(delta_inf)^2)]*L^(-1).
```

Proof: the pointwise volume/side ratio R(t)=(1-u t^3)/(3-v_inf t^2) has derivative sign for t>0 equal to 2v_inf-9u t+u v_inf t^3, a strictly decreasing bracket. At t=1 the bracket is -3W0. Thus if W0<=0 the ratio is strictly increasing for t<1, so its weighted tail-hinge averages H_inf are strictly below H_inf(0)=R(1) for every delta>0. If W0>0, H_inf'(0)>0 and H_inf'(1)<0 by F_inf>0. The stationary-point argument of Section 6 still applies with G_C'(1)=0 instead of positive: if D_C(r)>=0 then G_C'>=0 on [r,1], and is nonzero somewhere since u>0, again contradicting zero integral. Thus the interior maximum is unique and strict with negative second derivative.

As L tends to infinity, v=v_inf+O(L^-2), q0=2A1/L. The finite optimum tends to max H_inf by uniform convergence on compact delta intervals away from zero, the upper bound obtained by dropping q0/delta, and a trial delta tending to zero with q0/delta tending to zero when needed. Uniqueness forces delta_L to converge to the limiting maximizer; in the two zero-maximizer cases q0/delta_L tends to zero as well.

The stationary equation is
```
0=delta_L^2*(N' B-N B')(delta_L;v)
       +q0*(delta_L*N'(delta_L)+N(delta_L)).
```
For W0<0 this gives delta_L^2/q0 -> A1/(-W0), and a first-order expansion of H at delta=0 in delta and q0/delta yields the deficit coefficient: the two leading terms are (-W0)*delta/B0^2 and A1*q0/(B0^2*delta). At W0=0, the derivative of N'B-NB' at zero is -u B0+A1 v_inf/3=-A1 v_inf/3=W1. The stationary equation implies delta_L^3+O(delta_L^2 L^-2)>=c/L for some c>0, so delta_L is at least order L^-1/3 and the v perturbation is lower order. Then delta_L^3/q0 -> A1/(-W1). The deficit terms are (-W1)*delta^2/(2 B0^2) and A1*q0/(B0^2*delta), giving the stated constant. In the interior-maximizer regime, the implicit function theorem at the strict nondegenerate maximum gives delta_L-delta_inf=O(L^-1). A first-order expansion in q0 then gives the displayed L^-1 deficit; the displacement of the maximizing delta contributes only O(L^-2). This proves all three laws.

## 8. Evidence and limits

The analytic proof uses the pinned [three-dimensional all-stretch result](all-stretch-clipped-prism-agent64.md) (blob 9683d197dcab9e957dfb7e01106879ddbcab1b87) for the established dual framework, not for the new geometric estimates; and the general A20/A5 martingale dual and equality-of-infima results in the dossier. Efron's theorem is credited prior mathematics. The new sharp clipped-cube gap, restricted-facet convex orders, four-dimensional all-stretch sextic classification and all three asymptotic laws are author-level contributions; priority and independent review remain pending. The [exact interval checker](../sims/check_clipped_cube_prism_agent64.py) certifies the middle sector, and [Lean scalar checks](../sims/ClippedCubePrismAgent64.lean) check 23 supporting algebraic identities and comparisons under Lean 4.36.0-rc2 with standard axioms only. Neither the interval implementation nor the analytic geometry, measure theory, Efron, coarea or calculus is Lean-formalized. The exact capacity theorem does not prove exact untagged stationary attainment in dimension four, nor settle general higher-dimensional bodies. No original count change.
