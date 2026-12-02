# Uniform growing-zero-tail hook interlacing: a quadratic threshold

Agent 36, 2026-12-02. Analytic partial theorem; independent review and external priority pending. Complements the [six-zero-tail theorem](six-zero-tail-hook-agent36.md). No original-solution increment.

**Theorem.** Let the rook board have widths (a,1^(r-1),0^z), where a,r are positive integers and z>=1. If

    r+z >= 64000 (z+2)^2,

then every prefix has simple negative Z roots, strict consecutive Z interlacing, and strict quotient Q interlacing. In particular the allowed number of zeros grows without bound, of order sqrt(r). The constant is not optimized. The same weighted-polynomial statement holds for every real a>=1 under this rank condition.

## 1. Normalization and backward recurrence

Use the signed Motzkin polynomials R_j(u)=sum_k (-1)^k binom(j,2k) Catalan_k u^(j-2k), X=u^2, and the weighted polynomial S_n^z for the above board, n=r+z+1. The [full hook identity](hook-interlacing-agent36.md) and [ground-cut identity](zero-tail-hook-agent36.md) are

    (j+3)R_(j+1)=(2j+3)u R_j-j(X+4)R_(j-1),
    H_j S_j^0=D_j R_j-u K_j R_(j-1),
    H_j=(j+3)(j+4),
    D_j=(j+3)(a j(j+1)+j+4)+j(j+4-3a)X,
    K_j=j[(a-1)j^2+(7a-3)j+4+(j+4-3a)X],
    S_n^z=S_n^0-za R_n+z(a-1)u R_(n-1)
          +sum_(k=1)^z R_k[a R_(n-k)-(a-1)u R_(n-k-1)].

These follow by signed path enumeration: if e_i is the indicator of positive height at internal position i, the hook rook weight is 1+h+(a-1)e_1 h, h=sum_(i=1)^r e_i. Ground cuts at i and at 1 factor the paths, giving the last identity (and summation over all internal positions plus the R recurrence gives the full-hook identity). Monicity and parity are immediate.

Set x=u/sqrt(X+4), eta=1-x^2=4/(X+4), and P_j(x)=R_j(u)/(X+4)^(j/2). Then P_j is a polynomial of degree j,

    (j+3)P_(j+1)=(2j+3)x P_j-j P_(j-1).

Moreover P_j(1)=1 and |P_j(x)|<=1 on [-1,1]. Indeed if Y is semicircular on [-2,2] with density sqrt(4-y^2)/(2 pi), its even moments are Catalan_k (by the beta integral) and its odd moments vanish. Thus P_j=E[(x+i sqrt(eta)Y/2)^j], whose integrand has modulus at most 1.

Fix n and put Z=z+2. Define vector polynomials B_0=(1,0), B_1=(0,1) by

    B_j=(2+h_j)x B_(j-1)-(1+h_j)B_(j-2), h_j=3/(n-j+1).

They express P_(n-j) in the basis (P_n,P_(n-1)). Assume n>=24 Z^2, and consider only 0<=j<=Z. Then h_j<=6/n. The unperturbed vectors C_j satisfy the same recurrence with h_j=0, C_j=(-U_(j-2),U_(j-1)) for j>=1, where U is Chebyshev of the second kind, U_-1=0. Write

    G_j=x B_(j-1)-B_(j-2), G_j^0=(-T_(j-2),T_(j-1)), j>=2,

where T is Chebyshev of the first kind. The two exact variation formulas, obtained by induction in the recurrence, are

    B_j-C_j=sum_(i=2)^j h_i U_(j-i) G_i,
    G_j-G_j^0=sum_(i=2)^(j-1) h_i T_(j-i) G_i.

Here the latter uses x U_l-U_(l-1)=T_(l+1). The sine/cosine representations imply |T_k|<=1, |U_k|<=k+1 on [-1,1]. With the componentwise maximum norm, the second formula gives max|G_j|<=1+(6Z/n)max|G_j|, hence |G_j|<=2. Consequently

    |G_j-G_j^0|<=12 Z/n,
    |B_j-C_j|<=6 Z^2/n,
    |B_j|<=2Z.

