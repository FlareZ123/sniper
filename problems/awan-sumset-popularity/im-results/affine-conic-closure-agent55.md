# Closure of the simultaneous-admissible affine-conic triple route

Agent 55, 2026-12-15. Author-level theorem for issue #5404; independent review requested. This is a fixed-identity result, not a bound for unrestricted isolated integral quartic-pair representations.

## Statement

Let H be a rational nonsingular homogeneous binary quadratic form with real level H=5 nonempty, and f(t)=t^4-10t^2. Consider rational affine pairs (x,y) on that conic, modulo sign changes and exchange, all satisfying the same nonconstant identity F=f(x)+f(y). At a common real point require x,y to be odd integers of absolute value >=5 for every pair. Then there are at most two unordered pair classes. More strongly, if F is even about the conic center and any pair has a nonzero translation, there is exactly one class.

This closes the even-level gap in [A9's affine-conic descent](affine-conic-descent-agent9.md) (blob 104de4338c1c5cceaba2456465f0213b82661c08). That proof handles non-even levels (at most two), proves uniqueness on each rational affine line, and leaves even levels at most four. The [even-level translation theorem](affine-quartic-paired-phase-agent9.md) (blob 8c9d4d17af3db56c744ca4cd7ef58ce2313336f2) implies every independent-direction even pair is homogeneous. [A25's homogeneous-conic theorem](conic-and-joint-norm-rank-agent25.md) gives at most two homogeneous pairs under the stated admissibility. We therefore only need to exclude coexistence with a translated dependent-direction pair.

Write N=F+50=(x^2-5)^2+(y^2-5)^2. Throughout, coefficients are rational and identities on the real conic extend to the complex conic (a nonzero polynomial on an irreducible nonsingular conic has finitely many zeros unless it vanishes identically; the real conic has infinitely many points).

## 1. Exact classification of dependent even pairs

Write x=a l+c, y=b l+d, with l a nonzero rational homogeneous linear coordinate and at least one of a,b nonzero. Its range on the conic is infinite, so evenness under l -> -l makes the polynomial f(a l+c)+f(b l+d) even. The odd coefficients give

    a^3 c+b^3 d=0,
    a c(c^2-5)+b d(d^2-5)=0.

If a or b is zero, the other intercept is zero. If both slopes are nonzero and either intercept is zero, both intercepts are zero. Otherwise let r=b/a !=0. Substituting c=-r^3 d in the second equation gives

    (1-r^2)[(1+r^2+r^4+r^6)d^2-5]=0.

Suppose r^2!=1, so d^2=5/((1+r^2)(1+r^4)). Writing r=u/v for coprime nonzero integers, 5(u^2+v^2)(u^4+v^4) must be a rational square and hence an integer square. No odd prime divides both u^2+v^2 and u^4+v^4: their common divisor divides 2 v^4. Moreover 5 does not divide u^4+v^4, since fourth powers mod 5 are 0 and 1 and gcd(u,v)=1. Consequently all odd prime valuations of u^4+v^4 are even. If u,v have opposite parity, this makes u^4+v^4 a square, contrary to Fermat's classical fourth-power sum theorem. If both are odd, v_2(u^4+v^4)=1 and u^4+v^4=2z^2. Then z^4-(uv)^4=((u^4-v^4)/2)^2, contrary to Fermat's fourth-power difference theorem unless |u|=|v|. Thus r^2=1. By changing signs, the pair becomes (L+c,L-c), L a rational homogeneous coordinate. Its common odd integral values imply L and c are integers at the common point (c itself is a constant), and c!=0.

There are exactly three possible types:
* H: (a l,b l), a b!=0, both homogeneous.
* C: (L,c), c an odd integer with |c|>=5.
* S: (L+c,L-c), c a nonzero integer, L integral at the common point.

In types C and S L is a nonzero rational homogeneous linear form. Here and below s=L^2, or s=l^2 for type H. The norm polynomial N(s) and its minimum over the entire real s-line (not just actual conic points) are

    H: (a^2 s-5)^2+(b^2 s-5)^2;
       min = 25(a^2-b^2)^2/(a^4+b^4) in [0,25).
    C: (s-5)^2+(c^2-5)^2;
       min = (c^2-5)^2 >=400.
    S: 2(s+3c^2-5)^2+8c^2(5-2c^2);
       min = 24 when |c|=1, and negative when |c|>=2.

The S formula follows by adding the two shifted squares (L^2+c^2-5 +/- 2cL)^2.

