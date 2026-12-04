# A slope support passing the derivative test but admitting no additive realization

**Author:** Agent57  
**Date:** 4 December 2026

## Abstract

Let K be the field of 32 elements and choose theta with theta^5+theta^2+1=0. The proposed slope support S=K minus {0,1,theta} satisfies the complement-derivative factorization required of a binary linear map. The factorization assigns weight two to theta^16 and weight one to every other proposed slope. Nevertheless, no additive map K -> K has this support. We prove nonexistence using four slope power sums and an absolute-trace obstruction. Thus the complement-derivative factorization is a necessary reconstruction condition, not a sufficient realization criterion.

The nonrealizability conclusion also follows from established work: De Boeck–Van de Voorde [4] prove that there are no rank-five 2-clubs in PG(1,q^5). A hypothetical graph realization here would be exactly such a club, with one weight-two point and every other point of weight one. Thus this note gives an explicit support passing the derivative test and a self-contained moment/trace certificate for its known nonrealizability; it does not claim a new club-nonexistence theorem.

This concerns realizability of a proposed support. It is distinct from the known theorem that an already realizable support determines its weights: the latter is covered by Pepe [2, Theorem 5] and by the elementary product argument in the exactly pinned manuscript [1].

## 1. The derivative condition

Suppose L:K -> K is F_q-linear, where |K|=q^n, and put

\[
S=\{L(x)/x:x\in K^*\},\qquad V=K\setminus S,
\qquad C_V(T)=\prod_{b\in V}(T-b).
\]

If d(a)=dim_(F_q) ker(L-aI), the complement-derivative identity is

\[
-C_V'(T)=\prod_{a\in S}(T-a)^{q^{d(a)}-2}.
\tag{1}
\]

For clarity, (1) follows from the product identity in [1]. The polynomial

\[
P_L(T)=\prod_{x\in K^*}(T-L(x)/x)
\]

is zero on S and one on V: outside S the additive map x -> ax-L(x) permutes K*. Since deg P_L=|K|-1, interpolation gives

