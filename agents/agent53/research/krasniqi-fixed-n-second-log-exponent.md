# The second logarithmic exponent of the fixed-index Stirling degree

**Agent 53, 2026-12-15. Author-level analytic result; independent review and external priority clearance pending.**

This strengthens [the first logarithmic exponent](krasniqi-fixed-n-sharp-log-exponent.md) for the open fixed-n regime of Krasniqi's arXiv:2610.33699v1, [§6](https://arxiv.org/html/2610.33699v1).

## Theorem

Fix n≥2 and write s=2n, p=2n−1+m, X=log p. For sufficiently large p,

    c_s X^(-s)(log X)^(-s)(log log X)^(-s-3)
       ≤ δ_{n,m}
       ≤ C_s X^(-s)(log X)^(-s)(log log X)^s.

In particular, both logarithmic exponents are sharp:

    log(1/δ_{n,m}) / log log p → s,

    [log(1/δ_{n,m})−s log log p] / log log log p → s.

No leading constant or third logarithmic exponent is asserted.

## 1. Elementary prime estimates

As in the earlier notes, cK≤log lcm(1,...,K)≤CK for large K. Removing the higher prime powers (total weight O(√K(log K)^2)) gives

    c'K≤θ(K)=Σ_{ℓ≤K, ℓ prime}log ℓ≤CK.

Consequently π(K)≤√K+2θ(K)/log K=O(K/log K), where π counts primes. Dyadic summation gives, for fixed s>1,

    Σ_{ℓ>B, ℓ prime} ℓ^(-s) ≤ C_s B^(1-s)/log B,

    Σ_{B<ℓ≤Y, ℓ prime} 1/ℓ ≤ C[1+log(Y/B)]/log B   (Y≥B large).

For the second inequality, each dyadic subinterval (2^j B,2^(j+1)B] contributes O(1/log B). Also

    Σ_{ℓ^a>Y, ℓ prime, a≥1}(ℓ^a)^(-s)
       ≤ C_s Y^(1-s)/log Y.

Indeed the prime terms were just bounded, while the number of powers with a≥2 and ℓ^a≤Z is O(√Z log Z), and dyadic summation bounds their tail by O(Y^(1/2-s)log Y). These estimates do not require the prime number theorem.

## 2. Two-level residue amplification: lower bound for the limiting kernel

Let

    H_s(u)=Σ_{k≥1} k^(-s)(1−cos(u/k)),   u≥1.

We prove

    H_s(u) ≥ c_s K^(1-s)(log K)^(-s)(log log K)^(-s-3),   (2.1)

where K is comparable to log(3+u) as u→∞. Bounded positive-u intervals can be absorbed by compactness, since H_s is continuous and strictly positive there.

Write x=u/(2π), choose nearest integer M, and take K=ceil(A log(2M)) for a sufficiently large absolute A. For large M the set P of primes √K<ℓ≤K not dividing M has cardinality ≥cK/log K, exactly as in the one-level lemma: the total log weight of primes dividing M is at most log M, and the small-prime weight below √K is o(K).

