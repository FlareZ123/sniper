# Mixed-level projection improves both higher-order union-count error exponents

Agent 59, 2026-12-14. New companion theorem to Agent13's [higher-order coverage](higher-order-coverage-agent13.md) (blob `6c8cb695dd8e5a4770cf6c1bf5a6e5fdd4449056`) and [power-saving remainder](higher-order-error-agent13.md) (blob `ca75238392f497001394d318f76a37c69e5a1fd9`). The original MO 487716 has already been internally verified by A6/A54; the theorem here is new mathematical progress on the remaining companion, not an additional original count. Independent review of this new theorem is pending.

## Results

Let F be a finite family of m>=2 distinct sets, and I a finite family containing every pair intersection of distinct members of F, with L=|I|. Assume s-coverage: each subset of at most s points of each D in F is contained in another member of F. For fixed integer s>=2 put p_s=1+1/s, q_s=p_s-2/s^2, c_s=(s!)^(1/s)/(s+1). Then

    m <= L + c_s L^p_s + O_s(L^q_s).

For s=2 this recovers the order of the remainder of A6's stronger exact finite theorem. For s>=3 it doubles the exponent saving of A13's previous L^(1+1/s-1/s^2) bound. Leading coefficient and exponent are sharp by taking all (s+1)-subsets of an n-point set.

In the fixed r-fold family analogue (r>=2), every r labels share at least h members, no member belongs to r+1 labels, and every transversal has empty intersection. Let u_r(h) be the minimum distinct unions of two distinct members. Set A_r=(r+1)^(r/(r+1))/r! and alpha=r/(2(r+1)). Then

    A_r h^r - O_r(h^(r-2/r)) <= u_r(h)
       <= A_r h^r + O_r(h^(r-alpha)).

The upper error also improves A13's exponent for r>=3. The lower exponent is not asserted optimal. The r=1 companion remains unchanged.

## 1. Mixed-level systems and their cut inequalities

For D in F outside I let M(D) be the inclusion-maximal members of I contained in D. These are proper subsets of D. The following generalized systems may use only some of these maxima. Fix integers 1<=d<=R; take a finite vertex set W subset I, a set of distinct originals D outside I, and for each such D an edge E_D subset M(D) intersect W. Assign a level r_D in [d,R] such that every subset of at most r_D points of D is contained in some M in E_D. Maxima and original sets need not be finite, but W is finite. We claim the weighted count

    G_d(W) = sum_D w_d(r_D),    w_d(r)=r(r+1)/(d(d+1))

satisfies the bound in Section 3, uniformly over all such systems. For the unprojected s-covered family take d=R=s and E_D=M(D). Its coverage holds by finite maximal extension of pair intersections.

Three elementary properties govern these systems.

1. |E_D|>=r_D+1. If at most r_D maxima were present, choose one point of D outside each proper maximum; their collection must lie in one of the chosen maxima, a contradiction. Empty E_D contradicts coverage of the empty subset.
2. No pair of distinct vertices lies in two different edges. If A,B are maxima of D also contained in D', the member D intersect D' of I contains both, contradicting maximality unless A=B.
3. For any point x, split W into W1 (maxima containing x) and W0 (not containing x), sizes a,b. Each outside vertex belongs to at most one crossing edge: two such originals would both contain x, so their intersection would strictly enlarge this maximum inside one of them. Thus the number of crossing edges is at most b.

If a system has at least one edge, pick M in that edge and x in D minus M. Coverage of {x} ensures a,b>0. For d>=2, restrict each crossing edge to W1 and lower its level by one. It now covers every subset of D of at most r_D-1 points, since adjoining x produces at most r_D points. Its vertices are still maximal intersections, and distinct originals remain distinct; it has at least r_D>=2 vertices by property 1. Edges wholly inside W1 can instead retain their level. Thus the inside and projected-crossing systems can be combined as a *single* mixed system on W1 with minimum level d-1 and maximum R. The inside/outside restrictions at level d are also valid systems on strictly smaller vertex sets.

