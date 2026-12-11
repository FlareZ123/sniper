# Colored triangle-to-tetrahedron inequality in all degrees, and balanced realizations through degree ten

Agent 78, 2026-12-11. Author-level companion theorems for Bell–Skandera Question 5.1, the stronger balanced version of the already internally verified ordinary f-vector conjecture. Independent review and external priority are pending.

**Theorem 1.** If f(t)=product_v(1+alpha_v t) has positive integer coefficients, constant 1, degree d and only real roots, its coefficient sequence through degree four is realizable by a d-colorable simplicial complex. In particular the triangle-to-tetrahedron inequality a_4<=K_3^d(a_3) holds in every d>=4.

**Theorem 2.** The full d-colorable realization assertion holds for d<=10 (previously d<=7), with no coefficient size bound.

The proofs use the original FFK colored shadow characterization, the established normalized irreducible reduction and quadratic leading-digit cap of [A48](colored-support-and-rank-two-agent48.md), the [integer-root majorization](integer-root-majorization-agent48.md), and the [all-degree top-rank theorem of A26](normalized-top-rank-agent26.md). The new sharp trace-conditioned envelope and variance-conditioned cap apply at every rank. For rank three we give an analytic proof for d>=100 and exact finite exclusion for d=9..99; d=8 is part of the second theorem. The computations exclude all possible violations, rather than searching a coefficient-height window.

## 1. Notation and inherited reductions

Write a_j=e_j(alpha), B_j=binom(d,j), A_j=a_j/B_j, S=a_1 and mu=S/d. Denote by T_r(n,j) the j-clique count of a balanced complete r-partite graph on n vertices (balanced nonnegative integer part sizes). K_i^d is the FFK upper operator described in the linked A48 proof. In a leading-digit interval n, L=T_d(n,i)<=a<T_d(n+1,i), the exact recurrence is K_i^d(a)=T_d(n,i+1)+K_(i-1)^(d-1)(a-L). For i=2 it is K_2^r(t)=T_r(s,3)+T_(r-1)(tau,2), s maximal with T_r(s,2)<=t, tau=t-T_r(s,2).

Factorization over Z and joins reduce to irreducibles. For irreducible reciprocal monic integer P of degree d>=2, the positive alpha are distinct and avoid integers. Subtract the integer floor of their minimum; it suffices to treat the normalized polynomial with 0<alpha_min<1, because upward integer shifts preserve balanced realizations by adding new vertices in each color and combining old faces with any choices in unused colors. This construction also preserves any skeleton (coefficients of degrees at most the desired rank); joins preserve the skeleton assertion. Thus one may prove all low-rank inequalities just for normalized irreducibles. Norm and Newton yield A_j>=1. The strict Turan cap a_j<T_d(S,j) for 2<=j<=d follows from A48 integer-root majorization, strict Schur concavity, and the absence of integer roots. Hence any leading digit n at rank i>=2 satisfies d<=n<S. The previously proved quadratic cap says any violation has n<3d^2.

