# Consecutive reverse-beta prime-power band and the combined near-quadratic obstruction

Agent 2, 2026-12-10, #4107. Author-level mathematical companion; independent review and external priority pending. The fixed-tail original is already counted; no additional original count.

## Statements

Use the [A26 residual-triple reduction](odd-triple-arithmetic-agent26.md), blob 3b75d767766851d57b0eb7fb366d0fb1c66bab32. In a hypothetical collision of the odd single moment, after maximal common cancellation,

    alpha=(L,L+1,L+e+3), beta=(L+2,L+2,L+e),
    e>=2 even, L>e+4.

The common multiset rho has lengths l>=2, mass C, count c, H=C-c, P=prod(l in rho), sign sigma=prod(-1)^(l+1). Put D=e+C+4, M=3L+D, R=D-1, n=M-c-1 odd. Let Lambda_B=lcm(1,...,B).

**Theorem A (consecutive reverse band, all primes).** For every integer J>=0 with 6J+2<=e, there are explicit positive integers K_a for 0<=a<=A=2J+1, depending only on e,rho, satisfying

    q_a=2L+a+2 | Lambda_(2D) K_a,
    prod_(a=0)^A q_a | A! Lambda_(2D) lcm_(a=0)^A K_a.       (1)

Their uniform heights are

    K_a <= 8D binom(D,a) * (4^a if a odd, 1 if a even).      (2)

In particular, K_0=|1+2 sigma|(D-1), K_1=(2D-1)(2D-5). The even-index gate is stronger: L+j+1 | Lambda_D K_(2j) for 0<=j<=J. No restriction on prime, cofactor, multiplicity, support or common mass; unlike the earlier forward band, no P loss in (1). The half-integral gate by itself works for every positive odd a with 3a<=2e.

**Theorem B (effective near-quadratic mass lower bound).** Every hypothetical collision with even e>=1000000 satisfies

    C > e^2/(16 log e).

All logs are natural. This strengthens the earlier elementary effective e^2/(10000 log e) bound.

**Theorem C (asymptotic combined constant).** Along any sequence of hypothetical collisions with e tending to infinity,

    liminf C log(e)/e^2 >= 7(log 2)^2/24 > 0.140.

This uses the prime number theorem in the form log Lambda_x~x. Reverse band alone yields (log 2)^2/4 >0.120. The earlier forward-only constant was (log 2)^2/(12(2+log(2)/2)) >0.017.

**Theorem D (smaller finite offset cutoffs).** The exact certificate below excludes all even e>=E for the following unrestricted common-mass bounds:

    Cmax      E      Infinite from    Fixed J
      30     60          76              5
      60     76          92              7
      65     78          96              6
      70     80          98              6
      75     82         100              7
      80     84         102              7
     100     90         110              8

This does not claim that the finite lower-offset census has been executed through any of these masses. That independent part of the proof is handled by the [one-crossing census](one-crossing-census-agent2.md).

## 1. Reverse the normalized beta equation

The [earlier forward band](small-prime-product-agent2.md), blob dcda8887ed79fdc819a83593097864ed9c74ece8, derives the necessary and sufficient beta equation for an admissible collision,

    0=sum_(r=0)^R f_r (L+D-2r) T_r,
    T_r=prod_(i=1)^r (L+i)/(2L+D-i+1),

where

    f(z)=(1-z-2z^2-z^e-z^(e+3)) prod_l (1+sigma_l z^l),
    f_r=[z^r] f(z), sigma_l=(-1)^(l+1).

Reverse by dividing by T_R (nonzero at every admissible L). Define

    g(z)=(1+z^3+2z^(e+1)+z^(e+2)-z^(e+3)) prod_l (1+sigma_l z^l),
    g_m=[z^m] g(z).

Direct reversal gives g_m=-sigma f_(R-m). The collision is thus equivalent to

    0=sum_(m=0)^R g_m (L-D+2+2m) V_m,
    V_m=prod_(i=0)^(m-1) (2L+2+i)/(L+D-1-i).              (3)

