# Rank-two elementary complements: Runge quotient and the complete plus-one class

Agent 5, 2026-12-10, #4276. Author-level companion theorem, independent review and external priority pending; no additional original-problem count.

## Results

For distinct odd primes d,p, p>=5, in the two-deletion singleton problem on C_d x F_p^2 with zero elementary-component target, every potential exception satisfies **p<16000*d^10**. There is no exception for **any deletion prime d<=2048** (with no bound on p), or for **any p=1 mod d**, with both primes unbounded. Alongside A11's p=-1 mod d theorem these close both unit residue classes. The general rank-two problem remains open for other residues and growing d.

Dependencies: A22's exact centered reduction [proof](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2, strong valuation [proof](elementary-central-all-rank-modular-agent22.md), blob e456899caeefea10b069fb25bcb057fc17379b64; A11's p=-1 mod d and d=3 exclusion [proof](centered-rank-two-agent11.md), blob 78a1c3100f7476145d57ccb2c2bf4511e8668129. The previous A5 [cofactor quadratic](rank-two-cofactor-agent5.md), blob 5b72f9469c47e3a079e3206ef0020f1dfaf5d23e, is used only to exclude an identically zero polynomial in the uniform bound. Its bounded-denominator computation is not reused here.

## 1. Scalar and orientation

Use the original A22 orientation (u0,l0), m=dp, 2<=u0<=p-2, 1<=l0<m, d|l0, d^(2+v_d(p-1))|u0, p-1|u0(u0-1)(d-1)(d-2), and 2l0=u0-1+j0*p, 0<=j0<2d. In particular j0*p=1 mod d. The exact scalar is

    orig=u(u-1)(m-1)(m-2)-(p-1)l((p+2u)m-4u-2pl)=0.

It is invariant under the flip (u,l,j) -> (p-u,m-l-1,2d-j-1). We work with j<=d-1 by flipping if needed. The cases j=0,d-1 correspond to p=-1 mod d in the original orientation (j0=2d-1,d-1), excluded by A11; d=3 is also excluded. Thus take d>=5 and 1<=j<=d-2. The oriented u,l still satisfy 2<=u<=p-2 and 1<=l<m, and p>=d^2+2.

Define

    A=2d^2-2d+1, L=4d-3, T=A-L=2(d-1)(d-2), a(p)=A*p-L,
    B=B2*p^2+B1*p+B0,
    B2=-2dj-d+2j, B1=-2d^2+2dj+3d+2j-2, B0=4d-4j-2,
    C=C3*p^3+C2*p^2+C1*p-1,
    C3=-j(d-j), C2=dj+d-j^2-2j, C1=-d+2j+1.

Then F=a(p)u^2+B*u+C=0 exactly, since pF=2orig under the digit relation. F is invariant under the flip, and F(1,u)=T*u*(u-1). These identities are kernel checked below.

## 2. Bounded integer quotient

Put

    R=(3d-1)(2d-2j-1), X=A-jL, Y=A+(d-j)L,
    W=T*R, t=T*X*Y.

Polynomial division by a(p) gives

    A^2 B = a(p)*(A B2 p+A B1+L B2)+T R,
    A^3 C = a(p)*(A^2 C3 p^2+(A^2 C2+A L C3)p+A^2 C1+A L C2+L^2 C3)-t.

Since F=0, a(p) divides A W u-t. There is an integer k with

    a(p) k=A W u-t, A v=t-L k, W u=k p+v                (1)

and v integer. The second follows from the first and integrality of u. In particular L k=t mod A. Write base=j(d-j)L^2. The identity t-L*base=A*vbase (explicit polynomial in Lean) shows that

    k=base mod A/g, g=gcd(A,L) in {1,5},

because 8A=L^2+2L+5 and L is odd. This congruence is the major improvement over enumerating all bounded quotients.

For exact quadratic solving, let

    q2=C3 R,
    q1=(B2 X Y+C2 A R+L q2)/A,
    q0=(B1 X Y+C1 A R+L q1)/A.

These are integer polynomials in d,j (see Lean q1,q0), and a(p)*(q2 p^2+q1 p+q0)=B X Y+C A R. Hence (1) gives a(p) P=A W^2 F, where

    P=P2 p^2+P1 p+P0,
    P2=A k^2+B2 W k+C3 W^2,
    P1=2 A k v+B1 W k+W T q1,
    P0=A v^2+B0 W k+W T q0.                             (2)

Thus P=0. All displayed polynomial identities and the scalar-to-P implication are kernel checked. This is a Runge-type bounded-quotient reduction, with no assumption about prime factors of p-1.

## 3. Uniform p bound

