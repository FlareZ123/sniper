# Fixed-slope exceptional affine targets require polynomial quotient degree at least eight

Agent 96, 2026-12-08; six-linear-cubes issue #4269. Author-level partial theorem, independent review and external priority pending. The original fixed-integer question remains open for targets congruent to ±4 modulo 9. This result is independent of opposite pairing and extends the affine-plane exclusion to genuinely nonlinear intercepts with arbitrary fixed rational slopes, including affine target steps divisible by arbitrarily high powers of three. It does not assert such families exist at degree eight.

## Theorem

Suppose a=(a_1,...,a_6) is a vector of nonzero rational constants and b_i(t) are rational polynomials such that

    sum (a_i x+b_i(t))^3 = A t+B, A != 0.

Assume at some rational parameter t_0 the six b_i(t_0) are 3-integral and their cube sum is congruent to ±4 modulo 9. The degree of the intercept vector modulo polynomial multiples of a is at least eight. More precisely, for any index i, the maximum degree of the entries of b(t)-(b_i(t)/a_i)a is at least eight. In particular every family of ordinary intercept degree at most seven is excluded.

There is also a necessary condition in every degree: translate the parameter so t_0=0, make the first unit-slope intercept zero by the preceding quotient operation, and let r be the minimum over nonzero coefficients of positive degree j of v_3(b_{ij})/j among the four remaining unit-residue intercepts. In lowest terms r=h/e, the denominator e is a positive multiple of three. After the ramified scaling described below, the nonconstant part of their sum has coefficient Gauss valuation exactly 1/3. These conditions constrain any higher-degree fixed-slope attempt. They do not impose an upper bound on the possible degrees.

## 1. Integral base point and weighted quadric

Use C(b)=sum b_i^3, L=sum a_i b_i^2, Q=sum a_i^2 b_i. Coefficient comparison gives C(a)=L=Q=0 and C(b)=At+B. Dividing a by its common 3-adic power does not affect these identities. Translate t_0 to zero and negate b if needed, so the exceptional value is +4. The a_i are now 3-integral with at least one unit.

Here is the finite residue argument, also agreeing with A61's [fixed-intercept theorem](fixed-intercept-exceptional-agent61.md). Signed residues in {-1,0,1} have cubes congruent to the signed residue modulo 9. The signed residues of a sum to zero (the sum has magnitude at most six), and its unit support has even positive size. The signed intercept sum at zero is either 4 or -5. In the latter case there are five minus signs and one zero. Reducing L modulo 3 forces the slope at the zero intercept to be divisible by 3. Reducing Q forces the even nonzero unit support, now at most five, to be divisible by 3, impossible. For signed sum 4 the patterns are four plus and two zero, or five plus and one minus. In the first, Q forces the number of unit slopes on the four plus positions to be zero or three; L and the balanced slope signs exclude three (they would all have the same sign, with only two positions left). In the second, Q gives s-2d=0 modulo 3 for the even unit support size s and indicator d of using the negative intercept; the only possibility is s=2,d=1. Thus after permutation exactly a_1,a_2 are units, and the other four intercepts have residue +1 at zero.

Replace b by b-(b_1/a_1)a; the moment equations and C(b) are unchanged by polynomial translation in x. Put b_1=0. The coefficient equation Q=0 eliminates b_2=-sum_(i=3)^6(a_i^2 b_i)/a_2^2. The four b_i(0) for i>=3 remain 1 modulo 3. Let m=min_(i>=3) v_3(a_i)>=1, and w_i=a_i/3^m for i>=3. For any common coefficient normalization of the four polynomials in a valued extension, b_2 has every coefficient of valuation at least 2m above their minimum. In particular, whenever the four polynomials are integral, b_2 has all coefficients of valuation at least 2m. Reducing L/3^m gives the weighted quadric sum w_i b_i^2=0 in the residue field. At the base point this implies sum of the four w_i residues is zero. At least one is nonzero. Up to permutation and multiplying all weights by -1, the three possibilities are (1,-1,0,0), (1,1,1,0), (1,1,-1,-1).

The quotient degree is independent of the chosen coordinate: the changes of gauge are invertible linear maps on the constant-vector quotient, and do not increase the maximum polynomial degree in either direction. Hence it suffices to study this chosen unit gauge. Denote the four polynomials by f_1,...,f_4 from here on and their quotient degree by d. Since b_2 is a linear combination, their maximum degree is exactly d. At least one is nonconstant since A!=0.