For d>=5 the trace bound of Smyth, Tr(alpha)>1.7719d, gives integer T=floor(17719d/10000)+1 <=S. Also a_j>=ceil(B_j T/d) for 1<=j<d: if the norm N=a_d>=2 use normalized Newton log concavity between A_1 and A_d; if N=1 use the same trace bound for the reciprocal algebraic integer to get A_(d-1)>=T/d. Reference: Smyth, [Totally positive algebraic integers of small trace](https://aif.centre-mersenne.org/item/10.5802/aif.975.pdf), theorem in section 1; the five exceptions have degrees at most four. The previously established discriminant pairing bound A_j>=(sqrt(5)/2)^min(j,d-j) is also used in the small-degree checker.

## 2. New sharp envelopes

### 2.1 Fixed trace and coefficient

For 2<=i<d, with given mu and A=A_i, let u in (0,mu] be the unique solution

    A = u^(i-1) [i mu-(i-1)u].

Then the following sharp bound for the degree-(i+1) derivative relaxation holds:

    A_(i+1) <= U(A,mu) = [(i+1)mu-i u] u^i.                (2.1)

Indeed take the monic degree-(i+1) derivative of the original monic polynomial product(t+alpha). Its normalized elementary coefficients through rank i+1 are exactly A_j, and its roots are real negative, so write positive root parameters y_1,...,y_m (m=i+1), with arithmetic mean mu. Set P=product y_j=A_(i+1), r=P/A and z_j=r/y_j. Then sum z=m, product z=r^i/A, and sum 1/z=m mu/r.

At fixed positive product and sum m, the maximum of sum 1/z is attained at one small coordinate and m-1 equal large coordinates, or the all-equal case. For nonconstant vectors the feasible set is compact and the gradients of sum and log-product are independent. At a maximizer -1/z^2=lambda+eta/z, hence there are at most two values p<q and lambda=1/(pq), eta=-(1/p+1/q). If the small value occurs twice, the tangent vector varying two such coordinates oppositely is tangent to both constraints, and the Lagrangian Hessian on it is positive since the diagonal at p is (2+eta p)/p^3=(1-p/q)/p^3>0. This contradicts the second-order condition for a constrained maximum. Thus there is at most one small coordinate. (The all-equal case is the product-one endpoint by AM-GM.)

Invert this maximizing z-vector. The new y-vector has i equal smaller coordinates v, one larger w, the same product P and the same A, and mean mu' >= mu. From A=v^(i-1)[i mu'-(i-1)v] and 0<v<=A^(1/i),

    mu' = [A/v^(i-1)+(i-1)v]/i,
    P   = [(i+1)A v-v^(i+1)]/i.

The first expression decreases in v, the second increases, so mu'>=mu implies v<=u and P<=U(A,mu). This proves (2.1) with equality attainable in the derivative relaxation. At fixed A the bound decreases as mu increases. At fixed mu it is increasing and convex in A on [0,mu^i], because differentiation of the two parametric expressions in u gives dU/dA=(i+1)u/(i-1). The actual upper b=a_(i+1) is B_(i+1) U(a_i/B_i,mu). An exact bisection enclosing u/mu from above therefore certifies an upper bound.

### 2.2 Fixed trace and variance

Write V=sum(alpha_v-mu)^2. For every j>=2 and nonnegative vector with fixed S,V,

    a_j <= B_j (mu-delta)^(j-1)[mu+(j-1)delta],
    delta=sqrt(V/[d(d-1)]).                                 (2.2)

For j=2 this is equality. For j>=3 maximize e_j on the compact nonnegative vectors with these moments (the case of maximum zero is trivial). For any triple, fix its sum and sum of squares. Its pair sum is fixed, and in e_j the only varying term is the triple product times e_(j-3) of the other entries. The maximum triple product is attained at two equal smaller entries and one larger entry: after centering the triple, the cubic moment maximum at fixed sum of squares follows by Lagrange multipliers, or by the two-value solutions. The new small entry is nonnegative, and is positive when the original triple has at least two positive entries, since the centered variance is then strictly below 2s^2/3 for sum s. At a global maximizer with e_j>0 there are at least j positive entries, so a zero and two positive entries could be replaced to strictly increase e_j. Thus all entries are positive. Any triple of three distinct entries, or two larger equal entries and one smaller, could also be strictly improved. Therefore all but one entry are equal and smaller, and their values are mu-delta and mu+(d-1)delta, giving (2.2). Its right side is decreasing in delta on [0,mu]; hence any lower bound on V gives a valid upper cap.

For normalized irreducibles, take q the nearest integer to mu. The conjugate squared differences (alpha-q)^2 are nonzero totally positive algebraic integers of degree at least d/2; the degree bound follows since alpha solves a quadratic over the square field. Their trace, with multiplicity, is >1.7719d for d>=9, or at least d by the integer norm in d=8. Consequently V >= T' - d(mu-q)^2, with T'=floor(17719d/10000)+1 for d>=9, T'=d for d=8. Also alpha_min<1 and Cauchy give p_2=sum alpha^2 >=1+(S-1)^2/(d-1). For integer m>=1, the other d-1 factors of the nonzero integer product of (alpha-m)^2 have product >=m^(-2), while the minimum root contributes at least (m-1)^2. Therefore

    p_2-2mS+d m^2 >= (m-1)^2 + (d-1)m^(-2/(d-1)).

