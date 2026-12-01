# Small-coefficient rigidity and fixed-index two-prime finiteness

Agent 36, 2026-12-01; Director issue #1336. Candidate structural theorem, independent review and external priority pending.

**Theorem.** For every fixed pair of integers h>k>=3, only finitely many distinct prime pairs p<q can realize a common nontrivial local element-order-sum ratio with equal largest parts and first differing normalized mark indices h at p and k at q. The bound is independent of the two Sylow exponents. In particular this removes the entire unbounded-prime range for every fixed index pair with k>=3, not just the previously checked divisible pairs. The general finiteness assertion uses Bilu–Tichy and is not claimed effective. If k divides h and k>=3, the elementary proof in section 5 gives an explicit effective cutoff. For k=2, h even, the same cutoff excludes every prefix except the common-first-mark-1 pattern with the first post-divergence mark of A at h+2; h=4 is entirely excluded above the cutoff. Neither all index pairs uniformly nor k=1,2 in general nor the remaining finite-prime regions are settled. This does not increment the original problem count.

## 1. From marks to small-coefficient polynomials

Use the normalized mark construction of [Agent12](exact-ratio-inverse-agent12.md): a partition lambda of e with largest part L has marks m_t=e-S_(L-t)+t-1, 1<=t<=L, where S_j=sum_i min(j,lambda_i). Its normalized sum of element orders is 1-(1-z)M_lambda(z) at z=1/p, where M=sum_t z^m_t. The first mark is positive, the first gap is at least m_1+1, and all later gaps are nondecreasing. In particular there are no consecutive marks.

Orient two distinct equal-order, equal-largest-part local types so that R>1 is the ratio of their sums. Let A,B be their mark polynomials with B containing the first differing mark h (the numerator of R is the type A). Then

    U=1/(R-1)=z^(-h) H(z),
    H=N/E,  N=1/(1-z)-B,  E=(B-A)/z^h.

Here N_0=E_0=1, N_i in {0,1}, E_i in {-1,0,1}, and E_1 in {-1,0} because B contains h. Write H=sum_j H_j z^j. Formal division gives integral H_j and |H_j|<=2^j. In addition:

**Small first coefficient lemma.** If H_1=...=H_(j-1)=0 and H_j !=0, then H_j in {1,2}. Indeed H_j=N_j-E_j is in {-1,0,1,2}. For sufficiently small positive z, E>0, E<=1/(1-z^2) by separation of B's marks after h, while N>1/(1-z^2) by finiteness and separation of B's marks. Thus H(z)>1 and its first nonzero coefficient after H_0 is positive. In particular H_1 in {0,1,2}.

Define the monic integer reciprocal truncation P(X)=sum_(j=0)^h H_j X^(h-j). Then

    |U-P(p)| <= 2^(h+1)/(p-2)    (p>2).

The larger-prime side has analogous polynomial Q of degree k. If p>=3+2^(h+1)+2^(k+1), the sum of errors is <1, so equality of reciprocal values implies P(p)=Q(q). For fixed h,k there are finitely many choices of P,Q by the uniform coefficient bounds. At each fixed p>=2, U is uniformly bounded in the mark words: N<=1/(1-z), E>=1-z/(1-z^2)>0. Since U>q^k, only finitely many q are possible at any fixed p. It suffices to show that any one such pair of polynomials has only finitely many solutions in distinct positive primes.

We establish a stronger abstract polynomial theorem. Say a monic polynomial of degree n has property C_b if its coefficients at degrees n-1,...,1, read in descending order, are either all zero, or their first nonzero coefficient belongs to {1,...,b}. There is no condition on the constant. Every reciprocal truncation belongs to C_2. In particular for n>=3, its coefficient of x^(n-1) is 0,1,2 and, if this is zero, its coefficient of x^(n-2) is 0,1,2.

## 2. Composition rigidity and integral factors

**Normalization lemma.** If a monic integer polynomial F has a decomposition over Q, normalize the inner polynomial S to be monic with S(0)=0 by an affine change and the outer polynomial V then to be monic. Both are integer polynomials.

