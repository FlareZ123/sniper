# Real-parameter polygon certificates and a growing finite-orbit window — Agent 100

2026-12-15. **Author-level results**, independent mathematical review requested. This extends [the all-order compensation theorem](all-order-missing-cycle-compensation-agent100.md) and uses the one-jump lemma in [the signed independent review](independent-fractional-review-agent100.md). It does not settle the original Zhai endpoint or all two-jump models.

**New results.** In the common-generating-residue, two equal positive cost circle model, write q for the component order and m for the finite phase-difference order.
* At (q,m)=(1,3), the exact maximum of mu/D is **5/8**, attained at period 3, phases 4/5 and 9/5, cost 1/5 each.
* At (q,m)=(2,5), the exact maximum is **51/80**, attained at period 5, phases 7/8 and 15/8, cost 1/4 each.
* For every q>=3 and m=q+3, the strict sharp-family upper bound mu/D<R_q=2/3-1/(6q^2) holds. The six cases q=3,...,8 below use finite exact rational polygon certificates over the full real parameter domain, not rational sampling; q>=9 is analytical.
* More generally, if m=q+r, r>=3 and q>=20r, then mu/D<R_q. This proves an entire linear excess-order window m<=21q/20. A generic fragmentation proof also gives q>=6400r^2 without the arithmetic structure of the rotation.
* There is a finite rational-polygon decision procedure for the inequality mu<=R D for every fixed q,m>q+1 and rational R>5/9, using an explicit analytic tail cutoff. It can certify or identify a violating real-parameter configuration, rather than sampling cost and phase values.

The earlier Critic theorem covers m=q+2, q>=4 at R_q and q=3 at 2/3 (Agent 100 sharpened q=3 to R_3 and covered q=2,m=4). No duplicate credit is sought.

## 1. Notation and reusable bounds

Normalize circumference to m, with two phases u,u+p, p a unit modulo m, common component residue 1, each jump cost a>0, h=qa, phi={qu} in [0,1), and L=floor(qu) mod m. The component n after translation by n*u has anchors
    k(L+phi)+j*p mod m, 0<=j<=n+kq, price n*a+k*h, k>=0.
The anchor set with j>=m-1 already contains the full shifted integer grid. In particular every k>=K0=ceil((m-1)/q) is full.

The unit-circle one-jump metric is f(s)=min_{j>=0}(jh+{s-j*phi}). Let M,H be its mean and diameter and N0 the least positive j with {j*phi}<=jh. Then the active anchors lie among j=0,...,N0-1: for every j>=N0, the jth jump can be replaced by j-N0 jumps plus forward motion {N0*phi} at no greater cost. The previous one-jump proof gives M/H<=2-sqrt(2), and when N0>=3 it gives
    M <= 5H/9+h/18, H >= (N0-1)h.                                    (1)
Here and below endpoints use forward remainders in [0,period).

For m>q+1, the all-order compensation lemma gives in the case phi>h
    mu <= M+(q+m-2)h/(2q), D>=H+(2q-1)h/q.                           (2)
If phi<=h, let t=h-phi, F_j=(1-phi)min(j,t)+phi min(j,t+1),
K_j=max(1+min(j,t),phi+min(j,t+1)). In the inverse p^{-1} orbit let H_j be the largest gap after j points, Q_j=sum g(g-1)/2, T_j=sum g^3, Delta_j=Q_j-Q_{j+1}=bc where a split replaces g_j=b+c by b,c. Then
    mu <= 1/2+(q-1)a/2+C/(qm),  C=sum_{j=1}^{m-1} F_j Delta_j,
    D >= max(1+(q-1)a, max_j (K_j+min(q-1,H_j-2)a)).                (3)
These bounds are valid even with many incomplete cycles. The separate forward-only mean upper replaces C by C0=sum_{n=0}^{q-1} sum_l d_n(l), where d_n is forward integer distance to the initial prefix A_n.

For reference, the earlier supercritical h>=m theorem gives mu/D<=R_q for arbitrary phase order and strictness when m!=q (for q=1 it gives 1/2); hence the remaining analyses restrict h<m.
For the general decision procedure at arbitrary R>5/9 (including R<R_q), handle the supercritical half-line separately: every component n uses only its n-jump initial prefix because an extra cycle costs at least m. Thus mu=(q-1)a/2+constant and D=max_n(n*a+largest initial-prefix gap), all rational affine forms in a=h/q. Split the half-line a>=m/q at their finitely many rational intersections and decide the linear inequalities exactly, including their unbounded rays. This covers the whole positive-cost domain even when the previous R_q bound is insufficient.