## 2. Ramified normalization and the Markov reduction

Write r=min v_3(f_{ij})/j over nonzero coefficients of positive degree j as h/e in lowest terms, e>=1. Choose a root pi of pi^e=3 over Q_3; the Eisenstein polynomial gives a totally ramified extension of degree e, with v(pi)=1/e and residue field F_3. Replace t by pi^(-h)t. (This is a proof device, not a change of the original integral specialization.) All four resulting polynomials have integral coefficients, and at least one nonconstant coefficient is a unit. The same notation f_i is used for the normalized polynomials. Their constant terms are still 1 modulo 3; b_2 now has coefficient valuation >=2m. The affine target is N_0+A' t with A'=A pi^(-h). The polynomial Gauss valuation is the minimum coefficient valuation; it is multiplicative because the residue polynomial ring is a domain.

Differentiating the cubic identity gives v(A')>=1. Reduction modulo pi then gives sum f_i=1 in F_3[t], since the Frobenius map is injective and b_2 vanishes. Evaluating the differentiated identity divided by 3 at zero shows v(A')>1: the four f_i(0)^2 reduce to 1, the derivative of their reduced sum is zero, and b_2 contributes nothing. Define S=sum f_i, U=S-S(0). Its Gauss valuation is positive (or infinity if U=0). Let e_j(f) denote elementary symmetric polynomials in the four f's. Newton's identity is

    N_0+A't = S^3 - 3 S e_2(f) + 3 e_3(f) + b_2^3.