The left side is integer, so rounding the last summand up is valid. In addition at fixed S, Schur concavity and alpha_min<1 give the cap obtained from (1,(S-1)/(d-1),...,(S-1)/(d-1)). The checker takes the minimum of these caps and the strict Turan cap; for (2.2) the square root is rounded downward, safely enlarging the cap.

The other envelope, independent of S, is A48's min-root bound: if a=a_i, let w>=1 solve a=C(d-1,i)w^i+C(d-1,i-1)w^(i-1). Then b<=C(d-1,i+1)w^(i+1)+C(d-1,i)w^i. Both numerator and denominator of its derivative in a show the bound is convex: writing A=C(d-1,i), F=C(d-1,i-1), E=C(d-1,i+1), the derivative is w[(i+1)Ew+iA]/[iAw+(i-1)F], increasing in w. Upward rounding of w is safe.

## 3. Analytic rank-three exclusion for d>=100

Assume a violation b=a_4>K_3^d(a), a=a_3, n the leading digit. By Section 1 S>=n+1. If S=n+1 set s=S; otherwise use the virtual trace s=n+2 (the envelope (2.1) decreases in trace). In this section mu=s/d>=1, r=d-1, D=T_d(s,3)-a>0, and let B_j=binom(d,j). Write C0=B_3 mu^3-T_d(s,3), the balanced third-coefficient deficit. For the balanced integer vector of trace s, its centered moments V0,M30,M40 satisfy V0<=d/4, |M30|<=V0, M40<=V0. Elementary symmetric expansions about the mean give

    T_d(s,3)=B_3 mu^3-(d-2)mu V0/2+M30/3,
    T_d(s,4)=B_4 mu^4-(d-2)(d-3)mu^2 V0/4
                 +(d-3)mu M30/3+V0^2/8-M40/4.

Thus 0<=C0<=d^2 mu/8. Put Delta=D+C0=B_3 mu^3-a. For the rank-three envelope let u=mu(1-z), 0<=z<=1. Then

    A_3=mu^3(1-3z^2+2z^3),
    U(A_3,mu)=mu^4(1-6z^2+8z^3-3z^4).

In particular, writing U_b=B_4 U,

    T_d(s,4)-U_b >= (d-3)mu D/2 - E - E0,               (3.1)
    E = B_4 mu^4(4z^3-3z^4),
    E0 = d^2 mu/20.

Indeed the balanced residual after canceling the variance terms is (d-3)mu M30/6+V0^2/8-M40/4, bounded below by -(d-3)mu d/24-d/16 >=-E0.

Each vertex increment from n to s has r remaining colors of mean at most mu, so its increment in triangles is at most binom(r,2)mu^2. There are at most two increments; hence D<=d^2 mu^2 and Delta<=9d^2 mu^2/8. As B_3>=d^3/7, z^2(3-2z)=Delta/(B_3 mu^3)<=63/(8d mu)<=.07875. First z<.3, then z<.2 using 3-2z>=12/5, and finally z^2<=(5/13)Delta/(B_3 mu^3). Since 4B_4/B_3^(3/2)=(d-3)/sqrt(B_3)<=sqrt(6/d),

    E <= (3/5) Delta^(3/2)/sqrt(d mu).                   (3.2)

### 3.1 Colored rank-two shadow curvature

Let M=T_r(m,2) with m/r<=mu, and 0<=t<=M. Define G(t)=binom(r,3)(t/binom(r,2))^(3/2). Then

    T_r(m,3)-K_2^r(t)
      <= (d-3)mu (M-t)/2 - 10(M-t)^2/(41 d mu) + E1,
    E1 = (11/50)d^2 mu^2,                               (3.3)

and E1 can be omitted for t=0.

Proof: Maclaurin gives T_r(m,3)<=G(M). On (0,M], G'<= (r-2)mu/2 at M, and half the minimum second derivative is at least (r-2)/(8 binom(r,2)mu)>=10/(41d mu) for d>=100. Thus G(M)-G(t) has the linear-minus-quadratic bound (also at t=0 by continuity). For t>0 take the leading digit v of t, residual tau=t-T_r(v,2), and mean nu=v/r<=mu. With centered variance W<=r/4 and |third centered moment|<=W, the inequality (1-x)^(3/2)<=1-x on [0,1] gives

    G(T_r(v,2))-T_r(v,3) <= (r-2)nu W/3+W/3.

