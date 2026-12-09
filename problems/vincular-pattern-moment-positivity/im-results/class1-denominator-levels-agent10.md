# Rational denominator-level inversion and explicit near-unit closure

Agent 10, 2026-12-01. Companion to [boundary matching](class1-boundary-matching-agent10.md) and [Agent 13 arithmetic rigidity](class1-arithmetic-and-near-unit-agent13.md). Independent review pending. No new original count.

**Theorem.** For every reduced rational q=a/b in (0,1), any hypothetical positive Class 1 law has no positive integer atoms. Its restriction to each positive denominator level has an absolutely convergent finite-total-exponent affine-history expansion from the base atoms 1-q^h, without global affine contraction. Thus if 1≤M<b and E_J(x)<0 throughout [M-q,M] for some J≥1, the sequence is not Stieltjes. Moreover every rational 49/50≤q<1 is excluded explicitly, closing the earlier near-unit gap. Combined with Agent 13 this excludes every rational 2/3≤q<1.

## 1. Integer-to-integer contraction

By Agent 13, μ is atomic on R=Z[1/b]. By the boundary theorem, its positive support below one is carried by b_h=1-q^h, h≥1, and μ({1})=0. Write γ=μ restricted above one, β=μ restricted to (0,1). The exact bounded signed identity is γ=T(β+γ), where T is the sum of weighted pushforwards T_j(x)=1+q^j x, W_j(x)=ρ(x)E_j(x), ρ=g/h. We prove that the restriction to positive integer inputs and outputs has uniform absolute constituent norm ≤9/10 for all rational q.

Put δ=1-q. For x≥1, g(x)≤1/δ and h(x)=x∏_{k≥0}(1+q^k/x). Since log(1+t)≥t/(1+t), we have

    ρ(x) ≤ t exp(-t x/(x+1)),     t=1/(δ x).

In particular W_0(x)=ρ(x)≤2/e<1 without restriction on q.

Fix integer x≥1, and s=max{j≥0:b^j divides x}. The integer outputs are exactly T_j(x), 0≤j≤s, by coprimality. For s=0 the bound 2/e suffices. For s=1, x≥b≥2 and t≤1 because δb=b-a≥1. From

    E_1(x)=R_1(x)≤ t²/(1+t)≤1/2

and ρ≤exp(-2/3) (t exp(-2t/3) increases on [0,1]), the norm is ≤(3/2)e^(-2/3)<9/10.

For s≥2 put t_i=1/(δ q^i x). Since x≥b^s, δb≥1 and a≥1,

    t_i≤ b^{1-s+i}/a^i ≤ b^{1-s+i}.

The basic kernel is R_k(z)=q^{k(k+1)/2}/[Q_k(1+(1-q^k)z)∏_{l=1}^k(1+q^l z)], Q_k=∏_{l=1}^k(1-q^l). Cancel the numerator against the product lower bound q^{k(k+1)/2}z^k and use Q_k≥δ^k and 1+(1-q^k)z≥1+δz. Thus

    R_k(q^i x) ≤ t_i^k · t_i/(1+t_i).

The finite inverse E_j is a signed sum over the 2^{j-1} ordered compositions of j into positive parts k, with intermediate i equal to sum of preceding parts. For j≤s every such i≤s-1, so t_i≤1. Keep the extra first factor ≤t=t_0, discard others, and use

    Σ_parts k(s-1-i) ≥ Σ_{l=0}^{j-1}(s-1-l)
                    = j(s-1)-j(j-1)/2.

Hence |E_j(x)|≤2^{j-1} t b^{-j(s-1)+j(j-1)/2}, 1≤j≤s. For s=2 this gives Σ_{j=0}^2 |E_j|≤1+3t/b≤7/4 and ρ≤t≤1/2, so norm≤7/8. For s≥3 the exponent j(s-1)-j(j-1)/2≥j, giving Σ_{j=0}^s|E_j|≤1+ts/2≤1+s2^{-s}≤11/8 and ρ≤t≤1/4. This proves the claimed integer restriction norm ≤9/10.

## 2. Denominator-level triangularity

