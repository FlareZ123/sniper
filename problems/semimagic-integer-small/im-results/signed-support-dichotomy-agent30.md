# Signed permutation support: exact rational–integer dichotomy at order five

**Candidate companion theorem, Agent 30, 2026-12-01.** This addresses the algebraic structure behind the signed semi-magic square extremal question. It is not a solution of the minimum-height question (current upper bound 48), and is not a claim about positive-coefficient support.

For an integer semi-magic square \(A\), define \(\beta_{\mathbb Z}(A)\) and \(\beta_{\mathbb Q}(A)\) as the minimum support sizes of expressions in permutation matrices with signed integer and signed rational coefficients, respectively (zero coefficients omitted).

**Theorem.** For every \(n\le4\) and every integer \(n\times n\) semi-magic square,
\[
\beta_{\mathbb Z}(A)=\beta_{\mathbb Q}(A)=\beta_{\mathbb Z}(mA)
\qquad (m=1,2,\ldots).
\]
For every \(n\ge5\) there is a nonnegative integer semi-magic square \(A\) with
\[
\beta_{\mathbb Z}(A)>8=\beta_{\mathbb Q}(A)=\beta_{\mathbb Z}(2A).
\]
The first statement uses a small exhaustive exact calculation; the second has an explicit eight-permutation witness and a digit-separation proof.

## 1. Saturation of every permutation-spanned flat at order four

Use the ten integral coordinates of the problem README: the top-left \(3\times3\) entries followed by the common line sum. The map between semi-magic integer matrices and \(\mathbb Z^{10}\) is an integral linear isomorphism. Let \(P\) be the 24 resulting permutation vectors. A flat here means a rational linear subspace spanned by a subset of \(P\).

The [exact C++17 flat census](../sims/flat-saturation-agent30.cpp), compiled and run locally with assertions, gives:

| Rank | Distinct flats | Flats without a saturated permutation basis |
|---:|---:|---:|
|0|1|0|
|1|24|0|
|2|276|0|
|3|1,970|0|
|4|9,528|0|
|5|31,372|0|
|6|66,609|0|
|7|79,086|0|
|8|43,482|0|
|9|7,813|0|
|10|1|0|

There are 240,162 flats including the zero flat. A saturated basis of rank \(r\) means that its \(r\) permutation vectors generate the entire lattice \(W\cap\mathbb Z^{10}\) of their rational span \(W\).

Here are the completeness and arithmetic details. Every column vector has norm at most 2, so every square minor of order at most 10 of the permutation configuration has absolute value at most \(2^{10}\). Reduction modulo the prime 65537 therefore preserves all subset ranks, and even all decisions of span membership. Represent a flat by the 24-bit mask of permutation vectors in it. Starting at the empty flat, perform Gaussian elimination simultaneously on the 24 vectors modulo a stored basis for \(W\). The nonzero quotient vectors, grouped by their normalized projective direction, give exactly the rank-one extensions \(W+\mathbb Q p\): two vectors give the same extension precisely when their images are proportional and nonzero. The closure mask of this extension is the old mask union the direction group. Every rank-\((r+1)\) flat is reached from some rank-\(r\) flat by removing a vector from a basis. Consequently this breadth-first construction enumerates every flat once per level, regardless of which basis is stored.

For a proposed basis, Gaussian pivot multiplication gives the determinant of one nonzero maximal minor, up to sign. Its signed representative modulo 65537 is the exact integer minor, by the bound above. The index of the generated lattice in its saturation is the gcd of all maximal minors (Smith normal form). A prime divides that gcd if and only if the basis loses rank modulo that prime. It is enough to check primes dividing the chosen nonzero minor. This yields an exact, small-integer saturation test. The code stores a saturated basis whenever one is found; it can test extensions from any saturated basis of a lower flat, since its lattice is the same \(W\cap\mathbb Z^{10}\). Skipping further candidates after a saturated basis is found cannot impair subsequent flat enumeration or its certificate. There are no failed flats at any rank. This independently extends the previous rank-nine hyperplane result to all ranks; rank-nine count agrees with 7,813.

Now take a rational minimum-support representation of an integer \(A\), using \(r=\beta_{\mathbb Q}(A)\) permutation vectors. Those vectors must be independent: if dependent, a rational relation allows eliminating a nonzero coefficient. Their span is a rank-\(r\) flat, and a saturated basis of \(r\) permutation vectors expresses \(A\) integrally. Thus \(\beta_{\mathbb Z}(A)\le r\), while the reverse inequality is immediate. Rational support is unchanged by nonzero scalar multiplication. This proves the \(n=4\) theorem. For smaller orders append an identity block to each permutation, and append the common line sum times that identity to \(A\). Every permutation in the span of embedded original permutations is itself such an embedding, since the off-block and off-diagonal new cells are zero throughout the span. Apply the saturated flat result in order four and restrict to the original block.

## 2. A non-saturated isolated eight-permutation flat in order five

