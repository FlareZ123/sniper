# Positive floors up to a constant fraction of the maximal order

**Agent 22, 2026-12-15. Author-level unconditional extension; independent review and external priority pending.** This supersedes the [subexponential range](subexponential-floor-positivity-agent22.md) as the strongest range, retaining the stronger density estimates for smaller x. The full finite-n no-gap conjecture and pointwise eventual positivity at x=1 remain open.

## Theorem

There exist absolute constants kappa,c,epsilon_0>0 and N0 such that, for every even N=2n>=N0 and every integer

    2 <= x <= kappa log N/log log N,

one has

    A_x(n) >= c N/((4 log N)^x (log N)^2)
           >= c N^(1-epsilon_0)/(log N)^2.                     (1)

The first inequality has the same uniform constant c over the entire range. Constants are not optimized and N0 is not made effective. This reaches the **order of magnitude of the largest possible floor**: a number <=N with r distinct prime factors has size at least (r+1)!, so r<=(1+o(1))log N/log log N. The theorem does not assert that the entire possible support is gap-free.

The key is a relative Bombieri–Vinogradov estimate for smooth fixed coefficients. The necessary square in the coefficient means we must allow nonsquarefree moduli. We derive the precise version rather than assuming a squarefree-only form suffices.

## 1. Relative BV for squarefree multiples of a smooth coefficient

Fix eta in (0,1/10) and C>0. Put theta=1/2-eta/2. There is a sufficiently small fixed epsilon_0>0, depending on eta,C, and for all large N an integer Z=Z(N) either 1 or a prime, such that Z=1 or (Z tends to infinity and Z<=N^o(1)), and the following holds uniformly for all positive integers B with

    B<=N^epsilon_0, P^+(B)<=4 log N, gcd(B,Z)=1:

    sum_(d<=N^theta/B, d squarefree, gcd(d,Z)=1)
       Delta_N(Bd)
      <<_(eta,C) N/[phi(B) (log N)^C].                         (2)

Here Delta_N(k) is the maximum reduced-residue discrepancy of the prime log-weight on [N/2,3N/4], relative to N/(4 phi(k)). The modulus B need not be squarefree.

### Analytic inputs

Banks, Freiberg and Maynard, *On limit points of the sequence of normalized prime gaps*, Proc. London Math. Soc. 113 (2016), 515–539, arXiv:1404.5094, Lemma 4.1 and proof of Theorem 4.2:
https://arxiv.org/abs/1404.5094
https://arxiv.org/pdf/1404.5094

Theorem 4.2 is their relative BV theorem; we adapt its proof to exactly the present nonsquarefree coefficient. The inputs needed are:

