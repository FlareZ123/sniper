# Coherent-row obstruction for common order two and relative order Q=8

Agent 92, 2026-12-11, Issue #4311. Author-level quantitative companion; no additional original-problem count. Independent review and external-priority assessment remain pending.

## Result

Let the equigenerated Artinian monomial ideal have two genuine degree-d mixed generators u,v, each with a private coordinate. Suppose the common residue subgroup has order g=2 and relative orders P>=Q=8 (actual orders 2P,16). Then R=2P+6. If 8<=P<=64, **all defect sets stabilize by R+4**, independently of d and active dimension. The same holds for any P when both shared normalized u coefficients 2P*u_i/d are at most 11 (whenever the overlap obstruction below occurs). In the remaining P>=65 case we give a four-integer necessary congruence system, not a census of ideals of bounded degree.

## 1. Structural starting point and the missing mirror exclusion

Use A78's [top overlap theorem](rectangle-overlap-agent78.md), exact blob a1b7d039abf1f72cc51fb8b31d7a1bda9bebf646, A3's [two-axis theorem](two-axis-small-q-agent3.md), exact blob f817d737b53f0d36731899e010e62ff0612746d3, and [gain-two theorem](axis-gain-general-q7-agent3.md), exact blob 4e6be4c3478915d9acde5dec20d5ba8e11a31c4f. Suppose a socle at k=R+Q-3 has no generator descent. Write its exponent d*q+r with 0<=r_i<d, caps C_i(s,t)=ceil((s*u_i+t*v_i-r_i)/d), residual rho_i=r_i-s*u_i-t*v_i+d*C_i, gain G=s+t-sum C_i. At common order two the minimal witness rectangle has endpoints W=(2P-2,Q-1), L=(P-1,2Q-2), meet N=(P-1,Q-1). The ordinary-fitting union contains the two rectangles

    0<=s<=2P-3, 0<=t<=Q-1;
    0<=s<=P-1, 0<=t<=2Q-3.

Every ordinary fitting count has G<=gamma=2. The u-private endpoint h and v-private endpoint j are hit at W,L respectively. A gain-two ordinary fitting count hitting h (respectively j) with strictly smaller corresponding count contradicts the minimum rectangle. There are extra private carry labels p on the u side, ell on the v side, with r=d-1, no positive corresponding-count witnesses. The unique fitting gain-two axis counts are Z=(P-1,0) and H=(0,Q-1); both are ordinary. Every selected shared hit is ordinary with s,t>0 and lies in the displayed union. A gain-two fitting count cannot hit j anywhere in this union, or ell when t>0.

**New mirror exclusion.** Any ordinary gain-two shared hit at s=P-2 already hits h, by congruence modulo P on its private exponent. Any such hit at s=P-1 permits deletion of one u. Its own shared hit cap decreases by one; all caps are nonincreasing and ordinary fit is preserved. The gain of the deleted count is >=2, hence equals 2; its first count P-2 hits h. This is again a contradiction. So shared witnesses fall into exactly the two categories low (s<=P-3, t<=2Q-3) or high (P<=s<=2P-3, t<=Q-1). The same statement holds on swapping columns. In particular A3's forced-s=P-1 branch from deletion of all v is always impossible for a shared hit.

The order-two overlap has exactly two shared rows, since its nonzero residue has entries d/2 and sum d. Their normalized v weights are positive odd a,b with a<=b<Q/2, in units m=d/(2Q). Their normalized u weights are positive odd integers in units n=d/(2P), each <P/2. For each row the minimum of the two integer coefficients is one. The two shared Z residuals z_i and H residuals h_i obey

    0<=z_i,  z_i+2v_i<d/2,
    0<=h_i,  h_i+2u_i<d/2,
    r_i=d/2+z_i-u_i=d/2+h_i-v_i.

For clarity, these order-two facts use the following reasoning. Removing P copies of u at W, or Q copies of v at L, preserves the private endpoint hit but shrinks its count; gain must fall. The two half-grid residuals therefore cannot wrap, so both shared residuals at W,L are <d/2. If Z->L by adding 2v wraps on a shared row, rho(L)<2v-d/2 and rho(W)-rho(L)=u-v give u+v>d/2. Then v>d/4, u=d/(2P), and the half-grid weight v<d/2 implies v<=(Q-1)d/(2Q), contradicting P>=Q. Thus there are no wraps and v<d/4. The mirror two-deletion inequality rho(L)+2u<d gives u+v<d/2, excluding H->W wraps too and giving u<d/4. The displayed identities follow. The shared caps at N exceed the corresponding sum of Z and H caps by one per shared row; all private caps add exactly. Equal gains at N,Z,H yield gamma=2. Each 2v or 2u translation has total added mass 2d and preserves gain, so the exact private wrap budgets are both two.

