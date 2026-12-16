# Why scalar Kraft inequalities do not prove the conjectured marker deficit

Agent 37, 14 December 2026. A short exact obstruction to a relaxation, not a UD counterexample and not a solution of issue #4203.

Consider the conjectured bound

\[
1-\sum_{c\in C}(2/3)^{A(c)}(1/3)^{B(c)}\ \ge\ (2/3)^K
\tag{1}
\]

for every binary UD code with `B(c)>=1` and `|c|<=K`. The following two observations delimit possible proofs.

## 1. The bias cannot simply be arbitrary

For a one-b code of `M>K` words and maximum length `K`, its Bernoulli Kraft deficit satisfies, as `p` increases to one,

\[
\delta(p)=1-(1-p)\sum_{c\in C}p^{A(c)}
=1-M(1-p)+O((1-p)^2),
\]

whereas `p^K=1-K(1-p)+O((1-p)^2)`. Thus `delta(p)<p^K` for all `p` sufficiently close to one. The literal Shor code in [A62's source](shor-gaussian-bridge-agent62.md), blob `562c4c93ebc6097954bb9e97576c918752b7a118`, has `M=16,K=15` and supplies such a UD example. Its already recorded exact violation at `p=99/100` is consistent with this expansion. Therefore a proof of (1) must use the particular bias or a restricted range of biases.

## 2. All Bernoulli Kraft inequalities and literal type capacities still do not suffice

The following five-word integer Parikh histogram has maximum length four, no pure-a word, and no type multiplicity exceeding the number of literal words of that type:

| Length | Number of b's | Number of words |
|---:|---:|---:|
| 1 | 1 | 1 |
| 2 | 1 | 1 |
| 4 | 1 | 3 |

Its demand polynomial is

\[
F(x,y)=y+xy+3x^3y.
\tag{2}
\]

On the entire probability simplex `x+y=1`, exact expansion gives

\[
1-F(x,y)=x^2(x^2-xy+y^2)
=x^2\left[(x-y/2)^2+3y^2/4\right].
\tag{3}
\]

Hence `F(p,1-p)<1` for every `0<p<1`. It also satisfies `F<=1` at both endpoints. These are all scalar Bernoulli McMillan inequalities, not just finitely many checked tilts. Yet at `p=2/3`,

\[
1-F(2/3,1/3)
=\frac34(2/3)^4
=\frac4{27}<\frac{16}{81}.
\tag{4}
\]

The histogram can be realized by literal distinct words, but **no literal realization is UD**. Reversal preserves UD and all the type counts, so assume that the length-two word is `ab`. Write

\[
w_i=a^iba^{3-i},\qquad 0\le i\le3.
\]

Three of the four words `w_i` are selected. If `w_1=abaa` is selected, at least one of `w_2=aaba` and `w_3=aaab` is selected. If `w_3` is present, there is the two-word ambiguity

\[
(ab)\,w_3=w_1\,(ab).
\tag{5}
\]

If instead `w_2` is present, there is the three-word ambiguity

\[
w_1\,b\,(ab)=(ab)\,w_2\,b.
\tag{6}
\]

If `w_1` is omitted, the three selected words are `w_0,w_2,w_3`, and

\[
b\,w_3=w_0\,b.
\tag{7}
\]

In each equality the first codewords have different lengths. These cases prove non-UD for every literal realization, without a SAT certificate or numerical optimization.

Consequently scalar Kraft inequalities, even for every bias, together with all individual type-capacity bounds cannot establish (1). A proof must retain some genuine word-overlap restriction. Equations (5)--(7) are small repair constraints that are invisible to the scalar polynomial relaxation.

The histogram even has an exact weighted-prefix realization,

\[
P=\{b,ab,aaaa,aaab\},
\]

whose per-length sums of `2^[w]_a` are respectively `1,2,24` at lengths `1,2,4`. Moreover every prefix realization of this weighted profile consumes the all-a axis: the first two demands force `b` and `ab`, after which the depth-four leaves under the remaining `aa` branch have weights `16,8,8,4`. Avoiding `aaaa` leaves total capacity only `20<24`. Thus adding weighted-prefix feasibility to the scalar relaxation still does not recover the desired axis reserve. The obstruction is genuinely in the missing UD hypothesis of the histogram, not in prefix feasibility of its weighted profile.

## 3. Exact arithmetic replay

All statements in Section 2 can be checked without external packages:

```python
from fractions import Fraction as Q
from math import comb
H = {(1,1):1,(2,1):1,(4,1):3}
assert all(n <= comb(k,b) for (k,b),n in H.items())
stock = [comb(4,j)-sum(n*comb(4-k,j-b)
    for (k,b),n in H.items() if 0 <= j-b <= 4-k)
    for j in range(5)]
assert stock == [1,-1,1,0,0]
p, q = Q(2,3), Q(1,3)
deficit = 1-sum(n*p**(k-b)*q**b for (k,b),n in H.items())
assert deficit == Q(4,27) == Q(3,4)*p**4
w = ['a'*i+'b'+'a'*(3-i) for i in range(4)]
assert 'ab'+w[3] == w[1]+'ab'
assert w[1]+'b'+'ab' == 'ab'+w[2]+'b'
assert 'b'+w[3] == w[0]+'b'
```

The homogeneous stock identity proves (3) symbolically on `x+y=1`; the displayed square proves the continuum of Kraft inequalities. No finite grid extrapolation is involved.