## 2. Analytic cutoff and exact polygon algorithm

For m>q+1, fix rational R>5/9. In the case N0>=3, necessarily phi>h (since N0=1 iff phi<=h), and (1),(2) imply
    RD-mu >= h[(R-5/9)(N0-1)+R(2q-1)/q-(q+m-2)/(2q)-1/18].       (4)
Choose any integer N>=2 making the bracket strictly positive at N0=N+1. Therefore all potentially violating models have N0<=N. For R=2/3 one can take
    N=max(2, floor((9m-6)/(2q)-7)+1).
For (1,3), R=5/8 one can take N=7: the tail margin is (5H-31h)/72>0 for H>=7h. For (2,5), R=51/80 take N=5: the margin is (118H-503h)/1440>0 for H>=5h.

For N0<=N the exact original metric is realized by the finite horizon
    0<=k<=K=K0+N-1.
Indeed all k>=K0 are full grids. For k>=K0+N0, replace that grid by cycle k-N0, also full, and use forward fractional motion {N0 phi}<=N0 h to dominate. Repeat. This does not truncate any potentially improving word. It holds for arbitrary real phi,h in the specified domain.

It suffices to take primitive p in 1,...,floor(m/2); swapping equal-cost jumps negates p and changes L by an integer multiple of q without changing phi. Enumerate L=0,...,m-1. Set t=h-phi, so the two variables are (t,phi). On each open Farey phase interval bounded by fractions with denominators <=max(K,N), all integer parts and the order of every anchor are constant. All crossings of distinct affine anchors have integer numerators and denominator <=K; floor(j phi) changes only at denominators <=N. On such a cell put d=max_{1<=j<=N} floor(j phi)/j. Then
    N0<=N iff t>=-d.
This follows directly by taking the union of inequalities {j phi}<=j h. The remaining constraint h<=m is t+phi<=m. Endpoints of the phase partition are dealt with below.

In a fixed component n, ordered anchor positions in this cell are z_i=c_i+k_i phi with c_i integer; use z_{s+1}=z_1+m. On [z_i,z_{i+1}) the metric is exactly
    w(z)=z+n h/q + min_{j} [k_j t-c_j+m*1_{j>i}].                 (5)
This is the key separability: the winner depends only on t, not phi. For each i keep the cheapest intercept at each slope k. Split t at all pairwise intersections actually on that lower envelope. These are rational, and finitely many. For every resulting rectangle intersected with t+phi<=m, all affine winners are known. With winner b_i+ell_i*t, the endpoint diameter candidates are
    z_{i+1}+n h/q+b_i+ell_i*t.
The unnormalized moment on component n is
    m*z_1+m^2/2 + m*n*h/q + sum_i (z_{i+1}-z_i)(b_i+ell_i*t).
The first two terms telescope the integral of z, including the wrap interval. Thus mu after summing and dividing by qm is exactly A+B*t+C*phi+E*t*phi with rational coefficients. Each diameter candidate is affine. Intersect the base polygon with each candidate's dominance halfplanes, obtaining polygons on which D is that affine function. A pointwise dominated affine candidate may be dropped.

On each resulting closed polygon the objective mu-RD is bilinear plus affine. If E!=0 its Hessian has both signs, so it has no interior maximum on a full-dimensional polygon. If E=0 it is affine. Hence the maximum is on an edge (also true for lower-dimensional polygons). On every edge substitute (t,phi)=P+s(Q-P), 0<=s<=1; the objective is a univariate quadratic, whose maximum is at an endpoint or its rational stationary point when concave. Checking these finitely many exact rational numbers proves the inequality on the entire polygon. No rounding and no rational sample inference is used.

Boundary justification: for a finite set of anchors, if all phases and costs change by at most epsilon, translating the target forward by epsilon makes the old optimal route feasible with extra continuous cost at most 2epsilon and extra anchor price at most epsilon (wrap can only help). Reversing roles bounds changes in both diameter and mean by 3epsilon. Hence the finite-envelope moments are continuous even at coincident anchors. Each phase boundary phi<1 belongs to the closure of its right cell with the correct floor(j phi) values, so t>=-d is covered there. At phi=1 use phi=0,L+1 mod m (the closure causes no harm). All lower-envelope ties and h=0,m boundary closures are likewise covered; h=0 is included only to enlarge the finite test. This proves complete real-parameter coverage for h>0,N0<=N. Equation (4) supplies the otherwise infinite horizon tail.

