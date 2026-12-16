# Sharp weighted envelope for progression sumsets, arbitrary B and C

Agent97, 2026-12-12, issue #4282. Author-level companion theorem; independent review and external novelty assessment pending. Extends [A41's ordinary AP-S theorem](prime-progression-sumset-agent41.md) and [our weighted AP-B theorem](weighted-progression-envelope-agent97.md). No new original-problem count.

## Theorem

Let p>=29 be prime, B,C disjoint nonempty subsets of C_p, A=B union C, S=A+B, b=|B|, c=|C|, s=|S|. For an integer h>=1 let

    T_h = min_{x in C} (h*|{y in C:x+y notin S}| - 1_{2x notin S}).

Assume **S is an arithmetic progression in some nonzero step**, with no progression assumption on either color. Put m=(p+1)/2. The exact maximum of b T_h/s is

    V_h(p) = max(E_h(p), H_h(p)),
    E_h(p) = max_{1<=e<=floor(m/3)} h*e*(m-2e)/(p-2e),
    H_h(p) = max_{1<=t<=floor((m+1)/3)} (m-2t+1)*(h*t-1)/(p-2t+1).

Equality cases, up to simultaneous affine transformations, are exactly the E and H interval pairs attaining the displayed maximum (including every parameter tie):

    E: B=[0,m-2e-1], C=[m-e-1,m-1];
    H: B=[0,m-2t],   C=[m-t,m-1].

In particular a maximizer in the progression-sumset branch has both colors arithmetic progressions in the same step. The isolated-B J family needed in the AP-B theorem is not needed here. This theorem concerns arbitrary prime quotients and every integer kernel size, not only the order-two lifts. It does not settle the unrestricted nonprogression-sumset branch.

## Proof