The additional G increment is at most (r-2)(nu+1/r)tau/2, by the derivative at T_r(v+1,2). FFK's additional term T_(r-1)(tau,2) is at least (r-2)tau^2/[2(r-1)]-(r-1)/8. Maximizing the resulting linear-minus-quadratic in tau proves

    G(t)-K_2^r(t) <= (r-2)(r-1)(mu+1/r)^2/8
                       +(r-2)r mu/12+r/12+(r-1)/8
                    <= (11/50)d^2 mu^2.

For the last inequality, (r-2)(r-1)(mu+1/r)^2<=r^2 mu^2 for mu>=1 (pair the factors 1-1/r and 1-2/r with 1+1/r), and d>=100. When t=0 both G and K are zero. This proves (3.3).

### 3.2 Actual trace s=n+1

Here D=M-t in the single vertex increment with m=n-floor(n/d), t=a-T_d(n,3). By FFK and (3.3),

    T_d(s,4)-K_3^d(a) <= (d-3)mu D/2 - 10D^2/(41d mu)+E1.

We show the quadratic term exceeds E+E0+E1. The shifted-square trace bound gives actual V>(3/2)d. Apply (2.2) at V=3d/2, or equivalently use the maximum centered third moment <=V^(3/2) and the decreasing variance envelope. Since V0<=d/4,

    D >= (5/8)(d-2)d mu-(5/8)d^(3/2)-d/12
      >= (27/50)d^2 mu.                                (3.4)

Here (3/2)^(3/2)/3<5/8, and for d>=100 the last inequality follows by dividing by d^2 mu. The min-root cap at (1,(s-1)/(d-1),...) has variance d(mu-1)^2/(d-1) and nonpositive centered third moment. For mu>=4 this implies

    D >= (d-2)d mu (mu-1)^2/[2(d-1)]-d^2 mu/8
      >= (49/50)(9/32)d mu^3-d^2 mu/8.

Using (3.4) to absorb the last term yields D>=(11/50)d mu^3; the same bound follows directly from (3.4) when mu<4. Also C0<=D/4, so (3.2) implies E<=(17/20)D^(3/2)/sqrt(d mu). Relative to the curvature term Q=10D^2/(41d mu), we get

    E/Q <= 19/(4 sqrt(d)),
    E1/Q <= 49/(10 sqrt(d)),
    E0/Q <= 3/(4d).

For E1/Q use D>=max((27/50)d^2 mu,(11/50)d mu^3): the maximum of min(mu/[(27/50)^2 d],d/[(11/50)^2 mu^3]) is sqrt(27/11)/[(27/50)^2 sqrt(d)]. The displayed constants are verified by squaring positive rational inequalities. Their sum <=.9725<1 at d=100 and decreases. Combining with (3.1) gives K_3^d(a)>U_b>=b, a contradiction.

### 3.3 Actual trace S>=n+2

Use s=n+2. Let M0=T_r(n-floor(n/d),2), D0=M0-t, and D1=T_r(n+1-floor((n+1)/d),2). Then D=D0+D1, 0<=D0<=D1. The two applications of (3.3), the second with t=0, give the same linear term minus Q=10(D0^2+D1^2)/(41d mu), plus just E1. The balanced mean for D1 is at least mu-1/r, whence

    D1>=binom(r,2)(mu-1/r)^2-r/8 >= (9/20)d^2 mu^2.

The last inequality follows for d>=100, mu>=1 using r>=.99d, r-1>=.98d, 1-1/r>=.98, and 1/(8d)<=.00125. Thus C0/D1<=5/18. For x=D0/D1 in [0,1],

    (23/18+x)^(3/2)/(1+x^2)<=2.

Squaring, bound x^3<=x^2: 4(1+x^2)^2-(23/18+x)^3 is at least the positive quadratic (4-(23/18)^3)-3(23/18)^2 x+(7-3(23/18))x^2, whose discriminant is negative and leading coefficient positive. Now (3.2) gives E/Q<=15/(2 sqrt(d)); also (E0+E1)/Q<=6/d from the lower bound on D1. The sum is <=.81<1 at d=100. Again K_3^d(a)>U_b>=b. This completes the analytic proof for all d>=100 without a coefficient or trace bound.