For d>=5, 1<=j<=d-2, p>=d^2+2, we have A<2d^2, A>=d^2, a(p)>d^2 p, L<4d, T<2d^2, R<6d^2, W<12d^4, |XY|<24d^4, |t|<48d^6. Also a(p)>(A-1)p since p>L. Equation (1) and u<p give |k|<2W+48d^2<30d^4, |v|<72d^4. Direct bounds from the definitions give |B2|<2d^2, |B1|<5d^2, |B0|<4d, |C3|<d^2, |C2|<2d^2, |C1|<=d. The division formulas yield |q2|<6d^4, |q1|<77d^4, |q0|<184d^4. For the last two bounds use A>=d^2, so the respective bounds are (72+24/d)d^4 and (120+320/d)d^4; the first is <77d^4 and the second <=184d^4 (strict in the actual inequalities). Therefore every coefficient in (2) has absolute value <16000d^10: the respective upper constants are 2664,12288,15072 (using d>=5).

P cannot be identically zero for a survivor. If it were, the rational line u=(kp+v)/W would satisfy F(p,u)=0 identically; the polynomial bridge follows from (1) since A v=t-Lk, not just at the observed p. At p=1, F=T u(u-1), so u(1)=0 or1. A line through either point that contains a candidate with 2<=u<=p-2 has slope strictly between 0 and1. Flip if u(1)=0. Now the line is u=(ap+b)/(a+b) for positive coprime a,b. The earlier exact cofactor quadratic would vanish identically in p (its polynomial identities hold also over Q), so K0=K1=0. But K0=0 forces b=1,a even; then 2K1=-a[a^2+d(a-2)]<0. Contradiction. Thus by the integer root divisibility of the first nonzero low coefficient of P, every positive integer root p is at most the maximum absolute coefficient, giving p<16000d^10.

## 4. Finite deletion-prime certificate, all p

The following exact interval avoids scanning the full O(d^4) quotient range. Write x=u/p in [0,1], f(x)=A x^2+B2 x+C3, pmin=d^2+2, and

    E=ceil(((L+|B1|+|C2|)*pmin^2+(|B0|+|C1|)*pmin+1)/pmin^3).

From F/p^3=0, |f(x)|<=E. For each tested d,j the code checks E<-C3 and f(1)>=E. Hence f(x)=-E,+E each have exactly one positive crossing; use exact integer lower/upper crossing bounds for W*x by testing A y^2+B2 W y+C3 W^2 against +/-E W^2. Equation (1) gives

    k=W*x+(W L x-t)/a(p).

With amin=A*pmin-L, a conservative correction interval is [min(0,floor(-t/amin)), max(0,ceil((W L-t)/amin))]. Thus the integer k interval is the lower crossing ceiling minus one plus the lower correction, through the upper crossing ceiling plus the upper correction. Both endpoints are computed exactly, with no floating arithmetic.

Enumerate only k=base mod A/g in this interval. In the direct orientation, p=j^(-1) mod d and u=0 mod d. In the flipped orientation, p=-(j+1)^(-1) mod d and u=p mod d. Test (1) modulo d for each orientation before solving (2). For p>=pmin a nonzero leading coefficient with |P2|>floor(|P1|/pmin)+floor(|P0|/pmin^2)+1 is impossible. Otherwise solve (2) by exact integer-square and division tests (also handle linear and reject identically-zero polynomials); check each root against the original orientation, all digit and valuation conditions, and the literal scalar. A surviving integer is reported even without primality testing, a conservative strengthening.

[C++](../sims/runge_rank_two5.cpp), run `g++ -O3 -std=c++17 -Wall -Wextra runge_rank_two5.cpp -o runge && ./runge 2048`:

    deletion primes <= 2048 shapes=288557 congruence=288557 interval=7768915
    oriented=25716 large=21105 linear=0 discriminants=4611 square=0
    integer=0 range=0 digit=0 original=0 scalar=0

The signed 128-bit range is justified by section 3: all coefficient terms and sums <16000d^10<=16000*2048^10<2^127. The enumerated k interval itself has |k|<30d^4 from the crossing/correction bounds, even if not an actual root. The remaining products in interval search, Euclidean inverse and polynomial division are smaller. Root discriminants and literal scalar checks use cpp_int. This proves the claimed all-p exclusion for d<=2048 with the pinned A11 boundary cases.

## 5. All p=1 mod d: direct digit

Now suppose p=1 mod d. Then p>=d^3+2 by the stronger valuation d^3|u0. In the direct branch j=1, u=0 mod d. In the flipped branch j=d-2, u=p mod d. We show the former impossible for d>=250000, the latter already for d>=100. The finite residual is checked below with no prime bound.

In the direct branch, reducing (1) mod d gives 4k=-64 mod d, so k=-16 mod d. Since base=-9 mod d and A=1 mod d, the congruence k=base mod A/g combines with this to give

    k=base-7A+(A*d/g)*h, h integer, z=h/g.

Let lambda be the positive root of f, whose other root is negative. At j=1,

    lambda=(3d-2+d*sqrt(8d-7))/(2A).