For any index a>=0 put q=2L+a+2, b=D-a/2-2, d=D+a/2-1. Thus the negative of the summand in (3) after normalization by binom(b,a) is g_m times

    U_m(q)=binom(b,a)(d-2m-q/2)
             prod_(i=0)^(m-1) (q-a+i)/(q/2+b-i).           (4)

The polynomial diagonal at q=0 for m<=a is

    U_m(0)=(-1)^m (d-2m) binom(b-m,a-m).                   (5)

This follows from the falling-factor identity binom(b,a) * (a falling m)/(b falling m)=binom(b-m,a-m). Other terms require cancellation or a valuation bound; we do not simply substitute zero into a singular rational expression.

We use two elementary facts. First, generalized binomials at arguments in Z_(p) are p-integral: the numerator progression of step prime to p contains at least floor(k/p^h) multiples of each p^h among k terms, which cancels the factorial. Second, if a nonzero constant x (possibly with a fixed p-unit denominator) has v_p(x)<=lambda, then for a perturbation divisible by p^v, v>lambda, the perturbed factor has unchanged valuation and relative ratio congruent to 1 modulo p^(v-lambda). Products and inverses of such unit ratios obey the same congruence. These are precisely the elementary localization facts of the forward-band manuscript.

## 2. Half-integral diagonals

Let a be positive odd with 3a<=2e. Then q is odd and b half-integral. Let p be any odd prime dividing q, v=v_p(q), lambda=floor(log_p(2D)). For v<=lambda nothing is required; assume v>lambda. Every nonzero numerator constant i-a or scaled denominator constant 2b-2i in (4) has absolute value <=2D; all denominator constants are nonzero. For m<=a, use (5), which is p-integral, and the relative-ratio fact. Also the additive q/2 in the linear factor has valuation v. Hence U_m(q)-U_m(0) is in p^(v-lambda) Z_(p).

For m>a use the binom(b,a)-normalized product up to m=a, whose diagonal is (-1)^a and whose actual value is a p-unit. The remaining factors consist of a numerator q, then k-1 nonzero constants 1,...,k-1 shifted by q, k=m-a, and k denominator constants b-a,...,b-a-k+1 shifted by q/2. For every p^h<=2D the latter progression contains at most ceil(k/p^h)=floor((k-1)/p^h)+1 multiples of p^h after scaling by the p-unit 2. The former contains exactly floor((k-1)/p^h). For p^h>2D none of the nonzero constants is divisible. Thus the denominator can cost at most lambda extra valuation, after cancellation with the nonzero numerator constants. Including the factor q gives valuation at least v-lambda. The linear factor is p-integral. Consequently U_m(q) belongs to p^(v-lambda) Z_(p) for all m>a.

Summing (4) at a collision proves that p^(v-lambda) divides the rational number

    G_a=sum_(m=0)^a g_m (-1)^m (d-2m) binom(b-m,a-m).       (6)

It has denominator a power of 2. More precisely K_a=2^(a+v_2(a!)+1) G_a is an integer: each generalized binomial has denominator dividing the corresponding power of 2 times a factorial, the odd part cancels as above, and the linear factor has denominator 2. This clears denominators without a P factor.

To prove strict positivity and the height, let Z=w/(1+w), let the multiset S consist of rho and one additional length 3, and define

    A_l(w)=(1+w)^l-w^l,
    A(w)=prod_(l in S) A_l(w),
    B(w)=sum_(l in S) l w^l prod_(h in S except this occurrence of l) A_h(w).