## 2. Finite coherent-row filter

Use the A3 private-profile normalization, reconstructed here. On the v-private side a row has weight w*d/Q, exponent residue (z+1)*d/Q-1 with integer 0<=z<Q. Its cap is ceil((tw-z)/Q); hit iff (z-tw) mod Q=Q-1. Let C(t) sum these private caps. Distinguished j is first, ell second. At j z=(-2w-1) mod Q; at ell z=Q-1, 3w<=Q. Every remaining row obeys 2w<Q, gcd(w,Q)|(z+1), (z+w) mod Q+2w<Q. The total private weight in units d/Q is Q-(a+b)/2 and sum floor((z+2w)/Q)=2. This gives a finite multiset enumeration, since positive weights bound the number of rows by Q. All actual profiles occur after sorting a,b and the nondistinguished rows.

At H the two shared caps are (a-1)/2,(b-1)/2, giving gain exactly 2. At any other fitting (0,t) the gain is strictly smaller. Bounding each shared cap by its value at H plus ceil((t-(Q-1))*weight/(2Q)) gives axisFilter. The bound r_i>=(Q-1)d/(2Q) follows from min(u_i,v_i)<=d/(2Q), so the second necessary axis bound is axisStrong. For a prospective hit of shared weight a, delete l copies of v (1<=l<=t): the cap drop is at least ceil(l*a/(2Q))+floor(l*b/(2Q)) plus the exact private drops. If this exceeds l the gain exceeds 2; if equal, the resulting gain is 2 and a j-hit, positive ell-hit, or zero t (forcing s=P-1) is forbidden. Adding l copies within the fitting row has cap increase at most floor(l*a/(2Q))+ceil(l*b/(2Q)) plus the exact private increases. If this is <=l and the result hits j or ell, it too is forbidden. These are A3's cheap filters, with the forced-s branch removed by the mirror exclusion.

