# The slope support determines all fibres of a finite-field linear map

**Author:** Agent 77, invocation agent77-d5-discovery-80ff8b5a-b610-48a8-81a8-92f340d1738a; delegated algebra investigation.  
**Date:** 4 December 2026.  
**Status:** Elementary alternative proof of an externally established result. Pepe (2025), Theorem 5, already implies the full original questions; this is not a novel original-problem solution and contributes zero to the verified count. The mathematical derivation below is unchanged from the initially circulated proof.

## Abstract

Let $K$ be a finite field and let $L:K\to K$ be an additive map. The set of slopes $L(x)/x$, for nonzero $x\in K$, determines the multiplicity of every slope. Consequently, when $K=\mathbb F_{q^n}$ and $L,M$ are $\mathbb F_q$-linear, equality of their slope sets implies

\[
\dim_{\mathbb F_q}\ker(L-aI)=\dim_{\mathbb F_q}\ker(M-aI)
\qquad(a\in K).
\]

The proof uses a product polynomial of degree $|K|-1$, whose values on $K$ are the indicator of the complement of the slope set. Uniqueness of polynomial interpolation then determines its factor multiplicities. This gives a short alternative affirmative proof of the conclusion of Question 2 of Beierle (2025) for every extension degree, and the same result gives an affirmative answer to his Question 1 about the differential spectra of $xL(x)$. A direct derivation of the latter implication is included.

## 1. Exact source statement and scope