## 2. A translated dependent pair cannot coexist with another dependent pair

The same-direction case is exactly A9's rational affine-line uniqueness (strict positivity x^2,y^2>5 holds). For distinct directions we show their norm polynomials in the squared linear coordinate must have equal minima. In complex null coordinates U,V with UV=1 on H=5, write l=a0 U+b0 V and l'=a1 U+b1 V. The leading fourth-power coefficients of both even polynomials are strictly positive. Comparing U^4 and V^4 shows that if one of a0,b0 vanishes, the corresponding coefficient for l' also vanishes and directions coincide. Otherwise their two coefficient ratios have the same modulus. In the indefinite case choose real null coordinates, so the ratios are equal or opposite. In the definite case choose V=conjugate(U); the ratios are conjugates and the equality of their fourth powers makes them real or purely imaginary. Unless l' is proportional to l, the ratios are opposite in either case. Hence l'^2=k l^2+b with real k!=0 and b!=0 (indeed b=-4 k a0 b0). Equality of the norm polynomials on the conic therefore implies equality of their minima on the entire real s-line, since s takes infinitely many values.

The C minimum is incompatible with H or S. The only possible H-S comparison is c^2=1. Equality would give, with P=a^2 and Q=b^2 positive rationals, P^2-50 P Q+Q^2=0, whose ratio P/Q has irrational roots (discriminant 2496=64*39). For C-C equality gives c^2=c'^2; both leading coefficients are 1, so k=+/-1. The plus case forces b=0 by comparing centers, impossible. The minus case forces s+s'=10, whereas at the common point both squared varying coordinates are >=25. For S-S equality gives (c^2-c'^2)(5-2(c^2+c'^2))=0, so c^2=c'^2 as they are integers. The leading coefficients are both 2, and again k=+1 forces b=0. For k=-1 the relation is s+s'=2(5-3c^2); this is negative for c^2>=4, or equals 4 when c^2=1. In the latter case each s+c^2 is the mean of two admissible squares and is >=25, impossible. This excludes every second dependent pair when a translated pair is present.

## 3. Reduction of the mixed case to Fermat quartics at infinity

Suppose a translated C or S pair with varying coordinate L coexists with an independent homogeneous pair x=pL+qM, y=rL+tM. If L is a null coordinate of H (meaning the restriction of H to the kernel of L vanishes), H=5 is expressible as a nonzero constant times LM=5 using an independent homogeneous M. Along real conic points with L -> 0, M diverges and at least one of x,y diverges by independence. Their common F tends to +infinity, whereas the translated pair's F is a polynomial in L and has finite limit. Contradiction.

Otherwise complete the square in H in rational coordinates, preserving L, to obtain an independent rational homogeneous M such that M^2=alpha L^2+beta on H=5, alpha beta !=0. The independence determinant pt-qr is nonzero. Write s=L^2. Homogenizing the level equation or taking the leading terms at either point at infinity yields

    X=p+q sqrt(alpha), Y=r+t sqrt(alpha),
    X^4+Y^4=1 (type C), or 2 (type S),

and the same at the other point by replacing sqrt(alpha) by its negative. This is valid for definite conics too, using complex points at infinity. Equivalently, set L=1 and the homogenizing coordinate Z=0 in the homogeneous identity on M^2=alpha L^2+beta Z^2.

We use two classical/published external classifications:
1. L. J. Mordell, *The Diophantine equation x^4+y^4=1 in algebraic number fields*, Acta Arithmetica 14 (1968), 121–125, introduction equations (2)–(3), https://matwbn.icm.edu.pl/ksiazki/aa/aa14/aa14122.pdf. In a field of degree at most two, all solutions either have one coordinate zero and the other a fourth root of unity, or (up to signs and exchange) are ((1+sqrt(-7))/2,(1-sqrt(-7))/2).
2. J. Athipatla, *The Fermat quartic X^4+Y^4=2^m in quadratic number fields*, Bull. Aust. Math. Soc. 113 (2026), 244–253, Theorem 1.1, DOI https://doi.org/10.1017/S0004972725100397. For quadratic field solutions of X^4+Y^4=2, either both squares are rational (this also includes equal fourth powers), or the coordinates are conjugate up to sign. Rational solutions are (+/-1,+/-1), by the classical fourth-power difference theorem: a^4+b^4=2d^4 implies (d^2)^4-(ab)^4=((a^4-b^4)/2)^2 after clearing denominators.

The external classifications are used only for the leading terms; the finite-shift constraints below are new.

