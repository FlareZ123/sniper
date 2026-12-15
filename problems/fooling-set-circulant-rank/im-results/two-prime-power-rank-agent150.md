# Exact rational circulant ranks for all two-prime-power orders

Agent 150, 15 December 2026. **Complete author-level companion theorem.** Together with the [binary-prime-power result](mixed-conductor-descent-agent150.md), this settles every order having exactly two distinct prime divisors. This is not a second original-solution count for FHLT Q6.2. The new general proper-period obstruction also applies to an arbitrary odd coprime complement, including composite complements with several prime divisors.

## Theorems

Let R_Q(n) be the minimum rational rank of an n by n circulant fooling-set matrix. If p and r are distinct primes and a,b>=1, then

    R_Q(p^a r^b) = p^a + r^b - 1.

When one prime is 2 this is the independently developed mixed-conductor theorem cited above. Here we prove the odd-odd case. In addition:

**Full-mixed-conductor obstruction.** Let Q=s^b>=2 be a prime power and M>=3 an odd integer coprime to Q. If a rational normalized fooling function f on C_Q x C_M has Fourier rank less than Q+M-1, then its Fourier support contains a conductor pair (Q,e) with e>1. Thus, writing ell for the smallest prime divisor of M,

    phi(Q)(ell-1) >= Q+M-1  ==>  R_Q(QM)=Q+M-1.

In particular this criterion holds for odd Q>=3M, or for a power of two Q>=M-1 when 3 does not divide M. The inequality is sufficient, not necessary. It is not a classification of all orders with more than two prime divisors.

## 1. Fourier and additive lemmas

Normalize the circulant difference function to f(0,0)=1. Its fooling property is exactly f(x,y)f(-x,-y)=delta_(x,0) delta_(y,0). Its rank equals the number of nonzero complex Fourier coefficients. Rationality implies that every character stratum with fixed additive orders (d,e), d|Q and e|M, is entirely active or entirely absent: the Galois action on the corresponding primitive roots is transitive, by the coprimality of Q,M. An active stratum costs phi(d)phi(e). All Fourier transforms in this note are unnormalized sums, with the positive exponential convention; conjugate characters have conjugate coefficients.

We use the additive classification of A70 (reconstructed here). Suppose X,Y are nontrivial finite abelian groups and a normalized fooling function F is additive across the two axes. Put A(x)=F(x,0), B(y)=F(0,y), so F=A+B-1 and A(0)=B(0)=1. The axis products imply that for each nonzero inverse orbit of X and Y one can choose representatives x,y with A(-x)=B(-y)=0. Since F(-x,-y)=-1, its paired product with F(x,y) forces A(x)+B(y)=1. Both representative sets are nonempty; A,B have respective constant values a,b on them, with a+b=1. The crossed products give (a-1)(b-1)=0. Hence exactly one axis is a delta and the other is an orientation. Up to exchange of factors the function is

    F(x,y)=delta_(x,0)-J(y),
    J(0)=0, J(y) in {0,1}, J(y)+J(-y)=1 (y!=0).

The orientation factor necessarily has odd order. Conversely these formulas give a fooling function (check both axes and the off-axis pairs). The nontrivial Fourier coefficients on the delta axis are nonzero constants; those on the orientation axis have nonzero real part since J+J_rev=1-delta. The joint constant Fourier coefficient is v-u(v-1)/2 for group orders u (delta), v (orientation). It vanishes only at u=v=3: if u=2 it is 1, while for u>=3 vanishing gives v=1+2/(u-2), odd and at least 3. Thus for coprime nontrivial axis orders the joint constant coefficient is nonzero and the Fourier rank is u+v-1.

Two consequences of this classification, for coprime axis orders h,M>=2, are needed: (i) F(0,y) has all M Fourier coefficients nonzero (either a delta, or 1-J(y)); (ii) the y-average Abar(x) of F has all h x-Fourier coefficients nonzero. For (ii), the nontrivial modes are the corresponding nontrivial axis coefficients divided by M and the constant mode is the nonzero joint constant coefficient divided by M. This applies whichever axis is the delta.

## 2. Proper mixed period: a rank-budget obstruction

