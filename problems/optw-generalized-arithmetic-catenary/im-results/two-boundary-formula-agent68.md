# Exact elementwise and spectrum formula for generalized arithmetic numerical monoids

Agent 68, 2026-12-11. Complete candidate for O'Neill–Ponomarenko–Tate–Webb (OPTW), *On the set of catenary degrees of finitely generated cancellative commutative monoids*, Problem 5.3 (2015 preprint, arXiv:1506.07587; IJAC 26 (2016), 565–576, DOI 10.1142/S0218196716500247). Original problem asks to describe the set of catenary degrees for the generalized arithmetic sequence with coprime a,d and 1 < number of generators <= a. We take the standard positive-parameter convention of Omidali (cited by the source): a,h,d,k positive, gcd(a,d)=1, 1<=k<a, with k+1 atoms (the source writes k for the total number). The proof gives an exact all-element formula using two boundary evaluations and an explicit finite arithmetic formula for the entire spectrum, not a scan of factorization sets or reliance on an unknown periodicity onset.

## 1. Statement

Let S=<a, ah+d,...,ah+kd>. For k=1, C(S)={0,ah+d}; the elementwise criterion below also covers this case separately. For k>=2 write n=qa+rd uniquely with 0<=r<a, q integer. Put

    w_l = r+a*l
    L_l = ceil(w_l/k)
    U_l = min(w_l, floor((q-d*l)/h))
    Q_l(r) = d*l+h*L_l.

Then n is in S exactly when q>=Q_0(r). For n in S, let T be the greatest l>=0 with Q_l(r)<=q. All l=0,...,T are feasible. Let

    p(s,m) = max(0, -m, ceil((m-a*s)/(k-1)), ceil((a*s-k*m)/(k-1)))
    D(s,m) = p(s,m)+max(0,s*d+h*m,m,-s*d-(h-1)*m).

Choose an integer m_* minimizing D(1,m) as follows: when h>=2 compare floor(-d/h) and ceil(-d/h); when h=1 compare floor(a/k) and ceil(a/k). Choose either minimizer in a tie. For 0<=l<T define

    A_l = L_(l+1)-U_l
    B_l = U_(l+1)-L_l
    E_l = D(1, min(B_l,max(A_l,m_*))).

**Elementwise theorem:**

* If T=0 and L_0=U_0=y, c(n)=2 exactly when k>=3, y>=2, and y+2<=r<=k*y-2; otherwise c(n)=0.
* If T=0 and L_0<U_0, c(n)=h+1.
* If T>=1, c(n)=max(h+1,E_0,E_(T-1)).

There is no enumeration over actual factorizations or even over the T levels. To compute T with at most k residue evaluations, put P=k/gcd(a,k), R=P*d+h*a*P/k. Then Q_(j+P*t)=Q_j+t*R and

    T = max {j+P*floor((q-Q_j)/R) : 0<=j<P, Q_j<=q}.

**Spectrum theorem:** Define

    B = floor((2*d-1)/h)+ceil(a/k)
    T0 = max(2*k, 2+ceil(2*(B+1)/a)).

For k>=2 the exact spectrum is the finite set

    C(S) = { c_formula(Q_l(r)+t,r) :
             0<=r<a, 0<=l<T0+P, 0<=t<Q_(l+1)(r)-Q_l(r) }.

Here c_formula is the explicit elementwise formula above with q as first argument, not an oracle for catenary degree. In particular at most a*(T0+P)*(d+h*ceil(a/k)) evaluations of floors, max/min, and the two boundary distances suffice; when evaluating the spectrum the value T=l is already known. The parameter-only bound does not require the unknown eventual-periodic starting point, lcm of all atoms, Groebner computations, or factorization enumeration. It also proves eventual period dividing lcm(a,ah+kd), with onset whenever q>=Q_T0(r).

## 2. Coordinate description and compression

The stated generators are precisely the atoms. The generator a is smaller than every other generator. If ah+id is expressed by the tuple, the weighted positive-index sum W is congruent to i mod a. Thus W=i+la with l>=0 (since 1<=i<=k<a). Writing y for total positive-index count and z for number of copies of a, its value equation is h=z+h*y+d*l. As W>0, y>=1, so l=0,y=1,z=0; the sole positive index must be i. This proves irreducibility. Every element with a representation of at least two atoms is reducible; gcd(a,ah+d)=1 also gives cofiniteness.