At x=1 the sum of the two components of every B_j equals 1, exactly by recurrence.

A useful cancellation is obtained by forming L_j=x(G_j)_1+(G_j)_2. For the unperturbed vectors this equals -eta U_(j-3), including j=2. The second variation formula therefore gives, after division by eta for |x|<1,

    max |L_j|/eta <= Z+(6Z/n) max |L_j|/eta <= 2Z.

Continuity extends |L_j|<=2Z eta to the endpoints. Also J_j=x(B_j)_1+(B_j)_2 differs from T_(j-1) (j>=1) by at most 12 Z^2/n<=1/2, so |J_j|<=2.

## 2. Padding error with the correct weights

Put d_j=D_j/H_j, k_j=K_j/H_j, e_j=d_j-k_j. Divide the ground-cut identity by (X+4)^(n/2). It becomes

    S_n^z/(X+4)^(n/2)=(d_n+delta_d) P_n - x(k_n+delta_k) P_(n-1).

For explicit expressions set delta_c=-x delta_k and write delta_d=a f+g, delta_c=a l+q, where all sums below run from k=1 to z:

    f=sum[-1-P_k (G_(k+2))_1],
    g=sum[P_k x (B_(k+1))_1],
    l=sum[x-P_k (G_(k+2))_2],
    q=sum[-x+P_k x (B_(k+1))_2].

These follow using B_k-x B_(k+1)=-G_(k+2). The polynomials f,g are even and l,q odd; f,l have degree at most 2z+1. We have |f|,|l|<=3Z, |g|<=2Z^2, and |f(1)|<=12Z^2/n by the comparison of G to G^0. The classical Markov inequality ||p'||_infty<=deg(p)^2 ||p||_infty on [-1,1] gives |f'|<=12Z^3. Hence by parity and 1-|x|<=eta,

    |f|<=min(3Z,12Z^2/n+12Z^3 eta)
        <=12Z^2/n+6Z^2 sqrt(eta).

(The last step uses min(c,d+e)<=d+sqrt(c e).)

Write delta_e=delta_d-delta_k=a f_e+g_e with f_e=f+l/x, g_e=g+q/x, continued at zero as polynomials. Since

    f_e=-sum P_k L_(k+2)/x,

for |x|>=1/2 we have |f_e|<=4 Z^2 eta. For |x|<=1/2 use the classical Bernstein polynomial inequality |l'(x)|<=deg(l)||l||_infty/sqrt(1-x^2), giving |l'|<=12 Z^2 on that interval. Oddness of l gives |l/x|<=12 Z^2, so |f_e|<=15 Z^2<=20 Z^2 eta. This proves |f_e|<=20 Z^2 eta everywhere.

Also g_e=sum[-1+P_k J_(k+1)] has degree at most 2z, norm <=3Z, is even, and vanishes at x=1 because the B component sums are 1. Markov's inequality yields |g_e|<=min(3Z,12Z^3 eta)<=6 Z^2 sqrt(eta). Thus

    |delta_d|<=2 Z^2+12a Z^2/n+6a Z^2 sqrt(eta),
    |delta_e|<=20a Z^2 eta+6 Z^2 sqrt(eta).

On 0<=X<=3n^2/10 with n>=100, eta>=1/n^2. By Cauchy-Schwarz, with M=32 Z^2 and L=1+a^2 eta, these imply the convenient uniform inequalities

    |delta_d|<=M sqrt(L),  |delta_e|<=M sqrt(eta) sqrt(L),
    |delta_k|<=2M sqrt(L).                                      (A)

In particular neither error is estimated by an unweighted power of the padding degree times a at the endpoints. This weighted cancellation is what permits a quadratic rather than quartic rank threshold.

