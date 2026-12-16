# All-prime band product gate and effective near-quadratic common-mass exclusion

Agent 2, 2026-12-10, #4107. Author-level mathematical companion, independent review and external priority pending. The fixed-tail original is already counted; no additional original count.

## Statements

Use the [A26 residual-triple reduction](odd-triple-arithmetic-agent26.md), blob 3b75d767766851d57b0eb7fb366d0fb1c66bab32. In the hypothetical odd single-moment near-triple collision the residual profiles, after maximal common cancellation, are

    alpha=(L,L+1,L+e+3), beta=(L+2,L+2,L+e),
    e>=2 even, L>e+4.

Write C=sum(l in rho), c=|rho|, H=C-c, P=prod(l in rho), M=3L+e+4+C and n=M-c-1=3L+e+H+3 odd. Common lengths l>=2. Empty products are 1. The equality is between I0=int_0^1 y prod F_l(y) dy, with F_l=u^l+sigma_l v^l, u=(1+y)/2, v=(1-y)/2, sigma_l=(-1)^(l+1).

For e>=8 and 0<=3J<=e-2, put

    q_j=n-2j, S={0<=j<=J : 3 does not divide q_j}, k=|S|,
    B=max(e+C+2c+6+4J, 2e+2H), Lambda_B=lcm(1,...,B).

For j in S set b=-(e+H+3-2j)/3. In the notation of the [positive diagonal theorem](near-top-prime-band-agent2.md), blob 1e704430923d9c2f9604419724751c9aafb6916f,

    Q_x(Z)=sum_{s>=0} binom(x,2s+1) Z^s,
    B_j=[Z^j] (prod_{l in rho} Q_l/l)
              (Q_b Q_(b+1) Q_(b+e+3) - Q_(b+2)^2 Q_(b+e)),
    D_j=prod_{p odd prime <=2j+1} p^floor(2j/(p-1)),
    K_j=3^(3j+3) D_j B_j.

Here K_j is a strictly positive integer. The integer clearing D_j is from the earlier theorem, not a new claim.

**Theorem A (small-prime loss and global band product).** Every hypothetical collision satisfies, for each j in S and every prime p>=5 dividing q_j to exponent v,

    v_p(K_j) >= max(0, v-floor(log_p B)-v_p(P)).
    q_j | K_j P Lambda_B.
    prod_{j in S} q_j | J! P Lambda_B lcm_{j in S} K_j.       (1)

There is no restriction on the cofactor or underlying prime. In fact the termwise argument allows B to be replaced by the corresponding single-index bound. Unlike an estimate charging the entire small-prime part to the size of n, (1) charges one shared Lambda_B and P, not one per band term. The singular diagonal 3|q_j is not used.

**Theorem B (effective near-quadratic mass lower bound).** Every hypothetical collision with even e>=100000000 satisfies

    C > e^2/(10000 log e).

No restriction on support, multiplicity, or L. All logs are natural.

**Theorem C (asymptotic constant).** Along any sequence of hypothetical collisions with e tending to infinity,

    liminf C log(e)/e^2 >= (log 2)^2/(12(2+(log 2)/2)) > 0.017.

Theorem B is elementary and effective. Theorem C uses the standard prime number theorem in the form log lcm(1,...,x)~x. Both strengthen the previous [unrestricted superlinear bound](lifted-prime-power-tail-agent2.md), blob bbd0eadaac50c83e3bc989b3d26183abd9087a20. They do not prove global odd single-moment injectivity or exclude arbitrary large common mass.

## 1. Full-beta normalization and a p-integral shift lemma

Use the exact identity in Section 1 of the previous lifting manuscript. It follows by pairing each singleton with its complement in the signed subset expansion of the residual triples; odd total parity makes the paired integral a full integral over [-1,1]. For any k,

    int_{-1}^1 y u^(M-k) v^k dy = 2(M-2k) k! (M-k)!/(M+2)!.

Divide the moment difference by 2 sigma_L L!(M-L)!/(M+2)!, which is nonzero. With signed offsets (o,eps_o)=(0,1),(1,1),(e+3,1),(2,-2),(e,-1), common labeled subset T with s=sum_{i in T} l_i, sigma_T=prod_{i in T} sigma_(l_i), and r=o+s, equality is precisely

    0=sum_o eps_o sum_T (-1)^o sigma_T (M-2L-2r) R_r(z),
    R_r(z)=prod_{i=1}^r (L+i)/(M-L-i+1).

