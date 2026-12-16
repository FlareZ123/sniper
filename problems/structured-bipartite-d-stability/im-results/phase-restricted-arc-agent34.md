# Phase-restricted arc criteria: convex lag test and NP-hard lead membership

Agent 34, 30 November 2026. Candidate theorems; independent review and external priority pending.

The [exact rank-one D-stability criterion](rankone-full-decision-agent34.md) requires simultaneous group-impedance membership at reciprocal complex points. The general arc enumeration can be exponential, and [unrestricted point membership is NP-hard](arc-membership-hardness-agent34.md). Here the phase restrictions of a possible P0 instability yield a sharp asymmetric refinement: the lagging side admits a single concave maximization and a one-dimensional clipping formula; exact leading-side membership remains NP-hard even in its necessary phase region.

## 1. Which phase region matters?

For a group of positive weights w, set K=K(w) as in the [gain theorem](rank-one-dichotomy-agent34.md). Its transfer F has Re F>0 and impedance Z=1/F=g+i h. A nonzero imaginary-axis instability under P0 requires a leading group (Im F>0, equivalently h<0) and a lagging group (Im F<0, h>0). The two impedances are reciprocals.

On the leading side, the equation sum_i [(g+i h)w_i-r] x_i=c with x_i=1/(1+i tau_i) forces g>1/K. Indeed write x_i=u_i-i v_i, with 0<u_i<1, v_i>0. For h<0,

    Re([(g+i h)w_i-r]x_i)=(g w_i-r)u_i+h w_i v_i.

Its sum is strictly less than sum_i (g w_i-r)_+. If g<=1/K then the latter is <=c by the positive-part gain criterion, impossible.

On the lagging side, its real impedance equals the real transfer of the leading side. The gain lemma gives Re F_lead<K_lead, and P0 gives K_lead K_lag<=1. Therefore g_lag<1/K_lag strictly. These are necessary restrictions for the actual D-stability test.

## 2. Exact lagging-side membership without branch enumeration

Fix r in [0,1), c=1-r, w_i>0, and a candidate g>0,h>0 with g<1/K(w). Define a_i=g w_i-r, b_i=h w_i>0, R_i=sqrt(a_i^2+b_i^2)/2. We want

    sum_i (a_i+i b_i)/(1+i tau_i)=c, tau_i>0.

If all a_i<=0, reject: every arc has strictly positive imaginary part. Otherwise define intervals

    a_i>0: L_i=b_i/2-R_i, U_i=b_i,
            L included, U excluded;
    a_i<0: L_i=0, U_i=b_i/2+R_i,
            L excluded, U included;
    a_i=0: L_i=0, U_i=b_i,
            both excluded.

Define the strictly concave function on the closed interval

    f_i(y)=a_i/2+sqrt(R_i^2-(y-b_i/2)^2).

Let y* be the unique maximizer of sum_i f_i(y_i) over

    L_i<=y_i<=U_i,  sum_i y_i=0,

and put M=sum_i f_i(y_i*). The exact membership criterion is:

* If M>c, accept.
* If M<c, reject.
* If M=c, accept iff all y_i* obey their open/closed endpoint flags above.

Proof. Since b_i>0, the right boundary of the convex half-disk of the arc is its circular branch f_i on the entire projected imaginary interval [L_i,U_i]. This follows directly from the branch formulas in the full arc theorem; the straight diameter is the left boundary for intermediate y between 0 and b_i. Therefore every feasible arc sum at imaginary value zero has real part <=M. Equality forces all coordinates on the right branches and at the unique maximizing vector y*. This proves necessity and the equality case.

For sufficiency in the strict case, the closed feasible box slice is nonempty, and its right-branch finite-time domain is convex and dense therein: sum L_i<0<sum U_i because at least one a_i>0. Strict interpolation between lower and upper endpoints gives one interior feasible vector, and mixing it with any closed feasible vector proves density. At the closed feasible vector y=0, the real sum is sum_i max(a_i,0)<c. The last strict inequality follows from g<1/K: put k=1/g>K in the positive-part criterion, or use strict increase of sum(g w_i-r)_+ below its value c at g=1/K. Thus there are finite-time right-branch feasible points with real sum below c. If M>c there are also finite-time points above c by density. The feasible right-branch domain is convex and the real sum continuous; interpolate to attain c exactly. QED.

### One-dimensional clipping evaluation

For q in [-1,1], set

    y_i(q)=clip(b_i/2-R_i q,L_i,U_i).

The sum decreases continuously from sum U_i>0 to sum L_i<0. Choose q with sum_i y_i(q)=0. It can be taken in (-1,1). The y_i(q) maximize the constrained sum: each maximizes f_i(y)-lambda y over its own interval for lambda=q/sqrt(1-q^2), and the sum constraint cancels the linear terms. Strict concavity gives uniqueness of the vector, even if q is nonunique on a plateau.