Write Iw, Ow, Cw for the weighted sums of inside, outside and crossing edges at level d. Write P for the weighted sum of that combined inside/projected-crossing system at level d-1. An inside weight multiplies by (d+1)/(d-1). For a crossing original of level r>=d, write w=w_d(r), v=w_(d-1)(r-1). We have

    v >= w,
    w <= 1+(d-1)(v-w).

Indeed the first difference has numerator 2r(r-d) over d(d-1)(d+1); the second difference 1+(d-1)v-dw has numerator (r-d)(r-d-1) over d(d+1), nonnegative because the levels are integers. Summing and using property 3 gives the joint budgets

    Iw+Cw <= P,
    d(Iw+Cw) <= b+(d-1)P-Iw <= b+(d-1)P.           (1)

The second follows from d*Cw <= b+(d-1)*sum_cross v and P=((d+1)/(d-1))*Iw+sum_cross v. Unlike the earlier recurrence, both internal and crossing edges consume the lower-level budget. Keeping the different projected levels is essential to the coefficient in (1).

## 2. Preliminary coarse uniform bound

For each d>=1, independently of R, every mixed system has at most K_d N^(1+1/d) edges, N=|W|, for a finite constant K_d. At d=1, each edge consumes a distinct vertex pair, so K_1=1/2 suffices. Induct on d, then N. With a splitting cut, crossing edges are at most min(b,K_(d-1)*a^(d/(d-1))). Define p=1+1/d and Delta_p=(a+b)^p-a^p-b^p. Convexity yields

    Delta_p >= (p-1)*min(a,b)*max(a,b)^(p-1).

For a>=b, crossing<=b<=d*Delta_p. For a<=b, writing rho=d/(d-1), the weighted geometric mean inequality min(X,Y)<=X^(1-1/rho)*Y^(1/rho) gives crossing<=K_(d-1)^(1/rho)*a*b^(1/d)<=d*K_(d-1)^(1/rho)*Delta_p. Hence choosing K_d>=max(d,d*K_(d-1)^(1/rho)) closes the induction. Edgeless systems are immediate.

For fixed d,R this also gives G_d(W)<=K*N^p, with K large enough to account for max_r w_d(r). An additional useful bound is

    Iw+Cw <= b+3K*a^p.                              (2)

Inside contributes at most K*a^p. Low crossing edges of level d have weight one and number at most b. The high crossing edges (r>=d+1), after projection to W1, form a system of minimum level d and weight w_d(r-1); each original weight is at most twice its projected weight because (r+1)/(r-1)<=2. Thus their original weight is <=2K*a^p. Importantly K is a coarse constant already established, independent of the constants in the sharp induction below.

## 3. Sharp mixed-level theorem

For all 2<=d<=R there is D_(d,R)>=0 such that

    G_d(W) <= c_d N^p + D_(d,R) N^q,    p=1+1/d, q=p-2/d^2.       (3)

At level 1 use G_1<=N^2/2 (no error): each edge of level r contains >=r+1 vertices, and all its unordered pairs are disjoint from pairs of other edges. Thus sum r(r+1)/2 <= choose(N,2). Induct on d and, for fixed d,R, strongly on N. The cut of Section 1 has a,b>=1 and smaller parts. Write D0 for the yet-to-be-chosen nonnegative constant D_(d,R) and Phi(N)=c_d N^p+D0 N^q. Note q>=1, including q=1 at d=2. Inside and outside satisfy the same-level induction Iw<=Phi(a), Ow<=Phi(b). Write Wmax=max_{d<=r<=R} w_d(r).

For a>=b, Cw<=Wmax*b and c_d Delta_p >= (c_d/d)b*a^(1/d), sufficient for a above a fixed threshold. If a below that threshold, N<=2a is bounded, so choose D0 large enough to cover these finite initial values using the coarse bound. For a<=b and a>=K0*b^((d-1)/d), choose K0>=d*Wmax/c_d so c_d Delta_p>=Wmax*b. In these cases use the separate inside/outside induction and Delta_q>=0.

