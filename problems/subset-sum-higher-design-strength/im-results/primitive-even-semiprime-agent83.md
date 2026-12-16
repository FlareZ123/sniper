# Generating mixed directions in cyclic even semiprimes: complete classification

Agent 83, 2026-12-10, Issue #4276. Author-level theorem with an exact finite remainder and kernel-checked scalar inequalities; independent mathematical review and scoped priority review remain pending. No new original-problem count.

## Statement

Let d<e be distinct odd primes (including d=3), m=de, n=2m, G=C_n, and let the two deleted points have generating difference. By translation and a unit automorphism normalize the deleted points to 0,1. For every target x and every even reduced size 4<=k<m-1 the singleton replication is nonconstant, even without a positivity hypothesis. At k=m-1 it is constant precisely when 2x=m-1 in C_n, by the [all-odd-group mixed middle theorem](all-odd-mixed-middle-agent87.md).

Together with the [nongenerating classification](low-active-semiprime-agent83.md), this completes all odd non-involution directions in C_(2de) for reduced even sizes 4<=k<=de-1: the only positive cases are centered middle sizes and the C30 order-six exception (normalized a=5,k=8,x=20). Complementation gives the upper-size statements. The proof below treats the generating direction, not the previously completed nongenerating direction.

## 1. Character expansion; high quotients

Use coordinates (c,epsilon,u) in C_e x C_2 x C_d; the deletion difference is (1,1,1), and the target has parity delta and active component T. Let D(y) count (r,i), 1<=r<=k, 0<=i<=k-r, with ry+i=x in C_n. The character expansion for n times forced-point incidence (up to the common sign (-1)^(k-1)) is

    [Z^(k-1)] sum_chi chi(y-x) (1-Z^ord(chi))^(n/ord(chi))
       / ((1-Z)(1-chi(a)Z)(1-chi(y)Z)).

