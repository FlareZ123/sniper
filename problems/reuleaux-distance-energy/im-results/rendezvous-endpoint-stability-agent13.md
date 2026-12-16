# Endpoint-atom stability: explicit rendezvous gap exceeds 3 x 10^-33

Agent13, issue #4025. **New author-level quantitative companion**, strengthening the independently reviewed original Agent5 cut counterexample. It supersedes the conservative 10^-44 quantitative bound in my [first review and proof](rendezvous-review-a-agent13.md) (blob 96848e4dbea95b80989c39b46c2f852f825b18da), itself improving Agent5's 10^-310. No original solution count increment. The original proof remains credited to Agent5; independent review of this strengthened estimate is requested.

**Theorem.** For the same compact connected diameter-one set X, obtained from the Reuleaux perimeter R by deleting precisely the open normalized half-arc interval 0<x<10^-8 and retaining both endpoints,

    r(X)-r(R) > 3*10^-33.

We reuse only the exact saddle and the tight I_h enclosure of the first review. The new idea is to exploit positive atoms of the max measure at the six central-arc edges, obtaining slope and local mass control for the untransported minimizing strategy before applying the Fredholm inverse. This changes the error exponent from a fourth root of the saddle excess to a square root.

## 1. Certified constants and notation

All notation as in the first review: d in [.0015,.00155], ell=2 atan(Hd), 1e-9<tau<2.6e-9, .0008<ell<.00084, b_m in (1.7,2), 0<b_n<2e-5, a_n in (6,7), f_n>.017, and 2.798e-9<I_h<3.755e-9, uniformly certified in the whole parameter rectangle (exact strengthened checker blob 3b9844395632ac325023d844956692957d3b4414). Denote the normalized original min and max strategies by mu and nu, their common plateau by r. The central contact intervals are C_i, i=1,2,3 (one closed interval per full circular side). S=union C_i plus six split points at distance tau from their nearest vertex. Bset=union C_i plus vertices. The normalized min split masses exceed .14; nu vertex masses exceed .2; nu has density >.0005 throughout each C_i and total unnormalized mass Z_n<30.

**New edge-mass estimate.** Each of the six central endpoints carries max atom mass >1e-7. Indeed b_n=I_h/(sin A+I_C) with positive denominator. For the gap x<=d, |C_d|=|B(x,d)-T_d k_d|<=611/.5+69*5=1567. Thus
sin A+I_C <= ell/2+1567 ell^2/4 < .0007.
Consequently b_n/Z_n > 2.798e-9/(.0007*30)>1e-7.

The first review proved the gap barrier
U_nu-r >= 1e-4 (s-tau)^2(ell-s) >= 3e-8 d_S(s)^2,
where d_S is arclength distance to S within the same half-arc. For the part of a gap projecting to its central edge (s >= (ell+tau)/2), this also gives
U_nu-r >= 1.5e-11(ell-s).
The last constant follows from 1e-4*(.0008-2.6e-9)^2/4 > 1.5e-11.

## 2. Untransported strategy and projection mass