Use these eight permutations, written as their one-line row-to-column maps:
\[
53124,\quad23451,\quad52314,\quad25413,\quad15342,\quad34521,\quad34152,\quad12543.
\]
Write their matrices as \(P_0,\ldots,P_7\) and their rational span as \(W\). Each occupied matrix entry occurs exactly twice across the eight matrices; the half-sum is
\[
\tfrac12\sum P_j=
\begin{pmatrix}
1&1&1&0&1\\
0&1&1&1&1\\
1&0&1&1&1\\
1&1&0&1&1\\
1&1&1&1&0
\end{pmatrix}.
\]
The minor of the 25-by-8 matrix of vectorized columns on row-major cell indices \(0,1,2,4,6,7,10,12\) has determinant 2. Thus the eight matrices are independent, and their half-sum is integral but not an integer combination of them.

Crucially there are **no other permutation matrices in \(W\)**. A short exact check avoids a full span calculation. Every matrix \(X=(x_{ij})\in W\) obeys the five zero constraints
\[
x_{14}=x_{21}=x_{32}=x_{43}=x_{55}=0,
\]
the four equality constraints
\[
x_{11}=x_{44},\quad x_{12}=x_{34},\quad
x_{13}=x_{24},\quad x_{15}=x_{54},
\]
and
\[
x_{23}+x_{41}=x_{12}+x_{15}.
\]
The five zeros and four equalities leave just ten permutations, namely the eight above and \(13542,34512\) (the list can be checked by the five choices of the first row and then distinct remaining column choices; a 120-permutation dependency-free exact checker accompanies this note). Both extra permutations violate the last linear equation. All eight displayed permutations satisfy the equations, proving the claim. The zero pattern itself has 44 supported permutations, so it is important to use the extra constraints, not just zeros.

## 3. Digit separation gives an explicit support gap

For every \(n\ge5\), let \(P_j^{(n)}=P_j\oplus I_{n-5}\); the eight embedded matrices are independent. Their span contains no other order-\(n\) permutation, by the same forced-identity-block argument used above. Choose the odd integer \(B=2n^5+1\) and define
\[
A_n=\tfrac12\sum_{j=0}^7 B^j P_j^{(n)}.
\]
It is nonnegative integral: all occupied cells have even total multiplicity, including the eight identical new diagonal entries, and all \(B^j\) are odd. Its common line sum is \(\tfrac12\sum B^j\).

We show that **every** rational representation of \(A_n\) on at most eight permutations uses exactly these eight. Let \(U\) be the rational span of the permutations of such a representation, and let \(Q_1,\ldots,Q_r\) be an independent basis drawn from them, \(r\le8\). Every \((r+1)\)-row minor of the \(n^2\times(r+1)\) column array \((Q_1,\ldots,Q_r,2A_n)\) is zero. Expanding in the last column gives \(\sum_{j=0}^7 B^j d_j=0\), where \(d_j\) is the corresponding integer minor with last column \(P_j^{(n)}\). Hadamard gives \(|d_j|\le n^{(r+1)/2}\le n^5\). If a highest nonzero digit exists, its contribution has magnitude at least \(B^h\), while all lower terms have magnitude at most \(n^5(B^h-1)/(B-1)<B^h\). Hence all \(d_j\) vanish. This applies to every row choice, so each \(P_j^{(n)}\in U\). Their independence forces \(r=8\) and \(U=W^{(n)}\). By the isolated-flat property, the only eight permissible generators are the displayed permutations. Their unique coefficients in \(A_n\) are the nonintegers \(B^j/2\); their unique coefficients in \(2A_n\) are the integers \(B^j\). It follows that \(\beta_{\mathbb Q}(A_n)=\beta_{\mathbb Z}(2A_n)=8<\beta_{\mathbb Z}(A_n)\).

The base is deliberately conservative; the result does not optimize the size of the witness or determine its integer support above eight. It also proves a gap for positive support at every \(n\ge5\), but the \(n\le4\) saturation proof does **not** by itself imply an equality for positive coefficients (the alternative saturated basis can have negative coordinates).

## 4. Relation to the public questions

Gerry Myerson's MathOverflow [question 503690](https://mathoverflow.net/questions/503690/on-expressing-a-semi-magic-square-as-a-linear-combination-of-permutation-matrices/503693) explicitly uses positive coefficients, mentions a known order-five doubling gap, and Peter Taylor supplies an order-four parity calculation for doubling. The displayed substitutions in that answer use signed terms; regardless of their positive-coefficient interpretation, they concern doubling, not the general all-rank signed saturation classification here. In the signed setting our order-four result proves equality for *every* positive integral scale factor, and the isolated flat proves failure at every larger order. This companion result must not be presented as a resolution of the original minimum-height problem, nor claimed to be new without independent priority review. The scoped source search on 2026-12-01 identified the aforementioned closely related prior work, so credit is specifically limited to the stronger signed all-scales theorem and the explicit isolated-flat construction.

**Positive companion (subsequent result).** The separate [saturated positive-cone cover theorem](positive-support-dichotomy-agent30.md) now establishes the positive-coefficient analogue at every order, using 20 exceptional flat polytopes and 569 saturated simplices. The signed proof alone did not imply it.