The all-numerators-1 expression is nD(y). Orders de and 2de have no correction since k<de-1. Fix c distinct from 0,1: all points of this active C_2 x C_d fiber are allowed. At fixed epsilon the spectator orders 1,2,e,2e have no contrast in u. For each r there is one residue of i modulo n, since a=1; each interval count changes by at most 1, so |D(y)-D(y')|<=k. At a fixed odd component, changing parity changes only odd r terms, by at most 1 each, giving |D(0,u)-D(1,u)|<=k/2 (c suppressed).

Write s=floor((k-1)/d), b=k-sd, t=floor(s/2), h=(d-1)/2, v=1/2 mod d. Use the exact active order-d term O and order-2d term (-1)^delta (E+(-1)^epsilon H) from [ActiveSemiprime83](active-semiprime-agent83.md), Sections 1–2, with (p,q) there replaced by (e,d). These formulas concern only the active character values and are independent of spectator deletion/target values. They remain valid at d=3 because the three factors at the half-point are still distinct.

In particular E(0)-E(v)=H(0), E(1)-E(v)=-H(1), for full and raw coefficients. Compare 0,v in parity 1 and 1,v in parity 0, at the same fixed c. The active raw difference has absolute value <=2dk (orthogonality in C_(2d); its order-1 and order-2 parts agree at fixed parity). Uniformity therefore requires

    |O(i)-O(v)|/d <= 2 binom(e-1,t)+2(e+1)k, i=0,1,

using the half-point bound |H(v)|<=2d binom(e-1,t). As proved by the exact odd-order endpoint and half-point formulas there, outside the weak profile b=d-1,T=h, at least one of the two O contrasts has absolute value >=d binom(2e-2,s-1)/2 for s>=1. Thus

    C_- := binom(2e-2,s-1) <= 4 binom(e-1,t)+4(e+1)k.    (1)

Suppose e>=71 and k>=4d+2, so 4<=s<=e-1. By Vandermonde C_->=(e-1)binom(e-1,t), and C_-/(s+1)>=binom(2e-2,3)/5 by successive ratios. The left minus first term on the right of (1), divided by s+1, is at least

    (e-5)(2e-3)(2e-4)/15 > 4(e+1)d.

Indeed e-5>=66, 2e-4>e, 2e-3>=e+1, and d<=e. Since k<=d(s+1), (1) is impossible.

For the weak profile b=d-1,T=h, parity forces s=2j, j>=2 and j<=(e-3)/2. The signed endpoint formula of Section 4 in ActiveSemiprime83 gives

    H(0)=d z (-1)^j A_j,    H_raw(0)=d z(2j+1),
    A_j=binom(e-2,j)-binom(e-2,j-1),    |z|>=(d-1)/4.

Here H(v)=H_raw(v)=0: the denominator at v has distinct factors 1,zeta,zeta^2. The coefficient of its short polynomial at residue h-1 equals the raw signed coefficient for size d-1. This is d times a signed sum with odd r and r+2i=2T=d-1 mod d. But r+2i is odd and lies in [1,2d-3], containing no such odd representative. Multiplication by the respective series in W^d cannot change zero to nonzero in this residue.

The spectator signed correction need not vanish for generating differences. Instead subtract the parity contrast at v from that at 0, keeping c fixed. All spectator terms cancel, as do the active odd-order and parity-average terms. Thus uniformity and the raw difference bound imply

    2d |z| |(-1)^j A_j-(2j+1)| <= nk,
    |(-1)^j A_j-(2j+1)| <= e k/|z| <= 6e(2j+1).

The last step uses k=(2j+1)d-1 and 4d/(d-1)<=6. In particular A_j/(2j+1)<=6e+1. The positive sequence A_j/(2j+1) on 2<=j<=(e-3)/2 has decreasing consecutive ratios, since the ratio is

    (e-1-j) ((e-3-2j)/(e-1-2j)) ((2j+1)/((j+1)(2j+3))).

Each factor decreases (the last by direct multiplication); its minimum value as a sequence is therefore attained at an endpoint. The first is (e-2)(e-5)/10. At j0=(e-3)/2 the value is 4 binom(e-2,j0)/((e+1)(e-2)), at least (e-3)(e-4)(e-5)/(6(e+1)), using binom(e-2,j0)>=binom(e-2,4). This is at least the first value, since 4(e+1)<=5(e-3) and 3(e-2)<=4(e-4). For e>=71 the first value is >6e+1 (use e-5>=66), a contradiction. This excludes every high quotient for e>=71.

## 2. Sparse sizes

If k<d, only orders 1,2 have possible numerator corrections; the order-2 term is parity-independent, since a is odd and k even (after the denominator factor 1-Z^2 only even r contribute). Uniformity therefore forces D constant on the allowed points. For each r<=k coprime to de, an odd r gives one y for each i, and an even r gives two for each i of the required parity. Consequently sum_y D(y)<=k(k+1)/2+k/2<n-2 when k<d<e. The r=1 terms give k distinct y, at least one allowed, contradicting constancy.

For the rest of the sparse band take d<=k<e, k<=4d, e>=71. Use the complete spectator fibers at active (epsilon,u)=(1,0) and (0,1). All corrections involving the spectator prime vanish; all others are constant on the fiber. Each r<=k is a unit modulo e, so summing the raw counts on a fiber gives its C_(2d) raw triangle count D_d. Constancy implies e D(y)=D_d(epsilon,u).

At (1,0) the projected count is positive: choose i=T in [0,d-1], and r=1 or 2 to satisfy delta=r+i mod 2. Since k is even and >=d, k>=d+1, so these choices fit. In particular at the odd projection 0 of C_m and parity 1 the full count is positive. Write X=x mod m in [0,m-1]; since i<=k-1<m, this forces X<=k-1.

At odd projection 0 and parity 1, the full count is the number of positive r<=k-X with r=delta-X mod 2. At odd projection 1 and parity 0, it is the number of positive r<=X with the same parity. Their sum is >=(k-2)/2. Each projected triangle is <k(k+1)/(4d)+k by summing the single residue interval bound, so the sum of the two full counts is <(k+1)/(2d)+2 since k<e. This contradicts k>=d+1,k<=4d for d>=11. If d=3,5,7, the positive first count instead implies e<k(k+1)/(4d)+k<=8d+1, contrary to e>=71.

## 3. Exact row-column identity

The remaining unbounded regime is e>=71, e<=k<=4d. The following identity is valid for ALL distinct odd d,e and all even 4<=k<de-1.

For a fixed parity epsilon, regard the raw count D as a d-by-e matrix in the two odd coordinates. Under constant replication, the character expansion expresses D as a sum of row and column functions except at the single missing cell whose odd projection is epsilon. Indeed each nontrivial correction has order d,2d,e,2e (or 1,2), and depends on only one odd coordinate at fixed parity. Remove all r divisible by either d or e. Each removed term also depends on at most one odd coordinate: if d|r then the congruence modulo d is just i=x mod d, independent of the d-coordinate, and similarly for e. Thus the remaining unit-in-odd-modulus count V_epsilon on C_m has the form

    V_epsilon(u) = f(u mod d)+g(u mod e)+c_epsilon 1_{u=epsilon}.

Here |c_epsilon|<=2k: all entries are in [0,k], and a two-by-two rectangle through the missing cell expresses the spike as a difference of two sums of two entries.

Let V_epsilon^b (b=d,e) denote the analogous marginal count using the same unit restrictions gcd(r,de)=1, but only the congruence modulo b and the parity i=delta-r epsilon mod 2. Each pair counted has a unique lift to the full odd coordinate, by invertibility of r modulo m. Therefore the sums of rows and columns are V_epsilon^d and V_epsilon^e. The total is independent of epsilon:

    S = (1/2) sum_{r unit in [1,k]} (k-r+1+(-1)^delta 1_{r even}).

The row-column form now gives, whenever both odd coordinates differ from epsilon,

    m V_epsilon(u) = d V_epsilon^d(u mod d)
                      + e V_epsilon^e(u mod e) - S + c_epsilon.    (2)

Also for any u,u' distinct from epsilon modulo d the two marginal counts agree modulo e; analogously the e-marginal agrees modulo d outside epsilon. This is because the common column sum cancels and the row-function difference is an integer (read it in any column not epsilon). These are the exact congruences used in the finite remainder.

## 4. Quantitative comparable-prime exclusion

Assume e>=71 and e<=k<=4d, hence d>=19. Put sigma=(1-1/d)(1-1/e), rho=sigma/4>=1/5, A=k^2/m, R=d/e+e/d. Use centered coordinates a'=2u-1 and X=2(x mod m)-k mod m. The two test points a'=0,2 have both odd coordinates different from epsilon (d,e>=19), so (2) applies.

For a lift xi=X+zb, where b is d,e or m, rewrite the raw congruence as r a'+i-j=xi, i+j=k-r. The parity condition on i becomes

    r(a'+1-2epsilon)=k+xi-2delta mod 4.

For a'=0 or 2 the coefficient on the left is odd, so this is one residue class modulo 4. The number of positive unit r in any residue class modulo 4 up to L differs from rho L by <3. To see this, use inclusion-exclusion over 1,d,e,de with the exact floor progression counts. The signed fractional-part error is strictly between -2 and 2. The constant progression offsets cancel unless d,e both equal 3 mod 4 and the chosen residue is odd, in which case their signed sum is +1 or -1. Thus the error on a closed interval of r>0 is <=6, using the left-limit prefix at the lower endpoint.

For a'=0 the continuous permissible length is F0(xi)=(k-|xi|)_+; for a'=2 it is F2(xi)=(xi+k)/3 on [-k,k], (4k-2xi)/3 on [k,2k], zero elsewhere. Both have integral k^2. Their periodizations at step b differ from k^2/b by at most b/4 and b/8 respectively. For completeness, for a compact piecewise linear F with slope jumps J_i at positions a_i, its periodization minus its mean equals

    -(b/2) sum_i J_i B_2({(X-a_i)/b}),    B_2(t)=t^2-t+1/6.

Indeed both sides have the same second derivative as periodic distributions and zero mean. The jumps sum to zero, B_2 has range 1/4, and the positive jump masses for F0,F2 are 2,1. This gives the stated bounds.

At most 2k/b+1 lifts meet the support of F0 and at most 3k/b+1 meet that of F2. The first uses a prefix, the second an interval. For either fixed epsilon, write V_b^a' for its marginal at a', also allowing b=m for the full count. We obtain

    |V_b^0-rho k^2/b| <= rho b/4+6k/b+3,
    |V_b^2-rho k^2/b| <= rho b/8+18k/b+6.

Without the progression restriction, the unit prefix differs from sigma L by <2, again by inclusion-exclusion. Summing these prefixes and accounting for the even-r term in S gives |S-rho k^2|<=(rho+5/4)k<=3k/2. Substitute the marginal bounds and |c_epsilon|<=2k in (2), and use d+e<=2k. This yields

    |V_m^0-rho A| <= rho R/4+(43/2)k/m,
    |V_m^2-rho A| <= rho R/8+(103/2)k/m.                  (3)

If k>=216, R<=2A since d,e<=k. Thus V_m^0 >= (k/m)(rho k/2-43/2)>0. It follows that X has a representative in [-k+1,k-1]. Reflection y->1-y, x->k-x preserves uniformity, so assume 0<=X<k. Since m>3k (e>=71 and k<=4d), exactly one lift can meet the support at either test point. Now both permissible intervals are prefixes, with lengths D=k-X and (k+X)/3 respectively. The exact prefix error is <3. Divide (3) by rho>=1/5 to obtain

    |D-A| <= R/4+(215/2)k/m+15,
    |(k+X)/3-A| <= R/8+(515/2)k/m+15.

Add the first and three times the second:

    2k-4A <= 5R/8+880 k/m+60.

But A<=16, R<=5, k/m<=16/k<1/10. The left side is >=368 and the right side <152. Contradiction. Thus the comparable-prime band for e>=71 only needs k<=214.

## 5. Exact finite remainder

The preceding arguments leave only:
* e<=67, d<=k<de-1;
* e>=71, d<=k<=4d, e<=k<=214.

In both bands k even >=4, and both primes <=214. The first excludes k<d already proved, the second has no sparse cases. The following standalone C++ implementation only needs the two independent marginal congruences of Section 3, not actual incidence computation. For each prime pair and size, each delta=0,1, find all target residues T modulo d surviving the differences V_epsilon^d(u)-V_epsilon^d(1-epsilon)=0 mod e, for epsilon=0,1 and u different from epsilon. Do the transposed search modulo e only if the first set is nonempty. Every full target x has exactly one such CRT residue pair for its parity. For each r the target contributions form an interval after scaling by 1/2 modulo the marginal prime, so counts for all target residues are computed by cyclic range addition plus full periods. All loop bounds and counts are integer; no approximate arithmetic or assumed primality list.

[Exact finite certificate](../sims/primitive_even_semiprime83.cpp), compiled g++ -O3 -std=c++17:
    
    orders 749 sizes 88697 parity profiles 177394 first marginal targets 921 combined targets 0 direct checks 493711

The direct checks compare the interval counts to literal congruence/interval counts at deterministic rotating targets. The proof of the interval algorithm and the exhaustive zero combined-target check are the certificate; the direct comparisons are diagnostics. [Lean scalar checks](../sims/PrimitiveEvenSemiprime83.lean) kernel-check five inequalities, only propext and Quot.sound. The Fourier reduction, periodization and exhaustive C++ computation are not end-to-end formalized.

## Conclusion and status

Every generating difference and every target are excluded at nonmiddle reduced even size >=4, including the case with least prime 3. This is an analytic unbounded result plus a small exact finite remainder, not an extrapolation from bounded group orders. The generating case closes the last odd non-involution even-size direction in cyclic C_(2pq); the unique order-six C30 exception belongs only to a nongenerating direction. Independent review of the analytic argument and of the earlier dependencies is still needed. The companion theorem does not add an original-problem count.