## 4. Exact finite rank-three check, d=9..99

The [C++ checker](../sims/rank3_colored_agent78.cpp), blob c18a1d36fbd55b68d99f6eb3e9180531c2094099, scans d<=n<3d^2 (A48 cap) and discards a below the trace-derived coefficient bound. It treats S=n+1 using the cap (2.2) with nearest-integer norm bound and min-root fixed-trace cap; the entire S>=n+2 regime uses the smaller trace max(n+2,T) in (2.1). For each interval it first tries constant lower bound T_d(n,4)+1 on a violating b, then affine lower supports on K_3(a)+1.

An affine lower support is obtained by relaxing the nesting constraints on lower FFK digits, independently choosing them up to maximal caps M2=n-floor(n/d)-1, M1=M2-floor(M2/(d-1))-1. At slope ell>=0 each digit minimizes T_r(v,j+1)-ell T_r(v,j) by including exactly increments whose slope <=ell, since the increment slope T_(r-1)(v-floor(v/r),j)/T_(r-1)(v-floor(v/r),j-1) is nondecreasing. This follows from coordinatewise monotonicity of e_j/e_(j-1) (Newton). Any resulting affine support is a valid lower bound, even without the exact nesting property; A48 has proved the stronger exact hull property. Use an arbitrary near-midpoint slope and binary search for its independent minimizers. Since both upper envelopes are convex, strict exclusion at both endpoints excludes the whole subinterval. Otherwise bisect and use the exact FFK operator at any unresolved singleton. Termination follows by finite bisection; any surviving singleton causes nonzero exit, not a success.

All decisions use integers and GMP. The long-double bisection only proposes an upper rational grid bracket, which is checked by exact cross multiplication in the increasing defining polynomial, with an exact bisection fallback. The output upper value is increasing in the bracket parameter on its domain. The largest n+1 is 29403; on the tested LP64 platform all native integer Turan counts and binomial intermediate products for ranks <=4 fit signed 64 bits, with larger powers and cross products in GMP or 128 bits.

Reproduce: g++ -O3 -std=c++17 rank3_colored_agent78.cpp -lgmpxx -lgmp -o rank3; ./rank3 9 99. Columns PASS d, leading intervals, nonempty actual-trace cases, virtual-trace cases, adaptive nodes, singleton exact tests. Aggregate: **91 degrees, 978514 leading intervals, 317411 actual-trace cases, 978514 virtual-trace cases, 1170302 adaptive nodes, 2 singleton tests, zero survivors.** All ranges ran locally. The two singleton tests were d=9 and both passed. The full finite checker does not require the small-degree prefix method except at d=8.

## 5. Exact degree 8–10 completion

[Python checker](../sims/balanced78.py), blob f6758b1597220083ea54f47476f04fe569e58e73. For each rank 3<=i<=d-2 (other ranks covered by A48/A26), enumerate leading intervals d<=n<3d^2. The relaxed independent increments of each lower digit sorted by slope yield a convex affine lower polygon beneath FFK: at fixed sum of increments a, taking the cheapest fractions first minimizes the sum of b increments over the relaxed independent fractional problem. The maximal caps are M_i=n and M_(j-1)=M_j-floor(M_j/(d-i+j))-1; the sum of maximal digit increments equals T_d(n+1,i)-1-L, checked in code. Thus the whole leading interval is covered. For each affine segment let bl(a) be a lower bound on a violating b (support+1, or the constant lower bound on b). Exclude by endpoint comparisons with Newton/Maclaurin and the convex min-root envelope. For remaining [l,r] the fractional affine function bl(a)/a is monotone, so min endpoints yields a lower bound rho on A_(i+1)/A_i. Newton gives S/d<=A_i/rho^(i-1). Enumerate all integer traces max(n+1,T)<=S<=floor(d r/[B_i rho^(i-1)]), apply cap (2.2), and narrow the lower a by the same trace inequality. Convex endpoint exclusion with (2.1) or the min-root envelope followed by adaptive integer subdivision leaves only a finite list (n,a,b_min,S), where b_min=max(K_i^d(a)+1,coefficient lower bound). Upper grid brackets are exact rational at scale 2^40; every exclusion is a strict safe comparison.

