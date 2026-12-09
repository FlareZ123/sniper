# Complete higher cyclic prime-power unique-involution singleton classification

Agent 18, 2026-12-09; issue #4276. Author-level companion, independent nonauthor reviews and scoped external priority pending; no additional original-problem count. Extends A83's prime-square result `60cc234eb583f56e6ea0db6c25bfec6caf354c28` and odd/small-even result `b26e829c8be5648a3c11e4335d869e4d88ae0eee` to every higher cyclic prime power. The proof below includes the needed signed-layer and nonzero-target bridges.

## Theorem

Let p be any odd prime, E>=3, m=p^E, A=C_m, G=C2 x A. Delete 0 and the unique involution (1,0), so the remaining point set is U=C2 x (A\{0}). A block is a k-subset of U with sum (sigma,t). A positive 1-design means strictly positive and constant replication at every point of U. For the reduced nontrivial range 2<=k<=m-1, a positive 1-design exists **if and only if** t=0, k is even, and either k<p or k=m-1. Either sigma is allowed. All sizes 2<=k<=2m-4 follow by complementation.

The proof is unconditional, with an explicit finite integer certificate (not a conjectural cutoff or a sweep of unbounded group orders). Together with A71/A83 this settles unique-involution deletion for every cyclic odd prime power. The other deleted directions and non-prime-power/noncyclic odd factors are not claimed here.

## 1. Signed-layer reduction, positivity and odd sizes

The sum of U is zero, so complementation sends (k,sigma,t) to (2(m-1)-k,sigma,-t), preserving positive uniformity in the nontrivial range. For even k=2j, translation by (1,0) preserves both target coordinates and swaps the layers; write r_u for their common replication. Let T_u count k-subsets of the two labeled copies of A\{0} containing (0,u), with projected sum t but no parity condition. Let R_u count j-subsets of A\{0} containing u with projected sum t/2. Then

    2 r_u = T_u + (-1)^(sigma+j) R_u.                     (1)

Indeed, the parity-signed count among the forced k-subsets cancels by switching a singleton other than the forced point whenever any singleton fiber exists (their number is even). The surviving all-double blocks correspond exactly to R_u and have parity j. The switching is a literal fixed-point-free involution, using a fixed order of the fibers to select the singleton.

For odd k=2j+1, the analogous difference of the two layer replications over u is (-1)^(sigma+j) times the number of j-subsets S of A\{0,u} with u+2 sum(S)=t. The involution switches the forced singleton at u and another singleton if present. To exhibit a nonzero difference, choose T of j-1 nonzero distinct elements and write v for the final double fiber; set u=t-2 sum(T)-2v. At most 2j possibilities for v are forbidden by u,v in T union {0}. The equality u=v has at most one solution if p!=3. For p=3,j=1 it has at most three solutions and m>=27. For p=3,j>=2, fix j-2 elements and vary the last element of T so that t-2 sum(T) is outside 3A: there are m-j+1>m/3 available choices, and exactly one forbidden coset of size m/3. Then u=v has no solutions. Since m>=2j+3 throughout the reduced odd range, a valid witness remains. Hence all odd sizes are excluded.

At t=0 and any even k in the reduced range, nonemptiness is explicit: choose k/2 disjoint inverse pairs of nonzero elements of A, then choose one layer for each element to prescribe sigma. At k=m-1 the complement has the same target and swaps containment/noncontainment, so replication is constant and positive.

## 2. Nonzero projected targets are impossible

For a character eta of A of order d, the full character product is (1+z^d)^(m/d), since d is odd. Over A\{0} divide by 1+z; for the two-copy count square the product. Forcing a labeled point over u multiplies by z eta(u)/(1+z eta(u)); character orthogonality extracts the projected target. For R substitute eta^2 for its character, so the target phase is eta(-t), and the forced exponents are doubled. Expanding the inverse factors at even k, the numerator constant terms in (1), summed over all characters, give precisely

    2 r_u = C - F(t,u) + J(t,u),
    F(t,u) = sum_(1<=h<=k, h u=t) [k-h+1+epsilon 1_(h even)],
    epsilon=(-1)^sigma.                                  (2)