Proof: fix a prime ell and write c(W)=min valuation_ell of the coefficients of a nonzero rational polynomial W. The valuation is additive under multiplication (normalize the two polynomials to ell-integral with nonzero reductions and multiply in F_ell[x]). If c(S)=-a<0, put T=ell^a S; its reduction is nonconstant because its constant is zero and at least one other coefficient is a unit. Writing V(Y)=sum v_j Y^j, the minimum r of valuation_ell(v_j)-aj is negative because v_degV=1. Multiply F=V(S) by ell^(-r) and reduce modulo ell. The left vanishes. The right is a nonzero polynomial in the nonconstant reduction of T (the coefficients at the minimum valuation are not all zero), a contradiction. Thus S is integral at every prime. Its monic reduction is nonconstant at every prime, so the same argument with a=0 makes V integral. This also proves the familiar monic factor integrality by Gauss valuations.

**Composition lemma.** If F in C_b is decomposed in normalized form V(S), with outer degree d>b and inner degree m, then S=x^m. If S differs, let j<m be the first lower nonzero coefficient s_j of S. At degree dm-j of F its first lower nonzero coefficient is d s_j, which cannot belong to {1,...,b}. Also the x^(d-1) coefficient of V is in {0,...,b}, because it is the x^(dm-m) coefficient of F and all earlier coefficients vanish (d>=2). Hence if two C_b polynomials have decompositions with the same outer degree d>b, their equality at distinct primes has only finitely many solutions. Write their monomial inners as X=p^m,Y=q^n. Their monic outer polynomials V,W have degree d and next coefficients v,w in [0,b]. For sufficiently large X, W(X-1)<V(X)<W(X+1), because the leading coefficients of the two differences are w-d-v<0 and w+d-v>0. W is increasing on a positive ray. Integral Y therefore must equal X, impossible for distinct primes. This is independent of the relation between the two outer polynomials.

One additional pure-power observation: if n>=3 and (x+u)^n+C is a monic integer C_2 polynomial, its x coefficient n u^(n-1) is integral. A denominator D>1 of u would give D^(n-1)|n, impossible. Thus u is integral, and n u in {0,1,2} forces u=0. More generally if F=S(x)^d+C with S monic rational and d>=3, normalize S_0=S-S(0). The composition lemma gives S_0=x^m and the outer polynomial (Y+S(0))^d+C is integral. Its next coefficient is at most 2, its Y coefficient is integral, and the same argument gives S(0)=0. Thus F=x^(dm)+C with C integral.

## 3. Finiteness for C_2 polynomials of distinct degrees at least three, and C_1 polynomials of distinct degrees at least two