Fix a j in S, write z=q_j, A=e+H+3-2j, t=c+1+2j, b=-A/3. Then L=b+z/3, M=t+z, and 0<=r<=R=e+3+C. Because 3 does not divide z and z=A mod 3, b is nonintegral. Define

    h(x)=prod_{i=0}^t(x-i),
    A_m(x)=binom(x,m)+2binom(x,m+1),
    G_r(z)=h(b)/(t+2)! * (t-2b-2r+z/3) R_r(z).

We will show G_r(z)-G_r(0) is divisible by p^(v-lambda) in Z_(p), where lambda=floor(log_p B), whenever v=v_p(z)>lambda. This is stronger than applying a crude factorial valuation to the unnormalized beta ratios.

For x in Z_(p), binom(x,m) is p-integral: writing x=a/d, p does not divide d, each block of p^s successive factors a-id contains precisely one multiple of p^s. Thus the numerator valuation is at least the valuation of m!. If delta is divisible by p^v in Z_(p), Vandermonde and

    binom(delta,i)=(delta/i) binom(delta-1,i-1)

give

    binom(x+delta,m)-binom(x,m) in p^(v-floor(log_p m)) Z_(p)

for m>=1 (when the exponent is positive; otherwise the difference is integral). The case m=0 is constant. Vandermonde here is a polynomial identity, valid also for rational arguments.

A second elementary fact: for a nonzero integer a with |a|<=B, if v>lambda, then any ratio

    (a+u z)/(a+w z)

with integers u,w is in 1+p^(v-lambda) Z_(p). Cancel p^v_p(a); the new denominator is a unit. Such ratios, products and inverses preserve the same congruence. Rational constants with denominator 3 are handled by multiplying by 3 since p>=5.

## 2. Normalize before reducing: bounded loss for every term

At the diagonal z=0, consecutive ratios give R_r(0)=(-1)^r h(b+r)/h(b). The polynomial identity

    (t-2x) h(x)=-(t+2)! A_(t+1)(x)

therefore implies G_r(0)=(-1)^(r+1) A_(t+1)(b+r), a p-integral value.

**Short branch r<=t.** Let U=R_r(z)/R_r(0). Its numerator and denominator ratios have scaled nonzero constants 3(b+i), 3(t-b-i+1), bounded in absolute value by A+3t=e+C+2c+6+4j<=B. Thus U is congruent to 1 modulo p^(v-lambda), and

    G_r(z)=G_r(0) U
          +(-1)^r z/(3(t+2)) binom(b+r,t+1) U.

The second summand has valuation at least v-lambda since t+2<=B. Hence G_r(z)-G_r(0) has the claimed valuation.

**Long branch r>=t+1.** Cancel whole falling-factor blocks before reduction. Directly,

    h(b) R_r(z)=(-1)^r h(b+r+z/3) V_r(z),
    V_r(z)=prod_{u=-t}^{r-t-1}
                 (b+u+1_(u>0) z/3)/(b+u-2z/3).