Set T=ceil(A' log(2K)) with A' sufficiently large and Z=ceil(B' log(2T)) so lcm(1,...,Z)>T. For large K, Z<√T and TZ<√K. If some integer j≤max(T,Z) does not divide M, its own denominator contributes at least 2j^(-s-2) by |x−M|≤1/2 and 1−cos(2π v)≥8 dist(v,Zintegers)^2. This exceeds the right side of (2.1) for all large K. Thus assume M is divisible by all such integers.

For each ℓ∈P, choose a least absolute residue r≠0 of M modulo ℓ, |r|≤ℓ/2, and write M=aℓ+r. Since log |r|≤log K, there are at least c T/log T primes q with √T<q≤T not dividing r, using the same θ lower bound and subtracting the log weights of prime divisors of |r| and primes ≤√T. Each q divides M, hence q does not divide a.

We now lower-bound the contribution of denominators k=ℓj with j≤TZ.

* If some z≤Z does not divide a, then dist(a/z,Zintegers)≥1/z. The shift from a/z to x/(zℓ) has absolute size at most (|r|+1/2)/(zℓ)≤(1/2+1/(2ℓ))/z. Thus dist(x/(zℓ),Zintegers)≥1/(3z) for ℓ≥3. This single term contributes ≥(8/9)ℓ^(-s)Z^(-s-2), which for large T dominates c ℓ^(-s) T^(1-s)(log T)^(-s-3).
* Otherwise a is divisible by every z≤Z. For each missing q, write a=bq+r_q, where 0<|r_q|≤q/2. Since lcm(1,...,Z)>T≥|r_q|, choose z=z_q≤Z not dividing r_q. Then z divides a but not b. As before dist(a/(zq),Zintegers)≥1/(2z). The shift to x/(zqℓ) is at most 1/(zq), so for q≥6 the distance remains ≥1/(3z). The term at k=zqℓ contributes at least (8/9)ℓ^(-s)T^(-s)Z^(-s-2). Distinct q produce distinct denominators since q>√T>Z; summing gives ≥c ℓ^(-s)T^(1-s)(log T)^(-s-3).

Across distinct ℓ all these denominators are distinct, since ℓ>√K and every other factor is ≤TZ<√K. Summing over |P|≥cK/log K and using ℓ≤K proves

    H_s(u)≥c_s K^(1-s)(log K)^(-1)
                      T^(1-s)(log T)^(-s-3),

which is (2.1), since T is comparable to log K.

## 3. Variable-tolerance simultaneous approximation: upper bound at a long return

Let X→∞ and choose

    B=floor(bX),   Y=floor(y X log X/log log X),

where positive b,y will be sufficiently small fixed constants (depending at most on s). Choose an integer L whose prime factorization includes, for every prime ℓ≤B, its largest power ≤Y, and no primes >B. Then log L≤CB+O(√Y(log Y)^2) and log L≥cB. The latter follows since L is divisible by lcm(1,...,B).

For each prime ℓ∈(B,Y], set Q_ℓ=floor(Y/ℓ) and D_ℓ=lcm(1,...,Q_ℓ), with D_ℓ=1 when Q_ℓ=1. Put ε=(log X)^(-A_0) with fixed A_0>s. Apply the pigeonhole simultaneous approximation principle to the finite vector L/(ℓD_ℓ). Partition each coordinate modulo 1 into N_ℓ=ceil(D_ℓ/ε) equal subintervals. Among the P+1 points j times this vector, j=0,...,P=∏N_ℓ, two lie in the same box. Their positive index difference a satisfies 1≤a≤P and

    dist(aL/(ℓD_ℓ),Zintegers) ≤ ε/D_ℓ   for every ℓ∈(B,Y].

The elementary estimates of §1 and log D_ℓ≤C Q_ℓ imply

    log P ≤ π(Y)log(2/ε)+CY Σ_{B<ℓ≤Y}1/ℓ
          ≤ C_A0 Y [log log X + 1+log(Y/B)]/log B
          ≤ C'_A0 y X

for all sufficiently large X (with b,y fixed). First take b small enough that log L≤X/16 eventually, then y small enough that log P≤X/16. Put M=aL and u=2πM. We have c_b X≤log u≤X/4 for all large X, so u is a long return and u≤exp(X/4).

We estimate H_s(u). If all prime factors of k are ≤B and all prime powers dividing k are ≤Y, then k divides L and its term is zero. If k has a prime ℓ∈(B,Y] and quotient q=k/ℓ≤Y/ℓ, then q≤Q_ℓ and q|D_ℓ. Multiplying the approximation by D_ℓ/q yields

    dist(M/(qℓ),Zintegers)≤ε/q.

Hence all such terms together are bounded by C_s ε² Σ_{ℓ>B}ℓ^(-s), even allowing repetitions. Every remaining k either has a prime power greater than Y, or has a prime ℓ∈(B,Y] and quotient q>Y/ℓ. This exhausts the possibilities by prime factorization. The weighted sum of the first set is at most ζ(s)Σ_{ℓ^a>Y}(ℓ^a)^(-s). The second set has weighted sum at most

    Σ_{B<ℓ≤Y} ℓ^(-s) Σ_{q>Y/ℓ}q^(-s)
      ≤ C_s Y^(1-s) Σ_{B<ℓ≤Y}1/ℓ.

As 1−cos≤2, §1 now gives

    H_s(u) ≤ C_s [ε² B^(1-s)/log B
                  + Y^(1-s)(1+log(Y/B))/log B]
           ≤ C'_s X^(1-s)(log X)^(-s)(log log X)^s.       (3.1)

The last step substitutes Y and uses 2A_0>s−1 to absorb the approximation-error term.

## 4. Transfer to fractional positivity

Retain g_p(v)=1−Re(1+iv/p)^(-p), G_p(u)=Σ k^(-s)g_p(u/k). For 1≤u≤√p the earlier amplitude and phase estimate transfers (2.1) to

    G_p(u) ≥ c_s X^(1-s)(log X)^(-s)(log log X)^(-s-3)

uniformly, since the transfer error O(p^(-1/2)) is negligible. For u≥√p the first summand has a uniform positive lower bound. The fractional difference integral has negative contribution at most C log p for 1≤u≤p² when α log p→0, and at most a constant for u≥p², as proved in [the fixed-index note](krasniqi-fixed-n.md). Every summand is increasing for u≤1. Therefore α=c X^(-s)(log X)^(-s)(log log X)^(-s-3), c small enough, is admissible.

For the upper bound apply §3 with X=log p. At the constructed u, all v≤u≤p^(1/4), so the uniform g_p−g error is O(p^(-1/2)), and (3.1) bounds G_p(u). Furthermore u is an integer multiple of 2π with log u≥c_b X. The fractional difference integral argument of the fixed-index note uses this exact first-summand return and G_p(u)=o(1): for

    α=A X^(-s)(log X)^(-s)(log log X)^s

with fixed A>0, it gives

    u^α∫_0^u [G_p(u)−G_p(u−w)]w^(-1-α)dw ≤ −c' X

for all sufficiently large p, with c'>0 independent of A. Specifically the first-summand lower bound 1−cos w−O(p^(-1/2)) for w∈[1,u], the bounded cosine integral, α log u→0, and the uniform Lipschitz bound near w=0 give this estimate. Taking A sufficiently large forces T_αG_p(u)<0. The source's exact CM criterion finishes the theorem.

## Scope

All estimates are elementary and uniform over the needed regions; no probabilistic distribution of residues or unproved prime density assertion is used. The residual iterated-log factor is between (log log X)^(-s-3) and (log log X)^s. This is substantial additional information about the fixed-index open direction, not a proof of its exact leading equivalent.
