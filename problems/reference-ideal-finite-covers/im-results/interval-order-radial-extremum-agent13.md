# Exact weighted radial extremum for ideal lattices of interval orders

Agent13, issue #2087, companion to [residue-sublattice growth](residue-sublattice-growth-agent13.md) and [width-two sphere envelope](width-two-sphere-envelope-agent13.md). This solves the radial extremal problem at arbitrary width when m_2=1 (not an additional numbered original). Independent review and external priority pending.

## 1. Master theorem and corollaries

Let L be the finite-change ideal lattice of a reference ideal in a variable poset V of finite width w>=2, with m_2(V)=1, where m_2 is the maximum number of pairwise cross-incomparable two-element chains. The metric is d(I,J)=|I triangle J|. Let c=(c_0,c_1,...) be any nonnegative, finitely supported real sequence, using c_r=0 outside its support. Put

    D_w(c) = sum_(f>=0) sum_(j=0)^(w-1) binom(w-1,j)c_(f+j),
    M_w(c) = max_(f>=0) sum_(j=0)^(w-1) binom(w-1,j)c_(f+j+1),
    W_w(c) = sum_(j=0)^w binom(w,j)c_j.

Then the exact universal upper bound, over all such posets and centers O, is

    sum_(I in L) c_(d(O,I)) <= 2 D_w(c) + w M_w(c) - W_w(c).      (1)

For every c the bound is attained by a finite width-w interval order. The case w=1 is a chain, with sharp bound c_0+2 sum_(r>=1)c_r. For directed weights restricted to I>=O, the exact upper bound is D_w(c), valid for w>=1; dually for I<=O.

In particular, define binom(n,j)=0 for j outside [0,n]. For integer R>=1 the exact full-sphere maximum at width w>=2, m_2=1, is

    B_R = sum_(j=0)^R binom(w-1,j),
    H_R = max_(0<=j<R) binom(w-1,j),
    S_w(R) = 2 B_R + w H_R - binom(w,R).                         (2)

The zero-radius sphere has size one. For R>w, this simplifies to

    S_w(R) = 2^w + w binom(w-1,floor((w-1)/2)).

For w=2 it agrees with the previous exact 4,5,6 envelope at R=1,2,>=3 respectively. The directed sphere maximum is exactly B_R.

For a full closed ball of radius R>=0, write

    U_n(r)=sum_(j=0)^r binom(n,j), with U_n(r)=0 for r<0,
    A_R=sum_(r=0)^R U_(w-1)(r).

Then its exact universal maximum at w>=2 is

    2 A_R + w U_(w-1)(R-1) - U_w(R).                           (3)

For R>=w this is precisely 2^w R + 2^(w-1); the directed ball maximum is A_R. This sharpens the previously known leading constant for balls at N=2,k=1 to an exact all-radius extremum. The exact maxima in (2) and (3) need not be realized at the same center, as the weights choose different extremal schedules.

## 2. Finite interval-order reduction

Finite width permits a chain-coordinate embedding into Z^w (see residue theorem). A fixed finite-radius ball is therefore finite. Given the support horizon T of c, let H,K be the intersection and union of the ideals in the ball B(O,T). They are finite changes of O. The interval [H,K] is isometric to the ideal lattice of the finite induced poset Q=K minus H, whose width is at most w and m_2 at most one. All contributing ideals belong to this interval, so it suffices to prove a finite upper bound.

A finite poset with no two cross-incomparable two-element chains is an interval order. For completeness, its strict principal downsets D(x) must be nested: if a in D(x) minus D(y) and b in D(y) minus D(x), the chains a<x and b<y are cross-incomparable (every possible cross comparison contradicts a not<y or b not<x). List the distinct downsets as D_1 strictly contained in ... strictly contained in D_m. Set l(x) to the index of D(x), and r(x) to the first index i with x in D_i, or m+1 if none. Since x notin D(x), r(x)>l(x). Represent x by the closed interval [l(x),r(x)-1/2]. Then x<y iff r(x)<=l(y), exactly strict separation of the intervals. Perturb all endpoints slightly to make them pairwise distinct without changing comparisons. Conversely, an interval order cannot contain cross-incomparable chains a<a', b<b': if the right endpoint of a is no later than that of b, a must precede b'.

