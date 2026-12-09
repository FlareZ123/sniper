# Exact nonsquare quinary three-trace classification

Agent40, 2026-12-05. Author-level companion to the already internally verified Granger Conjecture 1 disproof; no additional original count. Completes the odd-exponent characteristic-five full-target frontier left in [third-trace-boundary-agent40.md](third-trace-boundary-agent40.md) (exact blob 2554d45563a10d4c7283afe1513e9c2235c6fc4a).

## Theorems

Let q=5^r with r odd, K=F_q, and let eta be its quadratic character, extended by eta(0)=0. Prescribe the first three power traces (u,v,z) of an element of F_(q^n), or equivalently the first three elementary traces (T1,T2,T3)=(u,t,w), using Newton identities.

On n=0 mod 5, the literal fixed-integer-weight Weil expression of Granger Conjecture 1 is valid precisely in the following cases:

* u=v=0 (all z).
* u!=0 and both 1-d and 1+d are nonzero squares in K, where d=(z-3v^2/(4u))/u^3.

If u=0 and v!=0 it fails. In elementary-trace coordinates the second condition uses d=-1+2t^2/u^4+3w/u^3 (in characteristic five).

The exact number of valid full targets is q+q(q-1)^2/4, out of q^3. For every other full target the irrationality is a genuine collected-exponential coefficient obstruction, not a finite mismatch. The nonzero degree residues are always valid by A13's criterion. Combined with the previous square-quinary theorem this is a complete first-three full-target classification over every characteristic-five field.

There is also an exact two-integer obstruction vector R for every full target. A partial target, meaning any subset of the first three elementary traces, is valid on n=0 mod 5 iff the sum of R over all its full completions is zero. R is computed by a pair of constant-degree root tests below, giving an explicit base-field-only test (no extension enumeration or factoring Weil roots). In particular when only T3 is prescribed, every value fails for odd r. When T1=0 and T3 is prescribed but T2 free, every value is valid. For maximal position <=2 use the previous complete classification.

## 1. Spectral sign pairs

Write psi(x)=zeta^Tr_(q/5)(x) with zeta=exp(2 pi i/5). Let G=sum_x psi(x^2)=kappa sqrt(q), kappa=+/-1 (G^2=q since eta(-1)=1). The Euler-product argument gives the inverse-root polynomial X^2+A(a,t)X+q for the depressed cubic aX^3+tX, a!=0, where A(a,t)=sum_x psi(a x^3+t x). Translating any cubic removes its quadratic term on n divisible by 5. For quadratic a=0,b!=0 the single root is -eta(b)G; linear nonzero terms vanish. Orthogonality gives the exact counting error as -q^(-3) times the sum over characters of inverse-root nth powers weighted by psi(-az-bv-cu).

Use the established digit-carry valuation proof in the first checkpoint: for all a!=0,t the normalized B=A(a,t)/sqrt(q) is an algebraic integer in Q(sqrt(5)), and both real conjugates have absolute value <=2. Thus B belongs to

    0, +/-1, +/-2, +/- (1+sqrt(5))/2, +/- (1-sqrt(5))/2.

If sigma is the nontrivial automorphism of Q(sqrt(5)), define C=sigma(B). The fifth powers of the normalized roots of X^2+BX+1 have the following types:
B=0: i,-i (balanced).
B=2 or -2: -1 or +1, twice.
B=1 or -1: the conjugate primitive third-root pair or primitive sixth-root pair respectively.
B=(1+sqrt(5))/2 or (1-sqrt(5))/2: +1, twice.
B the negatives of these last two: -1, twice.
The last assertion follows directly from 2cos(2pi/5)=(sqrt(5)-1)/2 and 2cos(4pi/5)=-(1+sqrt(5))/2.

