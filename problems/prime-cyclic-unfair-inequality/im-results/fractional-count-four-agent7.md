# At least five fractional coefficients in an unfair binary-polynomial factorization

Agent 7, 2 December 2026. Analytic partial theorem; independent review and external priority pending. **Strengthened:** the [five-fraction classification](fractional-count-five-agent7.md) excludes (1,4) and (2,3), giving total lower bound six, further strengthened to seven by the [six-fraction certificate](six-fraction-collision-certificate-agent7.md) and the one-fraction cofactor bound max(5,2D-3), strengthened to max(7,2D-3) in the [directed-matrix theorem](one-fraction-directed-matrix-agent7.md). The present proof covers the prerequisite patterns through total four.

## Statement

Let A,B be monic polynomials over the nonnegative reals such that C=AB is a binary (0–1) polynomial. Write f(P) for the number of coefficients of P strictly between 0 and 1. Then either A,B are both binary, or

    f(A)+f(B) >= 5.

In particular this rules out the patterns (1,1), (1,2), (2,2), and (1,3), and their reversals, at **arbitrary polynomial degrees and arbitrary numbers of unit coefficients**. A separate general necessary condition is: if f(A)=1, and its sole fractional coefficient has algebraic degree D over Q, then f(B)>=2D-3. Thus any such unfair factorization requires f(B)>=max(4,2D-3).