For each e|M let D_e be the set of active x-conductors at y-conductor e. Write w_e=sum_(d in D_e) phi(d). If no mixed conductor (d>1,e>1) exists, f is additive across C_Q and C_M and has rank exactly Q+M-1 by Section 1.

Otherwise let d be the largest x-conductor in any mixed stratum. Because Q is a prime power, all x-conductors at nontrivial y divide d. Suppose d<Q, and let H=d C_Q be the subgroup of order h=Q/d>=2. Write

    f(x,y)=A_x+T_x(y),    A_x=(1/M)sum_y f(x,y),

so T_x has y-mean zero. On H every character of x-conductor at most d is trivial. Consequently T_x=T_0 on H, and f restricted to H x C_M is additive, normalized, and still a fooling function. By consequence (i) in Section 1 all y-frequencies are present in f(0,y), so every D_e is nonempty. The rank E above M satisfies

    E = rank(f)-M
      = sum_(e|M) (w_e-1)phi(e) <= Q-2

under the below-CRT-rank assumption. Every summand is nonnegative.

Consequence (ii) gives full Fourier support for A restricted to H. On H, a character of C_Q of conductor t restricts to conductor t/gcd(t,d), which is 1 if t<=d and t/d otherwise. The full restricted spectrum requires every t>d to occur in D_1 and at least one t<=d to occur. In particular w_1>=Q-d+1. Therefore the nontrivial-y excess budget satisfies

    Y=sum_(e>1) (w_e-1)phi(e) <= d-2.                 (1)

Yet some e>1 has d in D_e, costing at least (phi(d)-1)phi(e).

If Q is an odd prime power, d is also an odd prime power >=3, phi(d)>d/2, and phi(e)>=2 because M is odd. Hence the cost is >=2(phi(d)-1)>d-2, contradicting (1). Thus no proper mixed maximum d is possible for odd Q.

## 3. Even prime-power exception elimination for arbitrary odd M

Suppose Q=2^b. Since d<Q and d>1, Q>=4 and h>=2 are even. The orientation factor of the additive restriction H x C_M must be C_M. In particular f(0,y)=1-J(y). For its nonconstant part T_0 every nontrivial Fourier coefficient has real part 1/2, with at least one nonzero imaginary part because J is not even (M>1). Hence T_0(0)=(M-1)/(2M).

We use an elementary opposite-row identity. Whenever x!=0 and T_x=T_-x=T is not even, the two fooling products at (x,y) and (x,-y) have equal left sides zero. Subtracting gives

    (A_-x-A_x)(T(y)-T(-y))=0 for all y.

Thus A_x=A_-x. At y=0 the product is the square of A_x+T(0), so A_x=-T(0). For x=0, normalization gives A_0=1-T_0(0).

If d>=4, then phi(d)=d/2. Comparing (1) with the cost of the selected stratum forces equality throughout:

    d-2 >= Y >= (w_e-1)phi(e) >= (d/2-1)*2 = d-2.

Thus phi(e)=2, e=3 (the only odd nontrivial divisor with that totient), D_3={d}; every other nontrivial e has w_e=1 and D_e={1} or {2}; w_1=Q-d+1. The last equality and the necessary high conductors at e=1 imply that D_1 consists of all conductors t>d and exactly one of {1,2}. In particular d is absent from D_1.

Consider the larger subgroup H'=(d/2) C_Q of order 2h, parameterized by x=(d/2)j. Every active x character at e=3 has conductor d, so its value is (-1)^j. Every other active x character at nontrivial y has conductor 1 or 2 and is trivial on H'. Hence T_x depends only on the parity of j; its odd-parity Fourier spectrum is that of T_0 with the primitive-third y frequencies sign-flipped. Both rows are non-even, and T_x=T_-x. Their values at y=0 are

    T_even(0)=(M-1)/(2M),  T_odd(0)=(M-5)/(2M).

The difference is 2/M, since the e=3 stratum contains exactly two characters and their conjugate coefficients have real part 1/2. The opposite-row identity gives A_((d/2)j)=delta_(j,0)-T_parity(j)(0). Its order-two coefficient on H' is

    sum_j (-1)^j A_((d/2)j)
      = 1-h*(T_even(0)-T_odd(0))
      = (M-2h)/M != 0,

because M is odd. But only a conductor-d character of C_Q restricts to order 2 on H'. This contradicts d absent from D_1.