Here C is constant in u and J collects positive numerator powers from the nontrivial characters, whose orders d satisfy 1<d<=k. (All trivial-character terms are constant.) Every such term is invariant under u->u+z with z in B=intersection_(d|m,1<d<=k) dA. An empty intersection is A. Because k<m, B contains the unique order-p subgroup.

For k=2 and t!=0 the only possible partner of a point with projected coordinate t is a deleted point, so positive uniformity fails. For even k>=4, let t!=0 have order D. If D>p, choose z of order p in <t>. Then u=t+z generates <t>; the solution indices for h u=t are h congruent to h0 modulo D, where h0 congruent to 1 modulo D/p but h0!=1, so h0>=1+D/p>=4. Compare with h congruent to 1 modulo D at point t. The weights in (2) are nonnegative, nonincreasing, and strictly decrease over any shift of at least two; the initial weight k>0 gives a strict total gap. Both points are nonzero and in the same B-coset. If D=p, compare t and -t, in the same B-coset: residues 1 and p-1 give a strict gap for p>=5. For p=3,epsilon=-1 the first weights at 1 and 2 differ by 2; for epsilon=1,k>=6 the weights at 4 and 5 differ by 2, and for k=4 the unmatched weight at 4 is 2. Thus J cancels but F differs in every case. This excludes every nonzero t.

It remains to consider t=0 and even k. For k<p, all nonzero u have order at least p, the point events in (2) vanish, and every nontrivial numerator correction is absent. Hence this band is uniformly positive.

## 3. Exact adjacent valuation-orbit contrast

Use s in 1..E-1 to index the two points u_s=p^(E-s), u_(s+1)=p^(E-s-1) of respective orders p^s,p^(s+1). For their contrasts set

    M=p^s, d=m/M, X=k+1, j=k/2,
    a=floor(k/d), b=floor(j/d)=floor(a/2), R=X-ad (1<=R<=d),
    S_N(q)=(-1)^q binom(N-1,q),
    rho_e(x)=x mod e in [0,e-1], c_e(x)=rho_e(x)(e-rho_e(x)).

Use Delta_T=T_(u_s)-T_(u_(s+1)), Delta_R=(-1)^j(R_(u_s)-R_(u_(s+1))) with the latter R_u from (1), not the scalar R above. Uniformity requires Delta_T+epsilon Delta_R=0 for every s. Introduce the integer

    Z_d=(M-1)[(2M-1)((p-1)R^2-c_p(X))-2a(p-1)dR]
             -(p-1)d^2 a(M-a).                           (3)

For v=1..s define

    C_v=(p+1)c_(p^v)(X)-c_(p^(v+1))(X)-p c_(p^(v-1))(X),
    L_v=rho_(p^(v+1))(j)+p rho_(p^(v-1))(j)-(p+1)rho_(p^v)(j).

The exact closed contrast formulas are

    -2pM Delta_T = S_(2M)(a) Z_d/[(M-1)(2M-1)]
                  + sum_(v=1)^s C_v S_(2M/p^v)(floor(a/p^v)),       (4)
    -pM Delta_R = S_M(b)[(p-1)(j-dMb/(M-1))+rho_p(j)]
                  + sum_(v=1)^s L_v S_(M/p^v)(floor(b/p^v)).         (5)

Derivation (including signs and truncation). Substitute z=-y in the character coefficient from Section 2; since k even for T and with the sign (-1)^j absorbed for R, each forced term has the common negative sign. For the character layer of order e=d p^v, the Ramanujan sum difference at h is

    d p^v [p^v|h, p^(v+1) not|h]
       - d p^(v-1) [p^(v-1)|h, p^v not|h],

where the second term is omitted for v=0; layers e<d give zero. This follows by subtracting the elementary exact-order character sums e[e|hu]-(e/p)[e/p|hu]. After selecting numerator exponent e i, the inverse denominator for T gives weighted sums H_q(K)=sum_(1<=h<=K,q|h)(K-h+1), for R unweighted J_q(K)=floor(K/q), at K=k-ei or j-ei. Their elementary formulas are

    H_q(K)=(K+1)^2/(2q)-(K+1)/2+c_q(K+1)/(2q),
    J_q(K)=(K-rho_q(K))/q.