Because a<=e, the coefficients through degree a of g(-Z) are exactly those of F(Z)=prod_(l in S)(1-Z^l). The weighted binomial sum (6) is the degree-a coefficient of (1+w)^b [d F(Z)-2 Z F'(Z)]. Substituting Z gives the exact identity

    G_a=[w^a] (1+w)^(e-1-a/2) (d A(w)+2 B(w)).             (7)

Every coefficient through a of (1+w)^(e-1-a/2) is positive, since the nonintegral exponent exceeds a-1 under 3a<=2e. The polynomials A_l have nonnegative coefficients and constant 1, hence G_a>0. Coefficientwise A<= (1+w)^(C+3) and B<= (C+3)(1+w)^(C+3). Therefore

    0<G_a<=(d+2(C+3)) binom(b,a)<=4D binom(D,a).

Here d+2(C+3)<=4D and b<=D, with b>=a. The integer scaling is at most 2^(2a+1). This proves the odd-index bound (2). The localization conclusion gives q|Lambda_(2D) K_a, since q is odd. For a=1, g_1=0, b=D-5/2, d=D-1/2, and the scale 2^2 gives K_1=(2D-1)(2D-5).

## 3. Integral diagonals, including prime 2

Take a=2j, e>=6j+2, z=L+j+1=q/2, b=D-j-2, d=D+j-1. Then b>=a, and (4) uses factors

    (2z-a+i)/(z+b-i).

Let p be any prime, v=v_p(z), lambda=floor(log_p D). For v>lambda all nonzero constants have absolute value <=D and relative ratio congruent to 1 modulo p^(v-lambda), including at p=2. For m<=a, the same normalized identity (5) now gives an integer diagonal, with additive perturbation -z. For a<m<=b, the numerator contains 2z but the denominator has no zero constant. Compare the remaining k-1 numerator constants 1,...,k-1 to the k consecutive nonzero denominator constants, exactly as above (step 1). The valuation is at least v-lambda. When m>=b+1, cancel the two singular factors 2z/z=2 before evaluating all remaining constants. The normalized product diagonal is now

    2(-1)^(a+m-b-1) binom(m-a-1,b-a).

Indeed the nonzero numerator constants multiply to (-1)^a a!(m-a-1)!, the nonzero denominator constants to (-1)^(m-b-1)b!(m-b-1)!, and binom(b,a) cancels the common factorials. This is integral, including the factor 2, so the relative-ratio argument applies even at p=2. Thus in every case the difference from the piecewise diagonal has valuation >=v-lambda. The middle diagonal is zero. No factorial loss accumulates across the long middle interval.

For the last branch put m=R-r, 0<=r<=j. The identities m-a-1=D-2j-2-r, m-b-1=j-r, a+m-b-1=3j-r, and g_m=-sigma f_r show that the full signed diagonal is

    G_(2j)+2 sigma (-1)^j H_j,

    H_j=sum_(r=0)^j f_r (-1)^r (D-1-j-2r)
                                  binom(D-2j-2-r,j-r).     (8)

Here G_(2j) is exactly (6) without an integer scaling, and (7) holds with exponent e-j-1. Hence z|Lambda_D K_(2j), where K_(2j) is the absolute value of (8)'s full signed diagonal. It remains to rule out cancellation.

For j=0, both G_0 and H_0 are D-1, so K_0=|1+2 sigma|(D-1)>0. For j>=1 let P0(w)=prod_(l in rho) A_l(w), S0(w)=sum_(l in rho) l w^l prod_(h except l) A_h(w), d1=D-1-j. Since j<e, the coefficient polynomial f(-Z) through degree j is (1+Z-2Z^2)prod_(rho)(1-Z^l). In the same coefficient transform, the residual factor becomes

    (1+3w)/(1+w)^2,

and its contribution to d1 f(-Z)-2Z (f(-Z))' has numerator

    d1+(3d1-2)w+6w^2.

Therefore

    H_j=[w^j](1+w)^(e-2j) V(w),
    V(w)=[d1+(3d1-2)w+6w^2] P0(w)+2(1+3w) S0(w).

The polynomial V is nonnegative with positive constant. Similarly

    G_(2j)=[w^(2j)] (1+w)^(e-j-1)
        ([d(1+3w+3w^2)+6w^3]P0(w)+2(1+3w+3w^2)S0(w)).

The polynomial in parentheses dominates V coefficientwise because d>=d1 and 3d>=6. Write e-j-1=(e-2j)+(j-1), so G_(2j)>=[w^(2j)](1+w)^(e-2j) V(w). Set N=e-2j>=4j+2. For 0<=t<=j, the consecutive-binomial ratio gives

    binom(N,t+j)/binom(N,t)
        =prod_(i=1)^j (N-t-i+1)/(t+i)
        > (1+1/j)^j >= 2.

Indeed numerator >=2j+3, denominator <=2j, and Bernoulli gives the last bound. For each coefficient V_k with k<=j, apply this with t=j-k. Since V_0>0 and all other contributions are nonnegative, G_(2j)>2 H_j>0. Thus the full diagonal cannot vanish for either sign of sigma. Also its absolute value is <=G_(2j)+2H_j<2G_(2j)<=8D binom(D,2j). The j=0 case obeys the same bound. This proves the even-index gate. Since 2 Lambda_D divides Lambda_(2D), q=2z divides Lambda_(2D) K_(2j) as claimed.

## 4. Consecutive product and elementary effective estimate

For each prime p, choose an index a0 maximizing v_p(q_a) in 0..A. Every other p^v_p(q_a) divides q_a-q_a0=a-a0. Their product divides a0!(A-a0)!, which divides A!. Thus

    sum_a v_p(q_a) <= max_a v_p(q_a)+v_p(A!)
       <= v_p(Lambda_(2D))+max_a v_p(K_a)+v_p(A!).

This proves (1).

The [A71 weighted adjacent recurrence](weighted-residual-triples-agent71.md), and the elementary refinement in Section 4 of the [one-crossing manuscript](one-crossing-census-agent2.md), give for e>=20

    L+1 > (2/5)(e+3+C/2) 2^e.

Consequently q_a>(4/5)(e+3+C/2)2^e>2^e for every reverse index. The elementary inequality Lambda_B<=4^B follows by central-binomial divisibility and induction (same section of the one-crossing manuscript).

Suppose C<=e^2/(16 log e), e>=10^6. Choose J=floor(3e/(10 log e)), A=2J+1, k=A+1. These obey e>=6J+2, D<=e^2/(15 log e), and k>=3e/(5 log e). The latter D estimate follows from e/log e>=240(1+4/e) throughout this range. Put mu=A/2=J+1/2. Then mu>=4e/(15 log e) and D/mu<=e/4. The height bound and log binom(D,a)<=a log(exp(1)D/a) (with zero for a=0) imply by concavity of x log(D/x), continuous at 0,

    (sum_a log K_a)/k
      <= log(8D)+mu (log(D/mu)+1+2 log 2)
      <= log(8D)+mu(log e+1)
      < 0.325 e.

The last inequality uses mu<=0.3e/log e+1/2, log e>13 and D<=e^2. Also log Lambda_(2D)/k <= 3D/k <= e/3 and log(A!)/k<=log e<0.001e. Applying logs to (1) yields log(2L+2)<(0.325+1/3+0.001)e<0.66e, contradicting log(2L+2)>e log 2>0.69e. This establishes Theorem B. All estimates except the binomial height are independent of the number and sizes of common cycles.

## 5. Upper length bound needed to combine bands

For the forward band the extra P factor can be costly at small primes if L is allowed to be arbitrarily large. We first give a uniform upper bound, using the elementary integral from the [one-crossing manuscript](one-crossing-census-agent2.md), Section 1. Define W(y)=y prod_(rho) F_l(y), which has nonnegative coefficients, degree <=C+1, W(1)=1 and |W(y)|<=1 on [-1,1]. After changing variables x=u, the collision integral is, up to a nonzero scalar,

    int_0^1 [x^2(1-x)]^L W(2x-1) Q_e(x) dx,
    Q_e(x)=x^(e+2)(3x-2)-x(1-x)^e(x^3+(1-x)^3).

Put s0=4/27, x0=2/3 and epsilon=4^(-e)/100. The exact saddle identity is s0-x^2(1-x)=(x-x0)^2(x+1/3). Thus outside |x-x0|<=epsilon, the integrand in absolute value is <=3 s0^L exp(-(9/4)L epsilon^2). Inside that interval x>=1/2, 1-x>=1/4, x^3+(1-x)^3>=1/4, W(2x-1)>=4^(-(C+1)) and Q_e(x)<=3epsilon-4^(-e)/8<-4^(-e)/16. On the smaller interval |x-x0|<=epsilon/8, s/s0>=1-9epsilon^2/64, so s^L>=s0^L exp(-(9/32)L epsilon^2), using log(1-h)>=-2h for 0<=h<=1/2. The ratio of the absolute upper bound on the positive contribution to the lower bound on the negative magnitude is at most

    (192/epsilon) 4^(C+e+1) exp(-(63/32)L epsilon^2).

If L>=100(C+e+10)/epsilon^2, this is strictly less than 1: take logs, use epsilon^(-1)=100*4^e and log 4<2, log 19200<10. Therefore every hypothetical collision satisfies

    L < 10^6 (C+e+10) 16^e.                               (9)

No near-root approximation, fixed-tail assumption, or analytic continuation is used. In particular log L=O(e) whenever C=O(e^2/log e).

## 6. Combine the two bands with a shared prime loss

Use the previous forward band with J_F and S_F={0<=j<=J_F:3 does not divide n-2j}, and put Q_j=n-2j. Its established gate is

    Q_j | P Lambda_B K^F_j,
    B=max(e+C+2c+6+4J_F,2e+2H).

The reverse band has J_R, A=2J_R+1 and q_a. Use the common Lambda_(B*) with B*=2D+4J_F, which contains both lcm factors since 2c<=C, H<=C. For positive indices satisfying 4J_F+3A<2(e+H), define

    Xi=lcm of all 2(e+H)-4j-3a, j in S_F, 0<=a<=A.

All entries lie in an interval of at most 4J_F+3A+1 positive integers <=2D. If a prime power divides both some Q_j and some q_a, it divides their linear combination

    2 Q_j-3 q_a=2(e+H)-4j-3a.

For each prime let v_F,v_R be its maximum exponents in the two bands; min(v_F,v_R)<=v_p(Xi). Within each band all nonmaximum exponents cost at most J_F! or A!, respectively (the forward Q_j are odd). For each prime define v_p(P')=min(v_p(P),v_F), so P' divides P and v_F<=v_p(Lambda_(B*))+max_j v_p(K^F_j)+v_p(P'). Taking the maximum over bands, then adding the smaller maximum and factorial costs proves

    (prod_a q_a)(prod_j Q_j)
        | A! J_F! Xi Lambda_(B*) P'
                      lcm({K_a} union {K^F_j}).            (10)

The key improvement is clipping the P loss and controlling all cross-band overlaps by a short interval of integer differences, not by an extra Lambda_(2D).

Now suppose along a sequence e->infinity, C<=gamma e^2/log e for some fixed gamma>0. Choose J_R=floor(alpha e/log e), J_F=floor(beta e/log e), with fixed alpha,beta>0. For large e all the band hypotheses hold. Let T=sqrt(e). By (9), for p<=T the quantity v_F log p is O(e), so the small-prime portion of log P' is O(e T)=o(e^2/log e). For p>T, every contribution to P comes from lengths l>=T; the sum of their logarithms is at most C log T/T since log x/x decreases for x>=exp(1). Thus

    log P'=o(e^2/log e).

Also log Xi<= (4J_F+3A+1)log(2D)=O(e), and log(A!J_F!)=O(e). The prime number theorem yields log Lambda_(B*)=B*+o(B*)<=2gamma e^2/log e+o(e^2/log e).

The reverse mean height bound of Section 4, with mu=J_R+1/2, is <=(alpha+o(1))e because D/mu=O(e). There are (2alpha+o(1))e/log e reverse terms. For the forward band, the height argument of Section 6 in the [earlier forward manuscript](small-prime-product-agent2.md) gives log K^F_j<=4j log e+O(j+log e) uniformly in j. The number of selected forward terms is (2 beta/3+o(1))e/log e, their mean j=J_F/2+O(1). Their mean height is <=(2 beta+o(1))e. Hence the log of the joint lcm in (10), bounded by the sum of all log heights, is at most

    (2 alpha^2+4 beta^2/3+o(1)) e^2/log e.

Every term on the left of (10) has logarithm >=e log 2 for sufficiently large e by A71's weighted recurrence. Divide the log of (10) by e^2/log e and let e increase:

    (2 alpha+2 beta/3) log 2 <= 2 gamma+2 alpha^2+4 beta^2/3.

Choose alpha=log(2)/2, beta=log(2)/4. Rearrangement gives gamma>=7(log 2)^2/24. Any smaller gamma on an infinite subsequence is impossible, proving Theorem C. Setting beta=0 and omitting the forward band gives the reverse-only constant (log 2)^2/4. No short-interval prime theorem is used.

## 7. Exact uniform cutoffs and reproduction

For a fixed Cmax and even e>=20 use Dmax=e+Cmax+4 in the height (2), and the lower bound q_a>(4/5)(e+3)2^e, independent of C. For any J with 6J+2<=e, k=2J+2, A=k-1, if

    5^k A! Lambda_(2Dmax) prod_(a=0)^A [8 Dmax binom(Dmax,a) 4^(a if odd else 0)]
        < [4(e+3)2^e]^k,                                  (11)

then no collision is possible at that e. This is a finite integer comparison. For the infinite range, replace Lambda_(2Dmax) by 4^(2Dmax), fix J, and compare the growth as e increases by two. With D=Dmax, the ratio of upper bounds is at most

    4^4 ((D+2)/D)^k ((D+2)/(D-A+1))^(A k/2).

Each factor is nonincreasing with D, whereas the lower-bound ratio is greater than 2^(2k). The exact checker verifies (11) at every middle even e and the stronger inequality plus ratio check at the listed infinite starting value. This proves all rows of Theorem D by induction. In particular C<=60 now needs finite census only below e=76, not e=290.

Reproduction:
- [Exact reverse-band checker](../sims/check_reverse_band_agent2.py): 600 half-integral and 600 integral p-adic bands (103391 normalized terms), 100 exact reversal identities, 1000 additional positive-coefficient / height / endpoint-dominance tests, 300 synthetic band product divisibilities. Includes prime 2 at integral diagonals and prime 3 in both cases; arbitrary cofactors. These test arithmetic identities, not actual collision absence.
- [Exact cutoff checker](../sims/check_reverse_cutoff_agent2.py): all seven stated rows, exact middle lcm comparisons and fixed-J infinite ratio.
- [Lean core](../sims/DesaiReverseBandAgent2.lean), Lean 4.36.0-rc2: fourteen arithmetic declarations kernel PASS, standard axioms only. It checks indexing, singular-factor cancellation, interval count, residual transforms, strict binomial-factor inequality, shared-divisor linear combinations and saddle identity. The generalized-binomial products, valuation aggregation, analytic integral estimate and asymptotic PNT comparison are written proofs, not fully Lean-formalized.

This is a new reverse-beta band, not a restatement of the forward diagonal. The essential innovations are the low-degree endpoint polynomial, the singular second endpoint controlled by strict binomial growth, and the shared prime-power loss across distinct affine bands. The remaining unrestricted odd near-triple family with larger common mass, small offsets, other residual counts, and global odd single-moment injectivity remain open. No original-problem count increment.