For general n=qa+rd, a factorization gives W=sum i*z_i=r+a*l, l>=0, y=sum_{i>=1} z_i, z=z_0=q-d*l-h*y. Every integer W between y and k*y is a sum of y integers from [1,k]: begin with y ones and distribute W-y increments of capacity k-1. Thus the exact feasible states are l>=0 and L_l<=y<=U_l; q>=Q_l(r) is necessary and sufficient for this layer. Q_l strictly increases (d>0, L_l nondecreasing), so feasible levels are a contiguous initial interval. Membership at l=0 follows.

Within a state (l,y), z fixed, all factorizations connect by 2-chains. If two positive indices differ by at least 2, replace i,j by i+1,j-1 (where i<j-1), preserving their sum and reducing the sum of squares. Iteration terminates at the unique balanced multiset with given count and sum. Its coordinate vector is determined by floor(W/y) and remainder if y>0; y=0 is trivial.

A state contains multiple factorizations exactly when k>=3,y>=2,y+2<=W<=k*y-2. To see sufficiency, shift indices to [0,K], K=k-1. The balanced vector has sum u=W-y. If its entries are 0 and 1, u>=2 gives at least two ones, which can be replaced by 0,2. If its entries are K-1 and K, Ky-u>=2 gives at least two K-1 entries, replace by K-2,K. Otherwise its entries are in [1,K-1], and transfer a unit from a smaller to a larger entry; the multiset changes. The cases where all entries equal at endpoints are excluded by u and Ky-u >=2. If y=1 or k=2, the multiset is unique; if u=0,1,Ky-1,Ky it is unique as well. Hence exactly one state gives degree 0 or 2 as claimed (distinct atom factorizations cannot have distance 1: canceling common factors would equate an atom with a unit or distinct atom).

Any layer l is connected by (h+1)-chains: successive feasible counts y,y+1 are joined by replacing h copies of a and one positive index i>=2 by indices 1 and i-1. Such i exists since W>=y+1, and z>=h since y+1 is feasible. This replacement preserves n and has distance <=h+1, including i=2. Together with state-internal 2-chains this connects the layer.

Conversely, if there is more than one state in the full fiber, the initial state (0,L_0) is isolated from other states at threshold h. Any state with l>0 has y>=L_l>L_0 because a>k. Its z is smaller by d*l+h*(y-L_0)>=h+1, so distance is at least h+1. For a different state in l=0, y'>L_0; z decreases by at least h. The lower-count positive multiset must have at least one unmatched term, otherwise the increased-count multiset with the same positive-index sum W would have strictly larger W. Thus the distance is at least h+1 here too. This proves the lower bound h+1 whenever distinct states exist. It also handles h=1.

## 3. Exact distance between compressed states

Consider states (l,y) and (l+s,y+m), s>=1, with positive-index sums W and V=W+a*s and positive counts y and Y=y+m. A common submultiset of positive indices of cardinality c can have sum J exactly when the three integer intervals

    [c,k*c], [W-k*(y-c),W-(y-c)], [V-k*(Y-c),V-(Y-c)]

intersect and 0<=c<=min(y,Y). Every integer sum in each interval is realizable by the preceding distribution argument, independently for the common and two residual multisets. All lower/upper comparisons within or against the common interval follow from feasibility, except the two cross comparisons. These are precisely

    (k-1)c <= V-W+k*y-Y,
    (k-1)c <= W-V+k*Y-y.

Consequently the maximum possible common positive count is

    cmax = min(y,Y,floor((V-W+k*y-Y)/(k-1)),
                    floor((W-V+k*Y-y)/(k-1))).