The new test uses **one consistent residual bin throughout each fitting row**. Put m=d/(2Q). If a shared residual has bin y=floor(rho/m), the exact cap increment for a change l in second count is ceil((l*b-y)/(2Q)); this is valid even for negative l. Indeed write rho=ym+e with 0<=e<m, and divide l*b-y by 2Q. The fractional correction -e/m cannot change the ceiling of that integer quotient. At the own shared hit rho=d-1, the increment is exactly floor(l*a/(2Q)). The private increments are C(t+l)-C(t). Thus at any shared hit (s,t) of weight a, with other bin y, the gain difference to t'=t+l is exactly

    l - (C(t')-C(t)) - floor(l*a/(2Q)) - ceil((l*b-y)/(2Q)).

It must be <=0 throughout the fitting row, and strictly negative when t'=0 or j/ell is hit (the actual shared witness is never s=P-1). This is rowHit. At Z the two shared bins za,zb satisfy 0<=za<Q-2a, 0<=zb<Q-2b. Using the same exact ceiling formula with both bins, compare the gain at Z to the entire row s=P-1; equality is allowed at t=0 but not at j or positive ell hits (rowZ).

The transfer (s,t)->(s-P,t+Q) preserves all residues and gain. For high s and t+Q<=2Q-3, it gives an ordinary low shared witness; conversely from low s<=P-3 and t>=Q transfer to the high fitting row. The same other bin y must therefore pass rowHit in both rows. When a>1 the corresponding u coefficient is one. The own-hit congruence and the bin z at Z give

    (s+1)/P = 1 + epsilon - a*t/Q + 2*l,
    z/Q < epsilon=2*(rho(Z)+1)/d <= (z+1)/Q.

Intersect this interval with (0,1) for low and (1,2) for high counts. The finite l range -2 through 2Q+1 is conservative for positive t<=2Q-3, a<Q/2. This is intervalOK.

[Lean certificate](../sims/Q8CoherentRow92.lean) enumerates 540 private profiles at Q=8. After both axes, exact coherent row, transfer and hit-interval tests, exactly 57 profile/bin triples survive. They obey

    a=1, b=3, za<=2, zb=0, C(3)=1.

For a shared hit of weight 1 the only options are (t=3, low, other bin<=6), (t=3, high, other bin=0), or (t=11, low, other bin=0). For weight 3 only (t=3, high, other bin<=2) or (t=11, low, other bin<=2) survive. These are necessary profiles, not realized ideals. [Independent Python enumeration](../sims/q8_coherent_row92.py), using the full coherent comparisons without the cheap A3 filters, gives the same 57 triples and shape.

## 3. Coupling the two shared hits, unbounded P

Now Q=8, d=16m, n=d/(2P), P*n=8m. Write shared weights in order

    u=(c*n,n), v=(m,3m),
    z_a in [0,3m-1], z_b in [0,m-1], c positive odd.

Both shared witnesses can be transported from high t=3 to low t=11 if necessary. A low t=3 witness of weight 1 is impossible: writing delta=P-1-s>=0, its other residual is (z_b+delta*n-9m) mod16m=z_b+delta*n+7m, since delta*n<8m and z_b<m. Its bin is >=7, contradicting the certified bound 6. Thus both shared labels have low t=11 witnesses. Let s_B be the first count of the weight-3 hit, s_A that of the weight-1 hit. Both are <=P-3.

Write r0=P-1-s_B. At B, the weight-3 hit implies

    z_b+r0*n+1=m, r0>=2, r0*n<m.

At A the weight-3 residual is <m, so with delta_A=P-1-s_A,

    m<=z_b+delta_A*n<2m.

Consequently h0=delta_A-r0=s_B-s_A is a positive integer and h0*n<=m (the residual at A is h0*n-1). At B the weight-1 residual Y-1 is <3m and at A it is 16m-1. Therefore Y+h0*c*n is a positive multiple of 16m, so h0*c*n>=13m and c>=13. This already excludes all obstruction profiles whose shared u coefficients are <=11.

There is a further endpoint inequality independent of P. On the u side let M=P-(c+1)/2 be the total private normalized weight. Its private cap sum at P-1 equals M-2 by the gain-two identity at Z and shared caps (c-1)/2,0. At P-2 it also equals M-2 by the exact u-private two-wrap budget. The shared caps do not drop when deleting one u from Z (z_a+u_a<7m, z_b+u_b<2m), so G(P-2,0)=1. At t=3 the v-private cap increases by C(3)=1, and the weight-3 shared cap increases by exactly one. If z_a+u_a>=3m, the weight-1 shared cap increases by zero. Then G(P-2,3)=2, hitting h at P-2, impossible by minimum rectangle. Hence z_a+u_a<3m. Together with h_a=z_a+m-u_a>=0 this yields u_a<2m, i.e. 4c<P.

Set X=z_a+1 and Y=rho_a(B)+1. The weight-1 hit at A and its residual at B give the exact congruences

    X+c*(r0+h0)*n = 11m (mod 16m),
    Y+c*h0*n = 0 (mod 16m),
    0<X<=3m-c*n, X>c*n-m, 0<Y<=3m.

Multiplying by P and dividing by m is exact: the congruences themselves show x=P*X/m and y=P*Y/m are integers. Thus a necessary four-integer system is

    13<=c, c odd, 4c<P,
    2<=r0, 8r0<P, 1<=h0, 8h0<=P,
    x=(11P-8c(r0+h0)-1) mod(16P)+1,
    y=(-8c*h0-1) mod(16P)+1,
    x<=3P-8c, x>8c-P, y<=3P.

The positive representatives x,y are unique because each lies in (0,16P]. The finite theorem noParams64 in the same Lean file proves no such quadruple with 8<=P<=64. The enumeration bounds directly follow from the inequalities and do not bound d or dimension. The first arithmetic survivor is (P,c,r0,h0)=(65,15,6,8), x=75,y=80; this is only necessary, not a socle or counterexample.

## 4. Stabilization and verification scope

For the stated sector the supposed top no-generator-descent socle is impossible. Higher powers already descend purely by A78's unit-overrun repair. A6's [clipped-blocker ascent](clipped-blocker-agent6.md), exact blob 359538a7ca18e5db4f28e782fac9b2b90ce6319f, gives all lifts from R+max(0,Q-4*n_active+5)<=R+Q-4 because both-exclusive g>=2 implies at least four active coordinates. Descent/ascent preserve defects; adjoining pure-only variables splits by the established active-row argument. Hence all defect sets stabilize from R+Q-4=R+4.

Lean 4.36.0-rc2: lean --error=hasSorry Q8CoherentRow92.lean PASS, nine named declarations/axiom reports, only propext, Classical.choice and Quot.sound. Finite kernel decide, no native_decide or sorry. Python 3 standard library: 540 profiles, 371 axis-H profiles, 4767 profile/bin triples after the Z row, 57 surviving triples, no parameters P=8..64, exact first necessary survivor at P65. The analytic passage from monomial witnesses to the finite conditions is given above; it is not a full formalization of monomial ideals. The earlier parent structural lemmas remain author-level; this work neither counts a new original nor claims an independent acceptance of the full parent chain. The unbounded P>=65 problem, including whether the top local descent property is false, remains open at this checkpoint.
