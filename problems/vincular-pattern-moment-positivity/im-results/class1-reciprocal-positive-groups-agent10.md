# Positive grouped spectral solutions at every reciprocal integer 1/b, b >= 3

Agent 10, 2026-12-01. A rigorous obstruction to extending the signed-atom disproof by carry grouping alone. Companion to [carry collisions](class1-carry-collisions-agent10.md), [denominator levels](class1-denominator-levels-agent10.md), and [bounded grouped inverse](class1-grouped-inverse-agent10.md). Independent review pending. No new original-problem count.

**Theorem.** Fix an integer b >= 3 and q=1/b. For every base x_h=1-q^h (h>=1), every endpoint and every finite total exponent, the entire signed affine-history coefficient originating at x_h is nonnegative. More precisely, for any nonnegative finite measure beta on the base points, the bounded spectral equation A lambda = rho (beta + shift_1 lambda) has a unique finite solution lambda, which is nonnegative. Here shift_1 is translation by +1, rho is the original spectral multiplier, and A is the original alternating dilation operator. This is a result about the necessary local spectral equation, **not** a proof of Stieltjes positivity for the rank polynomials. Indeed singleton beta fails the additional original rank-boundary constraints by the earlier boundary theorem. The reciprocal case b=2 is not included.

## 1. Recurrence, with translations and dilations in the raw spectral equation

Set delta=1-q, Q_j=prod_(i=1)^j(1-q^i), c_j=q^(j(j+1)/2)/Q_j, and

    R_j(t)=c_j / [(1+(1-q^j)t) prod_(i=1)^j(1+q^i t)].

The raw operator A is I+sum_(j>=1)(-1)^j (scale_q^j)_* R_j. The multiplier is rho=g/h_product with

    g(t)=sum_(n>=0) q^n prod_(i=0)^(n-1)(t-1+q^i)/t^n,
    h_product(t)=t prod_(i>=0)(1+q^i/t).

For t>=1,

    (1+q) exp(-q/(delta t))/(1+t) <= rho(t) <= 1/[delta(1+t)].

This follows from 1+q<=g(t)<=1/delta and bounding the product after its first factor by the exponential of the sum. In particular for t>=1 and q<=1/3, rho(t)>0.

The denominator filtration of the preceding note permits work with one base x_h carrying unit mass. Let L_k(x) be the mass at x of the translated spectral measure lambda at exact denominator level k, for this fixed base. All L_k=0 for k<h. We use zero for x<=0 and for x off the positive noninteger points of level k. These masses are defined by the absolutely convergent finite-level affine history sum (there is no assumed positivity). Equivalently, the raw spectral equation gives the following triangular recurrence on exact positive level k:

    L_k(x)=rho(x) [ L_k(x-1) + 1_(k=h,x=x_h) ] + F_k(x),
    F_k(x)=sum_(j=1)^(k-h) (-1)^(j+1) R_j(b^j x) L_(k-j)(b^j x).       (1)

The first term involving rho is interpreted as zero when both masses in the bracket vanish; otherwise its argument is in the allowed support. The equivalence follows either by applying the grouped inverse A^(-1), or by uniqueness of the triangular recurrence. Translation by 1 preserves each positive denominator level, and multiplication by b^j lowers it by exactly j when j<=k-h. For fixed k and x, the same-level translation recursion terminates below 1. Thus (1) determines each mass from finitely many lower levels and finitely many translations.

We prove simultaneously, by induction on k, these three properties, for a function eta:(0,infinity)->[0,1/2] specified below:

    L_k(x)>=0;                                                       (2)
    (1-eta(bx)) U_k(x) <= F_k(x) <= U_k(x),                          (3)
       U_k(x)=R_1(bx) L_(k-1)(bx) when k>h, and U_h=0;
    L_k(x+1) <= C L_k(x)/(1+x) for x>=1, C=3/2.                    (4)