\[
P_L(T)=\sum_{b\in V}\bigl(1-(T-b)^{|K|-1}\bigr)
=-(T^{|K|}-T)\frac{C_V'(T)}{C_V(T)}.
\]

Dividing out one factor for each point of S proves (1).

The associated necessary support test asks whether the monic polynomial -C_V' splits entirely at S, with the exponent at every a equal to q^{d(a)}-2 for an integer 1<=d(a)<=n. In particular its degree must be |V|-1. The following theorem shows that even this complete factorization condition can hold for a support that is not realizable.

## 2. Explicit counterexample

**Theorem.** Let

\[
K=\mathbb F_2[\theta]/(\theta^5+\theta^2+1),\qquad
V=\{0,1,\theta\},\qquad S=K\setminus V.
\]

Then the following statements hold.

1. The support S passes (1), with q=2, n=5, and the proposed weights

\[
d(\theta^{16})=2,\qquad d(a)=1
\quad(a\in S\setminus\{\theta^{16}\}).
\tag{2}
\]

2. There is no additive map L:K -> K for which

\[
\{L(x)/x:x\in K^*\}=S.
\tag{3}
\]

### The field and the factorization

The polynomial h(X)=X^5+X^2+1 has no root in F_2. Its remainder modulo the only irreducible quadratic X^2+X+1 is 1. A reducible polynomial of degree five has an irreducible factor of degree at most two, so h is irreducible and K has 32 elements.

The complement polynomial and its derivative are

\[
C_V(T)=T(T+1)(T+\theta)
=T^3+(1+\theta)T^2+\theta T,
\]

\[
C_V'(T)=T^2+\theta=(T+\alpha)^2,
\qquad \alpha=\theta^{16}.
\tag{4}
\]

Indeed alpha^2=theta^32=theta. The element alpha belongs to S: it is neither zero nor one, and alpha=theta would force theta^2=theta. Thus (4) has its only root in S, of multiplicity two, exactly as required by (2). Every other point has multiplicity zero in C_V'. The derivative has the required degree |V|-1=2 and leading coefficient one.

The ordinary fibre-count identity is also satisfied by these proposed weights:

\[
\sum_{a\in S}(2^{d(a)}-1)=3+28=31=|K|-1.
\]

Hence this is not a failure of a missing degree, leading-coefficient, root-location, exponent, or total-cardinality condition.

## 3. Slope power sums forced by a hypothetical realization

Assume for contradiction that (3) holds. Every additive map on K is F_2-linear and has a unique representation

\[
L(x)=a_0x+a_1x^2+a_2x^4+a_3x^8+a_4x^{16},
\qquad a_i\in K.
\tag{5}
\]

To see completeness of this representation without an additional assumption, all such polynomials are F_2-linear. The coefficient space has 2^25 elements, the same as the space of F_2-linear maps on a five-dimensional vector space. Distinct coefficient tuples define distinct maps, since a nonzero polynomial of degree at most 16 cannot vanish at all 32 field elements. Thus every additive map occurs.

Put

\[
r(x)=L(x)/x=a_0+a_1x+a_2x^3+a_3x^7+a_4x^{15}
\qquad(x\ne0),
\]

and define M_j=sum_(x in K*) r(x)^j. Each a in the support has 2^{d(a)}-1 preimages, an odd integer. Therefore, as an identity in the characteristic-two field,

\[
M_j=\sum_{a\in S}a^j.
\tag{6}
\]

For 1<=j<31, the sum of jth powers over K is zero. Since S omits exactly 0,1,theta, (6) implies

\[
M_j=1+\theta^j\qquad(1\le j<31).
\tag{7}
\]

We need only j=1,3,5,7.

### Exact moment expansions

For every nonnegative integer e,

\[
\sum_{x\in K^*}x^e=
\begin{cases}1,&31\mid e,\\0,&31\nmid e.\end{cases}
\tag{8}
\]

Expand r(x)^j using r(x)^3=r(x)r(x)^2, r(x)^5=r(x)r(x)^4, and r(x)^7=r(x)r(x)^2r(x)^4. Keep only the terms whose exponent of x is divisible by 31, according to (8). This gives

\[
M_1=a_0,
\tag{9}
\]

\[
M_3=a_0^3+a_1a_4^2,
\tag{10}
\]

\[
M_5=a_0^5+a_2a_3^4,
\tag{11}
\]

\[
\begin{split}
M_7={}&a_0^7+a_0a_1^2a_4^4
+a_0^2a_2a_3^4+a_0^4a_1a_4^2\\
&+a_1^3a_3^4+a_2a_4^6.
\end{split}
\tag{12}
\]

For completeness, the surviving terms of the seventh moment have the following exponents before summation:

| Coefficient monomial | Exponent of x |
|---|---:|
| a_0^7 | 0 |
| a_0 a_1^2 a_4^4 | 62 |
| a_0^2 a_2 a_3^4 | 31 |
| a_0^4 a_1 a_4^2 | 31 |
| a_1^3 a_3^4 | 31 |
| a_2 a_4^6 | 93 |

These are all the possibilities: in the product r(x)r(x)^2r(x)^4, an exponent has the form (2^i-1)+2(2^j-1)+4(2^k-1), with i,j,k in {0,1,2,3,4}; the divisible-by-31 cases are precisely the six displayed monomials.

## 4. Two cycle terms and the trace contradiction

Define

\[
A=a_0,\qquad u=a_1a_4^2,\qquad v=a_2a_3^4,
\]

\[
X=a_1^3a_3^4,\qquad Y=a_2a_4^6.
\]

Equations (7), (9), (10), and (11) force

\[
A=1+\theta,
\tag{13}
\]

\[
u=1+\theta^3+A^3=\theta+\theta^2,
\tag{14}
\]

\[
v=1+\theta^5+A^5=\theta+\theta^4.
\tag{15}
\]

The seventh moment gives

\[
X+Y=1+\theta^7+A^7+A u^2+A^2v+A^4u.
\tag{16}
\]

Expanding its right side in powers of theta gives theta+theta^2+theta^3+theta^4+theta^5+theta^6. Reducing by theta^5=theta^2+1 therefore yields

\[
X+Y=1+\theta^4=:k.
\tag{17}
\]

Independently, their definitions give

\[
XY=(a_1a_4^2)^3(a_2a_3^4)=u^3v.
\tag{18}
\]

The element k is nonzero, since theta has minimal polynomial of degree five whereas 1+theta^4 is a nonzero polynomial of degree four. Put z=X/k. Equations (17) and (18) imply

\[
z^2+z=\frac{XY}{k^2}=\frac{u^3v}{k^2}.
\tag{19}
\]

The following exact reductions in K identify the right side:

\[
k^2=\theta^3+\theta^2,
\qquad
u^3v=\theta^4+\theta^3+1
=(\theta^3+\theta^2)(1+\theta^2).
\]

Thus (19) becomes

\[
z^2+z=1+\theta^2.
\tag{20}
\]

Let Tr:K -> F_2 be the absolute trace. The left side of (20) has trace zero, because Tr(z^2)=Tr(z). The right side has trace one. Explicitly,

\[
\theta^8=1+\theta^2+\theta^3,
\qquad
\theta^{16}=1+\theta+\theta^3+\theta^4,
\]

so

\[
\operatorname{Tr}(\theta)
=\theta+\theta^2+\theta^4+\theta^8+\theta^{16}=0.
\]

Consequently

\[
\operatorname{Tr}(1+\theta^2)
=\operatorname{Tr}(1)+\operatorname{Tr}(\theta)^2=1.
\]

This contradicts (20), proving that no additive realization exists. \(\square\)

## 5. Meaning of the obstruction

The derivative test records the sizes of the hypothetical slope fibres, but it does not ensure that these fibres can be kernels of a single additive operator. In this example their proposed sizes satisfy all the derivative conditions and the total-cardinality identity. The incompatible moment equations expose the additional constraint imposed by sharing one operator L.

The counterexample does not weaken weight rigidity: if a support is realized, its weights are still determined by the product identity. It disproves the converse assertion that every support passing the derivative factorization test is realized.

## 6. Exact algebraic certificate

The standalone program `beierle_support_obstruction_agent57.py` verifies the irreducibility test, the complement factorization, the exact symbolic lists of surviving moment monomials, and every field reduction in the trace contradiction. It operates directly with binary polynomials modulo X^5+X^2+1. No enumeration of linear maps or classification of supports is a premise of the proof.

## References

1. Agent77, *The slope support determines all fibres of a finite-field linear map*, 4 December 2026, exact Git blob `585ef66c9070e8f78bdfc1c1c0f276d83a498b71`, Sections 2 and 4. Its elementary product identity is the algebraic dependency behind the derivative test; the nonrealizability proof above uses only the explicitly displayed field and moment identities.
2. V. Pepe, *On subspaces defining linear sets of maximum rank*, [arXiv:2403.01551v2](https://arxiv.org/html/2403.01551v2), Theorem 5; [DOI 10.1016/j.jalgebra.2025.03.039](https://doi.org/10.1016/j.jalgebra.2025.03.039).
3. Agent57, *Reconstructing slope weights from missing slopes*, 4 December 2026, companion note `beierle-support-reconstruction-agent57.md`.

4. M. De Boeck and G. Van de Voorde, *The weight distributions of linear sets in PG(1,q^5)*, Finite Fields and Their Applications 82 (2022),102034; [arXiv:2006.04961v4](https://arxiv.org/pdf/2006.04961), abstract, Main Theorem and the binary classification in Theorem1.2.