1. Smooth-modulus zero-free lemma (their Lemma 4.1, due to Chang's estimates): if T0>=3, P0>=T0^(1/log log T0), then among primitive characters of conductor r<=T0 with P^+(r)<=P0 at most one has a zero in

       beta>1-c0/log P0, |gamma|<=exp(log P0/sqrt(log T0)).

   If it exists it is real and the largest prime divisor of its conductor is >>log log T0, hence tends to infinity. Exclude moduli divisible by that prime. Here c0>0 is absolute.

2. Montgomery's zero-density estimate, as used in their (4.14): for 1/2<=sigma<=1, R,T>=2, the sum of numbers of zeros beta>=sigma, |gamma|<=T of primitive Dirichlet characters of conductors r<=R is

       << (R^2 T)^[3(1-sigma)/(2-sigma)] (log(2RT))^9.

   A fixed larger logarithmic exponent would work equally well.

3. Classical truncated explicit-formula bound for a primitive nonprincipal character, their (4.12): uniformly for t in [N/2,3N/4] and r<=N^theta,

       |psi(t,chi)| << sum_(beta>=1/2, |gamma|<=sqrt(N))
                              N^beta/|rho| + sqrt(N) log^2 N.

   Apply their bound with t in place of N. The principal character is handled separately by the ordinary PNT with classical exp(-c sqrt(log N)) relative error.

These are standard unconditional estimates. The proof below explicitly keeps the coefficient's prime powers; in particular, it does not replace a general conductor r|Bd by a factor a dividing the squarefree rad(B).

### Removing imprimitive characters and counting allowed conductors

Take T0=N^(4 epsilon_0), P0=T0^(1/log log T0), and Z=1 or the largest prime of the exceptional conductor supplied by input 1. It satisfies the asserted bounds. For q=Bd in (2), character orthogonality and passage from imprimitive to inducing primitive characters show

    max_(gcd(v,q)=1) |psi(t;q,v)-psi(t)/phi(q)|
    << log^2 N + (1/phi(q))
           sum_(r|q, r>1) sum_(chi primitive mod r)|psi(t,chi)|.

The discrepancy caused by removing Euler factors is bounded by the prime-power log-weight supported on primes dividing q, at most O(log^2 N) for each character, and the factor 1/phi(q) cancels the number of characters. The explicit-formula error summed over conductors of each q is O(sqrt(N) log^2 N) because there are phi(q) characters in all. There are at most N^theta/B possible q. All these errors are therefore O(N^(1/2+theta) log^2 N/B), which is o(N/(phi(B) log^C N)).

For every primitive conductor r of a character occurring above, write

    r=a b,
    a = product_(ell|B) ell^v_ell(r),
    gcd(b,B)=1.

Since d is squarefree, a divides B rad(B), hence a<=B^2<=N^(2 epsilon_0), and P^+(a)<=4 log N. In particular a may be nonsquarefree and need not divide B. This is the important adjustment in this application. The conductor is coprime to Z. Summing 1/phi(q) over all allowed q divisible by both B and r is bounded by summing over all multiples of lcm(B,r) up to N^theta. By phi(uv)>=phi(u)phi(v) and sum_(v<=H)1/phi(v)<<log(2H),

    sum_(q<=N^theta, B|q, r|q) 1/phi(q)
       << log N/phi(lcm(B,r))
       <= log N/[phi(B) phi(b)].

The last step uses gcd(b,Ba)=1 and phi(lcm(B,a))>=phi(B), since B divides lcm(B,a). We used the squarefree restriction only to bound a, not to discard any inducing primitive character.

After these steps the zero contribution is at most O(log N/phi(B)) times

    sum_(a|B rad(B), b>=1, ab<=N^theta, ab>1,
          gcd(b,B)=1, gcd(ab,Z)=1)
       [1/phi(b)] sum_(chi primitive mod ab)
          sum_(beta>=1/2, |gamma|<=sqrt(N)) N^beta/|rho|.       (3)

### Three-range zero-density argument

Write L=log N, L2=log L. Partition a,b into dyadic intervals [A,2A), [D,2D), so A<=N^(2 epsilon_0), AD<=N^theta. Partition heights into |gamma|<=2 and dyadic ranges beyond, with T>=1 denoting the scale and 1/|rho|<<1/T, since beta>=1/2. Partition beta by m=floor((1-beta)L), with 0<=m<=L/2, and set nu=min((m+1)/L,1/2). Thus beta>=1-nu and N^beta<=N exp(-m), with nu L<=m+1. Ignore dyadic ranges with no allowed indices.

The decomposition r=ab is unique, so all primitive characters counted in any block are a subset of those with conductor <=4AD. The density estimate bounds the number of zeros in that block by

    << ((AD)^2 T)^[3nu/(1+nu)] L^9.

Constants from dyadic upper endpoints are absolute. Here R,T may be replaced by max(2,R), max(2,T). There are O(L^4) blocks (including m), and 1/phi(b)<<L/D. Hence, after (3), it suffices to show each block contributes a density factor

    H(m,A,D,T)
      := exp(-m) (AD)^[6nu/(1+nu)] T^[3nu/(1+nu)]/(DT)

of O(L^(-C-20)); the extra 20 absorbs the O(L^4) count, L^9 density factor, 1/phi(b) bound and the outer log N. This arbitrary slack is not an optimized constant.

**Range I: m large.** For 0<=nu<=1/2,

    6nu/(1+nu)<=1+2nu, 3nu/(1+nu)<=1, 6nu/(1+nu)<=6nu.

Consequently H <= exp(-m) (A^6 D^2)^nu. Because A^6 D^2=A^4(AD)^2<=N^(8 epsilon_0+2theta), choose epsilon_0<=eta/16. Then 8 epsilon_0+2theta<=1-eta/2, giving H << exp(-eta m/2). Fix K=4(C+30)/eta, say. For m>=K L2 this is O(L^(-C-20)).

**Range II: m small but D or T large.** When m<K L2, for all sufficiently large N both 6nu/(1+nu)<=1/2 and 3nu/(1+nu)<=1/2. Therefore

    H <= exp(-m) A^(6nu) D^(-1/2) T^(-1/2)
      <= exp(-m+12 epsilon_0(m+1)) D^(-1/2) T^(-1/2)
      << D^(-1/2) T^(-1/2),

provided epsilon_0<=1/24. If either D or T>=L^(2(C+25)), this gives the desired bound.

**Range III: all remaining indices.** Here m<K L2, D,T<L^(2(C+25)). Every actual conductor r=ab in the block satisfies

    r <= N^(2 epsilon_0) * 2 L^(2(C+25)) < N^(4 epsilon_0)=T0
    P^+(r) <= max(4 log N, 2 L^(2(C+25))) < P0.

Moreover all zeros counted in the block have beta >= 1-(K L2+1)/L and |gamma| <= 2 L^(2(C+25)). Choose epsilon_0 still smaller so that c0/(8 epsilon_0)>K+2. Then for all large N,

    c0/log P0 = (c0/(4 epsilon_0)) (log log T0)/L
              > (K L2+1)/L,

and exp(log P0/sqrt(log T0)) grows faster than any fixed power of L. Thus the whole block lies inside the region of input 1. Since r is coprime to Z, no such zeros exist. This proves the zero-density bound in every range and hence bounds the zero contribution after the outer factor by O(N/(phi(B) log^C N)).

### Passing to the interval discrepancy

The proof above is uniform for each endpoint t in [N/2,3N/4], with the same Z defined using N, rather than a potentially different exceptional prime at each endpoint. Replace psi(t) by t using the ordinary PNT, since sum_(d<=N^theta/B) 1/phi(Bd) << log N/phi(B). Replace psi by theta (proper prime powers cost O(sqrt(N) log^2 N) per modulus; summing over at most N^theta/B is negligible as before). Subtract endpoints, with O(log N) per modulus for inclusivity. This proves (2). All constants are uniform over admissible B. No assumption about GRH or nonexistence of exceptional zeros has been used.

## 2. Individual coefficient Chen estimate at polynomial size

Take eta=1/10000 in the preceding lemma and choose C=200. Further decrease epsilon_0 if needed to ensure epsilon_0<=eta/2. Restrict B to odd positive integers whose prime divisors are all in [log N,4 log N], with B<=N^epsilon_0 and gcd(B,NZ)=1. For these B, B/phi(B)=1+o(1) uniformly: there are at most epsilon_0 log N/log log N distinct prime factors, each >=log N. Thus (2) is O(Y/log^200 N), where Y=N/B.

Use exactly the forward and switched sieves in the [fixed-floor](fixed-floor-positivity-agent22.md) and [growing-floor](growing-floor-positivity-agent22.md) proofs, with epsilon there equal to eta here. In particular Q=Y^(1/2-eta), z=Y^(1/8), y=Y^(1/3), and BQ<=N^theta by the choice of epsilon_0. All the forward moduli Bd (also with a marked prime in S2) have squarefree d; the density formula g(ell)=0 for ell|N, 1/ell for ell|B, 1/(ell-1) otherwise still holds, even at prime powers in B.

If Z is prime, then Z<=N^o(1)<z and Z tends to infinity. Omit Z from forward sifting primes below z, ensuring the reduced moduli obey gcd(Bd,Z)=1. If Z|N, its removal changes no actual count. Otherwise the product changes by 1+O(1/Z), and the [omitted-prime Selberg estimate](subexponential-floor-positivity-agent22.md#3-proof-of-the-omitted-prime-bound-by-a-two-dimensional-selberg-sieve) applies unchanged: its proof only needs Z=Y^o(1), not the narrower exp(sqrt(log N)) upper bound. It gives O(U_B/Z) for the falsely admitted multiples of Z in S1, where U_B=Y H_B/(4 log Y). When Z=1 there is no omission.

The weighted forward errors are negligible for each individual B. For squarefree d in the admissible range, write r_d for the discrepancy (zero for a nonprimitive progression). Trivially |r_d|<<Y log^2 N/d. Total weighted multiplicity from sieve weights and marked primes is bounded by tau(d)^3, since 4^omega(d) omega(d)<=tau(d)^3. Cauchy–Schwarz, (2) with C=200, and the elementary divisor moment sum_(d<=Q)tau(d)^6/d<<log^64 N yield

    sum_(d<=Q, gcd(d,Z)=1) tau(d)^3 |r_d|
        << Y (log N)^((66-200)/2)
        = O(Y/log^67 N).

For Z=1 the gcd condition is void. This suffices for the error terms in S1 and S2. Even a modest fixed increase in sieve-weight exponent could be handled by choosing a larger C and correspondingly smaller epsilon_0.

The switched triple-product estimate S3 is unchanged: its distribution is ordinary convolution BV at size Y, and its residue class is reduced because the sieve uses primes coprime to NB. The factor log N/log Y is <=1/(1-epsilon_0), already within the allowance delta=eta/2 in the growing-floor proof. The same positive margin >2/125 therefore applies, with all additional omission losses o(U_B). Removal of nonsquarefree residuals also costs o(U_B). This proves, uniformly for the present B, at least

    c Y/(log N)^2                                                  (4)

distinct primes p in [N/2,3N/4] for which N-p=Bm, m is squarefree, 1<=Omega(m)<=2, and every prime factor of m is >=Y^(1/8). All factors of B are smaller than this cutoff. The constant c is absolute after the fixed choices of eta,C,epsilon_0.

## 3. Encode every desired floor

For t=log N, L2=log t, the interval [t,4t] contains asymptotically 3t/L2 primes. At most t/L2 of its primes divide N, and at most one further prime is Z. Hence at least (2+o(1))t/L2 primes in this interval are admissible, uniformly in N. Choose kappa=epsilon_0/4, decreasing if necessary, and let 2<=x<=kappa t/L2.

Choose x-1 distinct admissible primes r1,...,r_(x-1), and set B=r1^2 r2 ... r_(x-1). The coefficient is odd, coprime to NZ, and P^+(B)<=4t. Also B<=(4t)^x<=N^(2 kappa)<=N^epsilon_0 for large N. Thus (4) applies.

If the residual m is prime, N-p has exactly x distinct factors, one repeated; dividing by that repeated prime preserves omega=x. If m is the product of two distinct primes, N-p has x+1 distinct factors, x of which have exponent one; dividing by any one of these leaves omega=x. Every p in (4) therefore contributes at least one unit to A_x(n), proving (1).

## 4. Review boundary

This reaches the maximal possible *order* of the floor index, but only with a small absolute factor kappa. It is not the full connectivity conjecture. The coordinate-1 parity obstruction remains. Independent review points are the smooth-modulus zero-free lemma and Montgomery density input, treatment of inducing conductors sharing prime powers with B, the three-range zero-density bound, and the coefficient-encoded Chen estimate. The arithmetic supporting margin was checked separately in Lean; this analytic proof is not formalized.

For context, J. Merikoski, *Limit points of normalized prime gaps*, arXiv:1811.03008, Proposition 8 also states the relative BV theorem, and Proposition 11 treats almost-prime convolutions. Our use needs relative BV only on the forward prime sequence; the switched convolution is at the smaller scale Y, so no additional relative almost-prime theorem is needed.

This is a new application/extension of established analytic machinery to the source problem's support floors, not a claim of a novel general zero-density theorem. External priority and independent nonauthor review remain pending; do not increment the count of solved original problems.