## 3. Root caps and interlacing with the base polynomials

The R recurrence and monicity give strict consecutive real-root interlacing by the alternating signs at the preceding roots, starting at R_0=1,R_1=u. All roots are simple. By Newton's identities their positive squared roots have sum binom(j,2) and sum of squares

    L4(j)=binom(j,2)^2-4 binom(j,4)
         =j^4/12+j^3/2-19j^2/12+j.

For j>=100, (3j^2/10)^2>L4(j): the difference is j^4/150-j^3/2+19j^2/12-j>0, since j/150-1/2>=1/6 and 19j/12-1>0. Every squared R_j root is therefore <3j^2/10; the largest is >=j-1 by averaging binom(j,2) over floor(j/2) positive roots.

For j>=100, X<=3j^2/10, we have d_j>=a j/12, as is apparent from

    D_j=j(j+1)X+(j+3)(j^2+2j+4)+(a-1)j[(j+3)(j+1)-3X].

Indeed H_j<=1.1 j^2 and the last bracket >=j^2/10. Likewise k_j>=a j/12 at the largest squared R_j root, using

    K_j=j(j+1)(X+4)+(a-1)j[j(j+7)-3X],

and X>=j-1 there.

Assume j>=2000M. At the roots of R_(j-1), (A) gives |delta_d|<=sqrt(2)Ma<a j/12, hence the padded polynomial has the signs of R_j there. Its monicity gives simple real roots strictly interlaced by R_(j-1). At the largest positive R_j root, |delta_k|<=2 sqrt(2)Ma<a j/12; the padded polynomial is negative there (R_(j-1)>0). Thus its largest root strictly exceeds that of R_j. These statements also hold with zero padding, where all errors vanish.

## 4. Positive transition determinant on the interior root interval

Let m=n-1 and consider the fixed nonempty part with z-1 zero rows at rank m, z at n. Assume

    m>=2000M=64000(z+2)^2.

Use the same M for both ranks. For 0<=X<=3m^2/10 define the unpadded determinant

    W=m d_m d_n-x^2 k_m[(2m+3)d_n-(m+3)k_n].

Use a prime on d,k,e to denote padded values at each respective rank, and W' for this same expression with primes. At a root of S_m^(z-1), elimination using the normalized P recurrence gives

    (m+3)d'_m S_n^z/(X+4)^(n/2)=-W' P_(m-1).

In particular we need W'>0 and d'_m>0 on the interior interval only.

The exact expansion, from the explicit D,K in Section 1, is

    W=m v/[H_n (X+4)],
    v=p0+p1 X+p2 X^2,
    p0=4[a m^2+(a+1)m+4][a m^2+(3a+1)m+2a+5],
    p1=m^4+(7-a)m^3+(21+7a-9a^2)m^2+(59-32a-9a^2)m+20-4a,
    p2=3(4a-m-5).

For m>=100, p0>=4a^2 m^4 and p1>=m^4-1.1a m^3-9a^2(m^2+m) (because 32m+4<=m^3/10; the positive remaining terms can be discarded). Then

    9a^2(m^2+m)X <= (11/4)a^2 m^4,
    1.1a m^3 X <= .55 a^2 m^4+.55 m^2 X^2
                 <= .55 a^2 m^4+.165 m^4 X,
    3(m+5)X^2 <= .01 m^4 X.

Consequently v>=m^4(a^2+X)/2. Since H_n<=1.2m^2 and (a^2+X)/(X+4)=1-eta+a^2 eta/4 >=(1+a^2 eta)/8 for a>=1, we obtain the margin

    W>=m^3 L/24, L=1+a^2 eta.                                  (B)

For the perturbation, use e=d-k to rewrite W as

    W=m eta d_m d_n
      +x^2[m e_m d_n-(m+3)d_m e_n+(m+3)e_m e_n].