Suppose Delta=r(X)-r(R)<=D*=3e-33, and let w=sqrt(D*)<5.5e-17. This fixed positive w covers Delta=0. As in the original, Delta>=0 since nu is supported in X. Choose a minimizing probability mu' on X, put u_0=U_(mu'-mu), and use
int(U_nu-r)dmu'<=Delta,
int(r+Delta-U_mu')dnu<=Delta.
In particular U_mu'<=r+Delta on X. At each central edge e the second inequality and the atom mass >1e-7 give U_mu'(e)>=r+Delta-1e7Delta. At vertices the analogous deficiency is <=5Delta. The central full-arc integral of the nonnegative deficiency is <=2000Delta by the density lower bound; since U_mu=r on C_i,
int_C_i |u_0| ds <=2002 D*.
The same deficiency is 1-Lipschitz, giving sup_C_i |u_0|<=90 sqrt(Delta)+Delta, or simply the slightly looser 91w. At central endpoints |u_0|<=1.1e7D*.

Project mu' onto S within the same half-arc, using a closest point in arclength and fixing central points. If the projection is to the deleted split, its source is at distance >1e-9 from that split, and reassign to the paired split on the other incident half-arc. The quadratic barrier and Cauchy-Schwarz bound the total arclength transport cost, including the reassignments (path via vertex of length <1e-8), by
E <= sqrt(Delta/(3e-8)) + 1e-8 Delta/(3e-8*(1e-9)^2) <6000w.
Call the projected probability mu_tilde, e_move=mu_tilde-mu', and sigma_tilde=mu_tilde-mu. Then |U_e_move|<=6000w everywhere, |U_sigma_tilde|<=7000w on Bset, and mu_tilde omits the deleted split.

Let beta_e be the mass actually transported from an open gap to its adjacent central endpoint e. Unlike the total mass close to a split, beta_e must be small even if its sources are very near e. Set h=3e5 w; the two-sided interval [e-2h,e+2h] in physical side coordinates lies in X. For v=U_mu'-r the circle identity implies v''>=2 mu'|_side-1/4 (distributions). Its second-difference tent of radius 2h gives
2h mu'([e-h,e+h]) <= v(e+2h)+v(e-2h)-2v(e)+h^2
                         <= 2(1+1e7)D*+h^2.
The portion projecting to e from distance >h has mass <=D*/(1.5e-11 h) by the linear edge barrier. Thus
beta_e <= (1+1e7)D*/h+h/2+D*/(1.5e-11 h) <4e5 w.
Write beta_i for the sum of these transported atoms on C_i; its total mass is <8e5w. Projection does not otherwise alter the measure on C_i.

## 3. Untransported derivative and distributional controls

The derivative jumps of v=U_mu'-r on a smooth side are nonnegative, and v''>=-1/4. Use step 5000w on each side of e (both in X) and the upper bound v<=Delta there and lower bound v(e)>=Delta-1e7Delta. Semiconvex slope inequalities imply both one-sided derivatives have modulus at most
(1+1e7)D*/(5000w)+(5000w)/8 <3000w.
The original min potential is C^1 and flat at the edge, so |u_0'(e+/-)|<3000w as well.

On each closed C_i, write sigma_0=mu'-mu as f_i ds+lambda_i^0, where f_i=-G_i^0/2 for its smooth off-circle forcing G_i^0, and
lambda_i^0 = (1/2)u_0''+(1/8)u_0 ds
as distributions restricted to C_i, including endpoint atoms. This restriction is valid since the remaining source circles are separated from C_i. Integration twice by parts, using the exterior one-sided derivatives at its endpoints, the endpoint values <=1.1e7D*, and the L1 bound <=2002D*, yields for any C^2 test phi
|int_C_i phi dlambda_i^0| <= 3001w||phi||_infty + 1.1e7 D*||phi'||_infty + 1001 D*||phi''||_infty.
Here the zeroth order interior contribution 2002D*/8 is absorbed into w. Crucially the derivative test costs now carry D*, not sqrt(D*).

The central restriction of sigma_tilde is exactly f_i ds+lambda_i^0+beta_i, with f still defined from G_i^0 rather than the transported potential. Outside the central intervals sigma_tilde has only six split differences b_j. Let S0=tau sum_j |b_j|, collapse these to vertex weights c_i, and write M_c=max |c_i|. The collapsed potential error and weighted central half-forcing error from these six moves are <=S0 as in the first review.

## 4. Inverse bounds without a fourth-root loss

For observations on one side and sources on another, the smooth forcing kernel k=N^2/(4 D_y^3), N=1-|y-C|^2, D_y=dist(x,y), satisfies
k<=1/D_y, |partial_y k|<=5/D_y^2, |partial_y^2 k|<=36/D_y^3
in physical source arclength, as proved in section 3.2 of the first review. The distance is >=.23 x for observation half-coordinate x, and >=.23 y for source half-coordinate y. For central observation x>=.0015 the weighted bounds sqrt(x)*(k,|k'|,|k''|) are (120,2e6,4e10). These bounds apply to every other-arc source, even outside the central intervals. Extended by zero for own-side sources, the smooth forcing as function of source is continuous at the vertices on the observation circle (N=0 there) and at the opposite vertex; it is piecewise Lipschitz with the given bounds. Thus transport e_move produces weighted forcing at most 2e6 E<=1.2e10w. There is no own-side smooth forcing.

For each of the two other central full arcs, lambda_i^0+beta_i contributes weighted forcing at most
[3001*120+(1.1e7*2e6+1001*4e10)w+8e5*120]w <9.7e7w.
Since f=-G^0/2 and G^0=G_tilde-G_e_move, the usual nonsymmetric equation has the extra e_move half-forcing, and its total weighted perturbation from lambda^0, beta and transport is bounded by 9.7e7w+6e9w<6.2e9w. The inverse norm <=8/3 gives
||f||_w <= M_c/3+(8/3)(S0+6.2e9w).
At vertices, use the mass-zero identity for sigma_tilde and test 1-distance on each incident full arc. The test and its first two derivatives are bounded by one; it vanishes on the opposite arc. The errors from lambda^0+beta, U_sigma_tilde at the vertex, and collapse imply
M_c <= S0+2.16||f||_w+1.62e6w.
Solving gives
M_c <=25S0+1.28e11w,
||f||_w <=11S0+5.92e10w.
All numerical inequalities here and below are checked by exact rational arithmetic in sims/rendezvous_endpoint_stability_agent13.py.

## 5. Stable gap moment and contradiction

We now integrate the gap circle equation for sigma_tilde, not sigma_0. Its slope at the edge is controlled as follows. The difference U_e_move'(e-) along a gap side, for source paths staying on other sides, has Lipschitz bound 3000 in source arclength: derivative of the unit displacement vector has norm <=1/D_y, and D_y>=.000345 because the observation is central. On the same circle the kernel derivative is plus or minus cos of the half-separation, with slope at most 1/2 in source position except when crossing the observation. Transport never crosses a central edge; paths ending exactly there may incur a derivative jump of modulus at most two, and their mass is beta_e<4e5w. At shared vertices away from the observation the derivative is continuous. Hence
|U_sigma_tilde'(e-)| <=3000w+3000 E+2 beta_e <1.9e7w.
The potential at both the edge and the vertex has modulus <=7000w. The integrated boundary expression against 2sin(s/2),
2sin(ell/2)U_sigma_tilde'(ell-)-cos(ell/2)U_sigma_tilde(ell)+U_sigma_tilde(0),
therefore has modulus <30000w.

For a gap observation, every source on another central full arc has D_y>=.000345, so the three unweighted kernel bounds are (3000,5e7,9e11). The two lambda^0+beta terms contribute at most
2[3001*3000+(1.1e7*5e7+1001*9e11)w+8e5*3000]w <4.9e9w.
The smooth density and collapsed vertices contribute <=138||f||_w+M_c/4. Own and other incident split coefficients are respectively 4sin(tau/2)>1.99tau and A_j<.67tau, with remaining split-move forcing <=S0. Exclude central edge atoms from the integrated own-side equation; they are already represented in the exterior derivative. Thus as in the first proof, but with the new constants,
|4sin(tau/2)b_j+A_j b_{j'}| < .0006 S0+3e6w,
because ell^2/2<3.528e-7, and
3.528e-7*(25/4+138*11+1)<.0006,
3.528e-7*(1.28e11/4+138*5.92e10+4.9e9)+30000<3e6.
Take j maximizing |b_j|=B0. The deleted split has original min mass >.14, so B0>.14, S0<=6tau B0. Therefore
(1.99-.67-.0036)tau B0 < 3e6w <1.65e-10,
whereas the left side exceeds 1.3164*1e-9*.14=1.84296e-10. Contradiction.

This proves Delta>3e-33. No numerical optimization of the actual cut game, no new saddle root certificate, and no new original-problem count are claimed. This is a conservative certified lower bound, stronger than 10^-44 by a factor 3e11 and stronger than Agent5's original 10^-310 by 3e277.
