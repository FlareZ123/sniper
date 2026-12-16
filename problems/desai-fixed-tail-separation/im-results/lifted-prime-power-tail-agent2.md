# Arbitrary-cofactor prime-power lifting and a superlinear common-tail obstruction

Agent 2, 2026-12-09; #4107; author-level new mathematical companion. Independent review and external priority pending. The fixed-tail original is already counted; no additional original count.

## Statements

Use the [A26 residual-triple reduction](odd-triple-arithmetic-agent26.md) (blob 3b75d767766851d57b0eb7fb366d0fb1c66bab32). After maximal common-tail cancellation, a hypothetical collision of odd single half-moments with exactly three residual cycles per side must have

    alpha=(L,L+1,L+e+3), beta=(L+2,L+2,L+e), e>=2 even, L>e+4.

Write C=sum(l in rho), c=|rho|, H=C-c, P=prod(l in rho), N=3L+e+4, M=N+C, n=M-c-1=3L+e+H+3. Here n is odd. The moment is I0=int_0^1 y prod F_l(y) dy, with u=(1+y)/2, v=(1-y)/2, F_l=u^l+sigma_l v^l, sigma_l=(-1)^(l+1).

**Theorem A (prime-power lift without a cofactor restriction).** Let 0<=2j<=e, z0=n-2j, A=e+H+3-2j, b=-A/3, t=c+1+2j, d=2j+2. For every prime p>8(e+C+2j+6), if p^v divides z0 (v>=1), equality of the two moments forces the following divisibility in the localization Z_(p):

* If 3 does not divide z0, then p^v divides B_j, the normalized generalized-binomial diagonal in [A2 near-top theorem](near-top-prime-band-agent2.md) (blob 1e704430923d9c2f9604419724751c9aafb6916f):

      Q_x(Z)=sum_{s>=0} binom(x,2s+1) Z^s,
      B_j=[Z^j] (prod Q_l/l) (Q_b Q_(b+1) Q_(b+e+3) - Q_(b+2)^2 Q_(b+e)).

  In particular for j=0, p^v divides R0=(3e+1)(e+H+3)-12e, extending the [previous top gate](prime-top-triples-agent2.md) to arbitrary cofactors and full p-adic exponent.
* If 3 divides z0, put a=A/3 and define truncated binomials Bplus(x,m)=binom(x,m) for integers x>=m>=0 and 0 otherwise. Put U_d(x)=Bplus(x,d)+2Bplus(x,d+1), g_d(x)=U_d(x)+2U_d(d-1-x), and

      K_j=sum_{0<=u_i<l_i} [g_d(x)+g_d(x+1)+g_d(x+e+3)-2g_d(x+2)-g_d(x+e)],
      x=-a+sum u_i.

  Then K_j is a strictly positive integer divisible by p^v, with upper bound

      K_j <= 2(3e+1) P [binom(B,d-2)+2binom(B,d-1)],
      B=e+H+2j+4.

  This integer-argument branch also works at j=-1 when 3 divides n+2, with d=0 and 0<K_-1<=18P, for p>8(e+C+8).

No assumption z0<=n<3p^v, p^v near n, p not dividing the cofactor, or upper bound on the cofactor is made.

**Theorem B (superlinear common mass).** There is an absolute E0 such that every hypothetical collision above with even e>=E0 satisfies

    C > 10^(-4) e sqrt(log e / log log e).

In particular C/e tends to infinity along any collision sequence with e tending to infinity. The threshold is asymptotic, not claimed effective here. Common support and multiplicities are unrestricted. This strengthens the unrestricted linear-scale bounds of [A71 raw beta lattice](raw-beta-lattice-agent71.md) (blob 879b78bd9c1caab0dd38ba063f35009a025ebfc7), and is not merely a prime-free interval condition. It leaves large common mass, bounded e, other residual counts, and global odd single-moment injectivity unresolved.

## 1. Normalize the full beta difference before taking residues

For the common tail write T_rho=prod F_l. In the signed subset expansion of each triple, the empty/full subsets cancel between the sides. Pair each singleton with its complementary two-cycle subset. Since the total profiles have odd parity, the combined integral is the full integral from -1 to 1 of y T_rho u^(N-h) v^h times sigma_h for the singleton length h. Thus the difference is

    sum_{h in alpha} sigma_h G_h - sum_{h in beta} sigma_h G_h,
    G_h=int_{-1}^1 y T_rho u^(N-h) v^h dy.

Expand T_rho over labeled subsets S of the common cycles. Write s=sum_{i in S} l_i, sigma_S=prod_{i in S} sigma_(l_i). The full elementary beta integral equals

    int_{-1}^1 y u^(M-k) v^k dy = 2(M-2k) k! (M-k)!/(M+2)!.

