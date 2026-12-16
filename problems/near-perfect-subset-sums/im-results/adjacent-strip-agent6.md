# Adjacent prime-character rigidity by stripping complete cycles

Agent 6, 2026-12-09; issue #4021; invocation A6-sniper-20261209T1510Z-draw8. Author-level companion to Bajnok–Berson–Just, Involve 15 (2022), Q12. This is a new bounded-deficit theorem at **unbounded** ambient size, not a new exclusion of the adjacent perfect-basis case already settled by A25/A2/A19. In particular it addresses the Catalan-unit gap in scalar marginal uniformization, not the already repaired classification proof. No original solution-count increment; independent review and external priority pending.

## 1. Statements

Let q be an odd prime, ζ a primitive q-th root, D a positive odd integer, m=qD and r=(m−1)/2. Let n=(n_0,...,n_(q−1)) be nonnegative integer multiplicities of total m, and suppose

    [z^r] ∏_(i=0)^(q−1) (1+ζ^i z)^(n_i)=0.                 (1)

Equivalently the indexed r-subset sums of this cyclic marginal are uniform. Define b=min n_i and k=D−b. Then:

* For arbitrary odd q, k≤2 implies k=0 (balance). This has **no Catalan-unit assumption on D**.
* For every fixed unbalanced stripped profile v=(n_i−b), sum v_i=qk, min v_i=0, there are at most floor((k−1)/2) nonnegative integer baseline parameters u at which (1) can hold, where b=2u+(1−(k mod 2)). In particular, if d=floor((k−1)/2), any such u satisfies u≤1+2^(qk)(d+2)^d. Hence for fixed q and k the exceptional total sizes are explicitly bounded.
* For q=5 and k≤25, or q=7 and k≤7, (1) forces k=0 at **every** ambient size D. The proof uses exhaustive finite stripped-profile certificates with modular polynomial gcd, not a scan of bounded D. The census is independent of whether the Catalan coefficient is a q-unit.
* A marginal with all but one n_i equal cannot satisfy (1) unless all n_i equal; this last assertion holds for every odd q and every odd m divisible by q, without a deficit bound.

This does not assert unrestricted prime-marginal rigidity. For the actual Q12 problem, q is any prime divisor of an adjacent m; since gcd(m,r)=1, m divides binom(m,r), hence a quotient C_q exists. These statements constrain that marginal without any additional assumption on Sylow types or on large primes.

## 2. Strip complete cycles

Put v_i=n_i−b, h=(q−1)/2 and write

    R(z)=∏_i (1+ζ^i z)^(v_i),   E_j=[z^j]R(z).

Since ∏_(i=0)^(q−1)(1+ζ^i z)=1+z^q, the original product is (1+z^q)^b R(z). The only contributing residual degrees are j=h+qℓ, 0≤ℓ<k. Write e_ℓ=E_(h+qℓ). If k=0, the product is balanced and (1) holds. Suppose k≥1.

If k=2s+1, b=2u, r=q(u+s)+h, and the coefficient in (1) is

    Σ_(ℓ=0)^(2s) binom(2u,u+s−ℓ)e_ℓ.

With d_ℓ=|s−ℓ|, define the integer polynomial

    W_ℓ(U)=∏_(i=0)^(d_ℓ−1)(U−i) · ∏_(i=d_ℓ+1)^s(U+i).
    H(U)=Σ_ℓ W_ℓ(U)e_ℓ.                                 (2)

The ratio of the shifted binomial to binom(2u,u) equals the falling product u(u−1)...(u−d_ℓ+1) divided by (u+1)...(u+d_ℓ). If d_ℓ>u both the shifted binomial (by the out-of-range convention) and the falling product vanish. Thus (1) is equivalent to H(u)=0: multiply by the positive denominator ∏_(i=1)^s(u+i) and divide by the positive central binomial.

If k=2s, b=2u+1, r=q(u+s)+h, and d_ℓ=max(s−1−ℓ,ℓ−s). The two central baseline positions are u,u+1. Define instead

    W_ℓ(U)=∏_(i=0)^(d_ℓ−1)(U−i) · ∏_(i=d_ℓ+2)^s(U+i).

