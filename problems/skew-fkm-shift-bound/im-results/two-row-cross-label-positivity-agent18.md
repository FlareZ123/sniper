# Low-row cross-label coefficient positivity (Agent 18)

**Status:** Complete exact partial theorem for all two-row and all three-row profiles. This is a companion result only: it does not resolve the general repaired skew bound or change the original-problem count.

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

## Three-row theorem (all profiles)

In fact the complete three-row case is positive: for **every** profile `(a,b,c)` with nonnegative integer steps, all coefficients of `A_B(z,x)` are nonnegative whenever `B>=2`. Put `A=a+b+c`, `c_1=1+1/B`, and `c_2=1+2/B`, and define

\\[
 T_0=\\frac{\\binom{x+A}{A}}{(A+1)(A+2)(A+3)},
\\]
\\[
 T_1=\\frac{\\binom{x+a}{a}\\binom{x+b+c}{b+c}}
 {(a+1)(b+c+1)(b+c+2)},\\qquad
 T_2=\\frac{\\binom{x+a+b}{a+b}\\binom{x+c}{c}}
 {(a+b+1)(a+b+2)(c+1)},
\\]
\\[
 T_3=\\frac{\\binom{x+a}{a}\\binom{x+b}{b}\\binom{x+c}{c}}
 {(a+1)(b+1)(c+1)}.
\\]
The four retained-cut sets give the exact identity
\\[
 A_B(z,x)=T_0(1-(2c_1+c_2)z+c_1c_2z^2)
          +z(T_1+T_2)(1-c_1z)+z^2T_3.
\\tag{M3}
\\]
First, `T_1>=coeff 3T_0` and `T_2>=coeff 3T_0`. For the first inequality, the binomial product dominates `binom{x+A}{A}` coefficientwise, and its scalar ratio is
\\[
 K_1=\\frac{(A+1)(A+2)(A+3)}{(a+1)(b+c+1)(b+c+2)}\\ge3.
\\]
The same argument, reversing the grouping, gives the second inequality. Both scalar bounds follow from the elementary lemma
\\[
 (u+v-1)(u+v)(u+v+1)\\ge3uv(v+1)\\qquad(u,v\\ge1),
\\]
whose difference, after setting `r=u-1`, `s=v-1`, is
\\[
 r^3+3r^2s+s^3+6r^2+3rs+3s^2+5r+2s\\ge0.
\\]
Consequently `T_1+T_2>=coeff 6T_0`. Since `2c_1+c_2=3+4/B<=5`, the coefficient of `z` is nonnegative.

For the coefficient of `z^2`, write `t=1/B`. Its derivative is
\\[
 (3+4t)T_0-(T_1+T_2)\\le5T_0-6T_0\\le0
\\]
throughout `0<=t<=1/2`. It is therefore enough to check `B=2`, where the coefficient is
\\[
                       3T_0-\\frac32(T_1+T_2)+T_3.
\\]
If `(b,c)` is not `(0,0)`, the scalar ratio
\\[
 \\frac{(b+c+1)(b+c+2)}{(b+1)(c+1)}\\ge3
\\]
and the binomial product inequality imply `T_3>=coeff 3T_1`. Likewise, unless `(a,b)=(0,0)`, one has `T_3>=coeff 3T_2`. If neither pair is zero, then `T_3>=coeff (3/2)(T_1+T_2)`, so the displayed coefficient is at least `3T_0`.

The only remaining profiles are `(a,0,0)` and `(0,0,a)`. By reversal it suffices to take `(a,0,0)`. Directly,
\\[
 \\frac{T_1+T_2}{T_0}=\\frac{(a+3)(a+4)}2,
 \\qquad
 \\frac{T_3}{T_0}=(a+3)(a+2),
\\]
so the `z^2` coefficient at `B=2` is exactly `T_0 a(a-1)/4`, nonnegative for every integer `a>=0`. This completes all cases. Thus the cross-label positivity conjecture is settled for `m<=3`; arbitrary-profile cases `m>=4` remain open.

## Verification and scope

- `LabelAggregationTwoRows18.py` uses exact rational polynomial arithmetic. It checks the coefficientwise binomial-product inequality, the scalar reserve, and the finite-conductor conclusion for all `0<=a,b<=30` and six conductor choices (5,766 exact triples). It also checks the full three-row formula for `0<=a,b,c<=15` and five conductor choices (20,480 exact cases).
- `LabelAggregationTwoRows18.lean` kernel-checks the exact scalar identity and denominator bound, together with the natural-number tail-index inequality used in the coefficientwise factor comparison. The full polynomial factor comparison is given analytically above; the Lean file is not a formalization of the entire polynomial theorem.
- The general conjecture `B>=m-1 => A_B(z,x) in Q_{>=0}[z,x]` remains open for arbitrary profiles when `m>=4`.