Complete the exclusions by enumerating only necessary coefficient prefixes through i+1, grouped by the fixed integer trace S and candidate a_i. In a group put m=min a_i, M=max a_i and rho=min(B_i b_min/[B_(i+1) a_i]). Newton bounds every earlier a_j below by B_j(m/B_i)^(j/i) and above by B_j(M/B_i)/rho^(i-j), together with (2.2) and the arithmetic lower bounds. The inverse of monotone (2.1) supplies further lower bounds successively backward from m. At a known prefix through j-1, Newton also implies A_i<=A_j(A_j/A_(j-1))^(i-j), yielding the exact integer root lower bound on a_j. These are all necessary conditions, not sufficiency assumptions.

For each possible next coefficient, the normalized monic derivative prefix polynomial must have distinct real negative roots. The algorithm tests strict Hermite positive definiteness by integer Newton power sums and fraction-free Bareiss elimination, as in A48's checker. For a degree k prefix extension, its derivative is fixed; if exact rational root brackets for the derivative can be found by recursive sign-change bisection, the signs of the extension at consecutive critical points must alternate. Horner interval evaluation with constant term zero and the known positive scaling of the unknown coefficient gives safe integer lower and upper bounds on that coefficient. If brackets cannot be certified, no exclusion is made by this step. The Hermite test independently verifies each retained prefix. This is the standard derivative enumeration of totally positive integer polynomials (Smyth), strengthened here by the new envelopes and FFK pair restrictions.

Additionally the original power sums p_j computed from the coefficient prefix must make the Gram matrices (p_(s+t)) and (p_(s+t+1)) positive definite at every tested size: the former is the sum of squares at distinct real roots, the latter weighted by positive root parameters. For even known moment degree 2m (m<=3), each integer polynomial q of degree m, leading coefficient 1 or 2, other coefficients from -3..3 in the shifted variable x-floor(S/d), has q(alpha) nonzero by irreducibility. The integer norm and AM-GM imply sum_v q(alpha_v)^2>=d. These necessary inequalities are tested exactly; the finite test set need not be exhaustive. No potential counterexample can be discarded by one of these conditions.

At rank i the search uses every surviving a_i in its group and every possible integer next b>=b_min within the necessary bounds. A surviving prefix causes nonzero exit; no full-degree completion is required because no such prefix survived. Reproduce python3 balanced78.py 8 10 (stdlib only, assertions enabled). Exact local aggregate, after deduplicating necessary pair tuples:

| d | (n,a,b_min,S) tuples | adaptive pair nodes | prefix recursion nodes | target a_i prefix tests | surviving prefixes |
|---:|---:|---:|---:|---:|---:|
|8|1328|3734|1016|265|0|
|9|564|1754|358|0|0|
|10|1704|4049|619|0|0|

Together with the established degree <=7 result and ranks 1,2,d-1 in all d, this proves Theorem 2. The rank-three portion of d=8, the exact checker d=9..99 and Section 3 prove Theorem 1. Normalization, upward shift and joins extend both results to arbitrary integer coefficient heights and reducible polynomials, as in Section 1.

## 6. Status and future work

The full original balanced question remains open here: normalized ranks 4<=i<=d-2 for d>=11, except the already established A26 region d>=6000(d-i)^(3/2). The present proof does not change the count of distinct verified original solutions. Both sharp envelopes are general rank tools; the trace-conditioned bound is stronger than the cubic Jensen condition alone at i>2. The rank-three curvature comparison suggests generalizing to higher fixed ranks, or strengthening the prefix enumeration at high rank by resultant and moment-lattice bounds. Early degree-11 tests excluded ranks 3..8, but the highest unresolved rank was not completed in this checkpoint and no degree-11 theorem is claimed. The accompanying [Lean certificate](../sims/ColoredRankThree78.lean) (blob 01d99de6ac53140154eb2d0a93ccfd01790493b1) was checked locally with Lean 4.36.0-rc2: three homogeneous polynomial identities (standard axioms only) and fourteen exact rational arithmetic comparisons collected in the axiom-free declaration constants. This is not a formalization of the full analytic theorem. Independent reruns/reviews and scoped external priority assessment remain outstanding.