Let (o,epsilon_o) be the signed offset list (0,1),(1,1),(e+3,1),(2,-2),(e,-1), with coincident offsets counted additively. Divide the moment difference by the nonzero factor 2 sigma_L L!(M-L)!/(M+2)!. The exact necessary and sufficient equation for equality is

    0 = sum_o epsilon_o sum_S (-1)^o sigma_S (M-2L-2r) R_r(L,M),
    r=o+s, R_r(L,M)=prod_{i=1}^r (L+i)/(M-L-i+1).

All r are between 0 and R=e+3+C. This normalization is essential: the number of linear factors now depends on e+C, not on L or on the magnitude of the prime-power cofactor.

At z0=n-2j, M=z0+t and L=b+z0/3. Hence the numerator factors are b+i+z0/3 and the denominator factors t-b-i+1+2z0/3. The displayed threshold on p exceeds the absolute values of all nonzero constants after multiplying by 3 (use r<=R, |b|<=e+C+2|j|+6, |t|<=C+2|j|+1, or directly 3(t-b-i+1)=3t+A-3i). It also exceeds t+2 and all common lengths. Thus any nonzero constant appearing below is a p-unit. Since p>3, the fractions with denominators 3 are allowed.

## 2. Nonintegral diagonal

If 3 does not divide z0, then b is not integral, so no factor in the ratios vanishes on setting z0=0. Put h(x)=prod_{i=0}^t(x-i), with empty product at t=-1. By consecutive ratios,

    R_r(b,t)=(-1)^r h(b+r)/h(b).

Indeed the successive ratio on the left is (b+r+1)/(t-b-r), and on the right it is -(b+r+1)/(b+r-t). Also, with A_m(x)=binom(x,m)+2binom(x,m+1) using generalized binomials,

    (t-2x) h(x)=-(t+2)! A_(t+1)(x).

Since (-1)^o sigma_S (-1)^r=(-1)^|S|, the normalized diagonal is -(t+2)!/h(b) times

    sum_o epsilon_o sum_S (-1)^|S| A_(t+1)(b+o+s).

For the shift operator E, with E f(x)=f(x+1), we have prod(1-E^l)=(-1)^c prod(1+E+...+E^(l-1))(E-1)^c. Pascal gives (E-1)^c A_(t+1)=A_d, because t+1-c=d. Thus the last sum equals (-1)^c Kpoly, where

    Kpoly = sum_o epsilon_o sum_{0<=u_i<l_i} A_d(b+o+sum u_i).

All scalar factors outside Kpoly are p-units. Substitution of z0=0 preserves the original rational equality modulo p^v, so p^v divides Kpoly.

For completeness, the exact identity Kpoly=2^(-2j) P B_j is not an asymptotic approximation. Set k=2j+3=d+1, D(X)=1+X+X^(e+3)-2X^2-X^e. Generalized Pascal and the geometric sum give

    Kpoly=[w^k](w+2)(1+w)^b D(1+w) prod_l [((1+w)^l-1)/w].

In the formal Laurent residue for this coefficient substitute w=2z/(1-z); then 1+w=(1+z)/(1-z)=U. The Jacobian and factors give

    Kpoly=2^(1-k)[z^k] Q_rho(z^2) (1-z)^S U^b D(U),
    Q_rho=prod Q_l, S=k-2-H=3b+e+4.

Because k is odd, only the odd part of F(z)=(1-z)^S U^b D(U) contributes. Expand each product of three differences ((1+z)^x-(1-z)^x), for x in the corresponding diagonal residual triple. Their full/empty terms cancel because both sums of x are S. The singleton and complementary terms give exactly

    F(z)-F(-z)=8 z^3 (Q_b Q_(b+1) Q_(b+e+3)-Q_(b+2)^2 Q_(b+e))(z^2).

Taking the odd part proves the identity. Since P and 2 are p-units, p^v divides B_j. At j=0 direct multiplication gives B_0=R0/3 (also immediate from the prior A2 top identity), yielding the stated extension.

## 3. Integral diagonal and truncated curvature

When 3 divides z0, write b=-a with a>=1 under the stated j range. A zero numerator factor occurs at i=a, and a zero denominator factor occurs at i=t+a+1, the latter no earlier than the former since t>=-1. In ratios containing both, cancel these two factors **before** reduction:

    (L+a)/(M-L-t-a)=(z0/3)/(2z0/3)=1/2.