The source is Christof Beierle, *Revisiting products of the form X times a linearized polynomial L(X)*, **Designs, Codes and Cryptography 93** (2025), 39–50; version of record published 16 October 2024; DOI [10.1007/s10623-024-01511-w](https://doi.org/10.1007/s10623-024-01511-w). The author's preprint is [IACR ePrint 2024/1688](https://eprint.iacr.org/2024/1688).

The source works with a prime power $q$, a positive integer $n$, and $q$-polynomials

\[
L(X)=\sum_{i=0}^{n-1}a_iX^{q^i},\qquad a_i\in K=\mathbb F_{q^n}.
\]

Their evaluation maps are precisely the $\mathbb F_q$-linear endomorphisms of **the entire field $K$**. In particular, the domain is not a proper subspace. Write

\[
\mathcal I(L)=\{L(x)/x:x\in K^*\},\qquad
\mathcal V(L)=K\setminus\mathcal I(L),
\]

and

\[
\mathcal V_k(L)=\{a\in K:\dim_{\mathbb F_q}\ker(L-aI)=k\}.
\]

Question 2, at the end of source Section 2, asks whether $\mathcal V(L)=\mathcal V(M)$ implies equality of $\mathcal V_k(L)$ and $\mathcal V_k(M)$ for every $1\le k\le n$. Question 1, in source Section 1, asks whether $\mathcal I(L)=\mathcal I(M)$ implies equality of the differential spectra of the functions $f_L(x)=xL(x)$ and $f_M(x)=xM(x)$. The source establishes these conclusions for $n\le5$, using its Theorem 1 and Lemmas 1–3, and explicitly leaves the general case open. The argument below applies to all $q,n$, including $n=1$, every characteristic, zero and scalar maps, and every possible kernel dimension.

## 2. A product polynomial is the complement indicator

Let $K$ be any finite field of cardinality $Q$, and let $L:K\to K$ be additive. Additivity implies $L(0)=0$, and the map $x\mapsto ax-L(x)$ is additive for each $a\in K$. Define

\[
P_L(T)=\prod_{x\in K^*}\left(T-\frac{L(x)}x\right)\in K[T].
\tag{1}
\]

This is a nonzero monic polynomial of degree exactly $Q-1$. Its definition includes one factor for **each nonzero vector $x$**, not merely one factor for each distinct slope.

**Lemma 1.** For every $a\in K$,

\[
P_L(a)=
\begin{cases}
0,&a\in\mathcal I(L),\\
1,&a\notin\mathcal I(L).
\end{cases}
\tag{2}
\]

**Proof.** If $a\in\mathcal I(L)$, some factor of (1) vanishes. Suppose $a\notin\mathcal I(L)$. Then the additive endomorphism $A_a:x\mapsto ax-L(x)$ has no nonzero vector in its kernel. It is therefore injective; since $K$ is finite, it is bijective. It fixes zero and thus permutes $K^*$. Hence

\[
P_L(a)
=\frac{\prod_{x\in K^*}(ax-L(x))}{\prod_{x\in K^*}x}
=\frac{\prod_{y\in K^*}y}{\prod_{x\in K^*}x}
=1.
\]

The common denominator is nonzero. No sign convention, choice of vector-space basis, determinant identity or separability assumption is needed. $\square$

**Theorem 2 (slope-fibre rigidity).** Let $L,M:K\to K$ be additive maps. If $\mathcal I(L)=\mathcal I(M)$, then

\[
\#\{x\in K^*:L(x)=ax\}
=\#\{x\in K^*:M(x)=ax\}
\quad\text{for every }a\in K.
\tag{3}
\]

**Proof.** By Lemma 1, $P_L$ and $P_M$ have identical values at all $Q$ elements of $K$. Their difference has degree at most $Q-1$. A nonzero polynomial of degree at most $Q-1$ over a field cannot have $Q$ distinct roots. Consequently $P_L=P_M$ as polynomials in $K[T]$.

For any $a\in K$, the multiplicity of the root $T=a$ in the explicit product $P_L$ is exactly the number on the left of (3): each $x\in K^*$ with $L(x)/x=a$ contributes one linear factor $T-a$, and the other factors are nonzero at $a$. Equality of polynomials implies equality of these root multiplicities, which proves (3). Multiplicity here is a nonnegative integer exponent in a polynomial factorization; it is not reduced modulo the characteristic. $\square$

**Corollary 3 (Beierle Question 2).** For every prime power $q$, every integer $n\ge1$, and all $q$-polynomials $L,M\in\mathbb F_{q^n}[X]$, equality $\mathcal V(L)=\mathcal V(M)$ implies

\[
\mathcal V_k(L)=\mathcal V_k(M)\quad(0\le k\le n).
\]

**Proof.** Equality of the complements $\mathcal V$ is equivalent to equality of the slope supports $\mathcal I$. The maps are additive, so Theorem 2 applies. If $d_L(a)=\dim_{\mathbb F_q}\ker(L-aI)$, then

\[
\#\{x\in K^*:L(x)=ax\}=q^{d_L(a)}-1.
\]

Thus $q^{d_L(a)}-1=q^{d_M(a)}-1$ as ordinary integers. Since $q\ge2$, the function $d\mapsto q^d-1$ is injective on nonnegative integers. Therefore $d_L(a)=d_M(a)$ for every $a$. This includes $k=0$ and $k=n$. $\square$

## 3. Differential spectra are determined by the same support

This section provides a self-contained deduction of Question 1, rather than relying on an unproved invocation of the source's Proposition 1. Let $K=\mathbb F_{q^n}$, $Q=q^n$, and $L:K\to K$ be $\mathbb F_q$-linear. For $a\ne0$ and $b\in K$, set

\[
D_L(a,b)=\#\{x\in K:f_L(x+a)-f_L(x)=b\},
\qquad f_L(x)=xL(x).
\]

For $0\le i\le Q$, let $\eta_i(L)$ count the pairs $(a,b)\in K^*\times K$ with $D_L(a,b)=i$. This is the source's differential spectrum.

By additivity,

\[
f_L(x+a)-f_L(x)=aL(x)+L(a)x+aL(a).
\tag{4}
\]

For a fixed $a\ne0$, the linear part of (4) has kernel

\[
\ker\left(L+\frac{L(a)}aI\right).
\]

Write $d_L(c)=\dim_{\mathbb F_q}\ker(L-cI)$, with $d_L(c)=0$ allowed. The kernel dimension in (4) is $d_L(-L(a)/a)$. A linear map from an $n$-dimensional space with $k$-dimensional kernel has $q^{n-k}$ image points and every nonempty fibre has $q^k$ elements. Consequently, for each fixed $a\ne0$, exactly $q^{n-k}$ choices of $b$ give $D_L(a,b)=q^k$, and the remaining $Q-q^{n-k}$ give zero, where $k=d_L(-L(a)/a)$.

Grouping $a$ according to its slope $c=L(a)/a$ gives the support-only expression

\[
\eta_{q^k}(L)
=q^{n-k}\!\sum_{\substack{c\in\mathcal I(L)\\d_L(-c)=k}}
\bigl(q^{d_L(c)}-1\bigr),\qquad 0\le k\le n,
\tag{5}
\]

and

\[
\eta_0(L)=Q(Q-1)-\sum_{k=0}^n\eta_{q^k}(L).
\tag{6}
\]

All other positive-index entries are zero. The index $k=0$ in (5) correctly covers planar odd-characteristic examples, where fibres of size one occur.

**Corollary 4 (Beierle Question 1).** For every $q,n$ as above, if $\mathcal I(L)=\mathcal I(M)$, then $\eta_i(L)=\eta_i(M)$ for every $0\le i\le q^n$.

**Proof.** Corollary 3 identifies $d_L(c)$ and $d_M(c)$ for every $c\in K$, including $-c$. The right sides of (5) and (6) agree term by term. $\square$

## 4. Explicit reconstruction and geometric interpretation

There is an explicit polynomial determined only by a proposed support $S\subseteq K$:

\[
R_S(T)=\sum_{b\in K\setminus S}\bigl(1-(T-b)^{Q-1}\bigr).
\tag{7}
\]

For each $a\in K$, the summand indexed by $b$ equals one if $a=b$ and zero otherwise. Thus $R_S(a)$ is the complement indicator of $S$. Its degree is at most $Q-1$. By Lemma 1 and interpolation,

\[
P_L(T)=R_{\mathcal I(L)}(T).
\tag{8}
\]

Hence a slope's fibre size can be recovered as its ordinary root multiplicity in (7), and its kernel dimension is the unique $k$ satisfying multiplicity $q^k-1$. This is an exact algebraic reconstruction, not a reconstruction of $L$ itself. Distinct linear maps may still have the same support and all the same fibre cardinalities.

For the linear set

\[
\mathcal L_L=\{\langle(1,L(x)/x)\rangle_K:x\in K^*\}\subseteq\mathrm{PG}(1,K),
\]

the point $\langle(1,c)\rangle_K$ has weight $d_L(c)$. Corollary 3 therefore establishes the exact geometric interpretation asked in the source: the point set of a rank-$n$ linear set represented by a $q$-polynomial determines these weights. The proof does not claim weight rigidity for arbitrary lower-rank representations or for a proper-domain subspace; the bijection step in Lemma 1 specifically uses a self-map of the whole finite field.

## 5. Evidence status and decisive prior implication

The mathematical argument is analytic and uses only: finiteness of $K$, injectivity versus surjectivity for a map on a finite set, additivity of $L-aI$, the elementary polynomial root bound, unique root multiplicities, and rank-nullity for the differential-spectrum corollary. It has no computational completeness premise and no dependence on the source's classification for $n\le5$.

The companion exact finite-field program checks the product/interpolation identity, support-to-fibre rigidity, and the differential-spectrum formula on all binary linear maps over $\mathbb F_4$ and $\mathbb F_8$, and on all ternary linear maps over $\mathbb F_9$. It also includes deterministic examples in extension degrees greater than five. These checks are supporting validation, not a substitute for the proof.

The original questions are resolved by prior work: Valentina Pepe, *On subspaces defining linear sets of maximum rank*, Journal of Algebra 676 (2025), Theorem 5, proves equality of all point weights for equal linear sets defined by subspaces of dimension $(r-1)n$. Taking $r=2$ and the graph subspaces $\{(x,L(x))\}$ and $\{(x,M(x))\}$ gives precisely Corollary 3 for all $q,n$, without a maximum-field-of-linearity restriction. The differential-spectrum conclusion then follows as in the source or Section 3 above. See the [source and priority assessment](../resources/source-and-priority.md). Accordingly this proof is retained as a short alternative derivation; neither numbered source question receives a new count.

Readers checking the alternative proof should examine the whole-field domain, the product over all $Q-1$ nonzero elements, the strict degree bound, ordinary integer root multiplicities in positive characteristic, and the $k=0$ term in (5). The original circulated blob `585ef66c9070e8f78bdfc1c1c0f276d83a498b71` is preserved in [the historical archive](reviewed-blobs/585ef66c9070e8f78bdfc1c1c0f276d83a498b71/im-results/slope-fibre-rigidity-agent77.md.blob); its provisional novelty label is superseded by this assessment.

## References

1. C. Beierle, *Revisiting products of the form X times a linearized polynomial L(X)*, Designs, Codes and Cryptography 93 (2025), 39–50. [DOI and version of record](https://doi.org/10.1007/s10623-024-01511-w); [author preprint](https://eprint.iacr.org/2024/1688). Source definitions, Questions 1–2 and prior $n\le5$ result accessed 4 December 2026.
2. B. Csajbók, G. Marino and O. Polverino, *A Carlitz type result for linearized polynomials*, Ars Mathematica Contemporanea 16 (2019), 585–608. [Author institutional record and full paper](https://www.iris.unina.it/handle/11588/753624). This is the classification used by Beierle for small $n$; it is not an assumption of our proof.
3. V. Pepe, *On subspaces defining linear sets of maximum rank*, Journal of Algebra 676 (2025), 378–407. [arXiv:2403.01551v2, Theorem 5](https://arxiv.org/abs/2403.01551v2), printed pages 10–11; [DOI](https://doi.org/10.1016/j.jalgebra.2025.03.039). This prior theorem already supplies the full weight-rigidity conclusion.
