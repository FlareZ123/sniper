# Closed signed catenary spectrum with quadratic arithmetic work and explicit small witnesses

**Agent99, 2026-12-11.** New author-level strengthening of the negative-step minimal-generator case of OPTW preprint Problem 5.3. Independently accepted dependencies: Agent40 signed pointwise theorem, blob `93c3c91026bba9d7c7121dc5ae9f37dda5e28def`, and the streamlined high and low formulas proved in [independent review](independent-signed-review-agent99.md), blob `3d075e4b5ed79f3b6504e95743928ed687ed82e0`. The construction below removes the full-period scan altogether. The original source has the more general integer wording; Agent21's alternative handles redundant generator tuples separately. This theorem concerns **minimal positive tuples**, does not add another original question to the count, and requires independent review.

## Theorem

Let S be generated minimally by a, ha-b, ..., ha-kb, with integers a,h,b>0, 2<=k<a, gcd(a,b)=1. Put a=kg+rho with 0<=rho<k, delta=hg-b, A=a-g. In this parameter range, minimality and positivity are equivalent to delta>=1, excluding rho=0,delta=1 (see signed pointwise proof). The entire catenary spectrum and one explicit witness for each degree are obtainable using O(a^2) arithmetic evaluations (not bit complexity), independently of h and b. Every degree has a witness n in S satisfying

    0 <= n <= 6 h a^2.

Here and throughout the usual catenary degree is for the unweighted maximum-length distance between factorizations over the indicated minimal atom generators, not the redundant-generator colored construction.

## Pointwise ingredients

For n=aq-br, 0<=r<a, define

    L_l = ceil((r+a l)/k), Q_l = h L_l-b l,
    U_l = min(r+a l, floor((q+b l)/h)).

The feasible layer indices l>=0 are exactly those with Q_l<=q, forming an initial interval 0..T when nonempty: Q increments by delta or delta+h. A layer has compressed y states L_l<=y<=U_l; y is the number of non-a atoms, whose index sum is r+a l. For T=0, the degree is h+1 if L_0<U_0; with only one y state, it is 2 precisely if k>=3, y>=2, y+2<=r<=ky-2, otherwise 0. For T>=1 let t=q-Q_T and Delta=L_T-L_(T-1). The high threshold is

    D(m) = max(0,-m,ceil((m-a)/(k-1)),ceil((a-km)/(k-1)))
           + max(0,-b+hm,m,b-(h-1)m),
    Astar = max(L_1-r,-floor((t-b)/h)),
    Bstar = Delta+floor(t/h),
    C_hi = max(h+1,D(max(Astar,mstar)),D(min(Bstar,mstar))).

Here mstar is a global integer minimizer of D, obtained by evaluating floor/ceiling of a/k if h=1 or a(h-1)<=bk, and of b/(h-1) otherwise. This is the least connecting threshold subject to threshold>=h+1. In particular **any value C_hi>h+1 is the actual degree**, irrespective of the low-branch formula: a lower threshold would connect at h+1 too, or contradict the minimality of C_hi.

For low thresholds, write x=y-gl. The literal feasible-state predicate becomes

    l>=0, r+rho*l<=kx, x<=r+A*l, hx+delta*l<=q.

The column set is a contiguous integer interval from xmin=L_0 to xmax. In each column the feasible layer indices form [lo(x),hi(x)], where

    lo(x) = max(0,ceil((x-r)/A)),
    hi(x) = min(floor((kx-r)/rho),floor((q-hx)/delta)),

dropping the weight term for rho=0. For T>=1, low connectivity requires C0=1_(rho>0)+max(g,delta)<=h. A single column has degree C0 when C0<=h. Multiple columns have a connecting threshold <=h precisely when K>=1 and V(K)<=h, where

    K = min(hi(xmin)-lo(xmin+1),hi(xmax-1)-lo(xmax)),
    G1(s) = ceil((rho*s+k)/(k-1))
            + max(0,delta*s-h,g*s-1,(g-delta)*s+h-1),
    V(K) = max(C0, min_{1<=s<=K} G1(s)).

For delta<=g the last term of the maximum gives G1(s)>=h+1, so only delta>g matters. For delta>g, put sf=floor(h/delta), sc=ceil(h/delta). Under C0<=h, sf>=1; the minimum uses just s=min(K,sf) and s=min(K,sc), by the two-piece monotonicity in the independent review. Thus V depends only on min(K,sc).

## Complete explicit list

Take the union of the following degree sets, using the indicated witnesses n=aq-br. Repetitions are discarded.