For v=0 the T weighted Ramanujan contribution divided by d is [(p-1)(K+1)^2-c_p(K+1)]/(2p); the R counterpart is [(p-1)K+rho_p(K)]/p. For v>=1 the quadratic and linear terms cancel exactly, leaving C_v/(2p) or L_v/p. Because d>=p, e is a multiple of all their residue moduli; these residues do not depend on i. Therefore the higher-layer sums collapse to S_N by the alternating binomial partial-sum identity. The v=0 moments use

    sum_(i=0)^a (-1)^i binom(N,i)=S_N(a),
    sum i (...) = S_N(a) N a/(N-1),
    sum i(i-1) (...) = S_N(a) N a(a-1)/(N-2).

These follow from Pascal and falling-factorial absorption, with negative lower binomial index zero. For N=2M, expansion of (X-di)^2 and X=ad+R gives the quotient

    R^2 - 2adR/(2M-1) - d^2 a(M-a)/[(M-1)(2M-1)].

For N=M the first moment gives (5). The orthogonality factor d/m=1/M yields (4)-(5). All a<=M-1 and b< M, so the leading S terms are nonzero. An independent exact signed-sum implementation and forced-subset dynamic programming corroborate (4)-(5) (Section 7).

For the initial band p<=k<Q=p^(E-1), compare s=1. The nonconstant numerator corrections are absent since every active order is at least Q>k. Direct orthogonality gives Delta_T=-sum_(h<=k,p|h,p^2 not|h)(k-h+1) and Delta_R=-# {h<=j:p|h,p^2 not|h}. The weighted sum is strictly larger than the unweighted count (each h<=j has weight >=j+1; if none, h=p contributes). Thus no positive uniformity. From now on assume k>=Q.

## 4. Binomial dominance forces exact polynomial zeros

When d=p or p^2, M>=p^2 and k>=Q=m/p, a>=M/p. Define positive A=binom(2M-1,a), B=binom(M-1,b), C=binom(2M/p-1,floor(a/p)). Each higher T binomial coefficient is <=C and each higher R coefficient is <=B: embed its chosen subset in the larger universe by adding a fixed number of elements from the complementary part (the index difference is at most M/p-1 for comparison with C, at most (M-1)/2 for B, and the extra universe is large enough). Also |C_v|<=p^(2v+2)/2, |L_v|<=2p^(v+1). Summing the geometric series gives total T error <=p^2 M^2 C; from j=db+rho_d(j) and b/(M-1)<=1/2, the absolute R leading bracket is <=(p-1)(d+1)<=2pM. Hence the total signed R error in the scale of (4) is <=10pM B. If Z_d!=0, the first term of (4) has absolute value >=A/[(M-1)(2M-1)]>A/(2M^2), since Z_d is integral. Sufficient strict conditions for exclusion are therefore

    A/C > 4p^2 M^4,          A/B > 40p M^3.               (6)

Vandermonde bounds A/C >= binom(2M-2M/p, a-floor(a/p)), A/B >= binom(M,ceil(a/2)). Both lower indices are on the increasing half, since a<=M-1, and the first upper index is >=M. For p>=13, a>=p ensures those indices >=12 and >=7. Use binom(M,q)>=(M/q)^q. Conditions (6) follow from M>=p^2 and p^14>4*12^12, p^7>40*7^7 (true at p=13 and increasing). This proves Z_d=0 whenever uniformity holds in this range. Alternatively for any p>=3, M>=p^4 gives a>=p^3>=27 and indices >=12 and >=10. Conditions follow from p^30>4*12^12, p^27>40*10^10 (true at 3 and increasing). Thus if E>=4 and p>=13, or E>=6 for any odd p, both Z_p=Z_(p^2)=0. For E=3,p>=13, at least Z_p=0.

For the cubic case E=3,p>=211, put d=p^2, M=p, a=floor(k/p^2). The higher T layer contributes <=p^4/2, the higher R term <=2p^2, and the R leading bracket <=p(p^2+1); total error <=p^4+6p^3 B in the scale of (4). If a>=20, then A>=binom(p,20)>4p^6 and A/B>=binom(p,10)>24p^5, by the same product bound and p^14>4*20^20, p^5>24*10^10 (true at 211). The error is <A/(2p^2), again forcing Z_(p^2)=0. This leaves only cubic p>=211 with top digit 1<=a<=19.