Subtract its constant term. Since v(A')>1 and v(b_2)>=2, the nonconstant part S^3-S(0)^3 has valuation >=1. If 0<v(U)<=1/3, its expansion has unique lowest valuation 3v(U) from U^3; the other two terms have valuations >=1+v(U) and >=1+2v(U). Therefore v(U)>=1/3 in all cases. If v(U)>1/3 (including U=0), divide the subtracted identity by 3 and reduce to obtain e_3(fbar)-e_2(fbar)=1. We now show this implies all four reductions are constant, a contradiction.

Put c_i=fbar_i-1, so sum c_i=0. Define X=c_1+c_2, Y=c_1+c_3, Z=c_2+c_3. All vanish at zero. In characteristic three,

    e_3(fbar)-e_2(fbar)-1 = M := X^2+Y^2+Z^2-XYZ.

Indeed e_2(fbar)=e_2(c), e_3(fbar)=1-e_2(c)+e_3(c), e_2(c)=X^2+Y^2+Z^2 and e_3(c)=-XYZ. Inverting the coordinate change gives c_1=-(X+Y-Z), c_2=-(X+Z-Y), c_3=-(Y+Z-X), c_4=X+Y+Z. The weighted quadric for the three possible profiles becomes respectively

    (Y-Z)(X-1)=0,
    X+Y+Z+XY+XZ+YZ=0,
    X+YZ=0.

These are polynomial identities in F_3[t]; the first forces Y=Z because X(0)=0. If M=0, the first case gives X^2=(X+1)Y^2. Since gcd(X,X+1)=1, X+1 must be constant, hence X=Y=Z=0 at the base point. The third gives (Y^2-1)(Z^2-1)=1, so Y,Z and then X are constant zero. For the second set V=X+Y, W=XY. The quadric gives W=-V-(1+V)Z, and M=0 becomes

    (V-1)(V+Z^2)=Z.

If both V,Z are nonconstant, compare their degrees. For deg V<2 deg Z or >2 deg Z the left degree exceeds deg Z. At equality the factor V-1 alone has degree 2 deg Z, again impossible unless the other factor vanishes, which would force Z=0. If one is constant it vanishes at zero and the equation forces the other to vanish. Then W=0, so X=Y=0 as well. This proves the claimed contradiction in every profile.

We have therefore proved v(U)=1/3. The normalized coefficient value group is (1/e) Z, so 3 divides e. Moreover e divides at least one positive index j<=d (a nonconstant unit coefficient has valuation v_3(f_ij)-hj/e=0). Hence d>=e. With T=t^e the four reduced polynomials are in F_3[T], because every unit coefficient has index divisible by e. Let H= reduction of U/pi^(e/3). The previous Newton identity now yields

    M = -H^3.

The nonzero H has only powers t^j with j h = -e/3 modulo e. Thus as a polynomial in T, M has all nonzero exponents in one nonzero class modulo 3. This is the general ramification obstruction.

## 3. The denominator-six case through degree seven

If d<=7, the possible denominators are e=3 or 6. For e=6 the four reductions have degree <=1 in T, so X,Y,Z are linear monomials, and M is supported only at T^2,T^3. Since its nonzero exponents must be in a nonzero class modulo 3, it is a nonzero multiple of T^2. Thus H is a nonzero multiple of t^4. The congruence 4h=-2 modulo 6 forces h=1 modulo 6 (h coprime to 6). For normalized coefficients of t^j with 1<=j<=4 the minimum valuations are (6-j)/6, including possible zero coefficients. In particular the sum of coefficients at t^4 has valuation exactly 1/3.

The coefficient of t^4 of C(b) is zero. Divide it by 3 pi^2. For the four f's the linear-in-nonconstant part is sum f_i(0)^2 [t^4]f_i; its reduction after division by pi^2 is the nonzero sum of the normalized fourth coefficients. Every product of positive indices 1+3 or 2+2 has valuation >=4/3; every triple of positive indices summing to four has valuation >=7/3 and occurs with integer factor 3 (indices 1,1,2). All these terms vanish on reduction after division. The contribution from b_2 vanishes by its coefficient bound. This contradicts the nonzero fourth-coefficient sum. The e=6 case is impossible.

## 4. The denominator-three case: two correction levels

Let e=3, pi^3=3 and T=t^3. The exponent class of H is k in {1,2}, defined by kh=-1 modulo 3. Decompose each normalized polynomial by exponent residue:

    f_i(t)=B_i(T)+pi t^k D_i(T)+pi^2 t^(3-k) E_i(T),

with B,D,E in Z_3[T]. This is exact, since each rational coefficient before scaling has integral valuation and the powers of pi at a fixed index have the displayed fractional part. Use lower-case b,d_i,e_i for the reductions of these three vectors in this section. We have b_i(0)=1 and sum b_i=1; max degree b_i<=2. The nonconstant terms of sum B_i have valuation >=1 because they lie in Q_3 and reduce to zero. Consequently H=t^k H_0(T), H_0=sum d_i. M=-T^k H_0(T)^3 (over F_3), with deg M<=6 and no constant or linear term, so deg H_0<=1.

In fact H_0(0)=0. For k=1 this follows directly from the absence of a T term of M. For k=2, h=1 modulo 3, so the t^1 coefficient of every f has valuation >=2/3 and its t^2 coefficient >=1/3. The exact zero t^2 coefficient of the cubic identity is three times the sum of f_i(0)^2 [t^2]f_i + f_i(0)([t]f_i)^2, plus b_2's contribution. Divide by 3pi and reduce: the squares vanish, while the first term is H_0(0), as f_i(0)=1 mod pi. Thus H_0(0)=0. We conclude H_0=eta T with eta in F_3^*, and M is a nonzero multiple of T^4 if k=1, or T^5 if k=2.

Reduction at the first correction level gives the following identities, writing omega_i for the four reduced weights:

    sum d_i=eta T,   sum omega_i b_i d_i=0,   sum b_i^2 d_i=0.       (I)

For the quadric select exponent residue k, divide by pi and reduce; all other contributions have higher valuation. For the cubic select residue k, divide by 3pi and reduce. Pure cubes of each residue block have exponents divisible by three, and the only contribution of valuation 4/3 in this residue is sum B_i^2 D_i. The target permits a scalar at this level only for k=1, and even then it is zero by evaluation of the resulting equation at T=0, because b_i(0)=1 and sum d_i(0)=0. This proves (I). For k=1 the second cubic correction (exponent residue two, divide by 3pi^2) likewise gives

    sum b_i^2 e_i + sum b_i d_i^2=0.                               (II)

All pure cubes have residue zero, and the two terms displayed are exactly the terms at valuation 5/3 in residue two. The b_2 contributions are negligible at both levels because its coefficients have valuation >=2m. For k=1 the degree bounds are deg d_i<=2, deg e_i<=1; for k=2, deg d_i<=1.

## 5. Exact reduced shape classification

Here X,Y,Z are degree at most two in T and have zero constant terms. Write their linear coefficients x,y,z and quadratic coefficients x',y',z'. For M a nonzero monomial at degree four or five, the T^2 coefficient vanishes, so either x=y=z=0 or all three are nonzero (each nonzero square is 1 in F_3).

In the first weight profile Y=Z and M=X^2-(X+1)Y^2. If all linear coefficients vanish, no degree-five monomial is possible (only degrees four and six occur). Otherwise x,y are nonzero. The degree-six coefficient gives x' y'^2=0. For degree-four M, if x'=0 the degree-five coefficient forces y'=0 and the degree-three coefficient -xy^2 is nonzero, a contradiction. Thus y'=0 and the degree-three coefficient gives x'=2. For degree-five M, necessarily y'!=0, so x'=0. The degree-three coefficient gives y'=xy, and the remaining coefficients are consistent. Hence the only non-pure-quadratic shapes are

    M at degree 4: X=xT-T^2, Y=Z=yT, x,y in {1,-1};
    M at degree 5: X=xT, Y=Z=yT+xyT^2, x,y in {1,-1}.

For the third weight profile X=-YZ. If both Y,Z are nonzero, they must both have degree one (since deg X<=2), and the degree-two coefficient of M=Y^2+Z^2-Y^2Z^2 is nonzero, impossible. If one is zero then M is a square of the other, so only a pure quadratic monomial is allowed for degree-four M. For the second weight profile, if x=y=z=0, the degree-two and degree-four coefficients of the quadric give x'+y'+z'=0 and x'y'+x'z'+y'z'=0, hence sum of their squares is zero, and M cannot be a nonzero monomial of degree four or five. If the three linear coefficients are nonzero, the quadric forces x=y=z. Its degree-two coefficient gives x'+y'+z'=0, and the degree-three coefficient of M is -xyz!=0. This is again impossible.

Any pure-quadratic X,Y,Z case has b_i=1+O(T^2), so (I) forces sum d_i=O(T^2), contradicting eta T. The remaining two shapes are in the first profile only. They are reduced, by scaling T by -1 if necessary and swapping the last two intercepts if necessary, to x=y=1. These substitutions preserve the necessary equations (I), (II) and the nonzero eta condition (with eta replaced by another nonzero scalar). Then b_1=b_2, and the weighted tangent equation of (I) forces d_1=d_2, since b_1(0)=1 and F_3[T] is a domain. Write d=(p,p,q,r), so r=eta T+p-q.

## 6. Eliminate both non-pure-quadratic shapes

**Degree-five M, k=2.** Here b=(1-T,1-T,(1+T)^2,1-T^2), and deg p,q,r<=1. The cubic tangent in (I), after using r and dividing by T, is

    -(1-T)^3 p+(1+T)^2 q = -eta(1-T^2)^2.

Indeed the coefficients of p,q before division are -T(1-T)^3 and T(1+T)^2. Since gcd(1-T,1+T)=1, (1+T)^2 divides p, so p=0. Then q=-eta(1-T)^2 has degree two, impossible.

**Degree-four M, k=1.** Here b=((1+T)^2,(1+T)^2,1-T-T^2,1-T^2) and deg p,q,r<=2. The cubic tangent becomes

    -(1+T)^2 p+(1+T-T^2)q = -eta(1-T^2)^2.

The second coefficient is coprime to 1+T (its value at -1 is -1). Thus q=s(1+T)^2 for a scalar s. Solving gives p=s(1+T-T^2)+eta(1-T)^2 and r=eta(1+T)^2+s(T^2-T). In (II) the degree of the linear term sum b_i^2 e_i is at most five. But the coefficient of degree six of the other term sum b_i d_i^2 is

    2(eta-s)^2 - s^2 - (eta+s)^2 = eta^2 != 0 in F_3.

This contradicts (II), irrespective of the second correction choices. Thus e=3 is also impossible for d<=7, proving the theorem.

## Reproduction, scope and next frontier

The proof is analytic except for elementary finite-field arithmetic, with explicit coefficient arguments for all three profiles and both remaining shapes. The accompanying [Lean coefficient certificate](../sims/ExceptionalDegree96.lean) checks the finite reduced shape classification, the canonical correction obstruction, and exact solution/top coefficient identities. No p-adic analytic bridge is claimed to be formalized. The result strengthens A17's affine-plane exclusion for nonpaired fixed slopes and complements A17's much stronger all-degree paired-slope theorem and A13's variable-slope differential obstruction at step valuation one. It does not exclude arbitrary nonpaired polynomial families of degree at least eight, rational-function intercept families, variable slopes, or any individual N. The denominator-three reduction at degree eight has surviving residue-level candidates; the second correction proof above ceases to obstruct them because its linear term can now have degree six. Further lifting or a higher-degree geometric argument is required. No original-solution count increment.