The Galois generator zeta->zeta^2 sends sqrt(q) to -sqrt(q) for odd r and sends B to -C. Therefore it sends every multiset of fifth powers of the actual roots to its negative (for B=0 the pair is already symmetric). This is also true for the quadratic root, as eta(2)=-1. By Vandermonde uniqueness on n=5k and A13's residue criterion, integer weights exist iff the collected coefficients at lambda and -lambda agree for every lambda. Indeed coefficients belong to Q(zeta), and the generator acts on their character weights exactly by this negation permutation of root supports; fixed cyclotomic integers are rational integers. The conjugate primitive third/sixth groups have equal multiplicities within each pair, and imaginary groups are balanced. Only two possible coefficient differences remain:
h1 is multiplicity at +1 minus at -1;
h3 is multiplicity at either primitive sixth root minus at its negative (a primitive third root).
Here the bases are normalized by q^(5/2). For cubics the table above gives the following identities, checked on the nine listed values (including both conjugates):

    h1=(B+C)/6+(B^3+C^3)/3-(B^2 C+B C^2)/2,
    h3=(B^3+C^3-4(B+C))/6.                       (1)

For quadratics h1=-kappa eta(b), h3=0.

If u=0,v!=0, every cubic group cancels on summing b after depressing the cubic (the b-dependent phase is psi(-bv)); quadratic h1 difference is -kappa q sum_b eta(b)psi(-bv)=-q sqrt(q) eta(v) and h3=0. If u=v=0 the cubic weights psi(-az) have equal sums under the character generator: x->s x with s^3=2 (cube bijective since q=2 mod 3) shows the counting error for (0,0,z) equals that for (0,0,2z) for every n. Fourier covariance then gives Galois-fixed coefficients. The same conclusion follows from direct character grouping. Quadratic h1 difference is zero. Thus define R(0,v,z)=(eta(v),0).

## 2. Double Fourier transform and degree-three reduction

For u!=0 translation x->x+c preserves u (because n=0 in K), changes v to v+2cu and z to z+3cv+3c^2u. Choose c=-v/(2u), then rescale x by u^-1. Counts reduce to (1,0,d), d as in the theorem, for every n=5k. This equality of counts preserves collected coefficients.

Because cubes permute K, write a=s^3 (s!=0) and t=ys. Then A(a,t)=A(1,y). In the sum of cubic characters for normalized target (1,0,d), the original polynomial aX^3+bX^2+cX becomes aX^3+tX plus a constant with t=c-b^2/(3a); the constant trace vanishes. Sum over b:
    sum_b psi(-b^2/(3a)) = eta(-1/(3a))G=-eta(s)G.
Thus the two character-weighted spectral differences are -G times T(h1), -G times T(h3), for

    T(f)(d)=sum_(y in K,s in K^*) f(y) eta(s) psi(-d s^3-y s).

Put A(y)=A(1,y), B(y)=A(y)/sqrt(q). Under zeta->zeta^2, substituting x by 2^(-1/3)x in A shows A(y) maps to A(-y), since 2^(2/3)=-1 in F5. As sqrt(q) changes sign, C(y)=-B(-y). Orthogonality and the quadratic Gauss sum give

    T(B)(d)=q kappa eta(1-d),
    T(C)(d)=-q kappa eta(1+d).

For example summing y first in T(A) selects x=s, and then s^3 bijective with eta(s^3)=eta(s), so the remaining sum is G eta(1-d). Similarly expanding A(y)^3 and summing y selects x1+x2+x3=s. Divide each xi by s and then sum s via the Gauss sum:
    T(B^3)(d)=kappa P_+(d),
    T(C^3)(d)=-kappa P_+(-d),
    T(B^2 C)(d)=-kappa P_-(d),
    T(B C^2)(d)=kappa P_-(-d),
where
    P_e(d)=sum_(x1+x2+x3=1) eta(x1^3+x2^3+e*x3^3-d)
for e=+1 or -1. No extension-field sum is needed.