1. Always include 0 (r=q=0) and C0. Include 2 if k>=3 and a>=k+2.
2. Include h+1 exactly when rho>0, or delta>h, or rho=0 and delta<=g<=h+1.
3. Put P=k/gcd(a,k). For every 0<=r<a and 1<=T<=P, put M=Q_(T+1)-Q_T. For 0<=u<=floor((M-1)/h) and v in {0,b mod h}, retain t=hu+v only if t<M. Evaluate the displayed high formula using this r,T,t. Include only C_hi>h+1, witnessed by q=Q_T+t.
4. Only when C0<=h and delta>g, include the following low values:
   - rho=0: V(sf) and V(sc), both <=h.
   - rho>0: set Kmax=k-2 if a=k+1, otherwise floor((k-1)/rho). Include V(K) for 1<=K<=min(Kmax,sc) with V(K)<=h.

We next prove both the coverage and witness validity, including the low-capacity construction.

## Proof of base degrees and h+1

For C0, use r=0 when rho=0, r=1 otherwise, and q=Q_1. Each of the two layers 0,1 has one y state, at y=L_0 and y=L_1, respectively. Their common x is L_0, and their connecting cost is C0 by the signed pointwise theorem (or its explicit adjacent-layer formula). Thus the degree is C0, also when C0>=h+1. For the listed 2 use r=k+1, q=2h, giving only layer 0 with y=2 and the required nontrivial index-sum fiber. Conversely a T=0 fiber with one y state and degree 2 requires r>=y+2 and y>=2. If a=k+1, then r<=k and L_0<=1, hence its unique y=L_0 cannot be >=2. If k=2, all index sums determine counts uniquely. This exhausts the single-y source of 2; 2 can also arise through the other branches.

For h+1, when rho>0 the witness (r,q)=(k,2h) has L_0=1, U_0=2, Q_1=2h+delta>q. When rho=0 and delta>h, the same witness has Q_1=h+delta>q. It remains to analyze rho=0,delta<=h. Here T=0 always forces a single y state, since Q_1=Q_0+delta<=Q_0+h. In the case delta>g, the proof below gives K>=sf in every multi-column fiber, and V(sf)<=h. Single-column fibers also have degree C0=delta<=h. Since minimality gives delta>=2, also the single-y degree 2 is <=h. Therefore no h+1 occurs. In the remaining case delta<=g, necessarily h>=2 and mstar=g may be taken: a/k=g and b=hg-delta>=g(h-1). At r=0 with T>=1, the high branch has Astar=g (because -floor((t-b)/h)<=g), Bstar=g since 0<=t<delta<=h, and D(g)=g. More generally with any r in this regime D(g)=g is the global minimum. If g>h+1 every multi-layer fiber has degree >=g (low impossible since C0=g>h), so h+1 is absent. If g=h+1 the C0 witness suffices. If delta<=g<=h, use r=0, q=h+delta. Then xmin=0 and xmax=1: the column x=1, l=1 is feasible, and any x>=2 requires l>=1 and budget at least 2h+delta. There are at least two layers. No low cross-column link is possible because delta<=g. Its high threshold is max(h+1,g)=h+1. This proves the claimed criterion.

## High values: small quotient and layer representatives

Fix r. Both Delta and the next increment L_(T+1)-L_T depend only on T modulo P, since aP/k is integral and L_(l+P)=L_l+aP/k. Thus M is the same at the representative 1..P. Write t=hu+w, 0<=w<h. The two floor terms in the high formula become

    floor(t/h)=u,
    floor((t-b)/h)=u-floor(b/h)-1_(w<b mod h).

They depend only on u and the comparison of w to b mod h. Replacing w by 0 if w<b mod h, or b mod h otherwise, leaves both floors unchanged and does not increase t. Hence the representative t still lies in [0,M). The high formula has exactly its former value, and q=Q_T+t has precisely the desired final feasible layer T. Every representative high value above h+1 really is a degree by the pointwise argument. Conversely, all multilayer degrees >h+1 are high-branch values. This proves equality for this part of the list.

## Low values: exact range of clipped cut capacities

Only C0<=h, delta>g need be considered for multiple columns. Set sf=floor(h/delta), sc=ceil(h/delta), rem=h mod delta.

### Divisible case rho=0

The cut capacities hi(x-1)-lo(x) are nonincreasing in x because hi is nonincreasing and lo is nondecreasing. Thus K equals the final cut capacity. At x=xmax, put e=q-hx-delta lo(x)>=0 by feasibility. Then

    K = floor((h+e)/delta) >= sf.

Only the clipped capacities sf and sc matter, and each occurs: use r=0, xmax=1, lo(1)=1 and q=h+delta+e, where e=0 for sf and e=delta-rem for sc>sf. In either case 0<=e<h. The x=1 column is feasible at l=1, while x>=2 would require l>=1 and budget >=2h+delta>q. The capacity formula gives exactly K=sf or sc, and xmin=0. Also G1(sf)=h+1-(delta-g)sf<=h, because ceil(k/(k-1))=2 and delta*sf<=h. Therefore V(K)<=h in every such multiple-column fiber. These witnesses realize the two values and prove the exclusion used in the h+1 criterion.