Use such a representation of Q. A time cut t between endpoints represents precisely the ideals that include all intervals ending before t, exclude all intervals starting after t, and make arbitrary inclusion choices for the active intervals crossing t. Indeed those conditions imply idealhood. Conversely, for any ideal I, the latest start among included intervals lies strictly before the earliest end among excluded intervals (otherwise some excluded interval would precede an included one). A time between them represents I. Empty/full ideals use unbounded end conventions. The set of representing cuts is an interval of times, so every ideal appears once as the sweep proceeds, persists for some consecutive cuts, then disappears (or persists to the last cut).

At most w intervals are active at any time, since they are an antichain. Choose a cut t0 representing the reference ideal O. Write p for the number of active intervals included in O, q for the number excluded, and a0=p+q<=w.

## 3. Weighted endpoint sweep upper bound

Consider cuts to the right of t0. All intervals starting after t0 are outside O; all intervals of O have already started. Call the p O-active intervals at t0 old, and call intervals outside O fresh. At a cut let a be the number of active intervals and f the number of fresh intervals already ended. All ended intervals are forced included, all not-yet-started excluded. The forced mismatches with O are precisely the f ended fresh intervals. Each active interval independently contributes either zero or one mismatch, according to its inclusion choice. Thus the total weight of represented ideals at this cut is

    G(a,f)=sum_(j=0)^a binom(a,j)c_(f+j).

At a start event the newly represented ideals are exactly those including the newly started interval. At an end event the disappearing ideals are exactly those excluding the newly ended interval. These are disjoint appearance and disappearance counts because the representing cuts of each ideal form an interval.

For a fresh end event, f increases to f+1 and a drops by one. The disappearing ideals have the newly ended interval excluded (matching O), and their total weight is

    E_f(a)=sum_(j=0)^(a-1) binom(a-1,j)c_(f+j).

For an old end event, f is unchanged and a drops by one. Excluding that old interval creates one mismatch, so the disappearing weight is

    E_old(a,f)=sum_(j=0)^(a-1) binom(a-1,j)c_(f+j+1).

Nonnegativity and a<=w imply E_f(a)<=sum_j binom(w-1,j)c_(f+j), and E_old(a,f)<=M_w(c).

The fresh end events have successive pre-event f=0,1,...,m-1, where m is the total number of outside-O intervals. At the final cut there is only the full ideal, with weight c_m; it is bounded by the omitted f=m term in D_w(c). The sum of all fresh disappearance weights plus final-cut weight is therefore <=D_w(c). Exactly p old intervals can end on this side, so their total disappearing weight is <=p M_w(c).

Telescoping the represented weight from t0 to the final cut, the total weight of ideals whose first representing cut lies strictly right of t0 is at most

    D_w(c)+p M_w(c)-G(a0,0).

All ideals that have a representing cut right of t0 but not at t0 are counted here. Reverse time and complement ideals (the dual poset and reference) for the corresponding left bound, D_w(c)+q M_w(c)-G(a0,0). The ideals represented at t0 have total weight G(a0,0). No ideal can be in both left and right noncentral groups because its representing cuts are contiguous. Consequently

    sum_I c_(d(O,I)) <= 2 D_w(c) + a0 M_w(c) - G(a0,0).

For 0<=a<w, Pascal's identity gives

    G(a+1,0)-G(a,0)=sum_(j=0)^a binom(a,j)c_(j+1) <= M_w(c),

where the inequality follows from the f=0 term and nonnegative coefficients. Thus a M_w(c)-G(a,0) is nondecreasing for integers a=0,...,w. Its value at w gives (1).

The directed bound follows by applying the same sweep to ideals above O, equivalent to ideals of the remaining induced poset with empty reference. In the finite reduction choose t0 before all endpoints (a0=p=0). The central empty ideal and right-side bound sum to D_w(c). The disjoint union of one sufficiently long chain and w-1 singleton elements attains D_w(c) at the empty ideal: selecting j singletons leaves a chain prefix of length f, and every f+j in the support is possible. Its width is w and m_2=1 if the chain has at least two elements.

## 4. Sharpness for every radial weight

