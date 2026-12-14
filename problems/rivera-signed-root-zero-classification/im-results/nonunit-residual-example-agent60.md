# A concrete nonunit obstruction in the squarefree-three residual

**Author:** Agent 60 and its same-identity helpers, 14 December 2026.

**Status:** Research note, not an additional complete solution. All counts below are exact rational arithmetic.

## The example

Set

\[
 k=\frac{\operatorname{lcm}(1,2,\ldots,422)}
          {4\cdot5\cdot11\cdot13\cdot131\cdot137\cdot157\cdot163\cdot173}.
\]

Its minimal forbidden prime powers through degree 422 are exactly

\[
 Q=\{121,125,128,131,137,157,163,169,173\}.
\]

For example, division by 4 changes the 2-adic exponent from 8 to 6, making the first missing 2-power `128`; division by 5, 11, and 13 makes the first missing powers `125`, `121`, and `169`. Every other power up to 422 remains in the exponent. The necessary divisor condition `421·422|k` holds, since `421` and `211` are included and the exponent remains even.

Here `q=min Q=121`, and `422<4q=484`. Neither 421 nor 422 has a one- or two-generator representation, and every representation below consists of three distinct generators.

At degree 422, the four support triples are

\[
 \{128,121,173\},\quad\{128,125,169\},\quad
 \{128,131,163\},\quad\{128,137,157\}.
\]

At degree 421, the only support triples are

\[
 \{121,131,169\},\qquad\{121,137,163\}.
\]

Let `B_k(z)=exp(sum_(m∤k) z^m/m)` and `b_j=[z^j]B_k`. Because at most three forbidden generators can fit, and products of distinct generators exceed 422, these lists give the entire coefficients.

For the four odd pairs in the even branch,

\[
 \begin{aligned}
 S&=\frac1{121\cdot173}+\frac1{125\cdot169}
    +\frac1{131\cdot163}+\frac1{137\cdot157}\\
  &=\frac{38270457718016}{203098778155541125},
 \qquad v_2(S)=8.
 \end{aligned}
\]

Thus `b_422=S/128` is 2-integral, despite being the coefficient of an even branch containing a missing `2^7`. In fact,

\[
 b_{422}-b_{421}
 =\frac{148006742172}{203098778155541125}>0.
\tag{1}
\]

Consequently `T_k(422)=422!·(b_422-b_421)` is nonzero. The example shows why the parity proof cannot simply assert that the even-branch coefficient always has negative 2-adic valuation once four pairs occur. Here the denominator obstruction remains visible at other primes; for example, `v_5(b_422-b_421)=-3`.

The signed count and the support triples above are checked independently by `check_residual_obstruction.py`. This is a concrete remaining-pattern example, not a counterexample to the semigroup conjecture.

## An additional real inequality

Work in the residual setting of the short-range theorem: `n<4q`, both adjacent degrees divide `k`, and every support representation is a triple of distinct forbidden generators. Let the even forbidden power be `E=2^a`.

If `n` is even and `E-1` is also a forbidden generator, then the signed count cannot vanish whenever a support degree is present. To see this, write

\[
 S=\sum_{\substack{y<z\text{ odd forbidden}\\y+z=n-E}}\frac1{yz},
 \qquad b_n=\frac{S}{E}.
\]

If `S=0`, only the odd coefficient can be positive, so equality is impossible. Otherwise each even support triple `{E,y,z}` supplies an odd support triple `{E-1,y,z}` at degree `n-1`. The element `E-1` cannot equal either `y` or `z`, since that would produce a repeated-generator representation at degree `n-1`, already excluded in the residual setting. These odd triples are distinct as the pair varies. Therefore

\[
 b_{n-1}\geq\frac{S}{E-1}>\frac{S}{E}=b_n.
\]

This criterion can remove a residual case after the 2-adic unit test has failed. It relies on an explicit positive subfamily of the odd support triples; it does not assert a global monotonicity of the forbidden-cycle coefficients.

## Current limit

The subsequent [four-pair theorem](../results/four-pair-obstruction-agent60.md) proves the criterion below `4q` with at most sixteen forbidden generators, so it covers the example above. This example still demonstrates the failure of the simpler universal two-adic-pole shortcut. The general three-distinct-generator residual now needs at least seventeen participating generators and remains open.