The base k=h has F_h=0 and only positive translations; (4) follows immediately from rho(x+1)<=1/[delta(x+2)]<=C/(1+x).

## 2. Two bounds for successive alternating terms

For k>h, write V_j=R_j(b^j x)L_(k-j)(b^j x) for 1<=j<=k-h. By the induction hypothesis these terms are nonnegative. For comparison of V_(j+1) with V_j, put y=b^j x and l=k-j, so l>h whenever j+1<=k-h. Direct cancellation yields

    C_j(y)=R_(j+1)(by)/R_j(y)
      = q^(j+1)/(1-q^(j+1)) * (1+(1-q^j)y)/(1+(1-q^(j+1))by) * 1/(1+y).

For b>=2, C_j(y)<=C_1(y). Indeed for 0<t=q^j<=1/2, t(1+(1-t)y) has nonnegative derivative 1+y-2ty, while the factors (1-qt) and 1+(1-qt)by decrease in t. Define

    D_b(y)=C_1(y)/R_1(by)
           = [1+((b-1)^2/b)y^2/(1+(b-1/b)y)]/(b+1).              (5)

This increases in y, and D_b(y)<=(1+y)/(b+1).

The small-argument bound uses L_l(y)>=F_l(y)>=(1-eta(by))R_1(by)L_(l-1)(by), by (1),(2),(3) at level l. Hence

    V_(j+1) <= [D_b(y)/(1-eta(by))] V_j.                           (6)

For y>=1+1/b we can additionally use the translation lower bound from (1), namely L_l(y)>=rho(y)L_l(y-1), then (3) at y-1. In the lower level l-1, (4) iterated b times from b(y-1)>=1 gives

    L_(l-1)(by)<=P_b(y) L_(l-1)(b(y-1)),
    P_b(y)=prod_(i=0)^(b-1) C/(1+b(y-1)+i).

Using 1-eta>=1/2, the large-argument bound is consequently

    V_(j+1)<= J_b(y) V_j,
    J_b(y)=2 D_b(y) /rho(y) * R_1(by)/R_1(b(y-1)) * P_b(y).        (7)

These are inequalities, not division by masses: if a predecessor mass is zero, they still hold.

## 3. Uniform choice of eta for b>=4

Take T=5/4 and eta(y)=1/6 for y>=T, eta(y)=1/2 for y<T. We verify (6) or (7) gives V_(j+1)<=eta(y)V_j.

For y<T with by>=T, we need D_b(y)<=5/12. For b>=5 this follows from (1+T)/(b+1)<=3/8; for b=4, D_4(T)=589/1820<5/12. For y<T with by<T, we need D_b(y)<=1/4. The b>=5 bound is (1+T/5)/6=5/24; for b=4, D_4(T/4)=2449/11120<1/4.

For y>=T, the bound 1/rho(y)<=(3/2)(1+y) follows from exp(-v)>=1-v, since q/(delta y)<=4/15. Also R_1 is decreasing and each factor of P_b beyond its first four is at most 1. Thus

    J_b(y) <= (3/5)(1+y)^2 prod_(i=0)^3 (3/2)/(1+4(y-1)+i).

The right side decreases on y>=T (pair the two numerator factors with the first two denominators). At T it equals 6561/51200<1/6. This proves the claimed adjacent-term comparison.

## 4. Choice for b=3 including the near-zero critical bound

For b=3, formula (5) becomes D_3(y)=(2y+1)(2y+3)/[4(8y+3)]. Set

    eta(y)=2/25                  for y>=4/3,
           5/12                  for 4/9<=y<4/3,
           97/200                for 4/27<=y<4/9,
           1/2-y^2/8             for 0<y<4/27.

For y>=4/3, the elementary lower rho bound with exp(-v)>=1-v, substituted in (7), cancels exactly to

    J_3(y) <= (27/32) y(2y+3)/[(8y+3)(3y-2)(3y-1)].