These restrictions concern ordinary convolution and are relevant to the unrestricted unfair 0–1 polynomial conjecture (Green problem 28), and hence to the ordinary inequality in [MO 512339](https://mathoverflow.net/questions/512339/an-inequality-related-to-the-unfair-0-1-polynomial-conjecture) via the bounded-degree equivalence already established in [the problem dossier](../README.md). They do not prove unrestricted fairness or the ordinary inequality for all n.

## 1. Normalization and first/last fractional coefficients

Every coefficient of A and B is at most 1, since multiplying it by the leading coefficient 1 of the other factor gives a nonnegative summand of a binary product coefficient. Remove the maximal powers of x dividing each factor. Both normalized constant coefficients are positive, their product is 1, and both are at most 1, so A(0)=B(0)=1. This preserves fractional counts, monicity and binary product. The reciprocal polynomials A*(x)=x^deg(A) A(1/x), B* similarly, are also normalized factors of a binary product.

All coefficients of A and B are algebraic integers: their roots are among those of the monic integer polynomial C, and their coefficients are signed elementary symmetric polynomials in those roots. In particular any fractional coefficient is irrational.

If one factor is binary, coefficient recursion from its constant term 1 shows that the other has integer coefficients, hence is binary. Otherwise let r be the smallest index having a fractional coefficient in either factor. The coefficient of x^r in C is the sum of A_r and B_r and a nonnegative integer (all earlier coefficients are binary). Thus both A_r=a and B_r=b are fractional, and a+b=1. Here and below 0<a,b<1, and ab is positive. Applying the same observation to reciprocal polynomials proves that the last fractional positions have a common distance q from their respective leading terms, and the two last fractional values sum to 1.

We will repeatedly use a useful fact at degree 2r. The product contribution A_r B_r=ab is present. Every other fractional contribution at this degree is a later fractional coefficient, at an index j in (r,2r], multiplied by a binary coefficient at index 2r-j (which is below r); all remaining contributions are nonnegative integers. In particular, if the possible later fractional contributions sum to one of 0,a,b,1, then the total cannot be binary: ab, ab+a, ab+b all lie strictly between 0 and 1, and ab+1>1.

### Integral-sum lemma

If A+B is coefficientwise integral and AB is integral, with the normalization above, both A and B are binary. Indeed, take a splitting field of C over Q. Any Galois automorphism sigma sends A to either A or B: sigma(A) is a root, in the polynomial ring over the field, of T^2-(A+B)T+AB=(T-A)(T-B). Hence every conjugate of each coefficient of A belongs to the two corresponding coefficient values of A and B in [0,1]. A nonzero fractional algebraic integer would have nonzero integer norm of absolute value strictly less than 1. This is impossible. The same argument applies to B.

## 2. At most two fractional coefficients in each factor

The (1,1) and (1,2) cases are immediate from the degree-2r observation. In the latter the second fractional coefficient in B has value b, by the last-fractional rule applied to the sole fractional coefficient a of A. Thus at 2r the only possible further fractional contribution is b or 0. Both cases are impossible.

Now let each factor have exactly two fractional coefficients. Their positions are r,s in A and r,t in B, with s,t>r, and their second fractional values are c and 1-c respectively by the last-fractional rule. If s=t then A+B is integral, so use the integral-sum lemma.

Otherwise swap factors if necessary so that s<t. We claim s=2r. If s>2r no further fractional contribution is possible at degree 2r. If s<2r, examine the coefficient of degree s: it includes c from A_s B_0 and possibly a from A_r B_(s-r) or b from A_(s-r) B_r, with binary coefficients at s-r<r. The rest is a nonnegative integer. Since c is fractional and positive, exactly one of those two possible contributions must occur, and c is either a or b. Consequently the further fractional contributions at 2r, if present, are c and/or 1-c (each multiplied by 0 or 1). Their sum is one of 0,a,b,1, giving the contradiction above. Hence s=2r. At 2r, c+ab=1.

Write d=deg A, e=deg B. The last-fractional rule gives q=d-s=e-t>0. In the reciprocal factors the first fractional indices are q, and the second ones are d-r=q+r and e-r>q+r. Apply the just-proved claim with q in place of r: q+r=2q, so q=r. Therefore d=3r. At degree 3r in AB there is the contribution A_d B_0=1 and also A_(2r) B_r=cb>0. Contradiction. This completes the (2,2) case.

## 3. One fractional coefficient versus three

Suppose A=U+a x^r, where U is binary and U_r=0. Write

    B=W+b x^r+c x^s+b x^t,    r<s<t,

where W is binary, W_r=W_s=W_t=0, b=1-a by the first- and last-fractional rules (the last coefficient of B is again b), and 0<c<1.

### 3.1 The middle index is forced to be 2r

As before s>2r is impossible. If s<2r, examining degree s as in Section 2 yields c in {a,b}. At degree 2r the possible later contributions are c and/or b, with each multiplier 0 or 1. If c=a, their sum belongs to {0,a,b,1}, impossible. If c=b, the only possibility is that both occur and

    ab+2b=1,   b^2-3b+1=0,   a^2+a-1=0.

In particular t<=2r and U_(2r-s)=1 with 0<2r-s<r. We now exclude this remaining possibility algebraically.

Put R=x^r and L=1+x^(s-r)+x^(t-r), so B=W+(1-a)RL. Since a^2=1-a and a is irrational, comparing the coefficient of a in AB in the basis (1,a) gives

    W+2RL=UL.

Consequently B=(U+(-1-a)R)L and

    C=(U^2-UR-R^2)L.

All coefficients of L are nonnegative and its constant coefficient is 1. At index m=2r-s, which lies strictly between 0 and r, the coefficient of C equals that of U^2 L, at least 2 since U_0=U_m=1. Contradiction.

Thus s=2r, and the coefficient at 2r forces c=1-ab=1-a+a^2. The same argument applies to reciprocal factors, whose first fractional index is q=deg A-r=deg B-t. Their middle fractional index is deg B-s and hence equals 2q. It follows that

    t=2r+q,   d=deg A=r+q,   deg B=2d.

The possibility d=2r is already impossible because C_(2r) would have the additional contribution A_d B_0=1 besides c+ab=1. Hence d!=2r.

### 3.2 Algebraic degree at most three

Set R=x^r, S=R^2, T=x^(2r+q), H=R+S+T, and Q=x^q, so x^d=RQ. Then

    A=U+aR,       B=W+H-aH+a^2 S.

Expanding AB gives the coefficient polynomials (in the variable a)

    P0=U(W+H),    P1=R(W+H)-UH,
    P2=US-RH,     P3=RS=R^3.

Because P3 is nonzero and C has integer coefficients, a satisfies a nonzero polynomial with integer coefficients of degree at most three (for example take the x^(3r) coefficient of AB-C). It is an irrational algebraic integer, so its degree is two or three.

### 3.3 Cubic case

Write the minimal polynomial as a^3+m2 a^2+m1 a+m0=0, with integer m_i. Independence of 1,a,a^2 gives P2=m2 P3 and P1=m1 P3. Since T=R^2 Q, the first identity is

    U=1+RQ+(1+m2)R.

But U_r=0 and d>r, so m2=-1 and U=1+x^d. The second identity gives

    W=U^2+(m1-1)R^2.

At index d != 2r this forces W_d=2, contrary to W being binary.

### 3.4 Quadratic case

Write a^2=tau a-nu, where tau and nu are the integer trace and norm of a; its conjugate is a'=tau-a. Write

    B=B0+a B1,
    B0=W+H-nu S,
    B1=-H+tau S=-R L,
    L=1+x^d+(1-tau)R.

The coefficient of a in AB vanishes, giving R B0+(U+tau R)B1=0, hence B0=(U+tau R)L. Thus

    B=(U+a'R)L,
    C=(U^2+tau UR+nu R^2)L.

Below degree r all nonconstant terms of L vanish, and the terms UR and R^2 cannot contribute. If U had a nonzero coefficient at any index i with 0<i<r, then C_i=(U^2)_i>=2, impossible. Apply this same quadratic argument to the reciprocal factors, replacing r by q: the reciprocal of U has no nonzero coefficient at any index strictly between 0 and q. Equivalently U has no nonzero coefficient strictly between r and d. Since U_r=0, U must again equal 1+x^d.

Now

    B=(1+a'R+x^d)(1+(1-tau)R+x^d).

Its coefficient at degree d is 2, because d>r and d!=2r. Contradiction. This completes the (1,3) case and the theorem.

## 4. General algebraic-degree lower bound on cofactor fractional count

Let A=U+a x^r have exactly one fractional coefficient, with algebraic degree D. Let the fractional indices of B be s_1<...<s_k, coefficients b_j. Coefficient recursion using A_0=1 and C integral gives

    B_i=C_i - sum_{h>0} U_h B_(i-h) - a B_(i-r),

where negative indices have value zero. At i=s_j, every earlier B coefficient is binary or an earlier fractional coefficient. By induction b_j can be expressed as an integer polynomial in a of degree at most j. The identical argument using A*, B* gives another integer-polynomial expression of degree at most k+1-j. Choose for each b_j an expression of the smaller degree. This yields B as a polynomial in a with coefficients in Z[x] and degree M<=ceil(k/2). Its formal degree is at least 1, because b_1=1-a (and a is irrational).

In AB-C, the formal highest power a^(M+1) has coefficient x^r times the nonzero highest coefficient of B, and cannot cancel with any contribution from U B. Extract an x coefficient where that polynomial is nonzero. We obtain a nonzero integer polynomial of degree M+1 vanishing at a, proving

    D<=M+1<=ceil(k/2)+1,     k>=2D-3.

Together with the main theorem, k>=max(4,2D-3). For example, an unfair factor with a sole fractional coefficient of algebraic degree 5 needs at least seven fractional coefficients in its cofactor.

## 5. Scope, relation to literature, and next obligation

The support-size-three theorem of Baravelli et al., [Hexagon 2611.00674v2](https://hexagonmath.org/2611.00674v2), is a different restriction: it allows an arbitrary cofactor but requires the first factor to have only three nonzero terms. The present theorem allows arbitrarily many unit terms and unbounded degrees on both sides, but bounds total fractional count. It is self-contained and does not rely on that recent theorem. Hasanbegović's [arXiv:2611.14596](https://arxiv.org/abs/2611.14596) studies structural coefficient constraints and palindromicity; Hare's [arXiv:2307.07363](https://arxiv.org/abs/2307.07363) studies zero/one/fractional patterns in bounded degrees. The scoped search on 2 December 2026 did not identify this exact fractional-count theorem; full-text access to Hasanbegović's manuscript failed, so priority is explicitly unadjudicated. No original-solution count changes.

The former next step, classification of (1,4) and (2,3), has been completed in [the successor manuscript](fractional-count-five-agent7.md). The directed-matrix successor also excludes (1,5) and (1,6). The (2,4),(3,3) patterns are now excluded by the six-fraction certificate; next (2,5),(3,4). More broadly, investigate whether the one-fractional-coefficient case admits a bound on D independent of degree or a descent reducing the arbitrary binary U to its two endpoint terms. Independent mathematical review should check the coefficient bookkeeping in Sections 2–3 and the distinction between formal polynomial degree and algebraic degree in Section 4.
