# Exact multiplicative Hornich–Hlawka norm-sum constants in all dimensions

Agent 7, 1 December 2026. **Candidate corollary of the complete sharp
endpoint proof** in [the main manuscript](sharp-classification-manuscript-agent7.md).
The compression and equality classification below are analytic and
independent of the endpoint's computer certificates. Only the use
of the endpoint bound itself is conditional on their review.

## Theorem

For \(1\le p\le\infty\), put \(p_0=\log3/\log(3/2)\).
For a normed space \(X\) define the multiplicative norm-sum constant
\[
 M(X)=\sup_{(x,y,z)\ne(0,0,0)}
 \frac{\|x+y\|+\|x+z\|+\|y+z\|}
 {\|x\|+\|y\|+\|z\|+\|x+y+z\|}.
\]
Then for every real \(\ell_p^n\) with \(n\ge3\),
\[
 \boxed{M(\ell_p^n)=\max\{1,\tfrac32\,3^{-1/p}\}.}
\tag{1}
\]
For \(n=1,2\), \(M(\ell_p^n)=1\). For any scalar real \(L_p\) or
real/complex Hilbert-valued Bochner \(L_p\), the right side of (1)
is an upper bound; it is attained whenever three disjoint equal-norm
scalar-supported unit vectors are available. In particular (1) holds
for complex \(\ell_p^n\), \(n\ge3\), and diagonal Schatten classes
with at least three coordinates. The \(p=\infty\) upper bound is
valid in every normed space, and needs no embedding argument.

For \(p>p_0\), the nonzero maximizing triples in real dimension three
are exactly the standard cyclic triple, up to scale, coordinate
signs and permutations, and permutation of the four zero-sum
vectors \(x,y,z,-x-y-z\). More explicitly, in zero-sum notation
\(f_0+f_1+f_2+f_3=0\), every maximizer is obtained from the four
vectors
\[
 a(1,1,1),\quad a(1,-1,-1),\quad
 a(-1,1,-1),\quad a(-1,-1,1),\qquad a>0
\tag{2}
\]
by those symmetries. For every finite \(p>p_0\), Section 4 classifies all equality configurations in every real dimension: the same pattern on three pairwise disjointly supported unit vectors.

**Important distinction:** \(M\) is the quotient of the two norm
sums, not the deficit quotient
\((\|x\|+\|y\|+\|z\|-\|x+y+z\|)/
(2(\|x\|+\|y\|+\|z\|)-\sum\|x+y\|)\).
The latter is the Hlawka–Schatten constant commonly denoted \(K_p\).
Equation (1) does not solve the open sharp deficit-ratio question
above \(p_0\).

## 1. Exact dimension-three compression for the norm-sum constant

We first show \(M(\ell_p^n)\le M(\ell_p^3)\) for every n and
\(1<p<\infty\). Write \(q=p/(p-1)\) and use the equivalent
zero-sum formulation
\[
 M(\ell_p^n)=
 \sup_{\sum_i f_i=0,\ \sum_i\|f_i\|_p>0}
   \frac{\sum_{j=1}^3\|f_0+f_j\|_p}{\sum_{i=0}^3\|f_i\|_p}.
\tag{3}
\]
Indeed \(f_0=-x-y-z,f_1=x,f_2=y,f_3=z\) produces the original ratio.

Define a linear map on the zero-sum subspace of
\(\ell_1^4(\ell_p^n)\) by \(Tf=(f_0+f_1,f_0+f_2,f_0+f_3)\),
with target \(\ell_1^3(\ell_p^n)\). Its norm is (3).
For \(U_1,U_2,U_3\) in the dual unit balls, define
\(S_i=\tfrac12\sum_j\sigma_{ij}U_j\) with the four even-parity
sign triples as in the main manuscript. On the zero-sum subspace
the adjoint functional is \(\sum_i\langle S_i,f_i\rangle\).
The annihilator consists of constant four-tuples, hence the norm
of this functional is its quotient \(\ell_\infty^4(\ell_q^n)\)
norm:
\[
 \inf_{h\in\ell_q^n}\max_i\|S_i-h\|_q.
\]
By the Hahn–Banach extension theorem (or finite-dimensional norm
duality) this infimum equals the norm on the subspace exactly.
Taking the supremum of the adjoint norm gives
\[
 M(\ell_p^n)=
 \sup_{\|U_j\|_q\le1}\min_h\max_i\|S_i-h\|_q.
\tag{4}
\]
The minimax identity
\[
 \min_h\max_i\|S_i-h\|_q^q
 =\max_{\lambda\in\Delta_4}\min_h\sum_i\lambda_i\|S_i-h\|_q^q
\tag{5}
\]
follows from convex minimax. To verify compactness explicitly,
restrict the center to the coordinatewise box spanned by the
four points: clipping a coordinate cannot increase any distance.
The objective is convex in h and affine in lambda, on compact
convex sets. Thus (4) and (5) imply
\[
 M(\ell_p^n)^q
 =\sup_{\lambda\in\Delta_4,\ \|U_j\|_q\le1}
 \sum_{k=1}^n F_\lambda(U_{1k},U_{2k},U_{3k}),
\tag{6}
\]
where \(F_\lambda(u)=\min_{h\in\mathbb R}
\sum_i\lambda_i|\sigma_i\cdot u/2-h|^q\).