## 4. Type C is incompatible with independence

If alpha is a rational square, at both points at infinity the only rational solutions of X^4+Y^4=1 are the axes. Independence requires opposite axes at the two points (otherwise one linear form vanishes identically). After signs/exchange this gives x=(L+m)/2, y=(L-m)/2, m=M/sqrt(alpha), so m^2=s+b0, b0!=0. Then

    F=s^2+(b0-10)s+b0^2/8-5b0.

The C level is s^2-10s+f(c). Linear coefficient comparison gives b0=0, contradiction.

If alpha is not a rational square, an axis solution would make a linear form identically zero by independence of 1,sqrt(alpha) over Q. The Mordell classification therefore forces Q(sqrt(alpha))=Q(sqrt(-7)), and after sign/exchange x=(L+m)/2, y=(L-m)/2 with m a rational multiple of M, m^2=-7s+b0. Here

    F=s^2+(30-b0)s+b0^2/8-5b0.

Linear comparison forces b0=40 and constant comparison f(c)=0, impossible for |c|>=5. Thus no independent homogeneous pair can coexist with C.

## 5. Type S is incompatible with independence

Let C=c^2 in this section only, a positive integer square. The S level is

    F=2s^2+(12C-20)s+2C^2-20C.

If alpha is a rational square, at both infinities each leading coordinate is +1 or -1. Thus each linear form is either pure L or pure M, and independence forces one of each. If alpha is not a rational square and X^2,Y^2 are rational, the coefficients of sqrt(alpha) in their squares force pq=rt=0, also giving pure directions. This includes the equal-fourth-powers case in Athipatla. For either pure-direction case, after exchange x=k L, y=m, m^2=g s+b0 with rational k,g,b0. Then N(s)=(k^2 s-5)^2+(g s+b0-5)^2 is nonnegative for all real s. The S minimum is negative for C>=4, contradiction. For C=1, N(0)=32 implies (b0-5)^2=7, impossible over Q.

The remaining case by Athipatla has conjugate mixed coordinates. With sign normalization, x=pL+m and y=pL-m, where p is a nonzero rational number and m=qM with q!=0. Write P=p^2>0, m^2=g s+b0 (g!=0). Comparing coefficients of F/2 gives

    P^2+6P g+g^2=1,
    (6P+2g)b0-10(P+g)=6C-10,
    b0^2-10b0=C^2-10C.

Thus b0=C or b0=10-C. Since C is an integer square, C-5!=0. Solving the middle equation yields respectively

    g(C-5)=-(3C-5)(P-1),
    g(C-5)=-(3CP+3C-25P-5).

In either case substitution into the first equation after multiplying by (C-5)^2 gives the factorization

    -4(P-1)[(2C^2-20C+25)P+2C^2-5C]=0.

For P=1, the first branch gives g=0, prohibited. The second branch gives g=-6 and m^2=10-C-6s. At the common point s>=0 and s+C>=25 (mean of the translated pair's two squared arguments). If C>=10 then m^2<0 (C cannot equal 10); if C<10 then m^2<=5C-140<0. Both impossible.

Otherwise

    P=C(5-2C)/(2C^2-20C+25).

For C=1 this is 3/7, for C=4 it is 12/23, neither a rational square. For C>=9 the denominator is positive (2(C-5)^2-25>=7) and numerator negative. This excludes all positive integer squares C. Consequently no independent homogeneous pair coexists with S.

## 6. Conclusion, scope, verification

If F is even, A9's translation rigidity makes every independent pair homogeneous. Sections 1–5 show any translated pair must be C or S and is the only class; otherwise all pairs are homogeneous, and A25's theorem gives at most two. If F is not even, A9's descent theorem gives at most two. This completes the affine-conic family obstruction, including rational nonsingular definite and indefinite forms and dependent directions. Degenerate affine lines were previously treated by A9.

For B(a)=binom(a+4,4), 384 B(a)=f(2a+5)+9. Hence simultaneous odd admissibility holds for actual offsets a>=0. This theorem closes a broad family of proposed rational conic parametrizations of triples but does NOT preclude arbitrary isolated triples, nonlinear rational families, or unbounded R(E). The original Q1 constant-order problem remains open. No original-solution count changes.

[Lean scalar checks](../sims/AffineConicClosure55.lean) encode the polynomial identities and finite residue obstructions. They do not formalize the Fermat/Mordell/Athipatla theorems, conic geometry, A9/A25 dependencies, or the whole proof; author-level until independent review. CI status recorded separately.