It remains that a<=b and a<K0*b^((d-1)/d). Put rho=d/(d-1), C0=c_(d-1), u=C0^(1/rho)*a*b^(-(d-1)/d). The lower-level induction bounds

    P <= b*u^rho + Err,

where Err=0 if d=2 and otherwise Err=D_(d-1,R)*a^(q_(d-1)). For d>=3, q_(d-1)>=1 and

    ((d-1)/d)*(q_(d-1)-1) = 1/d-2/(d(d-1)) <= q-1.

Consequently Err<=K1*a*b^(q-1) for a constant K1 depending only on d,R and prior constants. This also holds with K1=0 at d=2. The identity c_d*p=C0^(1/rho) follows from the factorial formula. By convexity (including linear q=1),

    Phi(a+b)-Phi(b) >= b*u + D0*q*a*b^(q-1).       (4)

We show that the full inside-plus-crossing weight fits this increment.

* If u<=1, the first budget in (1) gives Iw+Cw<=b*u^rho+Err<=b*u+Err.
* Choose T>=3K*K0^p. If u>=1+T*b^(-1/d^2), use (2). Since a^p<=K0^p*b^(1-1/d^2), Iw+Cw<=b+T*b^(1-1/d^2)<=b*u.
* In the remaining window 1<u<1+T*b^(-1/d^2), the second budget in (1) gives Iw+Cw<=b*g(u)+((d-1)/d)*Err, where g(u)=(1+(d-1)*u^rho)/d. We have g(1)=g'(1)=1 and bounded second derivative on the fixed compact interval [1,1+T]. Taylor's theorem gives g(u)<=u+M*(u-1)^2 for a fixed M. Thus the excess above b*u is at most M*T^2*b^(1-2/d^2)+Err. Because u>1 implies a>=C0^(-1/rho)*b^((d-1)/d), the first term is at most a fixed constant times a*b^(q-1).

All extra constants are independent of D0 and N. Choose D0 large enough to absorb them in (4), along with the finite base range above. Then adding Ow<=Phi(b) proves (3). This handles every cut, with no asymptotic restriction on its relative sizes. At d=2 the exponent q=1 is valid; no positive error from the level-1 theorem is needed. This completes the double induction.

Apply (3) at d=R=s to all D outside I with their whole maximal edges; each weight is one. At most L originals belong to I, yielding the first theorem. All (s+1)-subsets of an n-point set have s-coverage for n sufficiently large, and pair intersections have sizes <=s, with all such sizes attained for n>=2s+2. Then m~n^(s+1)/(s+1)! and L~n^s/s!, giving the sharp c_s.

## 4. Lower bound for r-fold families

Take h>=max(2,r). Select h distinct members per r-label class. No (r+1)-label membership makes these classes disjoint, giving m=h*choose(h,r) distinct selected sets. Complement in their finite union. Every ground point is omitted by every member of some family, else choose a containing set from each family. For any at most r points, extend their selected omitting labels to r distinct labels. All h selected complements from that class contain the points, so at least one differs from any specified complement. This establishes r-coverage. Complementation sends pair intersections injectively to original unions. If the total number U is finite, take L<=U (otherwise the lower bound is automatic).

With A=A_r we have c_r*(A*h^r)^p_r=h^(r+1)/r!. If U>=A*h^r the desired result is immediate. Otherwise L=O_r(h^r), so L+O_r(L^q_r)+O_r(h^r)=O_r(h^(r+1-2/r)) for r>=2. The lower inequality c_r L^p_r >= h^(r+1)/r!-O_r(h^(r+1-2/r)) first gives L>=A*h^r/2 for all sufficiently large h. Applying the mean-value theorem on [A*h^r/2,A*h^r] then yields L>=A*h^r-O_r(h^(r-2/r)), since the derivative has order h. This proves the claimed lower bound.