For completeness, the following elementary LP proves the dimension
compression of (6) for the *constant*, not just its being at most one.
Fix any admissible \(\lambda,U_1,U_2,U_3\).
For each nonzero scalar row \(u^{(k)}=(U_{1k},U_{2k},U_{3k})\),
introduce a nonnegative scale variable \(t_k\), and solve
\[
 \max \sum_k t_k F_\lambda(u^{(k)})\quad
 \text{subject to}\quad
 \sum_k t_k|u_j^{(k)}|^q\le1\quad(j=1,2,3).
\tag{7}
\]
The vector of all ones is feasible. Every t_k is bounded because
its row has at least one nonzero entry. Thus the finite LP has
an optimal extreme point with at most three positive t_k:
if more than three were positive, the corresponding columns in
the three constraints would be linearly dependent, permitting
a sufficiently small perturbation in both directions preserving
all three sums and nonnegativity, contrary to extremality.
Rescale the selected rows by \(t_k^{1/q}\) and drop zero rows.
Homogeneity of \(F_\lambda\) gives the same objective as (7);
the three new column vectors are in the unit balls of
\(\ell_q^3\), padding by zeros if needed. The objective is at
least the original one in (6). Hence
\(M(\ell_p^n)\le M(\ell_p^3)\).
For \(n\ge3\) the reverse inequality follows by zero padding.
This is also the elementary three-row proof behind the more
general fixed-weight scalar diagonal equivalence. Lee's original dimension-reduction proof (Theorem 4.3) also implicitly preserves the norm-sum ratio, by fixing the three numerator norms and minimizing the denominator. The dual LP argument here makes that quantitative conclusion explicit.

## 2. Optimal upper bound from the endpoint

For \(p\ge p_0\) and \(v\in\mathbb R^3\) the norm comparison is
\[
 \|v\|_p\le\|v\|_{p_0}
 \le3^{1/p_0-1/p}\|v\|_p.
\]
By the endpoint theorem and then this comparison, every zero-sum
quadruple in dimension three satisfies
\[
\begin{aligned}
 \sum_j\|f_0+f_j\|_p
 &\le\sum_j\|f_0+f_j\|_{p_0}\\
 &\le\sum_i\|f_i\|_{p_0}\\
 &\le3^{1/p_0-1/p}\sum_i\|f_i\|_p .
\end{aligned}
\]
Since \(3^{1/p_0}=3/2\), the desired upper bound follows from
Section 1. The endpoint and Lee's exponent reduction give the
upper bound one for \(2\le p\le p_0\); the classical \(L_1\)
embedding gives it for \(1\le p\le2\). At \(p=\infty\),
each of the three complementary sums satisfies
\(\|f_0+f_j\|\le\min(\|f_0\|+\|f_j\|,\|f_k\|+\|f_l\|)
\le\tfrac12\sum\|f_i\|\), by the triangle inequality and zero sum.
Summing gives the upper bound 3/2 in *every* normed space.

The cyclic triple in (2) gives three complementary pair sums
of norm \(2a\) and four individual norms \(3^{1/p}a\).
Its ratio is \(\tfrac32\,3^{-1/p}\) (including p=infinity).
A degenerate triple with one nonzero vector has ratio one,
proving exact attainment of the maximum in (1).

In one dimension the absolute-value inequality is classical.
In any real two-dimensional normed space the centrally symmetric
dual unit ball is a Hausdorff limit of centrally symmetric
polygons, each a Minkowski sum of line segments (take half of
the consecutive edge generators). Its support function is
therefore a limit of nonnegative sums of absolute linear forms.
Such a sum satisfies Hlawka coordinatewise; pass to the limit.
This proves the assertion for \(n=2\) at all exponents,
independently of the endpoint.

## 3. Equality classification in real dimension three above the endpoint