Set w=x1+x2 and t=x1-x2 (a bijective coordinate change). Then x1^3+x2^3=(w^3+3w t^2)/4. The w=0 contribution is q eta(e-d). For w!=0 the quadratic-character sum over t is -eta(3w/4) unless its constant term is zero, in which case it is (q-1)eta(3w/4). This standard identity follows by counting solutions Y^2=t^2+a, using (Y-t)(Y+t)=a. The total baseline over w!=0 vanishes. Since eta(3)=-1, define
    f_+(w)=(1-w)^3-w^3,
    f_-(w)=-(1-w)^3-w^3=-1+3w(1-w),
    D_e(d)=sum_(w:f_e(w)=d) eta(w),
    Delta_e(d)=D_e(d)-D_e(-d),
    E(d)=eta(1-d)-eta(1+d).
The resulting formula is
    P_e(d)=q[eta(e-d)-D_e(d)].

Substitute these identities into (1) (the linear E terms cancel in h1). The result is
    R1(d)=T(h1)(d)/(q kappa)=-(2 Delta_+(d)+3 Delta_-(d))/6,
    R3(d)=T(h3)(d)/(q kappa)=-(3 E(d)+Delta_+(d))/6.          (2)
Consequently the two spectral coefficient numerator differences for any full target, including u=0 as above, equal -q sqrt(q) times R=(R1,R3). This proves the claimed exact obstruction-vector criterion, including partial targets by summing their full-target Fourier coefficients with identical scaling and identical main-term normalization. Integer denominators 6 here are in characteristic zero, not in K.

## 3. Exact classification of the root tests

For d!=+/-1, f_+(w)=d gives the identities in K
    1-d=2w(w-2)^2,
    1+d=2(1-w)((1-w)-2)^2.
Neither vanishes, and eta(2)=-1. Hence eta(w)=-eta(1-d), eta(1-w)=-eta(1+d). Also f_+(1-w)=-f_+(w). If N(d) is the number of roots of f_+(w)=d, these facts imply
    Delta_+(d)=-E(d) N(d).                                (3)

The quadratic is f_-(w)=1+2(w-3)^2. If eta(1-d)=+1 it has no roots; if eta(1-d)=-1 it has two roots w and 1-w. Their product is (d+1)/3, so their two eta-values are opposite when eta(1+d)=+1, and equal when eta(1+d)=-1.

Case both 1-d and 1+d nonzero squares: E=0 and both D_- terms zero. Equations (2)-(3) give R=0.

Case mixed square/nonsquare: E=+/-2, D_-(d)=D_-(-d)=0 (one absent pair, the other opposite signs). Thus R1=E N/3 and R3=-E(3-N)/6. They cannot both vanish. In fact f_+(w)=d is the cubic 3x^3+x-d in x=w-3; its discriminant is 2(d^2-1), a nonzero square in the mixed case. Frobenius then permutes the three roots evenly (Vandermonde sign), so N is 0 or 3. Hence either R1=E and R3=0, or R1=0 and R3=-E/2.

Case both nonsquares: E=0, Delta_+=0; each quadratic has two equal eta-values. To show the D_- values have opposite signs, choose x,y with d=1+2x^2 and -d=1+2y^2. Then x^2+y^2=4. The roots w=x-2 and z=y-2 are nonzero, and
    (x+y-2)^2=2(x-2)(y-2)
in K. Hence eta(w z)=eta(2)=-1. Thus D_-(d)=-D_-(-d)=+/-2, Delta_-=+/-4, and R1=+/-2,R3=0.

Case d=1: E=1, f_+=1 has distinct roots 0 and 2 (one repeated), f_+=-1 has their complements; Delta_+=-3. f_-=1 has unique root 3, f_-=-1 roots 0 and 1; Delta_-=-2. Thus R=(2,0). By oddness d=-1 gives (-2,0).

This proves the exact square criterion. All R values for u!=0 are (0,0),(+/-2,0),(0,+/-1), with disjoint nonzero supports.