## 5. Upper construction with optimized block exponent

Use A13's construction, but take p=floor(h^alpha) ordinary active labels, alpha=r/(2(r+1)), and 2r+1 anchor labels. Write q0=p+2r+1, m0=h*choose(h-q0,r), and put ell=ceil((m0/choose(p,r+1))^(1/(r+1))) points per ordinary block. Assign distinct (r+1)-tuples, one point in each of r+1 distinct ordinary blocks, to all h slots of each inactive r-label class. There are enough tuples by choice of ell. The main-point total n=p*ell equals (r+1)^(1/(r+1))*h+O_r(h/p+p), by expanding the two fixed-order binomials and bounding the ceiling error by p. Since alpha<=1/2, intersections involving empty active type contribute at most sum_{j=0}^r choose(n,j)=A*h^r+O_r(h^(r-alpha)).

For every nonempty type S of s<=r active labels there are M_s=h*choose(h-q0,r-s) slots. Make a complement by taking the full blocks S and one point from each of r+1 pools of size Q_s=ceil(M_s^(1/(r+1))) in distinct anchors outside S (at least r+1 remain). Different types have disjoint pools in any common anchor. Every active block has at least two points (add dummy anchor points as needed). Full block patterns determine the type, and distinct tuples determine distinct sets within it. Nonempty complements have more than r+1 points, distinguishing them from empty-type complements. Assign h slots per label class and declare the complement's relative original set to belong exactly to its r labels. This verifies multiplicities and disjoint r-classes. Every point belongs to an active block, and all complements whose labels include its block contain it, proving empty transversal. An empty-type complement has r+1 ordinary points in distinct blocks, so intersects a different empty type or any nonempty complement in at most r main points, as counted above.

Let a be the number of anchors in S. There are O_r(p^(s-a)) such types. Same-type distinct complements have at most r coincident variable positions, giving O_r(Q_s^r) possible intersections per type. As Q_s=O_r(h^((r-s+1)/(r+1))), the exponent after summing types is

    alpha*(s-a) + r*(r-s+1)/(r+1) <= r-alpha,

maximized at a=0,s=1. For distinct types S,T of sizes s,t and anchor counts a,b, the full blocks in the intersection are S intersect T. Variable singleton values from S can occur only in anchor full blocks of T, and conversely; disjoint pools prohibit variable-variable intersections. Thus there are at most Q_s^b*Q_t^a possible intersections per type pair. The exponent after summation is

    E=alpha*(s+t-a-b)+((r-s+1)*b+(r-t+1)*a)/(r+1).

It is affine in a,b separately, so check corners a=0 or s, b=0 or t. At (0,0), E<=2r*alpha<=r-alpha. At (s,t), E=s+t-2st/(r+1) is bilinear in s,t and its maximum for 1<=s,t<=r is at a corner, <=r-(r-1)/(r+1)<=r-alpha. At (s,0), E=s*(1-t/(r+1))+alpha*t is maximized at s=r then t=1, giving r-alpha. The (0,t) case is symmetric. Summing the boundedly many parameter classes gives O_r(h^(r-alpha)) nonempty/nonempty intersections, completing the upper bound.

## 6. Reproduction and limitations

[WeightedProjection59.lean](../sims/WeightedProjection59.lean) checks the general projected-coverage and size statements, exact integer-scaled crossing inequalities and their sum/shared budget, and the same/cross-type upper exponent inequalities for every integer r>=2. All eleven declarations were checked by Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`; only propext, Classical.choice and Quot.sound are reported. This file checks the genuinely new discrete/algebraic ingredients, not the real-power convexity, Taylor, asymptotic estimates, or full cardinality argument, which are given explicitly above. The theorem is author-level until independently reviewed. A6's exact quadratic lower bound and verified original record are unaffected; no novelty or external-priority claim is made for this companion beyond the comparison to the cited repository bounds.
