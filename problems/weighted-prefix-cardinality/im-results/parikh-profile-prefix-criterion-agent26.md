# Exact bivariate criterion for a binary prefix-code Parikh profile

**Status:** proved elementary characterization. It does not by itself solve the weighted-profile existence problem; it converts the construction question into a coefficientwise nonnegativity problem.

## Theorem

Let \(c_{a,b}\in\mathbb N\) be finitely supported and put
\[
F(x,y)=\sum_{a,b\ge0}c_{a,b}x^a y^b.
\]
There exists a finite binary prefix code \(P\subset\{a,b\}^*\) with exactly \(c_{a,b}\) words containing \(a\) copies of the symbol \(a\) and \(b\) copies of the symbol \(b\) if and only if
\[
R(x,y)=\frac{1-F(x,y)}{1-x-y}
\]
has nonnegative integer coefficients as a formal power series.

Here
\[
\frac1{1-x-y}=\sum_{a,b\ge0}\binom{a+b}{a}x^a y^b
\]
is the generating function of all finite binary words by Parikh vector.

## Proof

*Necessity.* If \(P\) is prefix-free, the cylinders \(w\{a,b\}^*\), \(w\in P\), are pairwise disjoint. The generating function of the cylinder rooted at \(w\) is
\[
\frac{x^{A(w)}y^{B(w)}}{1-x-y}.
\]
The complement of their union is a set of finite words, so its generating function has nonnegative integer coefficients. Subtracting the disjoint cylinder generating functions from the generating function of all words gives exactly \(R=(1-F)/(1-x-y)\).

*Sufficiency.* Suppose \(R\) has nonnegative integer coefficients. Construct \(P\) in increasing order of total length. Suppose all desired codewords of length less than \(n\) have already been selected and are prefix-free. For a Parikh type \((a,b)\) with \(a+b=n\), the number of length-\(n\) words of this type not extending any previously selected codeword is
\[
A_{a,b}=\binom{n}{a}
-\sum_{u\in P_{<n}}
  \binom{n-|u|}{a-A(u)},
\]
where a binomial coefficient is interpreted as zero outside its natural range. The blocked cylinders are disjoint because \(P_{<n}\) is prefix-free.

Let \(r_{a,b}\) be the coefficient of \(x^a y^b\) in \(R\). From
\[
\frac{1-F}{1-x-y}=R
\quad\Longleftrightarrow\quad
\frac1{1-x-y}=\frac{F}{1-x-y}+R,
\]
the coefficient identity at \((a,b)\) says
\[
\binom{n}{a}
=
\sum_{u\in P_{<n}}
  \binom{n-|u|}{a-A(u)}
+c_{a,b}+r_{a,b}.
\]
Indeed, codewords of length \(n\) contribute only when their type is exactly \((a,b)\). Hence \(A_{a,b}=c_{a,b}+r_{a,b}\ge c_{a,b}\). Choose any \(c_{a,b}\) distinct available words of this type. Choices of different types at length \(n\) are disjoint, and same-length distinct words cannot prefix one another. The enlarged set remains prefix-free. Induction through the largest desired length constructs \(P\) with the exact profile.

## Consequence for the weighted-prefix problem

For an original code with Parikh counts \(c_{a,b}\), its weighted length profile is
\[
M_n=\sum_{a+b=n}2^a c_{a,b}.
\]
A binary prefix code with the same weighted length profile exists exactly when one can find another finitely supported nonnegative integer profile \(d_{a,b}\) such that
\[
\sum_{a+b=n}2^a d_{a,b}=M_n\quad\text{for every }n,
\]
and
\[
\frac{1-\sum d_{a,b}x^a y^b}{1-x-y}
\]
has nonnegative integer coefficients.

Thus the task is not ordinary Kraft-McMillan: it is to redistribute each diagonal weighted count among Parikh types so that the bivariate residual is coefficientwise nonnegative. The ternary lift \(a\mapsto\{a_0,a_1\}\), \(b\mapsto b\) gives the same length counts \(M_n\); the remaining condition is precisely the symmetry/fiber-saturation needed for projection back to a binary prefix code.

## Relation to the high-B slot reduction

The polynomial \(E_0=(T_t-F_2)/(1-q)\) from [the high-B moment note](high-b-moment-family-agent26.md) is a one-variable slot distribution obtained after fixing the low-rank baseline. The bivariate criterion identifies the stronger object ultimately needed: a full nonnegative residual array \(R_{a,b}\). A nonnegative \(E_0\) is useful partial information, but does not by itself establish the existence of a profile \(d_{a,b}\) satisfying all diagonal constraints.