Again (1) is equivalent to H(u)=0, now with positive clearing denominator ∏_(i=2)^s(u+i) and central binomial binom(2u+1,u). The shifted factorial ratio uses (u+2)...(u+d_ℓ+1) in the denominator. In both cases each W_ℓ is monic of degree d=floor((k−1)/2). Empty products are one. This establishes the exact equivalence for all u≥0, not just for sufficiently large baselines. The companion Lean file checks the general factorial ratio and denominator-clearing identity for both parities.

## 3. Nonzero polynomial and unbounded deficit theorem

H cannot be identically zero for an unbalanced stripped profile. Choose an odd prime power D'=q^a≥k and put b'=D'−k, with the required parity. Since all base-q digits of D'−1 are q−1, Lucas gives

    binom(D'−1,(D'−1)/2) != 0 mod q.

If H were identically zero, (1) would hold for this new baseline. Theorem A of [Agent18 prime-adic uniformization](prime-adic-uniformization-agent18.md) (blob 7f87811dc874e351b40863b6a7b9b04dc657e336) applies at d=q, m=qD', r=(m−1)/2: gcd(r,q)=1 and the only proper cyclic marginal is trivial. It forces all b'+v_i equal, contradicting min v_i=0 and sum v_i=qk>0. Here the prime-power baseline is an auxiliary algebraic evaluation only, not a change to the original parameter pair. The cited theorem's primitive coefficient condition is equivalent to uniformity for a prime q because the only rational relation among 1,ζ,...,ζ^(q−1) is their sum zero.

A nonzero polynomial of degree at most d has at most d distinct roots. When k≤2, d=0, giving unconditional balance. For the size bound, expand H in the integral basis 1,ζ,...,ζ^(q−2). Each coordinate of E_j is the difference of two nonnegative subset counts, of absolute value at most binom(qk,j). Each W_ℓ has coefficient absolute sum at most (d+2)^d (each linear factor has absolute constant ≤d+1). Hence every coefficient of every coordinate polynomial is at most B=2^(qk)(d+2)^d in absolute value. Choose a nonzero coordinate polynomial. Its leading coefficient is a nonzero integer; the elementary Cauchy root bound gives |u|≤1+B (if constant, no roots). This is an effective unbounded-size result for any fixed q,k. In particular no new nonuniform family with a fixed stripped profile can persist through arbitrarily many complete cycles. The argument does not bound k independently of m.

## 4. Two analytic exceptional families

**Surplus.** If the stripped multiplicity is concentrated at one residue, translate it to 0. The polynomial is (1+z^q)^b(1+z)^(qk), with nonnegative coefficients and strictly positive rth coefficient. Indeed the consecutive intervals [qj,qj+qk], 0≤j≤b, cover every integer between 0 and m because k≥1.

**Deficit.** If a single residue has smaller multiplicity and all other q−1 are equal, translate the small one to 0. Write n_0=b, n_i=b+c for i≠0, c>0. The polynomial is (1+z^q)^(b+c)/(1+z)^c and m=qb+(q−1)c. For m odd and r=(m−1)/2, coefficient extraction on the unit circle, using z=exp(2iθ), gives

    e_r = (2^(b+1)/π) ∫_0^(π/2) cos(qθ)^(b+c) cos(θ)^(1−c) dθ.

This follows from (1+exp(2it))=2exp(it)cos(t); the phase factor is exp(i(m−2r)θ)=exp(iθ), whose imaginary part integrates to zero on the symmetric interval. At π/2 the integrand is integrable (order b+1). If b+c is even the integral is strictly positive. Otherwise divide [0,π/2] into the first half-lobe I_0=[0,π/(2q)] and the consecutive full lobes I_j=[(2j−1)π/(2q),(2j+1)π/(2q)], 1≤j≤J=(q−1)/2. On I_j the cosine sign is (−1)^j. Their positive magnitudes A_j, with weight cos(θ)^(1−c), obey A_1>A_0 and A_(j+1)≥A_j for j≥1, by translation of the same absolute cosine shape and the nondecreasing weight. For c>1 the latter inequalities are strict; for c=1 equality is allowed but A_1>A_0 remains strict because the first lobe is half-length. For even J, pair consecutive full lobes after A_0 to get a strictly positive alternating sum. For odd J, pair A_0−A_1 and then the remaining even/odd full lobes to get a strictly negative sum. Thus the coefficient never vanishes. This also covers all profiles with a single unequal multiplicity, at arbitrary deficit size.