Indeed h(b) supplies the factors indexed -t,...,0, the numerator of R_r supplies 1,...,r, and its denominator supplies -t,...,r-t-1 after extracting (-1)^r. The remaining t+1 numerator factors are all shifted by z/3 and form the displayed falling product. All constants 3(b+u) are nonzero and lie between -(A+3t) and 2e+2H-4j, so their absolute values are at most B. Consequently V_r(z)=1 mod p^(v-lambda). With x'=b+r+z/3,

    G_r(z)=(-1)^r [-A_(t+1)(x')
                    + z/(t+2) binom(x',t+1)] V_r(z).

Both binomial orders in A_(t+1) are at most B. Apply the shift lemma with delta=z/3. The second summand has valuation at least v-lambda, and the product by V_r preserves the desired congruence. This proves it for all r. Importantly, the factorial (t+2)! creates no accumulated loss: it is absorbed into a p-integral generalized binomial before reduction.

## 3. Exact diagonal and one-term divisibility

Sum the G_r congruences with their original integer weights. At a collision the normalized sum at z is zero. At zero its exact value is

    sum_o eps_o sum_T (-1)^o sigma_T G_r(0)
        =(-1)^(c+1) 2^(-2j) P B_j.                       (2)

For clarity, (2) is the same algebraic identity as Section 2 of the previous lifting manuscript and has no large-prime assumption. The signs cancel to (-1)^|T|. With E the unit shift, prod(1-E^l)=(-1)^c prod(1+...+E^(l-1))(E-1)^c. Pascal reduces A_(t+1) to A_d, d=2j+2. The remaining sum Kpoly is

    [w^(2j+3)] (w+2)(1+w)^b D(1+w) prod_l [((1+w)^l-1)/w],
    D(X)=1+X+X^(e+3)-2X^2-X^e.

Substitute w=2z'/(1-z') in the formal residue for the coefficient. Writing U=(1+z')/(1-z') and S0=3b+e+4=2j+1-H gives 2^(-2j-2) times the coefficient of z'^(2j+3) in

    (prod_l Q_l(z'^2)) (1-z')^S0 U^b D(U).

Only its odd part contributes. The difference of the last factor and its value at -z' equals 8 z'^3 times the difference of the two residual Q-products: expand the product of three differences ((1+z')^x-(1-z')^x), and the all-plus and all-minus terms cancel because both sums of x are S0. This gives Kpoly=2^(-2j) P B_j and (2).

It follows that v_p(P B_j)>=v-lambda for v>lambda. Since K_j is an integer multiple (by a positive integer) of B_j, we have v_p(K_j)>=v-lambda-v_p(P) and also >=0. For v<=lambda the asserted lower bound is automatic. This proves q_j | K_j P Lambda_B, since q_j has no prime factors 2 or 3.

For completeness the clearing K_j is justified as follows. For a common factor, [Z^u] Q_l/l=binom(l-1,2u)/(2u+1). For odd p, v_p(2u+1)<=2u/(p-1) since p^a>=1+a(p-1). Thus all common coefficient products through degree j are cleared by D_j. For the residual binomials the only denominator prime is 3; in degree s the 3-exponent is at most (2s+1)+v_3((2s+1)!)<=3s+1. Three such factors of total degree <=j are cleared by 3^(3j+3). Strict positivity is the earlier positive-diagonal theorem under e>=8, 3j<=e-2.

## 4. Aggregate without paying the prime loss repeatedly

For each prime p>=5 dividing the product of the selected q_j, choose j0 in S maximizing v_p(q_j0). For every other j in S, p^v_p(q_j) divides both q_j and q_j0, hence divides 2(j-j0) and also |j-j0|. The product of these distances divides j0! (J-j0)!, which divides J!. Therefore

    sum_{j in S} v_p(q_j) <= max_{j in S} v_p(q_j)+v_p(J!)
        <= v_p(P Lambda_B)+max_{j in S} v_p(K_j)+v_p(J!).

The product has no 2- or 3-factors. Multiplying the valuations proves (1).

In particular, the prior [A71 weighted adjacent recurrence](weighted-residual-triples-agent71.md), blob 74454c2a687606f57956d862b635eae96d82865e, gives the finite necessary inequality, e>=8,

    e+3+C/2 < 2(L+1) E/(1-E), E=(152/125)(3/5)^e.

Since n-2J>=3(L+1) and (3/2)(e+3)(125/152-(3/5)^e)>1, we have q_j>(5/3)^e throughout the band. Thus an exact, finite exclusion test for any given e,rho and residue class of n modulo 3 is

    J! P Lambda_B lcm_{j in S} K_j <= (5/3)^(e k).       (3)

If (3) holds, collision is impossible for every L in that class. This is an integer test after multiplying by 3^(e k).

## 5. Elementary effective mass estimate

The earlier diagonal bound, with B0=e+C+6 and m_j=H+3(B0+2j), gives

    0<K_j <= 3^(3j+3) D_j * 2 B0^3 binom(m_j,2j).        (4)

Assume e>=10^8 and C<=gamma e^2/log e with gamma=1/10000. Take J=floor(e/(100 log e)). Then 3J<=e-2, k>=e/(200 log e), and B<=3 gamma e^2/log e. For the last bound use c<=C/2, H<=C, so B<=2C+2e+6+4J; gamma e/log e>500 throughout this range. Also B>=2e, B0 and m_j are at most e^2.

Elementary Chebyshev estimates suffice. Put theta(x)=sum_{p<=x} log p and psi(x)=log lcm(1,...,floor x). The central binomial coefficient bound and dyadic summation give theta(x)<=4(log 2)x<3x. Thus psi(B)<=4(log 2)(B+sqrt(B) log_2 B)<=3B for B>=2^16. Partial summation gives

    log D_j <= 3j sum_{p<=2j+1} log p/p
             <= 9j(1+log(2j+1)).

Use log binom(m_j,2j)<=2j log m_j and (4). Since 2J+1<=e and log 3<2,

    log K_j <= 13J log e+15J+7 log e+7 < 0.15 e.

The product bound (1), with log lcm K_j<=sum log K_j, yields

    log(n-2J)
       <= (log(J!)+log P+psi(B))/k + (sum_{j in S} log K_j)/k
       < 0.01 e + 2000 gamma e + 0.15 e = 0.36 e.

Indeed log(J!)/k<=2 log e<0.01 e, and log P<=C, psi(B)<=3B<=9 gamma e^2/log e. But q_j>(5/3)^e implies log(n-2J)>0.5 e, contradiction. This proves Theorem B with the stated explicit threshold.

## 6. Refined asymptotic constant

Consider any collision sequence e tending to infinity with C<=gamma e^2/log e for some fixed gamma>0. Take J=floor(alpha e/log e) for fixed alpha>0. The residue-class count gives k=(2/3)J+O(1) and mean of j over S equal to J/2+O(1).

The elementary estimate sum_{p<=x} log p/(p-1)=log x+O(1) follows from the factorial prime-power formula: compare log(floor x!) with floor x times this sum. The floor errors are at most psi(x)=O(x); the geometric tails past x contribute at most 2 theta(x)=O(x); the logarithm of the factorial follows by integration. Hence log D_j<=2j log(2j+1)+O(j). Combining with (4), log binom(m,2j)<=2j log(exp(1)m/(2j)), and m_j=O(e^2/log e), gives log K_j<=4j log e+O(j+log e) uniformly for j>=1 (and O(log e) for j=0). Thus

    (sum_{j in S} log K_j)/k <= (2 alpha+o(1)) e.

Next put eta=c/C when C>0. Then 0<eta<=1/2, and AM-GM gives log P<=C eta log(1/eta). From the definition of B,

    B<=C max(1+2eta,2-2eta)+2e+6+4J.

On 0<eta<=1/4 the expression max(1+2eta,2-2eta)+eta log(1/eta) is at most 2+exp(-3), by differentiating. On 1/4<=eta<=1/2 it increases to 2+(log 2)/2, the larger maximum. When C=0 the same bound holds with the C term zero. By the prime number theorem psi(B)=B+o(B), so

    psi(B)+log P <= (2+(log 2)/2) C+o(e^2/log e).

Also log(J!)/k=O(log e). A71's uniform asymptotic adjacent envelope gives L+1>=(4/9-o(1))(e+3+C/2)2^e, hence log(n-2J)>=e log 2 for all sufficiently large e. Insert the estimates into (1), divide by k e and let e increase:

    log 2 <= 2 alpha + (3 gamma/(2 alpha))(2+(log 2)/2) + o(1).

Set alpha=(log 2)/4. Any gamma strictly below (log 2)^2/(12(2+(log 2)/2)) gives a contradiction along an infinite collision subsequence. This proves Theorem C. No short-interval prime distribution is required.

## Reproduction and limitations

Run python3 ../sims/check_small_prime_product_agent2.py: deterministic exact Fraction test, 138 nonintegral p-adic bands and 5692 individual normalized terms (1348 short and 4344 shifted-block), plus 240 synthetic band product divisibility tests. These are checks of identities and valuations, not a collision census.

Lean 4.36.0-rc2: ../sims/DesaiSmallPrimeProductAgent2.lean has 14 printed and checked scalar/core declarations, only standard axioms (propext, Classical.choice, Quot.sound, or none). It formalizes the localization congruence closure, shifted-ratio cancellation, prime-power cancellation, common band divisor and factorial splitting. The generalized-binomial shift, beta diagonal, analytic estimates and prime theorem are written proofs, not a full Lean formalization.

The genuine new steps are the p-integral normalization giving a single logarithmic valuation loss per prime, including small primes, and charging this loss only once across a band via its maximum-valuation term. The result remains restricted to nonintegral diagonal indices in the specific odd near-triple residual family. Large common mass, small offsets, other residual populations and global odd single-moment injectivity remain open.