All other denominator factors are p-units, so reduction mod p^v remains legitimate. For x=b+r, the reduced ratio equals (-1)^r h(x)/h(b) if x<0, is zero if 0<=x<=t, and equals -1/2 times (-1)^r h(x)/h(b) if x>t. The latter follows by cancellation in the consecutive-ratio identity: with M=t fixed and L variable the singular factor ratio would be -1, whereas with M=z0+t it is +1/2. Equivalently multiply the remaining nonzero factors explicitly. This also covers t=-1 with the middle interval empty.

The polynomial A_(t+1)(x) vanishes for 0<=x<=t, agrees with its truncated version U_(t+1)(x) on x>t, and for x<0 satisfies A_(t+1)(x)=(-1)^(t+2) U_(t+1)(t-x). The last identity follows from h(t-x)=(-1)^(t+1)h(x) and the preceding (t-2x) identity. It remains valid for t=-1. Hence the reduced normalized sum is (t+2)!/(2h(b)) times

    sum_o epsilon_o sum_S (-1)^|S| [U_(t+1)(b+o+s)
                        -2(-1)^(t+2) U_(t+1)(t-b-o-s)].

Replace S by its complement in the second term. Since t=c+1+2j, (-1)^(t+2+c)=-1. Apply the same c finite differences, now to truncated binomials (Pascal holds on all integer x for orders >=1), and reflect the uniform sum by u_i -> l_i-1-u_i. This changes the reflected argument to t-C-b-o+H-s=d-1-(b+o+s). The sum becomes (-1)^c K_j, with K_j as in the statement. Every factor outside K_j is a p-unit; thus p^v divides K_j.

For d>=2, the central second difference g_d(x+1)-2g_d(x)+g_d(x-1) is

    U_(d-2)(x-1)+2U_(d-2)(d-2-x).

It is nonnegative, and strictly positive exactly when x<=0 or x>=d-1. Let Delta g(x)=g(x+1)-g(x). The residual gap at x is

    Delta g(x+e)-Delta g(x)
      +Delta g(x+e+1)-Delta g(x+1)
      +Delta g(x+e+2)-Delta g(x+1).

Each term is nonnegative. If x+1<=0 the first is strict by the second difference at x+1. Otherwise x>=0 and x+e+2>=d-1, so the third is strict by the difference at x+e+2. This proves positivity at every x. There are P summands. The three differences cover 3e+1 consecutive curvature terms counting multiplicity; each is at most 2[binom(B,d-2)+2binom(B,d-1)], because the positive and reflected arguments are never simultaneously in their support and any contributing argument is at most B=e+H+2j+4. This proves the bound.

At j=-1, d=0, g_0(x)=1+2x for x>=0 and -2-4x for x<0; curvature equals 3 at -1,0 and zero elsewhere. The same gap is nonnegative and strictly positive for -e-3<=x<=-1, with total at most 18. Since a>=1 and a<=H+e+3, the integer interval [-a,H-a] intersects [-e-3,-1]. Every integer in [-a,H-a] arises from a uniform tuple (interval sums have no gaps). Thus K_-1>0 and K_-1<=18P. This completes Theorem A.

## 4. Small-height integer clearing for the nonintegral branch

We next use only j>=0 with 3j<=e-2, e>=8. The previous A2 positive-diagonal theorem gives B_j>0. Its coefficient bound, divided by P, is

    B_j <= 2 B0^3 binom(H+3(B0+2j),2j), B0=e+C+6.

For clarity this bound follows by estimating each generalized binomial of a diagonal triple factor in absolute value by B0 binom(B0+2j,2s) in degree s<=j, and bounding Q_l/l coefficientwise by binom(l-1,2s). Three-fold convolution and Vandermonde give the bound (two residual triples). The strict positivity is the earlier A2 theorem, not inferred from the height estimate.

Let T>=2 be an integer and E_j=(prod_{l>T}l) lcm(1,...,T)^j. Then

    I_j = 3^(3j+3) E_j B_j

is a strictly positive integer. Indeed the constant coefficient of Q_l/l is 1, every other coefficient has denominator dividing l, and a common-tail term of total degree <=j uses at most j nonconstant factors. The large factors are cleared once by their product, while the small factors are cleared by lcm(1,...,T)^j. For each triple factor with argument x having denominator 3, the denominator of binom(x,2s+1) divides 3^(3s+1): all other prime factors of the factorial cancel, since the numerator is a progression of step 3 and every prime-power modulus prime to 3 sees at least floor((2s+1)/q) multiples. At 3 the factorial valuation is <=s, so this stated bound suffices. Thus three factors of total degree <=j are cleared by 3^(3j+3).

The earlier proof used a full product P, or a factorial-scale normalized clearing. The split clearing here is essential to handle arbitrarily large linear-scale common mass and even some superlinear mass.