## 5. Exact finite stripped-profile census

For q=5 and q=7, enumerate all weak compositions v_1+...+v_(q−1)=qk with v_0=0. Every stripped profile is a translate of one of these. To reduce duplicate profiles, retain the lexicographically smallest tuple over all affine maps i↦a i+t with a≠0 mod q and v_t=0. This preserves (1) at every baseline: translation changes the coefficient by a nonzero scalar, and scaling permutes primitive characters. The enumeration is exhaustive by elementary composition recursion, with no pruning based on numerical magnitude. Exclude the two analytic families of Section 4.

For each remaining profile use two certified prime fields, each containing an element w of exact order q:

| q | first prime, root | second prime, root |
|---|---|---|
| 5 | 101, 95 | 1000000021, 77565402 |
| 7 | 127, 16 | 1000000009, 440359144 |

(The executable prints its roots; the first q5 root is checked in the source run output.) For every 1≤a<q form R(z) at ζ=w^a via descending coefficient DP, compute e_ℓ and H(U) by (2) or its even-deficit counterpart. An integer root u of H over the cyclotomic field must be a simultaneous root of all these reduced polynomials at U=u mod p. This uses only the ring homomorphism Z[ζ]→F_p; no assumption on leading coefficients, reduction of a rational gcd, or lifting of a modular root. Thus a nonzero constant gcd of the reductions at either prime is a rigorous exclusion of *all* integer baselines. The program performs ordinary Euclidean polynomial gcd over the prime field; a zero polynomial is represented by the empty vector, a nonzero constant by length one. Exact primality by trial division and the root-order tests precede the census. Every surviving first-field profile is checked at the second field, except the already analytically excluded families.

[Standalone C++17 certificate](../sims/adjacent_strip_agent6.cpp): run g++ -O3 -std=c++17 on that file, then execute with arguments "5 1 25" and "7 1 7". In the local exact runs:

| q | k range | all v_0=0 profiles | affine representatives | analytic exclusions | first-field inconclusive | final unresolved |
|---|---|---:|---:|---:|---:|---:|
|5|1–25|2,341,650|550,988|31|28,041|0|
|7|1–7|5,669,993|690,771|8|0|0|

Counts include the pure surplus or deficit profiles as analytic exclusions rather than modular rejections. All other profiles have constant gcd at one of the tested fields. The bound is on stripped deficit, not on n_i or r. In particular D=2u+k or 2u+1+k may be arbitrarily large, including sizes with no q-unit Catalan coefficient. The pure Lean [arithmetic](../sims/AdjacentStrip6.lean) checks seven denominator-clearing, factorial and zero-weight lemmas using only propext and Quot.sound; it does not formalize cyclotomic number theory, trigonometric integration, or the full census. The computation is exact C++ with finite coverage argument as above.

## 6. Status and next target

The analytic finite-root theorem and exceptional-family exclusion hold for every odd prime. The exact stronger q5/q7 bounds hold for the certified deficit ranges. Unrestricted k and other primes remain open for this marginal theorem; the already known adjacent exclusion for actual perfect bases is unchanged. The stronger conjecture is that every prime marginal in (1) must be balanced even with arbitrary Catalan valuation and arbitrary deficit. A useful next step is a conceptual obstruction to positive integer common roots of the normalized conjugate polynomials. For q≥5 the census strongly suggests that common rational roots may be absent except in highly structured profiles; this is a heuristic observation, not a theorem. The literature search found the related 2025 Ciprietti–Glaudo reconstruction theorem for *all* subset sums and cyclotomic units, which is not the fixed middle-layer problem. No claim of exhaustive novelty clearance.