## 5. Two consecutive polynomial zeros are impossible away from the middle

For d=p, let M1=m/p, a1=floor(k/p), r=X-pa1 in [1,p]. Since c_p(X)=r(p-r), (3) simplifies to Z_p=p Z, where

    Z=(M1-1)[(2M1-1)r(r-1)-2a1(p-1)r]-(p-1)p a1(M1-a1).    (7)

At r=1, Z<0 for a1>=1. At r=p,

    Z=p(p-1)(M1-1-a1)(2M1-1-a1),

which vanishes precisely at a1=M1-1, k=m-1. At r=p-1,

    Z=(p-1)(a1-2M1+1)[pa1-(p-2)(M1-1)],

and neither factor can vanish: a1<=M1-1, and the second would imply p divides 2. Thus for any nonmiddle zero, 2<=r<=p-2. Modulo p, (7) gives r(r-1-2a1)=0. Write a1=pA+b0 with 0<=b0<p. There exists delta in {0,1} with

    2b0=r-1+delta p.                                     (8)

In the d=p^2 equation the residue R=r+pb0. Write M=m/p^2, so M1=pM, p|M. For arbitrary d the expansion of (3) is

    Z_d=(p-1)[M_d(2M_d-1)R_d^2+M_d(d-2X)R_d+X^2-mX]
                -(M_d-1)(2M_d-1)c_p(X), M_d=m/d.         (9)

Subtracting the two zero equations and dividing by (p-1)M gives

    V X=U M+W,
    V=2(R-pr),
    U=-2p^2r^2+2R^2+2(p+1)c_p(X),
    W=2r^2+p(r^2-3r-2b0 r)-p^2 b0^2+p^3 b0.

By (8), U=2p^2(b0^2-r^2+r+delta r); hence VX=W mod p^3. Also (9) with d=p, M1 divisible by p^2 and X congruent to r mod p, gives

    Z_p congruent to (p-1)X^2-c_p(X) (mod p^3).

Indeed the linear-in-M1 bracket is (p-1)(-r^2-2Xr)+3c_p(X), which is zero modulo p, and all other M1 terms vanish mod p^3. Therefore (p-1)W^2-c_p(X)V^2 is zero modulo p^3. But (8) gives

    V=2r-p(r+1)+delta p^2,
    4W congruent to 8r^2-8pr-p^2[4delta r+(r-1)^2] (mod p^3).

Expansion yields the exact modular obstruction

    16[(p-1)W^2-c_p(X)V^2]
         congruent to 32p^2 r^2[(r-1)^2+4delta r] (mod p^3).

The bracket equals (r-1+2delta)^2, and p is odd prime, with r and r-1+2delta strictly between 0 and p. Thus the right side is not divisible by p^3, contradiction. This proves the claimed adjacent-layer obstruction, not just asymptotic incompatibility. The Lean file kernel-checks this integer contradiction given the usual prime-divisor property, with all polynomial/modular identities and no custom axiom.

## 6. Cubic residual is a fixed finite integer problem

Only E=3,p>=211, top digit c=floor(k/p^2) in 1..19 remains after the dominance and two-layer obstruction. For a nonmiddle zero of (7), r is interior and (8) holds. Write X=p^2 c+p b0+r. The p^3 congruence in Section 5 used only Z_p=0; it implies (p-1)X^2-r(p-r) is divisible by p^3. Expansion using (8) gives

    4[(p-1)X^2-r(p-r)] congruent to p^2 L(r) (mod p^3),
    L(r)=3r^2-(2+4delta+8c)r-1.

Consequently L(r)=ell p for an integer ell!=0 (if ell=0 then r divides 1). To bound ell independently of p, (7) with M1=p^2 and a1=pc+b0<=p(c+1) yields

    r(r-1) = [2a1(p-1)r + (p-1)p a1(p^2-a1)/(p^2-1)]/(2p^2-1)
             < 2(c+1)r+(c+1)p.