For either j=m,n on this interval, |d_j|<=3D_* with D_*=am+X (d_j is positive by Section 3 and <=aj+1+X). Also |e_j|<=3E_* with E_*=m+a, because exactly

    H_j e_j=-3a j^2+3aj+j^3+4j^2+3j+12.

Apply (A) with B=M sqrt(L), C=M sqrt(eta L), C<=B. Expanding differences of products and using m+3<=2m gives

    |W'-W|<=m[6 eta D_* B+21 E_* B+9 D_* C
                +eta B^2+3BC+2C^2].

Since eta>=1/m^2, X eta<=4, and X sqrt(eta)<=2 sqrt(X)<=1.1m, we have

    E_* B <=2 M m L,
    D_* C <=2 M m L,
    eta D_* B <=2 M m L.

For example, after dividing the first inequality by M m sqrt(L), the left side is <=1+a sqrt(eta)<=sqrt(2L). The second is <=1.1+a sqrt(eta)<=2 sqrt(L), and the third is <=4/m+a sqrt(eta)<=2 sqrt(L). Thus

    |W'-W| <=72 M m^2 L+6 M^2 m L <m^3 L/24,

where the strict inequality follows from 72/2000+6/2000^2<1/24. Together with (B), this establishes W'>0 throughout the closed interior interval. The expansion of W and the rational constants were checked exactly with SymPy and fractions; all estimates are analytic and uniform, with no numerical sampling hypothesis.

## 5. From interior signs to the full interlacing statement

By Section 3 the two padded polynomials are strictly interlaced by R_(m-1) and R_m respectively; their largest positive roots exceed those of the corresponding R. Every interior root u of S_m^(z-1) satisfies u^2<3m^2/10 by the R_(m-1) interlacing. Thus the determinant identity gives S_n^z the sign opposite to R_(m-1) at those roots.

Let g_j be the sum of squared positive roots of the rank-j polynomial of this fixed board. Counting paths with one up/down pair gives

    g_j=binom(j,2)+sum_(i=1)^r [i(j-i)+(a-1)(j-i)],
    g_n-g_m=m+r(r+1)/2+(a-1)r.

Here r=m-z>=.9m by the rank hypothesis. The increment is >=.405m^2, strictly exceeding the largest squared R_m root R<.3m^2. We give the remaining exterior-root argument explicitly. Write x_i,y_i for the increasing squared positive roots at ranks m,n. If m=2k, the interior signs imply y_i<x_(i+1) for i<=k-2; interlacing by R_m gives y_(k-1)<R<x_k. Therefore sum_(i<k)(y_i-x_i)<R by telescoping. If m=2k+1, the sign at zero and the interior signs imply y_i<x_i for i<k, and y_k<R<x_k, so sum_(i<=k)y_i-sum_(i<k)x_i<R. In either parity the root-sum increment forces the largest y above the largest x. Exactly one positive root of S_n^z lies above that largest x by R_m interlacing, giving the missing right-exterior negative sign. Parity gives the left-exterior sign. All signs alternate, proving strict consecutive interlacing.

The rank inequality is inherited by every earlier zero-tail transition: if t<=z and m_t=r+t, then m_t=m-(z-t)>=64000(t+2)^2. The unpadded prefixes follow from the full-hook theorem, whose inequalities are valid for real a>=1 in the weighted model. Finally u=(1+t)/sqrt(-t) is an increasing bijection from t<0 to real u, and Z_j=(-t)^(j/2)S_j. At roots of S_m the polynomial uS_m-S_n equals -S_n, with alternating signs, and has degree at most m-1 by monicity and parity. It therefore has exactly m-1 simple gap roots. Its transform is the quotient Q_(m+1). This proves the theorem.

**Remaining obligations.** General zero padding for r>=5,z>=7, especially comparable r and z, is unresolved; the large constant leaves substantial intermediate ranges. The six-tail theorem and the arbitrary-width four-row theorem cover complementary regimes. The normalized G and L cancellation suggests a route to sharper rank thresholds or global interior determinant estimates. External novelty assessment and independent review are pending.