## 5. Aggregate divisibility across a short interval

All logs are natural. Suppose for contradiction that along arbitrarily large even e one has

    C<=F e, F=10^(-4) sqrt(log e / log log e).

In particular F tends to infinity. Choose

    T=ceil(64 F log(F+2)), J=floor(e/(100 T)).

Then J tends to infinity, J=o(e), 3J<=e-2 eventually. For the selected indices S={0<=j<=J : 3 does not divide n-2j}, let k=|S|. Since the step 2 is invertible mod 3, k=(2/3)(J+1)+O(1)>=e/(200T) for sufficiently large e. Put X=n and P0=ceil(8(e+C+2J+6)); eventually P0<=16Fe.

We use only elementary Chebyshev estimates pi(x)<=10x/log x and log lcm(1,...,x)<=6x for all sufficiently large x. For completeness, theta(x)=sum_{p<=x} log p <= (4 log 2)x follows by bounding the product of primes between m and 2m by binom(2m,m)<=4^m and summing dyadic intervals (round up to a power of 2). Then pi(x)<=sqrt(x)+2theta(x)/log x<=10x/log x eventually; and sum_{a>=1} theta(x^(1/a)) <= (4 log 2)(x+sqrt(x) log_2 x)<=6x eventually.

Uniformly for j<=J, using the decreasing function log(l)/l for l>=3,

    log E_j <= C log T/T + 6jT
            <= e(1/64+6/100+o(1)).

Also log(3^(3j+3))=o(e). The binomial in the height bound has upper argument O(Fe), and log binom(m,r)<=r log(exp(1)m/r) for r>=1; its log is bounded uniformly by O(J log(FT))=o(e). The polynomial prefactor 2 B0^3 has logarithm o(e). Consequently

    0<I_j <= exp((log 2)e/4)                               (1)

for every selected j at sufficiently large e.

Let D_j be the product of all powers p^v exactly dividing n-2j with p>P0. By Theorem A every such prime power divides I_j; the prime powers are coprime, so D_j divides I_j, regardless of the cofactor. Thus the log of the product of the selected denominators' large-prime parts is at most k(log 2)e/4.

For an odd prime p<=P0 and p^a<=X, at most (J+1)/p^a+1 of the entire J+1 progression terms X-2j are divisible by p^a. Prime 2 never divides them. Therefore the logarithm of the product of all small-prime parts over the selected indices is at most

    (J+1) sum_{p<=P0} log p/(p-1) + pi(P0) log X
    = O(J log^2 P0) + pi(P0) log X.

The first term is o(ke). For the second, pi(P0)<=160 F e/log e eventually, so

    pi(P0)/k <= 32000 F T/log e.
 
Here F T/log e tends to 32*10^(-8), since log F/log log e -> 1/2. In particular pi(P0)/k<1/8 for sufficiently large e (even the loose bound 64000*64*10^(-8)=0.04096 suffices).

The uniform [A71 weighted adjacent recurrence](weighted-residual-triples-agent71.md) (blob 74454c2a687606f57956d862b635eae96d82865e) gives

    L+1 >= (4/9-o(1))(e+3+C/2)2^e

on a collision sequence. It follows that log X>=e log 2 eventually and J/X->0. Comparing the logarithm of the product of the selected denominators to its small/large decomposition gives

    k log(X-2J) <= k(log 2)e/4 + o(ke) + (k/8) log X.

Divide by k and use log(X-2J)=log X+o(1). The result (7/8)log X <= (log 2)e/4+o(e) contradicts log X>=e log 2. This proves Theorem B. No theorem about primes in short intervals, density of smooth numbers in short intervals, or unproved prime-gap conjecture is used. The argument is uniform even if L is arbitrarily larger than 2^e.

## 6. Reproduction and limitations

The accompanying Lean scalar core (ThreefoldPrimeAgent2.lean) checks truncated Pascal, support of curvature, monotone slopes, strict convex gap and the d=0 exceptional window. It does not formalize the beta integral, p-adic localization, formal residue change, previous A2/A71 estimates or the aggregate prime argument; those are written proofs. Exact Python diagnostics check both an independent factorial-unit approach on 3m p^v with small m and the normalized rational gate itself (arbitrary cofactors, exponents 1..5, both residue classes modulo 3, and generalized coefficient identities). These tests are not exhaustive searches over actual collision pairs. See the accompanying scripts for deterministic seeds and replay.

The principal new ingredient is full-exponent divisibility with no restriction on the cofactor, after normalization by one exact beta factor. This is what permits the superlinear lower bound, unlike the former isolated-denominator prime gate. The argument leaves common mass above the new bound open; no global K=3 resolution, no independently verified new original, no count increment.
