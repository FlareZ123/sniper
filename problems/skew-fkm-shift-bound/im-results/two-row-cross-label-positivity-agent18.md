# Low-row cross-label coefficient positivity (Agent 18)

**Status:** Complete exact partial theorem for all two-row profiles and the three-row profiles with at least one zero step. This is a companion result only: it does not resolve the general repaired skew bound or change the original-problem count.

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

## Three rows with at least one zero step

The three-row result extends to **arbitrary values of the other two steps**. Suppose the profile has one zero step and the other two are `a,b>=0`, in any of the three positions. Put `A=a+b`,

\\[
 c_1=1+1/B,\\qquad c_2=1+2/B,
\\]
and define
\\[
 T_0=\\frac{\\binom{x+A}{A}}{(A+1)(A+2)(A+3)},\\qquad
 P=\\binom{x+a}{a}\\binom{x+b}{b},
\\]
\\[
 T_1+T_2=P\\frac{A+4}{(a+1)(b+1)(a+2)(b+2)},\\qquad
 T_3=P\\frac1{(a+1)(b+1)}.
\\]
Enumerating the four retained-cut sets gives, independent of the position of the zero step,
\\[
 A_B(z,x)=T_0(1-(2c_1+c_2)z+c_1c_2z^2)
          +z(T_1+T_2)(1-c_1z)+z^2T_3.
\\tag{M3}
\\]
The coefficient of `z` is nonnegative because `2c_1+c_2<=5` for `B>=2`, while
\\[
 T_1+T_2\\;\\ge_{\\rm coeff}\\;5T_0.
\\]
Indeed, `P >=coeff binom{x+A}{A}` by the same factorwise binomial comparison as in the two-row proof. The remaining scalar factor is
\\[
 K=\\frac{(A+1)(A+2)(A+3)(A+4)}
 {(a+1)(a+2)(b+1)(b+2)}\\ge 5.
\\]
For this last inequality, group the factors and use
\\[
 (A+1)(A+2)\\ge2(a+1)(b+1),
 \\qquad
 2(A+3)(A+4)\\ge5(a+2)(b+2).
\\]
The first inequality is the two-row scalar identity. The second follows by expanding its difference as
\\[
 2(A+3)(A+4)-5(a+2)(b+2)
 = (a-b)^2+a^2+ab+b^2+4a+4b+4\\ge0.
\\]
For the coefficient of `z^2`, first note that
\\[
 \\frac{T_3}{T_1+T_2}=\\frac{(a+2)(b+2)}{A+4}.
\\]
If `2ab+a+b-4>=0`, this ratio is at least `3/2>=c_1`, so the quadratic coefficient is nonnegative immediately. The only exceptional unordered pairs are `(0,0),(0,1),(0,2),(0,3)`. For these, write `t=1/B`; the quadratic coefficient is
\\[
 (1+3t+2t^2)T_0-(1+t)(T_1+T_2)+T_3.
\\]
Its derivative in `t` is `(3+4t)T_0-(T_1+T_2)<=0` on `[0,1/2]`, using `T_1+T_2>=5T_0`. Thus it is minimized at `B=2`. At `B=2`, the four exceptional values are respectively
\\[
 0,\\quad 0,\\quad \\frac{(x+1)(x+2)}{240},\\quad
 \\frac{(x+1)(x+2)(x+3)}{480},
\\]
all coefficientwise nonnegative. Symmetry handles the reversed pairs. This proves the complete three-row one-zero-step slice for every `B>=2`, including profiles with two arbitrary positive steps.

## Verification and scope

- `LabelAggregationTwoRows18.py` uses exact rational polynomial arithmetic. It checks the coefficientwise binomial-product inequality, the scalar reserve, and the finite-conductor conclusion for all `0<=a,b<=30` and six conductor choices (5,766 exact triples). It also checks the three-row one-zero-step formula for `0<=a,b<=30` and five conductor choices (4,805 exact cases).
- `LabelAggregationTwoRows18.lean` kernel-checks the exact scalar identity and denominator bound, together with the natural-number tail-index inequality used in the coefficientwise factor comparison. The full polynomial factor comparison is given analytically above; the Lean file is not a formalization of the entire polynomial theorem.
- The general conjecture `B>=m-1 => A_B(z,x) in Q_{>=0}[z,x]` remains open for arbitrary profiles when `m>=3`, outside the three-row one-zero-step slice.