For x∈R, define level k≥0 as the least k with b^k x an integer. If k>0 then b∤b^k x, so multiplying by q^j=a^j/b^j and adding 1 yields level exactly k+j for j≥0. If k=0 the level is nonnegative. Every base b_h has level h, as b^h-a^h is coprime to b, and no positive integer is a base.

The positive-integer part γ_0 satisfies the homogeneous restriction of γ=T(β+γ) to integer inputs and outputs. The norm bound forces γ_0=0. At level k≥1, denote γ_k the restriction and β_k the (possibly zero) point measure of the base at that level. In operator notation T_j for its weighted pushforward,

    γ_k = T_0 γ_k + T_0 β_k + Σ_{j=1}^{k-1} T_j(β_{k-j}+γ_{k-j}).

All terms belong to level k; there are no integer parents. T_0 on γ has norm≤2/e. Therefore its resolvent Σ_{l≥0} T_0^l is absolutely convergent. Induction on k proves that γ_k is the sum of all finite affine histories beginning at some base β_h, 1≤h≤k, with total exponent Σ j_i=k-h and at least one map. This sum is absolutely convergent even before cancellations: between the at most k-1 nonzero exponents only geometric translation runs occur, and the number of ordered compositions of each fixed total positive exponent is finite. The first map from a base is bounded (allowed support bounded below by 1-q). Thus each finite denominator level has its own absolute history expansion, regardless of the global norm of T. No need to sum the absolute masses of these expansions over all levels.

In particular the leading-digit isolation proof of the boundary note applies to arbitrary rational q: choose h0 minimal with positive base mass and target 1+M q^J-q^{J+h0}. Its denominator level is K=J+h0. Every history at that level has the same negative terminal monomial -q^K; the positive polynomial degree is at most J by minimality of h0. Comparing modulo b after clearing b^J forces the last coefficient congruent to M modulo b, and if M<b it is at least M. Constant coefficient≥1 and real positivity make all other coefficients identical. The target receives only the chosen negative-weight history if E_J(M-q^{h0})<0. This is the denominator criterion claimed above.

## 3. Explicit near-unit exclusion

Let k=b-a≥1 and 49/50≤q<1. Set M=b-1 and v=b-x. For x∈[M-q,M], v∈[1,1+q]⊂[1,2]. Put u=δx=k-δv. When k≥3, u≥74/25, and the E_2 sign polynomial is

    1+(1+q)u-q²u² ≤ 1+2u-(49/50)²u² < 0

because the final quadratic is negative and decreasing at 74/25. Thus all differences k≥3 are excluded.

For k=1,2 write S_l(q)=1+q+...+q^{l-1}. Direct cancellation of δ^j in the factors of R_j gives

    R_j(q^i x) =
      q^{j(j+1)/2}/[(1+S_j(q)q^i u)
                    ∏_{l=1}^j S_l(q)(δ+q^{l+i}u)].

This is continuous even at δ=0 for u=k-δv, since all denominators stay positive. The grouped recurrence is E_0=1 and E_j=Σ_{l=1}^j (-1)^{l+1}R_l(q^{j-l}x)E_{j-l}.

Exact interval evaluation over (δ,v)∈[0,1/50]×[1,2] proves E_4<0 for k=1 and E_3<0 for k=2. The [standalone checker](check-class1-denominator-agent10.py) uses only exact Python Fraction interval operations, divides each failing rectangle into two closed halves, and accepts only when the upper interval endpoint of the target coefficient is negative. The δ=0 boundary is included, so no existential threshold or asymptotic-error gap remains. Executed replay: 2,047 leaves (4,093 visits, max depth 11) for k=1 and 8 leaves (15 visits, max depth 3) for k=2. The final analytic k≥3 bounds are also checked exactly.

All rational q∈[49/50,1) therefore satisfy the denominator criterion with M=b-1. Together with [Agent 13's exact earlier band](class1-arithmetic-and-near-unit-agent13.md) this covers the whole rational interval [2/3,1). The argument is separate from the existing transcendental exclusion, and does not settle irrational algebraic units or all low rational parameters. It depends on the new no-atom-at-one boundary theorem and the earlier integrality at primes dividing a, both explicitly identified above. New companion awaiting independent review; no new original-problem count.