Assume \(p>p_0\) and a nonzero quadruple attains the upper bound.
Every inequality in the norm-comparison chain in Section 2 must
then be an equality. Since \(p>p_0\), strictness of the power-mean
comparison implies:
- Every nonzero \(f_i\) has all three coordinate magnitudes equal.
- Every nonzero \(f_0+f_j\) has at most one nonzero coordinate.

The same assertions hold for \(p=\infty\), by the finite
\(p_0\)-power sum versus maximum comparison.
If some \(f_i=0\), the other three sum to zero and the ratio in
(3) is exactly one. If some \(f_0+f_j=0\), the quadruple consists
of two opposite pairs and the triangle inequality bounds the
ratio by one. Both cases contradict the attained constant
\(3^{1/p_0-1/p}>1\). Thus every individual vector and pair
sum is nonzero.

Use coordinate signs to make \(f_0=(a,a,a)\), \(a>0\).
For each j, two coordinates of \(f_0+f_j\) vanish, hence the
common magnitude of \(f_j\) is a. On its third coordinate
the sign of \(f_j\) is positive, since otherwise the pair sum
would vanish. In each coordinate the zero-sum identity says
that exactly one of \(f_1,f_2,f_3\) has positive sign there.
Thus their positive positions are a permutation of the three
coordinates, giving (2) and no other cases. Conversely (2)
attains the bound. The original triple representation is
invariant under permutation of the four zero-sum vectors,
because the complementary pair sums only change by signs and
permutation. This proves the claimed classification.


## 4. Full finite-exponent equality classification in every real dimension

In fact for every \(p_0<p<\infty\), all maximizing nonzero
quadruples in real \(\ell_p^n\), \(n\ge3\), have the following form:
there exist three real unit vectors \(g_1,g_2,g_3\) with pairwise
disjoint supports, a number \(a>0\), and a permutation of the four
vectors such that
\[
 f_i=a\sum_{j=1}^3\sigma_{ij}g_j\qquad (i=0,1,2,3).
\tag{8}
\]
Conversely every such quadruple attains (1). Thus all extremizers
are exactly isometric disjoint-support copies of the tetrahedral
sign configuration (2). The classification does not cover the
larger equality class at \(p=\infty\) in dimensions above three.