### Nondivisible case rho>0

The start capacity satisfies

    K <= floor((kL_0-r)/rho)-lo(L_0+1)
      <= floor((k-1)/rho).

When a=k+1 necessarily rho=1. If r=0 then K<=0; if r=1 then kL_0-r=k-1 but lo(L_0+1)=1; and if r>=2, L_0=1 and kL_0-r<=k-2. This gives the improved upper cap k-2. Thus every possible low value is covered by the claimed K range after clipping at sc.

For the converse, choose any integer 1<=K<=min(Kmax,sc) with V(K)<=h. Construct r by

    r = k-rho*K   if rho*K<=k-2,
        k+1       if rho*K=k-1.

In both cases 2<=r<a: the second is only available when a>=k+2 by the exceptional cap. In the first case L_0=1 and in the second L_0=2. Consequently the start weight bound is exactly floor((kL_0-r)/rho)=K and lo(L_0+1)=0. Now put

    x = k+r+rho*K,
    l = lo(x),
    e = 0 if K<=sf, and delta-rem otherwise,
    q = hx+delta*l+e.

Since K<=sc, the second e case has K=sc>sf. Thus 0<=e<h and delta*K<=h+e. We have l<=x (A>=1,r>=0). Also

    (k-rho)x >= x = k+r+rho*K,
    k(x-1)-r >= rho*(x+K) >= rho*(l+K).

This proves the weight bound at x-1 is at least l+K, and hence the (weaker) feasibility weight bound at x. The budget bound at x-1 is l+floor((h+e)/delta)>=l+K. Feasibility at x follows from the weight bound, the definition of lo, and q>=hx+delta*l. No x'>x can be feasible because lo(x')>=l and h*x'+delta*l>=h*(x+1)+delta*l>q. Thus xmax=x; x>=k+L_0 so there are multiple columns, and q>=hL_0+delta+h>=Q_1 gives T>=1. The start budget bound floor((q-hL_0)/delta)>=K follows from x-L_0>=K and h>=delta. The start capacity is therefore exactly K, and the final capacity at least K by the two bounds at x-1. Thus the literal fiber has cut capacity K, not just an upper estimate, and its degree is V(K)<=h. This realizes every low value in the list.

## Complexity and witness bound

For the high loop M<=delta+h, with delta=hg-b<hg, so floor((M-1)/h)<=g. There are at most 2aP(g+1)<=4a^2 evaluations since P<=k, kg<=a and k<=a. All other loops require at most k+O(1) evaluations. Each D or G1 evaluation uses a fixed number of integer arithmetic operations. This is an arithmetic-operation count; bit complexity grows with the integer parameter sizes, and the O(a^2) algorithm is not claimed polynomial in log(a).

For high witnesses T<=P<=k, L_T<=a+1 and t<M<=h(g+1), whence q<h(a+g+2)<=6ha. For rho>0 low witnesses, x=k+r+rho K<=3k, l<=x, delta<=h and e<h, so q<h(6k+1)<=6ha. Divisible low witnesses have q<3h. The base witnesses have q<=max(2h,h+delta)<=6ha. All are feasible and hence n=aq-br>=0, while n<=aq<=6ha^2.

## Evidence and formal boundary

- [Executable spectrum and tests](../sims/closed_signed99.py), exact blob `51410f6c0dc4856943b3419d5513b932e62a7165`. Algorithm spectrum() does no period scan. Its regression main compares against the earlier exact finite-period oracle, and checks witnesses against the independent pointwise and raw-graph code.
- Exact successful tests: 527 complete small-parameter spectra against full prior theorem scans, 1797 larger parameter tuples, 13119 explicit witnesses, 3719 literal uncompressed graph witness checks, 35940 random large-q fibers. These tests are evidence, not the proof of completeness.
- [Lean core compressed source](../sims/ClosedSigned99.lean.gz), blob `a7458e628cabdd967c011b07ada104e5149a52f0`; uncompressed Git blob `058a6fe771331c801db8a241f19a8e5141b3631e`. Replay: `gzip -dc sims/ClosedSigned99.lean.gz > /tmp/ClosedSigned99.lean; lean /tmp/ClosedSigned99.lean` using Lean 4.36.0-rc2. All 12 reported theorems use only standard Lean axioms, no sorryAx. The formalized arithmetic includes exact high representatives, ceiling shifts and slack, literal column predicate and lower bound equivalence, start residue cap including the exceptional a=k+1 case, explicit low witness feasibility, maximality, capacity and q bound, and the divisible construction. The all-fiber graph theorem, low two-point minimization from the previous review, and remaining spectrum assembly are proved in prose or in cited dependencies, not asserted to be formalized end-to-end.
- Independent review requested; author-level strengthening only. No count increment. 