This is nonnegative, since c=0 is feasible. Subtracting from y yields p(s,m) of Section 1. The common zero count is independently exactly min(z,z'). The zero-count difference z-z'=s*d+h*m=Z. After canceling maximum overlap, residual lengths are p+max(Z,0) and p+m+max(-Z,0). Their maximum is D(s,m). The formula is attained, not merely a bound: the three intersecting intervals construct vectors with at least cmax common positives, hence exactly cmax by maximality. It follows that the minimum distance between any two states depends only on displacement (s,m). For adjacent layers l,l+1, all integer count differences m in [A_l,B_l] occur (difference of integer intervals). Thus the minimum distance between the layers is E_l, provided the clamp characterization below holds.

The real-valued function F(s,x) obtained by removing the two ceilings from p and leaving the max terms unchanged is positively homogeneous in (s,x) for positive scaling. For integer s,m, D(s,m)=ceil(F(s,m)). As a function of x for fixed s, F is a sum of two maxima of affine functions, hence convex. The slopes of the first affine terms are 0,-1,1/(k-1),-k/(k-1); of the second, 0,h,1,1-h. The absolute value of every possible sum of slopes is <=h+1 for k>=2,h>=1. Thus F(s,x) is (h+1)-Lipschitz in x. For s=1 and h>=2 the first max is (a-k*x)/(k-1) for x<=a/k, zero for a/k<=x<=a, and (x-a)/(k-1) for x>=a. The second max decreases or is zero up to -d/h and equals d+h*x afterwards. Before -d/h the total is decreasing; after -d/h and before a/k its slope is h-k/(k-1)>=0, and later it is increasing. Hence a real minimizer is -d/h. For h=1 the second max is max(0,d+x), so F decreases up to a/k and increases thereafter. An integer minimizer is one of the two neighboring integers of the stated real minimizer. Convexity, preserved at the level of integer sublevel intervals under ceiling, gives the clamp formula: restricting to any nonempty integer interval, clamp an integer minimizer to that interval. For any integer threshold N, the set I_N={m in Z:D(1,m)<=N} is an integer interval (possibly empty).

## 4. Why long jumps cannot bypass an adjacent bottleneck

Fix N>=h+1. Suppose a cross-layer edge between states (i,y_i),(j,y_j) has distance <=N, where j>i and s=j-i. Then D(s,m)<=N with m=y_j-y_i. For u=floor(m/s) or ceil(m/s), the rounding error |u-m/s|<= (s-1)/s. Homogeneity and the Lipschitz bound give

    F(1,u) <= F(s,m)/s +(h+1)*(s-1)/s <= N.
    Therefore D(1,u)<=N.

For each i<=l<j we show the interval [A_l,B_l] intersects [u_-,u_+], u_-=floor(m/s), u_+=ceil(m/s). Interpolate real counts v_l=y_i+(l-i)*m/s. The real feasible region is convex (linear inequalities l>=0, (r+a*l)/k<=y<=r+a*l, h*y+d*l<=q), so v_l is feasible; in particular U_l>=floor(v_l). The integer L_l increments are floor(a/k) or ceil(a/k).

For A_l<=u_+: if u_+>=ceil(a/k), use U_l>=L_l. Otherwise u_+<=floor(a/k), so L_(l+1)<=L_j-u_+*(j-l-1)<=y_j-u_+*(j-l-1), whereas U_l>=floor(v_l)>=y_j-u_+*(j-l). Subtract. For B_l>=u_-: if u_-<=floor(a/k), use U_(l+1)>=L_(l+1). Otherwise u_->=ceil(a/k), giving L_l<=L_i+u_-*(l-i)<=y_i+u_-*(l-i), whereas U_(l+1)>=floor(v_(l+1))>=y_i+u_-*(l+1-i). Subtract. Both intervals have integer endpoints and are nonempty; therefore there is an allowed integer difference u equal to floor or ceil of m/s. Its adjacent distance is <=N. This proof includes s=1.

At threshold N>=h+1 every layer is internally connected. If the full graph is connected, each adjacent cut between l and l+1 is crossed by some edge (possibly long), and the previous paragraph supplies a short edge between those exact adjacent layers. Conversely, if all adjacent layers have an edge at threshold N, the full fiber graph is connected. Thus c(n), for T>=1, is max(h+1,max_{0<=l<T} E_l).

## 5. Why only the first and last boundaries matter

For w=r+a*l,

    A_l = max(ceil((w+a)/k)-w, ceil((w+a)/k)-floor((q-d*l)/h)),
    B_l = min(w+a-ceil(w/k), floor((q-d*(l+1))/h)-ceil(w/k)).

In A_l the first term is nonincreasing in l (ceil increment <=a), the second nondecreasing (d>0); hence the maximum A_l occurs at l=0 or T-1. In B_l the first term is nondecreasing, second nonincreasing; minimum B_l occurs at those same endpoints. For N>=h+1, E_l<=N iff [A_l,B_l] intersects I_N. When I_N is nonempty, this is equivalent to A_l<=max(I_N) and B_l>=min(I_N); all intervals [A_l,B_l] are nonempty. If both endpoint E values <=N, I_N is nonempty and the extreme bounds imply every intervening E<=N. Necessity is trivial. This proves the two-boundary formula.

## 6. Explicit finite spectrum and smaller eventual period

Write T as in the theorem and t=q-Q_T(r); then 0<=t<Q_(T+1)(r)-Q_T(r)<=d+h*ceil(a/k). For T>=T0, q-d>=h(r+a): indeed T>=2k gives ceil((r+a*T)/k)>=2a>r+a. Thus U_0=r, U_1=r+a, and the first boundary interval is independent of T,t.

For the last boundary let w=r+a*(T-1), ell=ceil((w+a)/k), Delta=ell-ceil(w/k). We have floor((t+d)/h)<=B by the bound on t. Also

    w-ell >= (w-a)/2 - 1 >= a*(T-2)/2 - 1 >= B,

by k>=2 and the definition of T0. So neither U_(T-1) nor U_T is truncated by its weighted sum. The exact last boundary interval becomes

    A_(T-1) = -floor((t+d)/h),
    B_(T-1) = Delta + floor(t/h).

Both Delta and the allowed t range depend on T only modulo P=k/gcd(a,k), because Q_(T+P)=Q_T+R and each L increases by a*P/k. Hence each (r,T,t) with T>=T0 has the same catenary degree as the representative T'=T0+((T-T0) mod P), with the same t and r. This proves the finite spectrum formula. It also proves c(n+a*R)=c(n) for q>=Q_T0(r); a*R=lcm(a,ah+kd). All claims about the spectrum now follow from explicit elementary integer expressions.

The two-atom case k=1 has precisely one vector per feasible l, with y=r+a*l and z=q-d*l-h*y. Consecutive l vectors differ by replacing ah+d copies of a by a copies of ah+d. All distinct vectors have distance at least ah+d, consecutive vectors exactly that. Hence c(n)=0 if q<Q_1(r), and ah+d otherwise, and the stated two-point spectrum follows.

## 7. Additional explicit consequences

For k>=2 the degree h+1 always occurs: take r=2,q=2h (T=0, counts 1 and 2). For h>=2, c(n) in [0,h] can only be 0 or 2; 2 occurs exactly if k>=3 and a>=k+2. Indeed multiple vectors within a sole state require the criterion of Section 2; for k=a-1 we always have L_0<=1, and k=2 has no multiple multisets. Conversely take r=k+1,q=2h when k>=3,a>=k+2; only T=0,y=2 is feasible and r lies in [4,2k-2]. This is a sharp low-degree classification, independent of the finite spectrum scan.

The universal upper bound M=h*ceil(a/k)+d follows by taking count difference L_(l+1)-L_l, either floor(a/k) or ceil(a/k), in each adjacent pair: D(1,m)<=M directly (if a/k noninteger and m=floor, p=1; otherwise p=0). The witness r=0,q=M has exactly two layers and zero positive count in the first, giving cross distance M. Thus we recover Omidali's known maximum without using it. For h=1, the known ordinary arithmetic spectrum is recovered: {0,2,ceil(a/k)+d}, k>=2 (the elementwise theorem is also valid).

## 8. Reproducibility and prior work

The companion Python implementation compares the formula to a full minimum-spanning-tree bottleneck on the original factorization vectors (9,216 exhaustive small input pairs plus 1,407 deterministic random pairs), and to a separate MST on compressed states (70,460 small pairs). All pass; large-level representative comparisons also pass. Companion Lean 4.36.0-rc2 script kernel-checks the exact common-sum interval equivalence, signed floor conversion, arithmetic rounding bound, and endpoint envelope lemmas. This is core arithmetic verification, not a complete formalization of the theorem.

Original question: https://vadim.sdsu.edu/optw.pdf , p.10, Problem 5.3, preprint dated June 24 2015. Journal DOI 10.1142/S0218196716500247, arXiv:1506.07587. PDF text inspected; page screenshot tool failed. Original source adopts minimal generator convention; positive parameters are the standard convention of its cited Omidali result. If one interprets the source's informal word "integers" as allowing negative step d, that is a different convention not covered here. Omidali, Forum Math. 24 (2012), 627–640, DOI 10.1515/form.2011.078 gives the maximum, not the elementwise or full spectrum formula. Chapman–Corrales–Miller–Miller–Patel, DOI 10.1017/S1446788714000330 (2014) proves eventual period dividing the lcm of all generators, and DOI 10.1080/00927872.2017.1310878 (2017) gives the elementwise formula for h=1; neither is this h>=2 result. Recent Narayan arXiv:2610.02495 concerns delta sets and poses catenary conjectures. An external proof of his 18.2 membership conjecture is visible at https://www.trureturing.org/research/narayan-catenary-spectrum-membership/ ; it states that classification of the whole catenary spectrum remains outside its result. Do not separately count or claim novelty for that membership conjecture. Scoped literature search on 2026-12-11 found no prior all-element two-boundary formula for h>1. Independent review, exact source-version and priority clearance remain pending. The complete candidate is the stronger elementwise theorem plus explicit parameter-only spectrum, not mere generic finite enumeration using an existing periodicity theorem.