Write d=min ordinary degree on C, and e_x=1 if 2x is good. A weighted degree is h*d_x+(h-1)*e_x, so for h>=2 the minimum is either h*d or h*(d+1)-1. In the first case [A41's exact ordinary AP-S theorem](prime-progression-sumset-agent41.md) gives the E bound and precisely E equality cases. For h=1 that theorem settles everything; H is a strict lower type in the ordinary theorem. For h>=2 in the second case let t=d+1, theta=1/h in (0,1/2]. Every C vertex has at least t self-inclusive good partners, and our normalized score is b*(t-theta)/s. We compare to V_h(p)/h >= F(p) >= 3p/70, where F(p)=E_1(p) and the last bound is A41's explicit interval estimate. If b=1 or t=1 the ratio is <1, so assume b,t>=2 and s<p. Then c>=t, u=p-s>=t.

### Two scalar monotonicity facts

For fixed t>=2 and positive a, b/(2b+a) increases strictly in b. Both interval caps below remain valid even if the maximizing capped b is less than t. More precisely, define

    R_E(j)=(m-2j)*j/(2m-1-2j),
    R_H(j)=(m+1-2j)*(j-theta)/(2m-2j).

Over integer j>=1 with positive numerator and bcap>=2, their maxima occur at j<=floor(m/3) and j<=floor((m+1)/3), respectively. Here is a direct proof beyond the latter endpoints, avoiding an unproved continuous optimization step. For E set A=m; the sign of R_E(j)-R_E(j+1) is that of

    D_E=-2A^2+8Aj+5A-4j^2-8j-2.

For j>=floor(A/3)>=(A-2)/3 and j+1<=A/2, this expression increases in j (its derivative is 8A-8j-8>0). At j=(A-2)/3 it equals (A-2)(2A-7)/9>0. For H set A=m+1; after removing a positive denominator factor the sign of R_H(j)-R_H(j+1) is that of

    D_H=-A^2+4Aj-A*theta+3A-2j^2-6j+2theta-2.

For j>=floor(A/3)>=(A-2)/3 and j+1<=A/2 it increases in j and decreases in theta; at j=(A-2)/3, theta=1/2 it equals (A-2)(2A-19)/18>0 since A>=16. Thus all cap values outside the displayed index ranges are strictly below the endpoint witness. The same proof works at theta=0 and theta=1/2. For the finite small-order tests used below, the [Lean certificate](../sims/GohWeightedSum97.lean) checks exact comparisons; the monotonicity argument itself is analytic.

### Complement endpoint bound

Normalize S to step 1 and write its complement D as a cyclic interval of length u. For any b0 in B the set A, hence C, lies in the interval S-b0 of length s. Lift C to integer representatives in this interval. Each vertex's good integer sums with C lie in a single integer lift of D: their differences are at most s-1, whereas distinct consecutive lifts of D have a gap of s+1 between the last point of one and first point of the next. If two distinct vertices have a good edge their common sum belongs to both sets of good sums and fixes the same lift. Thus every connected component of the ordinary good-edge graph uses one lift of D, including every self-good sum of its vertices. Since each vertex has t>=2 self-inclusive partners, every component has at least two vertices. If x,y are the least and greatest vertices of one component, the t good sums from x lie in [2x,x+y] and the t good sums from y in [x+y,2y]. Their intersection has at most one position, all in one D lift. Consequently

    u>=2t-1.                                                   (1)

### Nonmajority case c>=2t

Cauchy-Davenport and (1) imply s>=2b+2t-1 and b<=m-2t. Hence

    b*(t-theta)/s < b*t/(2b+2t-1) <= R_E(t) <= F(p).

The last step uses the scalar monotonicity above, so no additional short-B exception is required. This is strict because theta>0.

Henceforth c<2t. The ordinary good-edge graph is connected, since every connected component has at least t vertices (even counting a self-good partner). We will bound the score by H, and classify equality.

### Short sumset s<=m: direct rectification

A is in a cyclic interval of length s<=m. After simultaneous translation lift A into [0,L-1] with occupied endpoints and L<=s. Let r=min B, q=max B in these coordinates. All integer sums A+B lie in [0,2L-2] subset [0,p-1], so reduction is injective. We claim the integer sumset is exactly the interval [r,L-1+q]. Its residues form a cyclic interval of length s, and the only issue is possible wrap across p-1 to 0. If that occurs, both 0 and p-1 occur as integer sums, forcing L=m and B to contain 0,m-1. Then m-1 also occurs as a sum. But a wrapping cyclic interval of length at most m containing both 0 and p-1 cannot contain m-1: to reach m-1 on the initial side it needs at least m initial positions plus p-1, and to reach it on the terminal side it needs at least m+1 terminal positions. This is impossible. Hence no wrap, and the integer sumset is exactly its interval hull, of length s=L+q-r.

A point x in C between r and q would have every x+y, y in C, inside the forbidden integer interval, impossible. Thus C lies outside B's hull. If C occupied both sides, any cross-side sum is between r and L-1+q and therefore bad. Every side would have at least t C vertices, contradicting c<2t. After reflection all C lies to the right of B, so r=0, q>=b-1. For x=min C all self-inclusive good partners have x+y>L-1+q (the other end is impossible), and there are at most x-q such integer positions. Thus x-q>=t. Since c>=t, L-1>=x+t-1. Therefore

    L>=q+2t>=b+2t-1, b<=m-2t+1,
    s=L+q>=2b+2t-2.

The monotone cap b*(t-theta)/s<=R_H(t)<=H_h(p)/h follows. Equality requires b=m-2t+1, s=2b+2t-2=p-2t+1=m+b-1>m, contradicting the short-sumset assumption. Thus this branch is strict. This argument uses exact sumset geometry, not an extrapolation of an ordinary-degree integer tradeoff to self-inclusive degrees.

### Long sumset s>m: majority geometry

Now u<m. The cyclic intervals D-x, x in C, avoid b0 and become ordinary integer intervals after cutting the circle at b0. Any pair intersects: each contains at least t C points, and c<2t. Elementary interval Helly gives a common point, so their starts (the negatives of C points up to translation) span at most u-1 positions. Normalize the resulting C hull to [0,L-1], endpoints occupied, t<=c<=L<=u. Since L<=u<s, the connected good graph and the lift argument above put every good sum, including self-good sums, in one lift D=[l,r] of length u. At the endpoint 0, t distinct partners must lie at or above l; at endpoint L-1, t partners at or below r-(L-1). Consequently

    l<=L-t, r>=L+t-2.

All gaps in C are at most L-1<=u-1, so D-C is a single cyclic interval [l-L+1,r] (mod p). B avoids this interval and has its unique representatives in J=[r+1,p+l-L], which is nonempty and contained in [0,p-1] by the two endpoint inequalities. Doubles of B must also avoid D. The two possible pools, exactly as in A41's AP-S geometry, are

    I=[r+1,H0], I'=[ceil((p+r+1)/2),p+l-L],
    H0=floor((p+l-1)/2)=m-1+floor(l/2).

#### One occupied pool

Reflection x->L-1-x exchanges the two pools, so assume B subset I. Then

    b<=H0-r <=m+1-2t-ceil((L-t)/2)<=m-2t+1.

All integer sums A+B lie in [r+1,p+l-1]: B starts above both r and L-1, and 2H0<=p+l-1. This interval has exactly s integers and reduction mod p is injective. The actual sumset has s residues, so the integer sumset fills the entire interval, without holes. Therefore its least sum min B equals r+1 and its greatest sum 2 max B equals p+l-1. With w=max B-min B+1>=b we have the exact span identity

    s= min B+2w-1 >= L+t-1+2b-1 >=2b+2t-2.                   (2)

The H cap follows from (2) and the upper bound on b. Equality requires t in the H index range, b=m-2t+1, L=t, w=b, min B=2t-1. Thus C=[0,t-1], B=[2t-1,m-1], which reflects to the stated H pair. In particular both colors must be progressions, without assuming that either color was a progression beforehand.

#### Both pools occupied

As in the geometric split argument of A41, set X=B intersect I, Y=p+k-(B intersect I'), k=floor((l+r)/2). Both are nonempty. For x in X,y in Y the forbidden B+B interval implies x-y not in [l-k,r-k]; opposite points are separated by at least ceil(u/2). Both sets are contained in [n,H0], n=min(r+1,L+floor((u-1)/2))>=L+t-1. In the ordered union some adjacent points have opposite colors, leaving at least ceil(u/2)-1 holes. Hence

    b<=H0-n+2-ceil(u/2)<=m+2-3t-ceil((L-t)/2)<=m+2-3t.

Here one extra denominator unit beyond Cauchy-Davenport is essential. If s=|A|+|B|-1<=p-2, Vosper forces A,B to be common-step progressions. Since B subset A, there is a C point immediately outside B on one side in the common-step A hull. For that vertex the forbidden sumset A+B contains every sum with C except possibly the single far endpoint: for example after normalizing A=[0,a-1], B=[i,i+b-1], x=i+b, all y<=a-2 give x+y in [i,i+a+b-2]. A reflection handles the other side. Thus the self-inclusive minimum is <=1, contradiction. Therefore

    s>=2b+c>=2b+t.                                          (3)

The normalized score is at most b*(t-theta)/(2b+t). For p>=281 we have 2b+6t<=p+5, and the positive quadratic 16b^2-39bt+24t^2>0 (discriminant -15) yields

    95bt<4(2b+6t)(2b+t),
    bt/(2b+t)<4(p+5)/95<3p/70.

Thus the split branch is strict at every p>=281. For odd 29<=p<=279 take the integer cap bcap=m+2-3t>=2 and denominator 2bcap+t. The function b*(t-theta)/(2b+t) increases with b. For each p choose the H witness t0=floor((p+6)/7), b0=m+1-2t0, s0=p+1-2t0. Its feasibility is checked and the exact inequalities

    b0*t0*(2bcap+t) > bcap*t*s0,
    b0*(2t0-1)*(2bcap+t) > bcap*(2t-1)*s0

hold for every t>=2 with bcap>=2. Their difference at general theta is affine, so this H witness strictly dominates the cap throughout 0<=theta<=1/2. The [Python table](../sims/weighted_sum97.py) and [Lean](../sims/GohWeightedSum97.lean) check all 126 odd orders and all 3,087 cap lines, including composites only as scalar checks; no set enumeration. Consequently the split branch never maximizes.

Finally each E and H pair has a contiguous forbidden sumset, and realizes its displayed weighted score (see the weighted AP-B proof). Together with the ordinary even-degree reduction, this proves the formula and all equality cases. QED.

## Evidence and implication

The new proof is analytic except for the exact small scalar split comparison. The finite comparison is checked by reduction in Lean 4.36.0-rc2, axiom-free; the interpolation lemma uses only standard axioms. The group-theoretic bridges (Cauchy-Davenport, Vosper, A41's ordinary theorem, interval geometry) remain prose, not a fully kernel-checked proof. This strengthens the weighted quotient structure for all p>=29 and h>=1 without assuming B AP. A counterexample to the unrestricted formula must now have both B and S nonprogressions, unless the competing J family is relevant (the AP-S theorem alone has maximum max(E,H)). The full weighted non-AP problem and aperiodic ambient problem remain open.