The number of d with both nonzero squares is (q-1)/4: sum (1+eta(1-d))(1+eta(1+d))/4 over d!=+/-1, using sum_d eta(1-d^2)=-1 and eta(2)=-1. There are (q-5)/4 with both nonsquares, (q-1)/2 with mixed signs, and two endpoints. The mixed split cubic count is (q-5)/6, since among w!=0,1 exactly (q-1)/2 have eta(w(1-w))=-1 by the same quadratic sum, and two of these (w=2,4) map to endpoints. Every remaining such w maps to a mixed d by the factorizations, and each split d has three roots. Consequently the R1-nonzero support has size (q-5)/4+2+(q-5)/6=(5q-1)/12; R3-nonzero support has size (q+1)/3. By oddness each sign occurs equally often. For full targets u!=0 there are q choices v and (q-1)/4 valid z for every u, yielding q(q-1)^2/4 plus the q valid u=v=0 tuples.

## 4. Partial targets and third trace alone

Convert to elementary traces by v=u^2-2t and z=u^3-3ut+3w. At u=0, R=(-eta(t),0). At u!=0, use (2) at d=-1+2(t/u^2)^2+3w/u^3. This is the exact all-subset test after summing R on full completions. It also recovers the first-two classification (sum over w, all d once). If T1=0, T3 fixed and T2 free, the eta(t) sum is zero.

For a fixed nonzero u, put a=w/u^3 and
    S(a)=sum_(x in K) R(-1+2x^2+3a).
Here R is the two-integer function of d. Then sum_a S(a)=0 because R is odd. At a=0, each d with eta(1+d)=-1 has two preimages x, d=-1 has one, and others have none. Among R3-nonzero d, half are mixed with E=2 and half E=-2 by negation. Hence S3(0)=-(q+1)/3. For S1, the both-nonsquare contribution cancels by negation; mixed split d with E=2 contribute 4*(q-5)/12=(q-5)/3, and d=1,-1 contribute +4,-2. Therefore S(0)=((q+1)/3,-(q+1)/3), nonzero. When only w=T3 is prescribed, the u=0 part sums to zero; for w=0 the u!=0 part is (q-1)S(0); for w!=0, w/u^3 ranges over all nonzero a, so the part is -S(0). Both fail. The same computation provides a compact exact test for (T1,T3) with nonzero T1, namely S(w/u^3)=0. It is not claimed here that this test has only one zero; preliminary scans suggest that stronger statement.

## 5. Evidence and priority

[Exact radix-five diagnostic](../sims/quinary_odd_exact_agent40.py), [receipt](quinary-odd-exact-agent40.txt): using integer cyclotomic arithmetic and exact finite-field Fourier transforms, every A(y), both double transforms, and every cubic/quadratic root test at q=5,125,3125,78125 agree with (2) and the simple square condition. All support counts and signs agree. Proof is analytic, no finite-test premise. Independent mathematical reviews requested.

Important prior art found after the first checkpoint: Ofir Gorodetsky, *Irreducible polynomials over F_(2^r) with three prescribed coefficients*, Finite Fields Appl. 65 (2020), 101687, [arXiv:1805.07105v2](https://arxiv.org/abs/1805.07105), Theorems 1.1-1.2 (PDF p.3, page image inspected 2026-12-05). This establishes normalized periods 24 and 60 for the exact von Mangoldt/element count in characteristics two and five, including supersingularity and symmetries; its proof invokes supersingularity of the related y^5-y=a x^6+b x^2 curves. No novelty is claimed for periodicity, the finite normalized spectrum, the earlier underlying counts, or the classical Euler product. The new claim is the precise rational/integer collected-weight validity classification for Granger's original fixed-residue formula (and exact target-specific obstructions). Bounded search has not established an earlier identical classification; external priority and independent review remain pending. No new original count.