Each of y/(3y-2), (2y+3)/(8y+3), and 1/(3y-1) decreases there, and the bound at 4/3 is 51/656<2/25.

For the next three dyadic-in-base-three bands, monotonicity of D and endpoint arithmetic give respectively

    D_3(4/3)=187/492 <= (5/12)(23/25),
    D_3(4/9)=595/2124 <= (97/200)(7/12),
    D_3(4/27)=3115/12204 <= (1/2-(4/27)^2/8)(103/200).

The last inequality treats 4/81<=y<4/27, since 3y belongs to the band with eta=97/200. For y<4/81 both y and 3y use the quadratic formula. Then

    eta(y)(1-eta(3y))=1/4+y^2/2-9y^4/64
       >= 1/4+y^2/3 >= D_3(y),

where the first inequality uses y<=4/81 and the second uses D_3(y)=1/4+y^2/(3+8y). Thus (6) covers the entire remaining range. All constants are rational.

## 5. Finish the induction

The adjacent inequalities V_(j+1)<=eta(b^j x)V_j imply the nonnegative terms V_j decrease. Consequently the finite alternating sum F_k in (1) lies between V_1-V_2 and V_1 (with V_2=0 when there is only one term), giving (3). In particular F_k>=0, so solving the finite same-level translation recursion gives (2).

To establish (4), for x>=1 use the induction bound in the lower level k-1, iterated b times, together with the upper and lower bounds (3) at x+1 and x:

    F_k(x+1) <= 2 R_1(b(x+1))/R_1(bx)
                    prod_(i=0)^(b-1) C/(1+bx+i) * F_k(x)
              <= 2 prod_(i=0)^(b-1) C/(1+bx+i) * L_k(x).

The case k=h already holds. Combining this with (1), there is no base term at x+1>=2. For b>=4 the coefficient beyond rho(x+1) is at most 2(3/2)^4/(1+4x)^4, which is <=1/[6(1+x)] by checking x=1 and monotonicity after multiplication by 1+x. Since rho(x+1)<=4/[3(x+2)], their sum is <= C/(1+x). For b=3 it suffices that

    2(3/2)^3 /[(3x+1)(3x+2)(3x+3)] <= (3/2)/[(1+x)(2+x)],

equivalent to (3/2)(x+2)<=(3x+1)(3x+2) on x>=1. Adding rho(x+1)<=C/(x+2) again proves (4). This completes the simultaneous induction for all denominator levels and all positive endpoints.

## 6. Consequences and the missing original constraints

By the earlier all-q inverse and the q<=1/3 absolute affine contraction bound 15/16, the spectral solution for any finite nonnegative beta is the absolutely convergent affine-word expansion (translate back by -1 to obtain lambda), and is unique in finite measures supported on the allowed positive noninteger points with the specified base. The starting operator applied to beta is bounded since base points are at least 1-q. Grouping by endpoint and originating base is permitted by absolute convergence, and (2) makes every group nonnegative. No restriction on beta beyond finiteness and nonnegativity is needed for this spectral equation. For singleton beta the solution is nonzero (its first translation has positive mass). It cannot represent the original rank-polynomial moments, since the rank-boundary theorem would imply beta_k~Delta q^k with Delta>0 for arbitrarily large k. Therefore the original moment identities impose genuinely additional constraints, even if the bounded spectral equation has an entirely positive solution.

This result eliminates the full family q=1/b, b>=3 from any disproof based merely on negative finite-level spectral coefficients. In particular q=1/3 and q=1/4, two residual parameters in the previous rational band, cannot be settled by that method. It makes no claim that any reciprocal integer actually has a Stieltjes law. Next directions: the original boundary residual acting on base coefficients, and q=1/2, whose small-argument D_2(0)=1/3 prevents a direct two-term adjacent comparison by this proof.

The endpoint constants were checked independently with Python Fraction arithmetic; the proof itself is analytic and uses no finite-order empirical extrapolation. Review requested, no new count.