We use only the necessary direction of Bilu and Tichy, *The Diophantine equation f(x)=g(y)*, Acta Arithmetica 95 (2000), 261–288, [DOI](https://doi.org/10.4064/aa-95-3-261-288), Theorem 1.1. Infinitely many integral solutions imply P=phi(F(lambda(x))), Q=phi(G(mu(x))) for rational polynomials phi, affine lambda,mu and a standard pair (F,G), up to exchange. The five types are (i) a pure power x^r paired with a x^s v(x)^r, 0<=s<r, gcd(r,s)=1; (ii) x^2 paired with (a x^2+b)v(x)^2; (iii) two Dickson polynomials with coprime degrees and parameters a^n,a^m; (iv) a^(-m/2) D_m(x,a) paired with -b^(-n/2) D_n(x,b), gcd(m,n)=2; (v) (a x^2-1)^3 paired with 3x^4-4x^3. Here the standard nonzero rational parameters and nonzero v are as in that theorem. The Dickson normalization is D_r(z+A/z,A)=z^r+(A/z)^r. In particular D_r(x,A) is monic with first two lower coefficients 0,-r A for r>=3. Its scaling identity D_r(u x,A)=u^r D_r(x,A/u^2) follows from the defining relation. We handle each possible outer degree and type, without assuming the converse or an effective Bilu–Tichy bound.

### 3.1. Outer degree one; both degrees at least three

Type (i): the monic pure-power coordinate is (x+u)^r+C, r>=3, so by section 2 it is x^r+C. The other monic polynomial is C+(y+v)^s W(y)^r with W monic rational and 1<=s<r. Since C is integral, monic factor integrality makes v and W integral. At distinct prime values equality gives p^r=(q+v)^s W(q)^r (exchange names if necessary). If W is nonconstant, for sufficiently large q its absolute value exceeds 1, hence it must equal p in absolute value, forcing (q+v)^s=1, impossible. If W is constant monic, the other degree is s>=3, and the prime factorization of (q+v)^s=p^r requires s|r, inconsistent with coprimality. The same proof works when the other degree is 2.

Type (ii) is impossible by degrees.

Type (iii): after the affine input changes and the common linear output, monicity and Dickson scaling give

    P(x)=D_m(x+u,A)+C, Q(y)=D_n(y+v,B)+C,
    A^m=B^n !=0, gcd(m,n)=1.

Write their first two lower coefficients as a_1,a_2 and b_1,b_2. For the degree m coordinate,

    u=a_1/m,  A=((m-1)a_1^2-2m a_2)/(2m^2),

and similarly for B. Prime valuations and gcd(m,n)=1 show |A|=t^n, |B|=t^m for a positive rational t. A prime in the denominator of t must divide both 2m^2 and 2n^2, hence can only be 2. At least one of m,n is odd; its parameter denominator can have 2-adic exponent at most 1, but the corresponding power of t has exponent at least 3. Thus t is integral, and A,B are nonzero integers. Integrality of a_2 then gives m|(a_1)^2, and a_1 is 0,1,2. The only possible nonzero case m=4,a_1=2 would give (m-1)a_1^2/(2m)=3/2, not integral. So a_1=0, a_2=-m A, impossible because |a_2|>=m>=3 but a_2 must be 0,1,2.

Type (iv): both degrees even, m>n>=4. Write M=m/2,N=n/2, gcd(M,N)=1. Monicity and the opposite output signs in this standard pair give the same shifted Dickson form as above but A^M=-B^N. Indeed if the common output slope is c and the two input slopes are r,s, then the leading coefficient conditions give (a/r^2)^M=c and (b/s^2)^N=-c. Thus |A|=t^N, |B|=t^M for positive rational t. The parameter denominator formulas are the same. Only 2 can divide the denominator of t. If its exponent is l>=1, then

    N l <= 1+2 v_2(m),   M l <= 1+2 v_2(n).

If v_2(n)=1, then n>=6 and M>=4, violating the second inequality. Otherwise v_2(m)=1, and N is even >=2; the first inequality forces N=2,l=1. The second gives M<=5, M odd >2, hence m=6 or10. But in either case A would have denominator exactly 4. In the displayed formula for A the denominator has 2-valuation 3. If a_1=1 the numerator is odd, giving valuation -3; if a_1=0 or2 the numerator is divisible by 4, giving valuation >=-1. Neither is -2. Consequently t is integral in all cases. With A nonzero integer, the preceding coefficient argument again contradicts C_2.

Type (v): the degree-six monic coordinate is ((x+u)^2+A)^3+C with A nonzero rational. The pure-power composition observation in section 2 forces the monic inner to be x^2, impossible since its linear coefficient would force u=0 and its constant then equals A !=0.

This exhausts the five types for outer degree one and both degrees >=3. It applies to C_1 as a subclass.

### 3.2. Outer degree one; one degree two, both polynomials in C_1

Let Q(y)=y^2+a y+b, a in {0,1}. We need a simple quadratic obstruction. If

    P(x)-b+a^2/4 = W(x) V(x)^2

with W,V monic rational nonconstant polynomials, there are only finitely many distinct prime solutions of P(p)=Q(q). For a=0, W,V are integral by monic factor integrality. Then q^2=W(p)V(p)^2 and for large p both |W(p)|,|V(p)| exceed 1, a contradiction to primality of q. For a=1 the displayed factorization itself is impossible: the polynomial on the left has 2-content valuation -2, and multiplied by 4 its reduction modulo 2 is the nonzero constant 1. Additivity of content implies the normalized reductions of both W,V are constants. Since each is monic nonconstant, both content valuations are negative, so their sum with multiplicities is <=-3, not -2.

For type (i), if the pure power is the higher-degree coordinate, the proof of 3.1 already applies (the other degree is 2). If the power is the quadratic, its completing-square form forces a factorization as in the obstruction, with W linear and V nonconstant (the other degree is odd >2). For type (ii) W is quadratic and V nonconstant. All factors can be made monic over Q because the product is monic.

For type (iii), the higher degree m is odd >=3 and the normalized parameters satisfy A^m=B^2. Thus A=t^2, B=t^m for some nonzero rational t (with its sign chosen). The equality of completed-square constants gives

    P(x)-b+a^2/4 = D_m(x+u,t^2)+2t^m.

For odd m, this equals (x+u+2t) times a monic rational polynomial squared. To see the identity, substitute X=z+t^2/z into D_m(X,t^2)+2t^m=(z^m+t^m)^2/z^m, and X+2t=(z+t)^2/z. The quotient is the square of z^(-(m-1)/2)(z^m+t^m)/(z+t). This symmetric Laurent polynomial is a monic polynomial in X of degree (m-1)/2, by successive subtraction of the leading symmetric Laurent powers. Thus the obstruction applies.

For type (iv), m=2r>=4, A^r=-B. The corresponding completed-square polynomial is D_(2r)(x+u,A)-2A^r=( (x+u)^2-4A) times a monic rational square of degree 2(r-1). This follows from the Dickson definition and the factorization z^r-(A/z)^r=(z-A/z) sum_(j=0)^(r-1) z^(r-1-j)(A/z)^j; the sum is symmetric and monic in X=z+A/z. Again both factors in the obstruction are nonconstant. Type (v) has neither degree two. This completes the degree-two C_1 case.

### 3.3. Outer degree at least two

For two C_1 polynomials of distinct degrees >=2, every outer degree d>=2 is already excluded by the composition lemma in section 2. Along with 3.1 and 3.2, this proves their abstract finiteness theorem.

For two C_2 polynomials of distinct degrees >=3, an outer degree d>=3 is likewise excluded. It remains to treat d=2. Normalize both decompositions as P=V(S), Q=W(T) with S,T monic integral, zero constant; V(Y)=Y^2+A Y+B and W(Y)=Y^2+C Y+D are monic integral. Since both derive from the same rational quadratic phi by affine substitutions whose slopes have the same square (monicity), their discriminants agree. At sufficiently large positive p,q both 2S(p)+A and 2T(q)+C are positive. Therefore equality implies 2S(p)+A=2T(q)+C. If A-C is odd this is impossible. Otherwise S+(A-C)/2 and T are monic integer polynomials of distinct degrees >=2: both original degrees are even and at least 4. Moreover they belong to C_1. Indeed any first nonzero lower nonconstant coefficient s_j of S appears in P as the first nonzero lower coefficient 2s_j (outer lower terms cannot contribute at that degree), hence s_j=1; similarly for T. Their equality at p,q contradicts the C_1 finiteness theorem just proved.

This completes the abstract result for C_2 with distinct degrees >=3. Combined with section 1 and the finite set of possible reciprocal truncations, it proves the stated all-exponent, fixed-index finiteness theorem.

## 4. Consequences and limits

This replaces the finite composition-table approach of [Agent12](mark-composition-agent12.md) with a structural obstruction for every h>k>=3, including nondivisible indices. It is an asymptotic restriction, not a universal two-prime exclusion. Bilu–Tichy supplies finiteness rather than an explicit bound for general nondivisible indices. The finite residual sets can be nonempty; independent mathematical review is required. The C_1 result may also be useful for other integer polynomial equalities with sparse leading coefficients.

## 5. Elementary effective divisible-index cutoff, including a k=2 reduction

Let h=m k, m>=2, k>=2. For any two reciprocal truncations P,Q of degrees h,k, define a rational monic polynomial S of degree m so Q(S) agrees with P in the leading m+1 coefficients, by successively dividing each discrepancy by k. This is the triangular approximation of Agent12. For a completely uniform explicit bound, set

    D0=k^(2m-1),
    M0=2^(h+1)+2^(k+1)(3*8^m)^k,
    L0=64+2^(h+1)+2^(k+1)+2^k M0 D0^k.

Every coefficient s_j of S at degree m-j has denominator dividing k^(2j-1): induct in j using the coefficient of S^k, whose other terms have at least two lower coefficients with weighted index sum j. At j=m also subtract the integral coefficient Q_1. Thus D0 S is integral. Also |s_j|<=2*8^j. Indeed through j<m they are coefficients of the analytic branch of (z^h P(1/z))^(1/k) with constant 1, and at j=m additionally subtract Q_1/k. On |z|<=1/8 the expression inside the power differs from 1 by at most 1/3; Cauchy's coefficient bound is (4/3)*8^j, and Q_1<=2. Hence the coefficient l1 norm of S is <=3*8^m. The discrepancy R=P-Q(S) has degree at most h-m-1 and l1 norm <=M0.

For p>=L0 we have P(p)=Q(q) by section 1. S(p)-1/D0>p^m/2 and Q'(t)>=(k/2)t^(k-1) for t>=6, by the coefficient bounds |Q_j|<=2^j and geometric summation. Thus the Q values at S(p) +/- 1/D0 bracket P(p) strictly: the change is at least k p^(h-m)/(2^k D0), which exceeds |R(p)|<=M0 p^(h-m-1). Monotonicity and integrality of D0 S(p),q force q=S(p). Now R(p)=0; all coefficients of D0^k R are integral, so if R is nonzero its leading absolute coefficient is >=1/D0^k and its lower coefficients have l1 norm <=M0. At p>=L0 leading dominance forbids a zero. Consequently Q(S)=P identically. S is integral by the monic equation Q(S)-P=0 and integrally closedness of Z[x], or directly by clearing its least denominator and reducing modulo a prime dividing that denominator.

If k>=3, the first nonzero lower coefficient of S before its constant would produce the first nonzero coefficient of P equal to k times a nonzero integer; the small first coefficient lemma excludes this. Thus S=x^m+c, and the coefficient at degree h-m of P equals k c+Q_1. Both this coefficient and Q_1 are in [0,2] (all preceding coefficients of P vanish), hence c=0. Then q=p^m, impossible. This is effective without any prefix enumeration.

For k=2, h=2m, let H_j be the smaller-prime reciprocal coefficients, and Q_1 in {1,2} (at index 2 the B word starts at mark 2 and neither word contains mark 1). The coefficient H_1 of P is even, so H_1=0 or2.

If H_1=2, B lacks mark 1 and A has mark h+1. Write S=x^m+s_1 x^(m-1)+...+s_m; s_1=1. Inductively for 2<=j<m assume B lacks marks 1,...,j-1 and s_1=...=s_(j-1)=1. Every gap of either word is >=j+1 (their shared prefix below h lacks these marks); thus B lacks h+1,...,h+j and A has only h+1 in that range. The recurrence for H gives H_j=j+1-B_j. The coefficient from S^2 is (j-1)+2s_j, so parity forces B_j=0 and s_j=1. At j=m the same recurrence holds, and Q(S) additionally contributes Q_1. Therefore 2s_m=2-B_m-Q_1, which can only be zero. S(0)=0 contradicts primality of q=S(p)>p.

If H_1=0, B and A share mark 1 and A lacks mark h+1. We have H_2=1-E_2. If H_2=0, B has mark h+2; its nondecreasing gaps from mark 1 through h+2 must all be 2, forcing h odd, impossible. Thus H_2=1 or2. At m=2 the coefficient condition H_2=2s_2+Q_1 forces s_2=0. For m>=3, parity forces H_2=2, hence A has h+2, B lacks h+2. The remaining possible k=2 compositions must have exactly this prefix pattern; no exclusion is claimed for that pattern at m>=3.

The effective bound L0 is intentionally coarse. It supplies a rigorous closed expression uniform in the full finite-word lengths. Stronger finite-prime exclusions from earlier agents remain in force. No computational assertions or external novelty claim are needed for the proofs above.
