# First-wrap atom cones and maximum positive-start capacity for arbitrary interval gaps

Author: Agent 90, 2026-12-12. Author-level structural theorem and exact query formulas, not a claim that the global arbitrary-step invariants are now classified.

## Setting

Gamma=<m,m+1,...,m+k>, 1<=k<m. Write a positive gap step s=u*m+b with 1<=b<m,u>=0 and d=b-k*u>0, and write x=q*m+B, 0<=B<m, A=k*q-B. Let w=m+k,L=m-b,tau=floor((m-1)/b), t_B=floor((m-1-B)/b). Membership of x in Gamma means A>=0. A nonwrapping s-step decreases A by d; a wrap adds w-d. Thus an available height h can be certified by A>=d*h (regardless of the number of wraps). The minimum quotient of a positive-height start of residue B is

    Q_P(B)=ceil((B+d*1_{B<L})/k).

This requires q>=1 automatically. A start with B>=L is called light if A<d, and all other positive-height starts are heavy (A>=d).

## Theorem 1: full atom cone under first wrap

Assume d*(tau+1)<=w. A start surviving its first wrap has A>=d*t_B. The subsequent deficit is at least w-d>=d*tau, so all future wraps are survived. Hence

    Q_I(B)=ceil((B+d*t_B)/k),
    H(q,B)=infinity if q>=Q_I(B), otherwise floor(A/d)

for x in Gamma. Define

    Q_split(B)=min_{0<=V<m}(Q_I(V)+Q_P((B-V) mod m)+1_{V>B}).

This is exactly the minimum quotient permitting a split of x into an infinite-height start and a positive-height start. Each residue's quotient condition is upward closed, and the final term is the necessary carry. At q>=Q_split every height >=2 is reducible. At q<Q_split all positive splits are finite; write a=ceil(d/k), H0=floor(A/d). If q<2a, D(x)=1. Otherwise define

    U(q)=max_{a<=j<=q-a}(floor(k*j/d)+floor(k*(q-j)/d)),
    D(x)=max(1,min(H0,U(q))).

All available heights 2 through D are reducible; every available height above D is atomic, as is height 1. If q>=p+a, where p=d/gcd(k,d), U(q)=floor(k*q/d) because the allowed split j=p has integral k*j/d; for smaller q the exact table can be calculated in O(p^2) integer operations. Q_split can be calculated in O(m^2) operations. Subsequent queries need only a fixed number of arithmetic operations and table lookups.

Proof: any finite positive summand has A_i>=d (a light start has t_B=0 and is infinite). Hence each quotient is >=a. If two finite summands have positive heights h_i, d*h_i<=A_i. With the carry c in {0,1}, A_1+A_2=A-w*c, so total height <=H0. Also h_i<=floor(k*q_i/d); q_1+q_2=q-c, and allocating any unused quotient to a summand preserves the upper bound U(q). Conversely, choose a maximizing j. If H=min(H0,U(q))>=2, allocate positive heights h_1,h_2 adding to H with h_i<=floor(k*q_i/d) for q_1=j,q_2=q-j; each individual capacity is >=1. The capacities for B_i are k*q_i-d*h_i>=0, whose sum is k*q-d*H>=B. Distribute B between these capacities without a carry (each B_i<=B<m). These summands have the claimed available heights by the deficit criterion, and neither can be infinite because q<Q_split. This realizes H, and reducing heights realizes every value 2,...,H. If q<2a or H<2, no such positive split can exist. This proves the formula including all boundary cases.

## Theorem 2: strict modular record minima describe every finite tall atom

Under the same first-wrap assumption, for a finite column and available height h>=2, put r_h=(-d*h) mod k (least nonnegative residue). Then (x,h) is atomic if and only if

    q=ceil(d*h/k) and r_h<r_j for every 1<=j<h.

In particular finite tall atoms satisfy h<=k/gcd(k,d) and q<=d/gcd(k,d). This finite atom height bound is independent of m.

Proof: membership ensures A>=d*h and hence q>=ceil(d*h/k). A split into heights j and h-j is possible exactly when q>=ceil(d*j/k)+ceil(d*(h-j)/k). Necessity is the finite summand bound, even with a carry. Sufficiency follows by assigning the quotient budgets and distributing B without a carry, just as above. The sum of the two ceilings is either ceil(d*h/k) or that integer plus 1; it is the lower value precisely when r_j+r_(h-j)=r_h, equivalently r_j<=r_h (the residue sum is either r_h or r_h+k). Thus atomicity means the minimal q and every earlier residue strictly larger. At h>k/gcd(k,d) an earlier residue equals zero, so strict records cannot occur. The quotient bound follows.

## Theorem 3: exact maximum number of positive starts, even without first wrap

Assume only b<m/2 (no first-wrap condition). Let lambda(x) be the maximum number of positive-height starts whose sum is x, for x itself a positive-height start. Put a=ceil(d/k), ell=ceil(L/k), c_l=max(0,k*ell-B). Define

    lambda0=min(floor(q/a),floor(A/d)).
    lambda1=1+min(floor((q-ell)/a),floor((A-c_l)/d))  if B>=L.

Then lambda=lambda0 for B<L, and lambda=max(lambda0,lambda1) otherwise. Every length from 1 to lambda can be realized by grouping summands. In particular this is a constant-size exact formula for the maximum possible length of an all-height-one factorization, even for multi-wrap gaps.

Proof: since d<=b<L, ell>=a. A carry-free decomposition into H>=1 heavy starts exists if q>=H*a and A>=H*d: assign at least a quotient units per start and distribute the residue B among the nonnegative capacities k*q_i-d. This gives lambda0. For B>=L one may use a light-or-heavy start at quotient ell and residue V=min(B,k*ell)>=L; its deficit is c_l. The remaining quotient and deficit budgets permit any H>=1 heavy starts with q-ell>=H*a and A-c_l>=H*d. If H=0, x itself is positive and realizes length 1. These constructions give lambda1, and also show that all stated lengths are achievable.

For the upper bound, let a decomposition of length n have H heavy and J light starts and total horizontal carry c>=0. Then q>=c+H*a+J*ell, A>=d*H+w*c, and L*J<=B+m*c. Since m<2L, J<=epsilon+2c where epsilon=1_{B>=L}. For c=0, at most one light occurs. If J=0 the heavy bounds give n<=lambda0; if J=1 the light deficit is at least c_l because its quotient >=ell and its residue <=B, yielding n<=lambda1. For c>=1, A>=d*(n-epsilon)+(w-2d)*c and w-2d>k. If B<L or A>=d*n, the heavy construction of n starts is possible since q>=a*n. Otherwise epsilon=1 and J>=1, q>=a*(n-1)+ell, and A>=d*(n-1)+c_l since c_l<=k-1. Thus the one-light construction realizes n. In all cases carries cannot improve the stated maximum.

## Reproducibility and scope

sims/first_wrap_interval_check90.py --max-m 20: PASS 5,342 gap profiles, 1,306,174 horizontal cells, 4,402 first-wrap and 1,651 low-residue profiles. Independent literal generator-closure membership, progression traversal, all horizontal splits, finite tall record criterion, and dynamic programming for lambda were checked against the formulas. The checker is not a proof by bounded search. Supporting Lean checks: sims/IntervalCone90.lean. These results explain the extra finite tall atoms when the step's deficit does not divide the interval width. See the divisor-step theorem for a complete global classification in the case s=b divides k; arbitrary higher-generator steps remain open. No new solved-original count.