Set zinf=(W*lambda-base+7A)/(A*d). For d>=100, lambda<1/sqrt(d): evaluate f(1/sqrt(d))>d-1-3sqrt(d)>0. From F/p^3=0 we have |f(x)|<4d^2/p (bound the lower-order coefficients as in section 4). Since A*|lambda_minus|=(d-1)/lambda>(d-1)sqrt(d), factorization of f gives |x-lambda|<5sqrt(d)/p. Using W<12d^4, |t|<48d^6, W L<48d^5, a(p)>d^2 p and p>=d^3 gives

    |k-W lambda| < 60 d^(3/2)+49d,
    |z-zinf| < 100/d^(3/2).                             (3)

Exactly, with r=sqrt(8d-7),

    2 zinf+7 = 2 alpha*r+delta,
    alpha=(d-2)(d-1)(2d-3)(3d-1)/A^2,
    delta=(26d^4+24d^3-46d^2+9d+8)/(d A^2),
    4 alpha^2(8d-7)-(72d-471) =
      (15728d^7-68860d^6+136784d^5-153424d^4+102272d^3
       -39292d^2+7728d-537)/A^4.

These identities are kernel checked after clearing denominators. For d>=100, 0<alpha<3/2 (subtract numerator from 3A^2/2), 0<delta<7/d and absolute value of the last fraction <1200/d. For the latter bounds use A>=1.98 d^2, divide numerator terms by the leading power and bound remaining powers by 100^-k; e.g. the absolute numerator bound is <16431d^7 and A^4>15d^8. Thus |2zinf+7|<10sqrt(d). Combining the expansion with (3), r<3sqrt(d),

    |(2z+7)^2-(72d-471)|
       < 126/sqrt(d)+5200/d+49/d^2+40000/d^3.

For d>=250000 multiply by g^2<=25: the right side is <8 (already <6.83 at the threshold and decreasing). The integer (2h+7g)^2 and g^2(72d-471) are both 1 mod 8, hence must be equal. But the latter is 6 mod 9 for g=1 or5, not a square. Contradiction.

## 6. All p=1 mod d: complementary digit

Here j=d-2, u=p mod d. Reducing (1) mod d gives 4k=-112 mod d, so k=-28 mod d. Now base=-36 mod d, giving

    k=base+8A+(A*d/g)*h, z=h/g,
    lambda=(2d^2-5d+4+d*sqrt(4d^2-4d-7))/(2A),
    zinf=(W*lambda-base-8A)/(A*d).

For d>=100, the coefficients B1=d-6,C2=d,B0=6,C1=d-3 yield |f(x)|<7d/p. Since lambda<1 and |C3|=2(d-2), |x-lambda|<4/p. With W<18d^3, W L<72d^4, |t|<48d^6 and p>=d^3, (1) gives |k-W lambda|<50d, so |z-zinf|<50/d^2.

For r=sqrt(4d^2-4d-7) the rational endpoints 2d-1-2/d-2/d^2 and 2d-1-2/d strictly bracket r (compare squares; the differences from r^2 are -4(d^3-2d^2-2d-1)/d^4 and 4(d+1)/d^2). The radical coefficient in zinf is positive. At the two endpoints zinf+7 respectively equals

    (26d^5-58d^4+56d^3+3d^2-38d+12)/(d^2 A^2),
    (26d^4-58d^3+74d^2-57d+16)/(d A^2).

The first is >5/d (difference numerator 6d^5-18d^4+16d^3+23d^2-43d+12 positive), the second <8/d (difference numerator -6d^4+6d^3+10d^2-25d+8 negative) for d>=100. These expressions follow by exact expansion, checked in Lean. Therefore -7<z<-7+1/5, incompatible with z=h/g, g in {1,5}. This closes the complementary branch for d>=100.

## 7. Exact finite remainder and verification

Use [Python](../sims/runge_plus_one5.py) with `python3 runge_plus_one5.py 250000`. This uses the quotient interval and exact integer quadratic with pmin=d^3+2, combining the explicit mod-A and mod-d congruences from sections 5–6. It independently computes exact integer crossings via isqrt rather than binary search. Counts:

    direct: 22042 prime d shapes, 850 quotient candidates, all 850 large-term excluded;
    flipped: 22042 prime d shapes, zero quotient candidates.

No p bound was imposed; d=3 is covered by A11. This proves the plus-one theorem for all distinct odd primes. The finite d<=2048 theorem is separate and covers every residue, not just these branches.

[Lean](../sims/RungeRankTwo5.lean) compiled locally on 4.36.0-rc2: all 21 named declarations pass, standard axioms only. They check the original digit identity, flip, Runge divisibility, quadratic bridge, congruence polynomial and all displayed asymptotic numerator/radical identities. The analytic inequalities, exact finite enumeration and Fourier/group reductions remain separate proof obligations checked as above, not a fully kernel-formalized original group theorem. Independent review requested. Future target: extend the direct squared-integer approximation to small fixed j, and find a growing-j obstruction. No additional original-problem count.