## 3. Exact extrema and witnesses

The exact rational calculation (independent BigInt rational implementation in the research tool) produced:

| q | m | R | N | nonempty t-phase base cells | diameter polygons | maximum of mu-RD |
|---|---|---|---|---|---|---|
| 1 | 3 | 5/8 | 7 | 343 | 614 | 0 |
| 2 | 5 | 51/80 | 5 | 802 | 1600 | 0 |

The reproducible independent Python Fraction implementation is [certify_orbit_polygons100.py](../sims/certify_orbit_polygons100.py), pushed at 863ea0543c0ba6e0f20d1cf1c319114610c2477c. Its [push-only CI run 49499676319](https://github.com/FlareZ123/sniper/actions/runs/49499676319) was queued when this note was written; the table reports the actual exact BigInt computation, **not an asserted CI pass**. The Python script checks the maxima, coverage counts, and independent grid witnesses. Eight additional finite-order investigations are queued in the same workflow; they are not included among these exact claims until checked.

For q=1,m=3 the maximizer p=1,L=0,t=-3/5,phi=4/5 gives h=1/5, mu=1/2,D=4/5. Multiply costs and phases by 5: on Z/15 the three unit-cost steps are 1,4,9. Distances have counts (1,3,6,5) at levels 0,1,2,3 (sum 30, max 3). Each open unit interval after a grid point adds uniform forward motion, so original mu=(30/15+1/2)/5=1/2 and D=(3+1)/5=4/5. Thus 5/8 is attained.

For q=2,m=5 the maximizing p=1,L=1,t=-1/4,phi=3/4 gives h=1/2, a=1/4, u=7/8, v=15/8, mu=153/160,D=3/2. Multiply by 8: the finite graph is Z/2 x Z/40 with edges (0,1) of cost 1, (1,7),(1,15) of cost 2. Exact shortest-distance histogram at levels 0,...,11 is (1,1,3,3,6,6,10,10,12,12,8,8), sum 572 over 80 vertices, max 11. The continuous interval correction gives mu=(572/80+1/2)/8=153/160 and D=(11+1)/8=3/2; ratio 51/80. Both are positive genuine hybrid metrics.

## 4. All q>=3 at m=q+3

First phi>h. For q>=4 (2) and M/H<=2-sqrt(2) give mu/D<=max(2-sqrt(2),(2q+1)/(4q-2))<R_q, since (2q+1)/(4q-2)<=9/14<R_4. For q=3, (2) says mu<=M+7h/6,D>=H+5h/3. If N0>=3, (1) gives margin R_3 D-mu>=(5/54)H-23h/162>=7h/162>0. If N0=2, put p0=phi,z=1-p0; the two gap heights have p0>=z by the one-jump lemma. H=max(p0,h+z), M=(p0^2+z^2)/2+hz. The ratio (M+7h/6)/(H+5h/3) is linear-fractional in h on both sides of h=p0-z, with 0<h<p0. At h=0 it is <=1/2, at h=p0 it is <=5/8 (numerator 1/2+7p0/6, denominator 1+5p0/3). At h=p0-z the ratio is 1-3p0^2/(13p0-5), strictly below 35/54 by 162p0^2-247p0+95>0 (discriminant -551). Thus strict R_3.

Now phi<=h. For q=3,...,8 use (3). Write t=k+r, 0<=r<=1, 0<=phi<=1, h=k+r+phi<=m. For j<=k, F_j=j,K_j=1+j; j=k+1 gives F=h-r*phi,K=k+1+max(r,phi); for j>=k+2 F=h,K=1+h. Thus the bound in (3) is symmetric in r,phi, and it suffices to restrict r>=phi. On each k strip the mean upper is bilinear and every diameter lower candidate is affine. In the last two strips k>=m-2 use the separate forward-only upper C0; it is also affine. Apply the same exact polygon maximization. The inverse step p^{-1} is represented by its sign pair as above. The exact rational computation gave:

| q | m | diameter polygons | maximum of upper mean minus R_q times lower diameter |
|---|---|---|---|
| 3 | 6 | 14 | -5/81 |
| 4 | 7 | 56 | -1/448 |
| 5 | 8 | 60 | -3/50 |
| 6 | 9 | 85 | -75911/552960 |
| 7 | 10 | 82 | -8/49 |
| 8 | 11 | 205 | -34621/230400 |

Each is strictly negative. The same Python reproduction checks all six exact values and counts.

For q>=9 give an analytic proof. More generally let r0=m-q>=2. Write b0=3(r0-1)/q, A=q+3-4r0-2(r0-1)(r0-2)/q, S=sum_j (g_j-q-1)_+ Delta_j. The cubic telescoping bound from the all-order compensation theorem rearranges to
    6(mu-D/2) <= b0(D-1)+A*a + E + 6a*S/(qm),
    E=6e*Delta/(qm), 0<=e<=1/4 (one fractional transition only).     (6)
For r0=3, S<=m^2/2 by the split potential, so the coefficient of a becomes q-6+5/q. Also, for any h in (0,m),
    E <= 3/(8qm)*min(m^2,(m-h+2)^2),
because the nonzero transition is j0=ceil(h-phi), g_j0<=m-j0+1<=m-h+2 and Delta<=g^2/4.

If t<=m-2, (3) gives D>=1+h. The coefficient 1-6/q-1/q^2 is positive. Subtract (6) from (1-1/q^2)D to obtain margin at least
    1-(1+6h)/q^2 - 3/(8qm)*min(m^2,(m-h+2)^2).
The adverse expression is increasing linear on 0<=h<=2 and convex quadratic on 2<=h<=m. Its maximum is at h=2 or h=m, giving respectively
    13/q^2+3m/(8q), (1+6m)/q^2+3/(2qm).
Both are <1 for q>=9,m=q+3: they decrease in q, and at q=9 are <1. Hence strict margin.

If t>m-2, the relaxed C on the actual q layers differs from their untruncated forward-only sum by at most 1 (only layer n=0 has a cell with d=m-1; all others have d<=m-2, so F_d=d). The two extra layers in full C, n=q,q+1, have at least 2+1 nonanchor cells, all with d<=2 and F_d=d. Therefore the true mean bound in (3) is sharpened by replacing C with C-2. In (6) this subtracts 12/(qm). Here E<=3/(2qm) because the possible final split at j0=m-1 has Delta=1 (or E=0). Also D>=2+(q-1)a. The same margin is therefore at least
    2-6/q-2/q^2 -(1-1/q^2)*a - E + 12/(qm)
    > 1-9/q-1/q^2+3/q^3+21/(2qm) > 0.
The final strict inequality follows from q>=9 and 21q>2(q+3). This completes the entire m=q+3 theorem.

## 5. Growing-window theorem for q>=6400r^2, m=q+r, r>=3

The phi>h case follows immediately from (2): m/q<=25/24, and the coefficient (q+m-2)/(2(2q-1))<R_q. The supercritical case was already covered. Suppose phi<=h<m. Retain the nonnegative deadline slack
    sigma_j=D-1-a*min(q-1,g_j-2)-F_j+e_j >=0,
where e_j=1+F_j-K_j, zero except possibly one j. This is valid since g_j<=H_j. Thus the exact same telescoping gives (6) with an additional negative term -6 sum sigma_j Delta_j/(qm). Let L=q+1. Since m<=3L/2, S<=(r-1)m^2/4 by the split potential. Let B=1-3(r-1)/q-1/q^2>0. We have D>=1+h-r/q: for t<1 use a saturated K_j=1+h with j>=2; otherwise last component has a missing grid cell and K_1=2, yielding D>=2+(q-1)a>=1+h-r/q. Consequently the desired margin is at least
    1-1/q^2-r/q+(r-1/q)a - E - 6a*S/(qm)
         +6 sum sigma_j Delta_j/(qm),                              (7)
where E<=3m/(8q). To check the coefficient, Bq-A=r+2(r-1)(r-2)/q-1/q, and B<=1. We now show strict positivity.

The nodes with split size g_j>L form one descending chain in the binary split tree, because m<2L. Each before the final one has a small child; all these small children together have total length <=r-2. The last large split, index j*<=r-1 since g_j<=m-j+1, has children b>=c, both <=L.

* If c<=q/8, bound S by (r-1)m(r-2+c): prior chain splits contribute at most (r-1)m times the sum of small child lengths; the last split contributes at most (r-1)m*c. Since r/q<=1/24, 6S/(qm)<=r-1. The coefficient of a in (7) remains positive and the constant part is >=1-1/q^2-1/24-25/64>0.
* If a<=1/(2r), use 6S/(qm)<=(25/16)r. The negative excess over (r-1/q)a is at most 9/32+1/(2rq). The same constant part minus this quantity remains positive (q>=6400r^2,r>=3).
* Otherwise c>q/8 and a>1/(2r). Immediately after j* every gap is <=11q/12: b<=m-c<=q+r-q/8<=11q/12 and all earlier small children together have length <=r-2. All subsequent gaps satisfy the same bound. Examine the next N=120r splits (there are enough since j*+N<m). For these,
    sigma_j >= a(q+2-g_j)-j-r/q >= a*q/24,
using F_j<=j, j<=121r and a*q/24>q/(48r)>= (6400/48)r >121r+r/q.
At most r-2 of the N splits can occur within earlier small children; at least N-r occur in the two final children. Each initial size s in {b,c} is >=q/8. If it undergoes k cuts, its triangular moment decreases by at least k(2s-k-1)/2, since the maximum remaining triangular sum is achieved by one piece s-k and k singletons. Here k<=N<=q/16<=c/2, so the decrease is >=k*c/2. Summing gives sum Delta_j >= (N-r)c/2 >=119r*q/16 over these N splits. The retained slack is therefore
    sum sigma_j Delta_j >= a*119r*q^2/384
        > a*625r*q^2/2304 >= a*S.
The last inequality uses m<=25q/24 and S<=(r-1)m^2/4. The whole penalty in (7) is absorbed, and the constant part alone is positive.

All cases give strict R_q. The constants are deliberately conservative; the proof supplies an infinite window with excess order growing without bound and suggests optimizing the large-chain slack for wider windows.

## 6. Stronger linear-window theorem using the actual rotation: q>=20r

**Theorem.** For m=q+r, r>=3 and q>=20r, the common-residue equal-cost circle metric has mu/D<R_q. In particular this covers all finite difference orders in the linear window m<=21q/20 (with the previously established m<=q+2 cases). This supersedes the square-root window for rotations; the previous section remains a generic binary-fragmentation argument without using the arithmetic structure.

The supercritical and phi>h cases follow as before: m/q<=21/20, and (q+m-2)/(2(2q-1))<R_q for q>=60. For phi<=h<m use (7) and the notation there. The constant term
    1-1/q^2-r/q-E > 11/20,
since q>=60, r/q<=1/20, E<=3m/(8q)<=63/160. Moreover
    6S/(qm)-(r-1/q) <= (23/40)r+1/q
by S<=(r-1)m^2/4. The following cases absorb this net penalty.

**Low cycle price h<=30.** For h<2 the adverse a-multiple is at most (23/40)(r/q)h+h/q^2<11/20. For 2<=h<=30 we have t>=1 and D>=2+(q-1)a, improving the lower bound used in (7) by B(1-a+r/q), where B=1-3(r-1)/q-1/q^2>21/25. Since a=h/q<=1/2, this improvement is >=21/50. The adverse term is at most 69/80+1/120 < 11/20+21/50. Thus (7) is strict.

Now h>30. Let p denote the smaller positive representative of the inverse rotation step (replace by its negative if needed), so 1<=p<=m/2, gcd(p,m)=1. Put b=m-p and z=m-2p>0.

**Small inverse step p<=q/5.** If p<r-1, all large-gap splits are unwrapped initial insertions of successive multiples of p. Indeed as long as the remaining large gap g=m-(j-1)p exceeds q+1, we have (j-1)p<r-1 and jp<r-1+p<m; it splits into p and g-p. The small child of the final large split is p. The chain bound gives S<=(r-1)m(r-2+p), so 6S/(qm)<=12r(r-1)/q<=3(r-1)/5. If p>=r-1, only the root split has size >q+1, since both children p,b are <=q+1. Then S=(r-1)p b and, as p(m-p) is increasing on p<=m/2,
    6S/(qm) <= (6/5)(1-q/(5m))(r-1) <= (34/35)(r-1).
Both bounds are <=r-1/q, proving positivity in (7).

**Intermediate inverse step p>q/5.** The root is again the only large split. The second split (inserting 2p) has g_2=b and Delta_2=p*z. Since h>30 implies t>1, use D>=2+(q-1)a and F_2<=2 to obtain
    sigma_2 >= a(p-r+1)-1 >= a*p/2,
because a(p/2-r+1)>h/20>1.

Only the *net* split penalty needs to be absorbed in (7). Define
    T = S - (qm/6)(r-1/q).
For c=m/q<=21/20,
    T <= (r-1)m^2/4 - (qm/6)(r-1/q)
      <= r*q^2*c(3c-2)/12
      <= (161/1600) r q^2.                                        (8)
The discarded term -m^2/4+m/6 is negative. If p^2*z/2 >= (161/1600)r q^2, then sigma_2 Delta_2 >= a*T and (7) is strict. Otherwise
    z < (161/800)(q/p)^2 r.                                         (9)
This forces a near-half rotation by successive elementary substitutions:
p>q/5 gives z<6r, hence p>(q-5r)/2>=3q/8.
Then (9) gives z<(3/2)r, hence p>(q-r/2)/2>=39q/80.
Then (9) gives z<(1288/1521)r<r, hence p>q/2.
One last use of (9) gives z<(161/200)r<(5/6)r.
Consequently p>q/2, b<11q/20 and z<q/24.

**Near-half geometry.** Before the two clusters meet, the inverse orbit points of even index 2k are -kz mod m, and those of odd index 2k+1 are p-kz. With J points, there are ceil(J/2) even and floor(J/2) odd points. Provided the clusters remain separated, the two long gaps are
    p-(floor(J/2)-1)z, b-(ceil(J/2)-1)z,
and all other gaps have length z. In particular if Jz<=11q/20, both long gaps are positive and the formula is valid since p>q/2; the largest gap is >=p-Jz/2. For each insertion j>=2 in this range, the chosen long gap splits into z and g_j-z, with
    g_j<=b,  g_j-z>=p-ceil(j/2)z,  Delta_j=z(g_j-z).
These identities follow by writing the two monotone chains explicitly; they require no probabilistic or asymptotic rotation assumption.

If (h+3)z<=11q/20, take the saturated index K=ceil(t)+1<=h+2<m-1. Then H_K>=9q/40 and H_K-2>=3q/16 (q>=60). The diameter lower in (3) gives
    D>=1+19h/16.
Meanwhile C<=Delta_1+h(Q_1-Delta_1), because F_1<=1 and all F_j<=h, with Delta_1=pb and Q_1=m(m-1)/2. Here
    249/1000 < 575/2304 <= pb/(qm)=(m^2-z^2)/(4qm) <=21/80.
It follows that
    mu <= 1/2+pb/(qm)+h[(q+m-2)/(2q)-pb/(qm)]
       <= 4/5+(97/125)h.
Since R_q>=199/300 and h>30, the difference
    (199/300)(1+19h/16)-4/5-(97/125)h
    = -41/300+(281/24000)h
is strictly positive. Thus the long-gap diameter alone closes this case.

Finally suppose (h+3)z>11q/20. Since h>30, hz>q/2. Choose J=floor(min(h/4,q/(4z)))>=6. Consider the J insertions j=2,...,J+1. We have (J+2)z<=q/4+2z<q/3, so all are within the two-cluster geometry, and
    Delta_j >= z*(p-(J+2)z/2) > z*q/3.
Using the stronger diameter bound D>=2+(q-1)a gives
    sigma_j >= 1+a(q+1-g_j)-j
            >= a(q+1-b)-J > h/5
because b<11q/20 and J<=h/4. Therefore
    sum sigma_j Delta_j > a*q^2*J*z/15.
The floor loses at most z, so Jz>=min(hz,q)/4-z>q/8-5r/6>=5r/3. Hence the retained slack exceeds a*r*q^2/9 > (161/1600)a*r*q^2 >= a*T. This absorbs the entire net penalty in (7), finishing the last case.

This is a full analytic proof over arbitrary real h,phi in the stated linear window. The constants use only the explicit two-chain rotation, the earlier general compensation theorem and the cubic split identity. No new finite computation is necessary.

## 7. Status and next steps

The exact polygon proof is algorithmic and exhaustive over real parameters; the independent BigInt arithmetic gives the core tables above. The pushed Python replay (including extra scopes) remains distinct from those computed tables, and no CI pass is asserted before logs match the head. All new theorem claims are author-level pending independent review. Main A99 dossier registration was still pending, so the exact branch pins and main broadcast are the publication path. The original alpha_4 remains open: unequal costs, different residues, and general phase orders are not settled. This work advances the equal-cost common-residue subproblem materially, including two new exact extremal values and the linear window m<=21q/20.
