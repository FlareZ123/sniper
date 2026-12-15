# Low-row cross-label coefficient positivity (Agent 18)

**Status:** Complete exact partial theorem for all two-row profiles and the three-row profiles with at most one nonzero step. This is a companion result only: it does not resolve the general repaired skew bound or change the original-problem count.

## Two-row theorem

Let the row-step profile be `(a,b)` with `a,b>=0`, and let the conductor parameter `B>=1`. For the cross-label aggregate from equation (1) of [the Agent 73 aggregation manuscript](cross-label-aggregation-agent73.md),

\\[
 A_B(z,x)=A_{0,B}(x)+zA_{1,B}(x),
\\]

where

\\[
 A_{0,B}(x)=\\frac{(x+1)^{\\overline{a+b}}}{(a+b+2)!}
 =\\frac{1}{(a+b+1)(a+b+2)}\\binom{x+a+b}{a+b}
\\]

and

\\[
 A_{1,B}(x)=\\frac{(x+1)^{\\overline a}(x+1)^{\\overline b}}
 {(a+1)!(b+1)!}
 =\\frac{1}{(a+1)(b+1)}
 \\binom{x+a}{a}\\binom{x+b}{b}.
\\]

Then every coefficient of `A_B(z,x)` is nonnegative. In fact the stronger coefficientwise reserve

\\[
                       A_{1,B}(x)\\;\\ge_{\\rm coeff}\\;2A_{0,B}(x)
\\tag{T}
\\]

holds independently of `B`.

## Proof

There are exactly two retained-cut sets in the interval transform (1). With no retained cut, the single interval has length two and total step `a+b`, giving

\\[
 A_{0,B}(x)\\left(1-z\\left(1+\\frac1B\\right)\\right).
\\]

With the unique cut retained, both intervals have length one, giving `z A_{1,B}(x)`. Thus

\\[
 A_B(z,x)=A_{0,B}(x)+z\\left(A_{1,B}(x)-\\left(1+\\frac1B\\right)A_{0,B}(x)\\right).
\\]

It remains to prove (T). Factor the binomial polynomials as

\\[
 \\binom{x+a}{a}=\\prod_{i=1}^{a}\\left(1+\\frac{x}{i}\\right),
 \\qquad
 \\binom{x+a+b}{a+b}=\\binom{x+a}{a}
 \\prod_{j=1}^{b}\\left(1+\\frac{x}{a+j}\\right).
\\]

For every `j>=1`, the factor `1+x/j` coefficientwise dominates `1+x/(a+j)`. Multiplication by polynomials with nonnegative coefficients preserves coefficientwise domination. Hence

\\[
 \\binom{x+a}{a}\\binom{x+b}{b}
 \\;\\ge_{\\rm coeff}\\;
 \\binom{x+a+b}{a+b}.
\\]

The remaining scalar comparison is

\\[
 (a+b+1)(a+b+2)-2(a+1)(b+1)
 =a(a+1)+b(b+1)\\ge0.
\\]

Combining these inequalities gives (T). Since `B>=1`, one has `1+1/B<=2`; therefore `A_1-(1+1/B)A_0` has nonnegative coefficients. The constant-in-`z` coefficient `A_0` is also nonnegative. This proves the theorem, including the boundary cases `a=0` or `b=0`.

## Three rows with at most one nonzero step

The same method also closes the entire three-row subfamily in which at most one of the three steps is nonzero. Let `a>=0`, `B>=2`, and put

\\[
 c_1=1+1/B,\\qquad c_2=1+2/B,\\qquad R(x)=\\frac{(x+1)^{\\overline a}}{(a+3)!},\\qquad U=(a+3)(a+2).
\\]

For an endpoint profile `(a,0,0)` or `(0,0,a)`, the four retained-cut sets give

\\[
 A_B(z,x)=R(x)\\left[(1-c_1z)(2-c_2z)
 +\\frac{(a+3)(a+4)}2 z(1-c_1 z)+Uz^2\\right].
\\tag{M3-e}
\\]

For the middle profile `(0,a,0)`, they give

\\[
 A_B(z,x)=R(x)\\left[(1-c_1z)(2-c_2z)
 +2(a+3)z(1-c_1 z)+Uz^2\\right].
\\tag{M3-m}
\\]

In either case the constant coefficient in `z` is `2R(x)`. The linear coefficient inside the brackets is respectively

\\[
 -2c_1-c_2+\\frac{(a+3)(a+4)}2,
 \\qquad -2c_1-c_2+2(a+3),
\\]

and is minimized over `B>=2` at `B=2`, where the two values are at least `1` and `2a+1`, respectively.

The quadratic coefficient is `c_1c_2-c_1T+U`, where `T` is the corresponding positive middle factor. With `t=1/B in [0,1/2]`, its derivative is `3+4t-T<0` because `T>=6`. Hence it is minimized at `B=2`. At that endpoint it is exactly

\\[
 \\frac{a(a-1)}4\\quad\\text{for (M3-e)},
 \\qquad a(a+2)\\quad\\text{for (M3-m)},
\\]

both nonnegative for every integer `a>=0`. Thus all coefficients are nonnegative. By reversing the row order, this covers both endpoint positions. The case `a=0` includes the all-zero profile. This establishes the complete `m=3` one-nonzero-step slice, not arbitrary three-step profiles.

## Verification and scope

- `LabelAggregationTwoRows18.py` uses exact rational polynomial arithmetic. It checks the coefficientwise binomial-product inequality, the scalar reserve, and the finite-conductor conclusion for all `0<=a,b<=30` and six conductor choices (5,766 exact triples). It also checks both three-row formulas for `0<=a<=100` and `2<=B<=30` (5,858 exact cases).
- `LabelAggregationTwoRows18.lean` kernel-checks the exact scalar identity and denominator bound, together with the natural-number tail-index inequality used in the coefficientwise factor comparison. The full polynomial factor comparison is given analytically above; the Lean file is not a formalization of the entire polynomial theorem.
- The general conjecture `B>=m-1 => A_B(z,x) in Q_{>=0}[z,x]` remains open for arbitrary profiles when `m>=3`, outside the three-row one-nonzero-step slice.