The two inequalities follow separately using p>=3, a1<=p(c+1), p^2-a1<=p^2. Hence r^2 <= (2c+3)r+(c+1)p, so r^2/p<=3c+4. As r<p, |ell|<=17c+19 by the triangle inequality. These bounds cover all large primes, without any estimated cutoff in p.

Now substitute p=P/ell, P=L(r), and a1=A2/(2ell), A2=(2c+delta)P+ell(r-1), in Z/(p-1)=0. Clearing the nonzero denominator 4ell^4 gives the integer polynomial

    F(r)=4ell(P+ell)[(2P^2-ell^2)r(r-1)-A2(P-ell)r]
                              -P A2(2P^2-ell A2)=0.      (10)

For fixed c,delta,ell this is a polynomial only in r. Its constant term is

    -(2c+delta+ell)[2+ell(2c+delta+ell)].

If nonzero, every positive integer root divides its absolute value. If zero, take the first nonzero coefficient (divide F by the largest power of r that divides it); the same divisibility holds. The code constructs (10) as an exact integer coefficient list for all zero-constant cases, verifies it is not the zero polynomial, and uses that first nonzero coefficient. For completeness, if the constant vanishes then ell<0 (c>=1,delta>=0); the highest-degree term before clearing denominators has coefficient (3/ell)^3[2-3(2c+delta)/(2ell)] at r^8, nonzero. Thus these are genuinely finite divisor lists. No prime testing is needed in this large-prime tail: test all admissible positive odd integer p=P/ell>=211, r<=p-2, with (8), parity of k, reduced bounds, and exact Z=0, thereby covering composites as well.

The exact [Python certificate](../sims/cyclic_power_certificate18.py) tests c=1..19,delta=0,1,1<=|ell|<=17c+19; 14,364 polynomials (40 zero constants), 569,549 positive divisor candidates r>=2, 618 surviving integer admissibility tests, zero roots of (7). The maximal first-nonzero-coefficient absolute value is 49,645,824. Therefore no cubic large-prime residual exists.

For cubic 13<=p<211, test the necessary scalar (7) with M1=p^2. For each of the 4,199 pairs (prime p, 1<=r<=p), Z is a quadratic in a1 with leading coefficient p(p-1). Its other two coefficients are -(p-1)[2(M1-1)r+pM1] and (M1-1)(2M1-1)r(r-1). An integral root requires a nonnegative perfect-square discriminant and divisible numerator in the quadratic formula. The exact isqrt test of both roots, k even, Q<=k<m-1 yields no candidate. This is exhaustive for this finite prime interval.

For p=3,5,7,11 and E=3,4,5, the only missing cases after Section 4, directly compute the exact bottom s=1 contrast for every even Q<k<=m-1, both signs. The certificate evaluates the raw finite alternating binomial sum from the derivation of (4)-(5) rather than the closed formula. All 181,022 comparisons give precisely 24 allowed middle profiles (two signs for each p,E); no unexpected vanishing. Initial band excluded analytically. This finishes every case of the theorem.

## 7. Reproduction, scope and review status

Run `python problems/subset-sum-higher-design-strength/sims/cyclic_power_certificate18.py`. Uses only Python integer arithmetic and math.comb/isqrt. The finite tail is an exhaustive proof certificate after the analytic reductions, not sampling. Independent forced-subset DP for p^E=27,81,25 (two labeled copies and single copy, literal forced point deletion) checks 316 signed individual contrast cells. The closed formulas (4)-(5) are also checked against the raw Ramanujan weighted sum on 9,244 cells. Both PASS. The number of original open problems solved is not incremented.

Run `lean problems/subset-sum-higher-design-strength/sims/CyclicPowerSingleton18.lean` with Lean 4.36.0-rc2. The modular two-layer obstruction is a complete kernel-checked integer implication from the exact zero equations, interior residue bounds, (8), and the usual prime-divisor property. Supporting universal algebraic identities, cubic digit congruence and numerical threshold inequalities pass with only propext, Classical.choice, Quot.sound (threshold theorem axiom-free). The file does NOT purport to formalize the group-character derivation, Vandermonde estimates, or finite Python coverage inside the kernel. Independent reviewers should check the exact signed coefficients, exhaustive finite reduction, and priority, not treat scalar checking as the full group theorem.