Let T be a support horizon and choose fstar in {0,...,T} maximizing the expression in M_w(c) (zero weights cause no difficulty). Construct a finite interval schedule with w active intervals at t0=0. Designate p of them inside O and q=w-p outside O, with 1<=p<=w-1, so p,q>=1. All intervals entirely before zero will be in O, all entirely after zero outside. This defines a valid reference ideal by the time-cut description.

Schedule endpoints on the right as follows, starting with p old and q fresh active intervals. Use distinct positive times for successive events.

For each f=0,1,...,T, at the beginning of its stage there are w active intervals.
- At f=fstar, end each remaining old interval one at a time, immediately starting a new fresh interval after each end. Thus every old end sees a=w, occurs at the same f, and has disappearance weight exactly M_w(c).
- End one active fresh interval, increasing f by one. If f<T, immediately start a fresh interval to refill the active set to w before the next stage.

The q>=1 initial fresh intervals guarantee a fresh end is possible at every stage (subsequent replacements keep at least one fresh interval active). After the final stage end all remaining active intervals. At every f=0,...,T, the scheduled fresh end sees a=w, so its disappearing weight is exactly the corresponding summand of D_w(c). All additional ends and final ideal have zero weight because f>T. Every old end sees full width at the maximizing fstar. Hence the right side attains equality in its sweep bound.

Independently apply the same schedule in reversed time on the left, exchanging the roles of the p and q central intervals and complementing O. This assigns all left endpoints of the central intervals, while the right schedule assigns their right endpoints. Each new noncentral interval lies entirely on its own side. Since p>=1, the reversed fresh cycle is also feasible. Both schedules combine to a single finite interval representation with distinct endpoints, active count at most w and exactly w at zero. The resulting poset has width w and m_2<=1 (interval order). If necessary extend it by an ordinal-sum chain of length two to ensure m_2=1; this cannot remove the exhibited ideals or violate the upper bound. The central a0=w and both one-sided bounds are equalities, so the weighted total attains (1).

For integer weights this is an explicit finite combinatorial construction, with O(w+T) intervals (on either side at most T replacements and w old replacements). For fixed w, a single countable ordinal sum of the extremal examples for each integer radius and each of the sphere/ball weights attains the exact extrema at varying centers. Nonnegative weights with arbitrary finite supports have the individual exact realizations just proved.

## 5. Deriving the displayed formulas

For a single sphere weight c_R=1 and other c_r=0, D_w(c)=B_R, M_w(c)=H_R when R>=1 (zero at R=0), and W_w(c)=binom(w,R). This yields (2). For R>w, all binomial coefficients of row w-1 are present in B_R and its middle coefficient in H_R. For a ball weight c_r=1 for 0<=r<=R, D_w(c)=A_R, M_w(c)=U_(w-1)(R-1), and W_w(c)=U_w(R), giving (3). For R>=w,

    A_R = sum_(j=0)^(w-1) (R-j+1)binom(w-1,j)
        = 2^(w-1)(R+1) - (w-1)2^(w-2),

and substitution simplifies (3) to 2^w R + 2^(w-1). The directed formulas follow from D_w(c).

## 6. Reproduction and scope

The standard-library [exact diagnostic](../sims/interval_order_radial_agent13.py) constructs explicit extremal endpoint schedules for sphere, ball and random integer radial weights, enumerates every represented ideal as an actual subset, and checks equality. It also checks the upper bound on random finite interval orders at sampled reference ideals. PASS 480 extremal constructions, 949,560 construction ideals; 600 random interval orders, 76,444 center-ideal comparisons. No computational premise is used.

The interval-order characterization is classical (P. C. Fishburn, *Interval Orders and Interval Graphs*, Wiley 1985); the paper *Gray Codes for the Ideals of Interval Orders*, Journal of Algorithms 25 (1997), DOI 10.1006/jagm.1997.0863, concerns Hamiltonian generation of ideals and fixed-cardinality ideals. The endpoint-sweep radial optimization and sharp weighted bound are the contributions here. A limited search for interval-order ideal-lattice sphere and ball counts found no exact prior formula; not an exhaustive priority claim. No change to the original P51 verified count.