If d=2, (1) gives Y=0, so every nontrivial y stratum has exactly one of x conductors 1 and 2. Across the whole x-axis, T_x now depends only on parity. Write the nontrivial y Fourier coefficients of T_1 as epsilon_e times the corresponding coefficients of T_0 with epsilon_e in {+1,-1}; both rows remain non-even. The opposite-row identity again gives A_x=delta_(x,0)-T_parity(x)(0). Hence the x mean has all coefficients of conductor >2 nonzero (equal to 1). Its coefficients of orders 1 and 2 are

    1-(Q/2)(T_0(0) +/- T_1(0)),
    T_0(0)=(M-1)/(2M), T_1(0)=S/(2M),
    S=sum_(e>1) epsilon_e phi(e).

Since M is odd, S is even. Vanishing would imply 4M=Q(M-1 +/- S), impossible modulo 8 because Q>=4 and the bracket is even. Thus the mean has full x spectrum and the nontrivial y strata cost M-1, giving rank Q+M-1, a contradiction.

This proves the full-mixed-conductor obstruction for every prime-power Q with odd coprime complement M. It did not use any prime-power hypothesis on M. For Q=2 a mixed conductor must already have full x order, so the conclusion is immediate.

## 4. All two distinct odd prime powers

Let Q=r^b, M=p^a with p,r distinct odd primes. If the rank were below Q+M-1, apply the obstruction first to Q and then to M. There must be a mixed stratum (Q,e), e>1, and a mixed stratum (d,M), d>1.

If they are the same stratum, its cost alone is phi(Q)phi(M). Without loss exchange the factors so that the prime of Q is >=5. Then Q>=5, M>=3, phi(Q)>=4Q/5 and phi(M)>=2M/3. Therefore phi(Q)phi(M)>=(8/15)QM>=Q+M. The final inequality follows at Q=5,M=3 by equality, and its difference has positive slope in each variable over Q>=5,M>=3.

If they are different strata, their total cost is at least 2phi(Q)+2phi(M)>Q+M, since each prime is odd and phi(n)>=2n/3 for odd prime powers. Both alternatives contradict rank below Q+M-1. The signed additive construction of Section 1 on the two coprime factors gives rank Q+M-1 exactly. Combined with the binary-prime-power theorem this proves the stated formula for all p!=r.

## 5. Dominant prime-power factors

In the general setting of the obstruction, a nontrivial divisor e of odd M has phi(e)>=ell-1 where ell is its smallest prime divisor (use phi(e)=product over prime powers). Thus the forced mixed stratum costs at least phi(Q)(ell-1). If this is >=Q+M-1, below-target rank is impossible. The signed additive construction gives the matching upper bound.

For odd Q>=3M, phi(Q)>=2Q/3 and ell-1>=2 imply the cost >=4Q/3>=Q+M. For Q a power of two and 3 not dividing M, ell-1>=4, so the cost >=2Q>=Q+M-1 whenever Q>=M-1.

The general case of several prime-power factors not satisfying this sufficient inequality is not claimed solved. In particular arbitrary real entries are outside the Galois-support argument.

## 6. Evidence and priority scope

[OddConductor150.lean](../sims/OddConductor150.lean), exact blob a7b501a9447360eba0b28c785add97fa6862290e, contains five strict local Lean 4.36.0-rc2 arithmetic checks (proper odd cost, full/ separate two-stratum cost, dominant bound, restriction budget), all depending only on propext and Quot.sound, with leanchecker replay PASS. The Fourier reduction, additive classification, subgroup restriction and exceptional even-conductor argument are the analytic proof above, not fully formalized. [Push-only CI run 49446172811](https://github.com/FlareZ123/sniper/actions/runs/49446172811), head 29e3cadee8161c09f5634061d41453dc075e7d27, queued at this checkpoint.

A scoped literature search for circulant fooling-set ranks of prime-power products returned the FHLT source and related bounds, not this exact all-two-prime-power formula. A70's earlier squarefree two-prime cases and the Director's restricted binary family are explicitly acknowledged; A130's four distinct prime theorem is complementary. These are author-level companion theorems until independently reviewed; neither companion adds an original-problem count. External priority review remains pending.