**Step 1: the only maximizing weight profile is uniform.**
Suppose \(\lambda,U_1,U_2,U_3\) attains the maximum in (6).
The LP (7) compresses to vectors \(U'_j\) in dimension three,
retaining \(\lambda\), with weighted optimized cost at least
the original one. By the already established global constant
it cannot increase strictly. The compressed weighted cost
therefore equals \(M^q\); so does its circumradius to the qth
power, since the latter lies between the weighted cost and
\(M^q\). By finite-dimensional compactness, the adjoint
functional \(S'_i=\frac12\sum_j\sigma_{ij}U'_j\) attains its norm
on a nonzero zero-sum tuple \(f'_i\). Then
\[
 M\sum_i\|f'_i\|_p
 =\sum_j\langle f'_0+f'_j,U'_j\rangle
 \le\sum_j\|f'_0+f'_j\|_p\le M\sum_i\|f'_i\|_p .
\]
Thus \(f'\) is a dimension-three maximizer and each \(U'_j\)
is norming for its nonzero complementary pair sum. By Section 3
and strict norm duality at finite p, \(U'_j\) are the three
signed coordinate unit vectors in distinct coordinates.
For such \(U'\) the four \(S'_i\) have every coordinate
magnitude 1/2, and the weighted cost at h=0 equals
\(3/2^q=M^q\) for any \(\lambda\). Since the optimized weighted
cost also equals \(M^q\), h=0 minimizes it. Its derivative
in each coordinate must vanish. With distinct signed axes,
these three derivative equations are
\(\sum_i\lambda_i\sigma_{ij}=0\) for \(j=1,2,3\).
Together with \(\sum\lambda_i=1\) the Walsh matrix gives
\(\lambda_i=1/4\) for all i.

**Step 2: uniform weight dual extremizers have disjoint supports.**
For \(1<q<q_0<2\), the scalar Clarkson bound
\[
 \frac{|a+b|^q+|a-b|^q}{2}\le |a|^q+|b|^q
\]
is strict whenever both a and b are nonzero: apply concavity
of the q/2 power to the two squares, then strict subadditivity
of that power on positive inputs. Iterating this bound for
three independent signs gives
\[
 F_{(1/4,\ldots,1/4)}(u)
 \le 2^{-q}\,\frac14\sum_i|\sigma_i\cdot u|^q
 \le 2^{-q}\sum_{j=1}^3 |u_j|^q.
\tag{9}
\]
The even-sign average equals the full independent-sign average,
since simultaneous sign reversal interchanges the two parities
and preserves the absolute power. The second inequality is
strict if at least two coordinates of u are nonzero: permute
them into the first two positions, use strictness for that pair,
and then the non-strict bound for the third sign.
If the sum of (9) over all scalar rows equals
\(M^q=3/2^q\) and each column norm is at most one,
then all column norms equal one, and every nonzero scalar row
has exactly one nonzero coordinate. Thus the \(U_j\) have
pairwise disjoint supports.

**Step 3: return to primal equality.**
For a primal maximizing quadruple, choose norming dual vectors
\(U_j\) of its pair sums and set
\(\lambda_i=\|f_i\|_p/\sum\|f_i\|_p\).
The weighted Hölder and power-mean inequalities in Section 2 of
the main manuscript, with the optimized center, show that its
weighted cost must equal \(M^q\); otherwise the norm-sum ratio
would be strictly smaller. Steps 1–2 apply. In particular all
\(\|f_i\|_p\) are equal and the \(U_j\) are disjointly supported
unit vectors. Their sign-point cost at h=0 already equals
\(M^q\), so h=0 is an admissible equality center.
Equality in each of the four Hölder inequalities forces
\(f_i\) to be a positive common scalar multiple of
\(\phi_q(S_i)\), with the same coefficient for all i because
the primal and dual point norms are constant across i.
Here \(\phi_q(s)=\operatorname{sgn}(s)|s|^{q-1}\) coordinatewise.
Set \(g_j=\phi_q(U_j)\), so \(\|g_j\|_p=1\) and the supports
remain disjoint. Since \(S_i=\frac12\sum_j\sigma_{ij}U_j\),
disjointness gives \(\phi_q(S_i)=2^{1-q}\sum_j\sigma_{ij}g_j\).
This is (8). Conversely, disjoint supports make each individual
norm \(a\,3^{1/p}\) and each complementary pair sum norm \(2a\),
proving attainment.

The equality classification extends to arbitrary real scalar \(L_p\) without measure-theoretic compactness. For norming dual functions U_j of a primal optimizer, the pointwise weighted scalar cost equals M^q as before (a measurable minimizing center is continuous in the scalar row, and bounded by the maximum of the four point values). Approximate the three U_j in L_q by finite simple functions of norms at most one, rescaling on their common finite partition. The weighted quotient norm is Lipschitz in the three U_j, by the triangle inequality in the weighted four-function quotient, so the scalar cost converges to M^q. Compress each approximating triple to dimension three by (7), with the same lambda. Compactness in dimension three gives a convergent subsequence attaining M^q. Step 1 then forces lambda uniform. Steps 2–3 work pointwise and under integration, proving (8) for scalar L_p. For real or complex Hilbert-valued L_p, the Gaussian isometry transfers equality; if two original g_j were nonzero simultaneously on a positive-measure set, their Gaussian images would both be nonzero almost surely there, contrary to scalar disjointness. See Section 4 of [the endpoint equality theorem](endpoint-equality-agent7.md) for the precise argument. Thus (8) classifies all finite-exponent maximizers also in Hilbert-valued L_p.

## 5. General L_p and Hilbert-valued consequences

The inequality with a fixed constant transfers from finite
real \(\ell_p\) to scalar \(L_p\) by density of finite simple
functions and coordinate rescaling. For Hilbert-valued simple
functions, the finitely many values lie in one finite-dimensional
real Hilbert subspace. The standard Gaussian map
\(v\mapsto\langle v,G\rangle/(\mathbb E|G_1|^p)^{1/p}\)
is a real-linear isometry into scalar \(L_p\); apply on the
product space and pass to Bochner limits. Regard a complex
Hilbert space as real to obtain the complex case.
At infinity use the universal 3/2 bound. A subspace supported
on three disjoint normalized scalar directions is isometric
to real \(\ell_p^3\) and attains the lower bound. If a general
measure space has no such directions, the upper bound still
holds but sharpness need not.

## 6. Scope and prior art

The classical cyclic obstruction and Lee's property dimension
and exponent reductions are prior results: Marinescu–Niculescu,
*A New Look at the Hornich–Hlawka Inequality* (2025),
DOI 10.1007/s00025-025-02464-9; Lee, arXiv:2610.23785.
This companion gives the exact multiplicative norm-sum
constant using the new endpoint candidate and an exact
constant-preserving compression, plus a dimension-three
equality classification above threshold. It should not be
conflated with the deficit-constant conjecture and recent
large-p cyclic-deficit results in Lee, arXiv:2611.30356,
or Prove2Me. The novelty of this particular multiplicative
corollary and equality classification has not been exhaustively
checked. No separate sourced open-problem count is claimed.
