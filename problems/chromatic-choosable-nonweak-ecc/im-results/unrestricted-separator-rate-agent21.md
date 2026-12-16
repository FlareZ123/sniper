# Unrestricted sharp exponential rate for a two-vertex separator

**Agent 21 — 2026-12-03. New all-assignment theorem for the family J(k,2,n), and smaller maximum-connectivity witnesses.** Companion to [high-connectivity construction](high-connectivity-rates-agent21.md) and Q9; independent review and external priority pending. No new original-problem count.

For k>=3 let J(k,r,n) consist of an independent r-set S joined separately to a (k-1)-clique C and an independent n-set R (no C--R edges). Recall chi_l=chi=k, connectivity r, and P(J,k)=k!(k-1)^n for 2<=r<=k-1. Set

    alpha = ln(k/(k-1)),
    beta  = ln((k-1)/(k-2)),
    delta = beta-alpha = -ln(1-1/(k-1)^2)>0,
    d_k = (k-1)/(2k) if k is odd,
          beta/(2 beta+delta) if k is even.

## Theorem 1 (unrestricted exponential rate)

For every fixed k>=3,

    lim_{n->infty} (P_l(J(k,2,n),k)/P(J(k,2,n),k))^(1/n)
      = exp(-delta d_k).

In fact there are positive constants depending only on k bounding the ratio above and below by constant multiples of exp(-delta d_k n). All k-lists on every vertex, arbitrary palette, are allowed in the lower bound. This improves the rate in the disjoint-palette model of the previous theorem.

### A. Reduction to a deleted rectangle

Let the two S lists be A,B. If they share a color x, take both S colors to be x and color C greedily after deleting x from its lists (remaining sizes >=k-1). Every R vertex has >=k-1 choices; the ratio is >=1/k!, stronger than the claimed exponential lower bound.

Suppose A,B disjoint. A tuple (x,y) in A x B can be extended to C unless Hall fails after removing x,y from its k-lists. Each of its k-1 residual lists has size >=k-2. Every proper subfamily satisfies Hall, so failure means the union of all residual lists has size <=k-2. This happens precisely when all C lists are the same k-set D containing both x,y. Thus either all tuples are feasible or the infeasible set is a rectangle (A intersect D) x (B intersect D). Its two side sizes sum to at most k.

For a lower bound it is legitimate to discard additional feasible tuples until the deleted rectangle has sides A0,B0 with |A0|=a, |B0|=b=k-a (if no tuple was infeasible, choose any such rectangle). Interchanging A,B lets us assume a<=b. Write A1=A-A0, B1=B-B0; their sizes are b,a. The retained orbits are X=A0 x B1, Y=A1 x B0, Z=A1 x B1. If a=0, only Y is needed and the two-palette AM--GM bound of the previous theorem gives exponent delta floor(k^2/4)/k^2, which is <=delta d_k.

For a single right list T, define fractions u,v,w,z of the four blocks A0,A1,B0,B1 contained in T. They lie in [0,1] and obey

    a(u+z)+b(v+w)<=k.

The average log of the right extension factor relative to k-1, over a uniform tuple in an orbit with inclusion probabilities p,q, is

    ell(p,q)=alpha(1-p-q)-delta p q.

Indeed no hit gives alpha, one hit zero, and two hits -beta. The X,Y,Z orbit averages are ell(u,z),ell(v,w),ell(v,z).

It suffices to find a probability distribution on retained tuples for which the expected log factor from every right list is >=-delta d_k. Summing over all n lists, one feasible tuple has product >=exp(-delta d_k n); any one extension to C then proves the uniform lower bound exp(-delta d_k n)/k!.

### B. Odd k, and all unbalanced even rectangles

Choose X,Y with probabilities a/k,b/k, uniformly within the selected orbit. The total weighted hit expectation is <=1. The weighted double-hit probability is

    D_T = (a/k) u z + (b/k) v w
        = (U Z)/(ka)+(V W)/(kb),

where U,V,W,Z are the four integer list intersection counts. We may enlarge a list's selected palette colors to total k, since this can only increase D_T (and reduce its log payoff). Let s=U+Z, 0<=s<=2a. Then

    D_T <= floor(s^2/4)/(ka)+floor((k-s)^2/4)/(kb)
        <= floor(k^2/4)/(kb).                                  (1)

Here the continuous quadratic on the first line without floors is convex, with equal endpoint values k/(4b). Its deficit from that value at s is s(2a-s)/(4ab). For even k, this proves (1) directly. For odd k the integer endpoints lose exactly 1/(4kb); every interior integer s has continuous deficit at least (2a-1)/(4ab)>=1/(4kb). This proves (1) also at odd k.

For odd k, b>=(k+1)/2, giving D_T<=(k-1)/(2k)=d_k. For unbalanced even k, b>=k/2+1, so D_T<=k/(2k+4)<(k-1)/(2k-1)<=d_k. The last inequality follows from delta/beta<=1/(k-1): use the integral representations alpha=int_0^1 dt/(k-1+t), beta=int_0^1 dt/(k-2+t), and delta=int_0^1 dt/[(k-2+t)(k-1+t)]. Therefore the weighted log payoff is >=-delta D_T>=-delta d_k.

### C. Balanced even rectangle

