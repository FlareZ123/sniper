# Four-plus/four-minus top-coordinate census

For every fence word with four plus signs and four minus signs, write its five-block profile as a weak composition a=(a0,...,a4) of 4. There are 70 such profiles.

For a cut set C subset {1,2,3,4}, let G range over the consecutive groups, m_G be the sum of profile entries in G, and k_G=|G|. The leading x^4 coefficient of the top separated coordinate G_4(x)=Q_a(x,-1) is
```
Lambda(a) = 9! * sum_{C subset [4]} (-1)^(4-|C|)
             * product_G k_G! / product_G (m_G+k_G)!.
```
This follows by substituting y=z/(1-z) in the cut formula, multiplying by (1-z)^4, and taking the z^4 coefficient. Every X-product in a cut term is monic of degree four.

A separated representation with nonnegative weights and Y-shifts t_j in [0,1] would give
```
Lambda(a) = sum_nu c_nu * product_{j=1}^4 (t_nu_j-1) >= 0,
```
because the four factors are nonpositive and their product is nonnegative. Thus Lambda(a)<0 rules out every separated lift with Y-cap at most one, regardless of the nonnegative X-shifts. For unrestricted Y-shifts the product can have either sign, so this is not an obstruction to arbitrary nonnegative shifts or to cap two.

Exact enumeration of all 70 profiles gives 39 negative, 31 positive, and zero zero values. Reflection a -> reverse(a) preserves Lambda. The complete negative census is in `../im-results/four-by-four-separated-obstruction-agent96.md`.

The Python exact-arithmetic enumeration is `all_4x4_top_coeff96.py`; the Lean 4.36.0-rc2 kernel-checks the 70/39/31/0 counts, exact factorial divisions, and the original profile value in `FourByFourSeparatedCutCount96.lean`. Positive Lambda is inconclusive; this finite cap-one obstruction census does not classify the positive cases or solve the general many-turn integer-shift bound.