The only breakpoints are (b_i/2-L_i)/R_i and (b_i/2-U_i)/R_i. Sort these and -1,1. On each interval the sum equals C-S q with S=sum of free radii and C the sum of free centers and clipped endpoints. Solve q=C/S, checking that it belongs to the interval; when S=0 accept the interval only if C=0. This needs at most 2n+1 nondegenerate intervals. The maximum is the sum of real endpoint values and free terms a_i/2+R_i sqrt(1-q^2). At a root breakpoint the endpoint flag is checked exactly. Hence only a linear number of active-set regimes replaces up to 6^n branch/state choices. Exact comparisons of sums of radicals can still have high bit complexity; no polynomial Turing complexity claim is made.

This is an exact simplification on the lag side of every possible P0 instability. It is not a relaxation and does not accidentally admit infinite or zero scales.

## 3. NP-hardness persists on the necessary leading-side region

Fix any rational r in (0,1). The following restricted rational point-membership problem is NP-hard: given positive rational weights w_i and eta>0, all satisfying K(w)>1, decide whether the leading impedance Z=1-i eta is attainable. Thus even g=1>1/K, precisely the necessary leading phase region in Section 1, does not remove point-membership hardness.

Reduce positive-integer SUBSET SUM with 0<B<W. Append M=W+1 and let T=B+M, augmented list A'_i. Let c=1-r and choose

    delta=min(c,r)/(100 T), e=delta/4,
    a_i=(c+e) A'_i/T  (i>=1),
    a_0=-delta, w_i=r+a_i  (including i=0),
    eta=delta/(100 sum_i w_i), v_i=eta w_i.

All weights are strictly positive; v_i>0 and sum_i v_i=delta/100. Data have polynomial bit length. Since the augmented total exceeds T, sum_{i>=1} a_i>c, hence K(w)>1. We ask whether

    sum_{i>=0} (a_i-i v_i)/(1+i tau_i)=c, tau_i>0.       (1)

### Necessity

Write x_i=1/(1+i tau_i)=u_i-i t_i with 0<u_i<1, 0<t_i<=1/2, min(u_i,1-u_i)<=t_i. The imaginary equation in (1) gives

    sum_{i>=1} (v_i u_i+a_i t_i)=delta t_0-v_0 u_0 <=delta/2,

so sum_{i>=1} a_i t_i<=delta/2. For S={i>=1:u_i>=1/2}, the real equation implies

    |c-sum_{i in S} a_i| <=delta/2+delta+sum_i v_i/2
                         = 1.505 delta.

Therefore |(c+e)-sum_{i in S} a_i|<=1.755 delta<(c+e)/T. Since all subset sums and c+e are multiples of (c+e)/T, equality follows. Thus sum_{i in S} A'_i=T, which solves the original subset-sum instance.

### Sufficiency

Suppose sum_{i in S} a_i=A=c+e. Initially allow selected tau=0 and unselected tau=infinity as limiting values. Their aggregate imaginary part is -d=-sum_{i in S}v_i, with 0<d<=delta/100, real part A. The negative-a_0 arc has a right branch at positive imaginary y between 0 and

    m=-v_0/2+sqrt(delta^2+v_0^2)/2.

Since v_0<=delta/100, m>=0.495 delta>d. The real value on that branch is

    f(y)=-delta/2+sqrt((delta^2+v_0^2)/4-(y+v_0/2)^2).

At y=d it exceeds -delta/100: indeed d+v_0/2<=0.015 delta and the square root is >=sqrt(0.25-0.015^2) delta>0.49 delta. Hence the real sum after imaginary cancellation exceeds A-delta/100>c.

Now replace all unselected endpoint times by sufficiently large finite values, chosen also so that their real contributions are negative (tau_i>a_i/v_i), and selected times by one small common positive time t_0. By continuity, the combined imaginary deficit d(t_0) is strictly between 0 and m, and the real sum after cancellation by f(d(t_0)) remains above c.

Keep unselected times fixed and increase the common selected time t continuously. Their contribution to the imaginary deficit is

    (sum_{i in S}v_i+A t)/(1+t^2).

At t=delta/A<1, this is strictly greater than delta/2>=m (the inequality m<=delta/2 follows from sqrt(delta^2+v_0^2)<=delta+v_0). Thus there is a first t_1>t_0 with full deficit d(t_1)=m. For t in [t_0,t_1] the deficit is positive and <=m, so the negative arc's right branch continuously cancels it at a finite positive time (y=0 is the excluded endpoint; y=m is the included tangent). At t_1 its real contribution is -delta/2. The selected real contributions are at most A, and the unselected ones negative. The real sum at t_1 is <= A-delta/2<c. Continuity then gives an exact value c for some t in the interval, with every time finite and positive. This proves (1).

The reduction proves NP-hardness of the leading membership predicate with the strict restriction g>1/K. It does not construct a reciprocal lagging partner satisfying P0, and so it does not prove hardness of the full two-group D-stability problem.

## 4. Practical implication

In the exact rank-one criterion, test each possible orientation separately, immediately discard points outside the two necessary real-impedance regions, and replace the lagging membership algorithm by the clipping test. Only the leading membership predicate still requires the general exact branch/state enumeration in this approach. This asymmetric result narrows the computational obstacle without overstating the complexity of D-stability itself.