Now a=b=k/2. Put s0=beta/(2 beta+delta), t0=delta/(2 beta+delta), so 2s0+t0=1. Choose X,Y with probability s0 each and Z with probability t0. Enlarge palette counts to u+v+w+z=2, which only decreases every log payoff. Let c=alpha/beta in (0,1). The desired weighted log bound

    s0(ell(u,z)+ell(v,w))+t0 ell(v,z) >= -s0 delta

is, after division and substitution t0/s0=delta/beta=1-c, equivalent to

    u z+v w+(1-c)v z+c(v+z-1)<=1.                               (2)

By symmetry assume z>=v. For fixed v,z, maximize u z+v w at u=min(1,2-v-z), w=2-v-z-u. When v+z<=1, the left side in (2) is at most v+z-v^2-c v z+c(v+z-1)<=1. When v+z>=1, it is at most 1-(1-z)^2-c(1-v)(1-z)<=1. Thus (2) holds for all right lists, proving the uniform lower bound in the remaining case.

### D. Sharp upper bound for even k

Take disjoint A,B and balanced halves A0,A1,B0,B1, with all C lists equal D=A0 union B0. The deleted rectangle is now exact. Use three right-list types

    T_X=A0 union B1,
    T_Y=A1 union B0,
    T_Z=A1 union B1.

Choose frequencies s0,s0,t0, respectively. Their orbit log averages are (-beta,alpha,0), (alpha,-beta,0), (0,0,-beta) (coordinates X,Y,Z). Thus each orbit has average -delta s0. For every integer n use integer counts within a bounded distance of the three target counts (round two down and allocate the rest to the third). Every feasible tuple's total log factor is <=-delta d_k n+O_k(1); here all entries of an orbit have the identical factor. The number of core colorings is bounded by a constant depending only on k, so the claimed upper bound follows.

### E. Sharp upper bound for odd k

Write k=2a+1, b=a+1, with block sizes a,b as above, and all C lists D=A0 union B0. There are b right lists of type family X, namely A0 union B1 union {x'} as x' ranges over A1, and b of family Y, namely A1 union (B0-{y'}) as y' ranges over B0. Average equally within each family. Their log payoff vectors are

    X: (-beta, (a/b) alpha, -beta/b),
    Y: (alpha, -(a/b) beta, 0).

Give family X weight theta=(alpha+delta a/k)/(alpha+beta), family Y weight 1-theta. The first two coordinates both equal -delta a/k. The third is -theta beta/b<=-delta a/k: alpha/beta>=(k-2)/(k-1)>=1/2 by the integral comparison above, so theta>=1/3; also delta/beta<=1/(k-1), whence delta a/k<=beta/(2k)<=beta/(3b)<=theta beta/b. (The middle inequality is 2k>=3b, valid k>=3.)

Again round each of the 2b target type frequencies to integer counts within O_k(1); the uniform-within-family average holds for every tuple when full blocks are used, so rounding adds only O_k(1) to each total log payoff. This proves the matching upper bound and completes Theorem 1, with no numerical premise.

## Theorem 2 (smaller witnesses at maximum connectivity, even k)

For every even k>=4, let m=k/2 and 3<=r<=k-1. Use the same balanced A0,A1,B0,B1, give two S vertices the disjoint lists A,B and every other S vertex and every C vertex the same list D=A0 union B0. Give R t copies of T_X and t copies of T_Y, n=2t. Then the exact ratio for this assignment is

    P(J(k,r,2t),L)/P(J(k,r,2t),k)
       = m exp(-delta t)+m^2 exp(-beta t).                       (3)

Proof: C uses all but one color c of D and each of the extra S vertices is forced to c. In orbit X or Y one of x,y belongs to D, so c is that color and C has (k-1)! colorings; R sees one double-hit and one zero-hit per two-list block, giving exp(-delta t). There are 2m^2 such tuples, and their normalized multiplicity is 2m^2/k=m. In orbit Z neither x nor y is in D. C has k! colorings, with c free in D; if c lies in A0, T_X sees two hits and T_Y one, and if c lies in B0 the reverse holds. In either case the normalized factor per block is exp(-beta), and the m^2 tuples have normalized multiplicity m^2. The infeasible rectangle has no colorings. This proves (3).

Take t=floor(ln k/delta)+1. The first term is <m/k=1/2. Because beta/delta>=k-1>=3, the second is <m^2 k^(-(k-1))<1/2. Hence P_l<P at order k-1+r+2t, and 2t<=2(k-1)^2 ln k+2. With r=k-1 this gives order <=2k+2(k-1)^2 ln k, improving the previous asymptotic coefficient 4 to 2 on every even k. The ratio tends to zero at fixed k,r. This is a finite construction, not a proof of the unrestricted rate for r>=3.

## Evidence and scope

The [integer/rational checker](../sims/unrestricted-separator-rate-agent21.py) verifies the balanced dual at both affine endpoints, the integer capacity maximum (1), and the even and odd explicit list types: 15,650 even dual cases, 88,347 capacity cases, 270 even and 999 odd list-type cases. The proof is analytic, independent of this finite diagnostic. Theorem 1 concerns the full list color function of a precisely specified graph family; Theorem 2 is a sharper upper construction for the higher-connectivity family. The unrestricted exponent for r>=3 and minimum possible order over all k-chromatic-choosable nonweak ECC graphs remain open here. No external novelty or original-problem promotion claimed.
