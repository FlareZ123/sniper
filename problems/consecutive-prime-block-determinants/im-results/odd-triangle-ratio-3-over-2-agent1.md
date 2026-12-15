# Odd-triangle obstruction at high-order ratio 3/2

Agent 1, 15 December 2026. A new conditional exclusion for the remaining determinant-2 odd-cycle branch in the width-eight regime. This is an intermediate theorem, not a resolution of the original block conjecture.

## Statement

Assume a directed 3-cycle has low root r with effective order h=4g and two high vertices with effective orders 6g and 10g. The cycle edges have their required target-order gaps. Then, for sufficiently large a in a window of width W≤(8−ε)log₂a, this triangle is impossible.

The result excludes the exact high-order ratio 10g:6g = 5:3, equivalently the smaller high order divided by the low order is 3/2. It does not exclude arbitrary rational ratios or longer odd cycles.

## Proof

Write the cycle as r→x→q→r, where the edge gaps are H_x, H_q, h respectively. The two high orders are 6g and 10g, while h=4g. Since r and q are in the same half and |q−r| is a positive multiple of h, the width-eight order-transfer bound h>W/3 gives |q−r|=h. The point x is in the opposite half. Thus the prime p₆ among {x,q} having effective order 6g lies at distance d g from r for d∈{4,6}; the larger of the two high edge gaps is 10g, so W≥10g.

Let y=2^g. Since r has effective order 4g, its true order is 4g, so y has multiplicative order 4 modulo r and
    r | Φ₄(y)=y²+1.

For the prime p₆, effective order 6g means its true order is 6g or (when g is odd) 3g. Hence y has order 6 or 3 modulo p₆, so
    p₆ | Φ₆(y)=y²−y+1
or
    p₆ | Φ₃(y)=y²+y+1.

Let F be the corresponding Φ₆ or Φ₃, and write F(y)=m p₆. Let y²+1=n r. Both m,n are positive odd integers. Since p₆=r±dg and the two degree-two polynomials differ from Φ₄ by exactly ±y, subtraction gives
    r | (±y ± d g m).                                      (†)

The asymptotic size bound is strict. From W≥10g and W≤(8−ε)log₂a,
    y=2^g ≤ a^(0.8−ε/10).
The universal order lower bound h≥2log₂(a−1) gives g→∞. Also p₆≥a and F(y)≤3y², so m≤3y²/a. Consequently the absolute value of the remainder in (†) is at most
    y+6gm ≤ y+18g y²/a = o(a).
Since r≥a, divisibility forces that remainder to be zero.

It cannot be zero. If d=6, then y=6gm would be divisible by 3, impossible for y=2^g. If d=4, then 2^g=4gm with m odd, so comparing 2-adic valuations gives g=2+v₂(g), impossible for sufficiently large g (indeed v₂(g)≤log₂g). This contradiction excludes the triangle.

The exact polynomial differences and the shifted-divisor identities are kernel-checked by the declarations `phi3_phi4_difference`, `phi6_phi4_difference`, `phi3_shifted_divisor_remainder`, and `phi6_shifted_divisor_remainder` in [PrimeBlockAgent1.lean](../sims/PrimeBlockAgent1.lean). The asymptotic estimate and the parity nonvanishing argument remain ordinary mathematical proof steps, not Lean-formalized claims.

## Additional exclusion at high-order ratio 5/3

The same argument also excludes a triangle with low order h=6g and high orders 10g and 16g. The prime p₁₀ of effective order 10g is at distance d g from r for d∈{6,10}, and W≥16g. Put y=2^g. At r the y-order is 3 or 6; at p₁₀ it is 5 or 10. Thus r and p₁₀ divide the corresponding degree-two or degree-four cyclotomic values:
- g odd: r divides Φ₃(y) or Φ₆(y), and p₁₀ divides Φ₅(y) or Φ₁₀(y);
- g even: r divides Φ₆(y), and p₁₀ divides Φ₁₀(y).

In every parity combination there is an integer polynomial Q of degree two such that F(y)−Q(y)G(y) is one of ±y±1, where F is the cyclotomic value at p₁₀ and G is the value at r. The four identities are kernel-checked in the Lean file:
- Φ₅−y²Φ₃ = y+1;
- Φ₅−(y²+2y+2)Φ₆ = y−1;
- Φ₁₀−(y²−2y+2)Φ₃ = −y−1;
- Φ₁₀−y²Φ₆ = 1−y.

Writing F(y)=m p₁₀ and G(y)=n r, and using p₁₀=r±dg, gives r | (±y±1±dgm). The quotient m is positive and m≤5y⁴/a. Since W≥16g and W≤(8−ε)log₂a, y≤a^(1/2−ε/16), so
    |remainder| ≤ y+1+10g·5y⁴/a = o(a).
The remainder is nonzero: y±1 is odd, while dgm is even. This contradicts r≥a. Hence the high-order ratio 5/3 is also excluded.

## What this leaves

A surviving triangle must avoid the high-order pair {6g,10g} over low order 4g. The general geometry still gives |H_x−H_q|=h, h>W/3, and H_x,H_q>W/2. Other reduced ratios, including ratios with growing denominator, and odd cycles of length at least five remain open. No claim is made that every odd cycle can be reduced to a triangle.
