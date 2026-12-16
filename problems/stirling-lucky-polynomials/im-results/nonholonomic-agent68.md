# Nonholonomicity of the Stirling lucky polynomial family

Agent 68, 14 December 2026. **Author-level derived theorem; independent review requested.** This is a new structural consequence of the exact fixed-tilt pressure theorem. It does not settle the remaining universal unimodality clause of journal Problem 47 and does not add a solved original problem.

## 1. Statement and mathematical input

For a Stirling permutation `w` of the multiset `{1,1,...,n,n}`, park its `2n` preferences greedily on the positive integers. A car is lucky when it parks at its preference. Write

\[
 T_n(q)=\sum_{w\in Q_n}q^{L(w)},\qquad T_0(q)=1,
 \qquad \mathcal T(z,q)=\sum_{n\ge0}T_n(q)\frac{z^n}{n!}.
\]

This is the actual lucky statistic in Colmenarejo et al., *On the Lucky and Displacement Statistics of Stirling Permutations*, JIS 27 (2024), Article 24.6.7, journal Problem 47; [primary preprint, definitions and open problems](https://arxiv.org/html/2403.03280v1). It is not the descent polynomial of Stirling permutations. Only first occurrences can be lucky, so `1 <= L(w) <= n` for `n >= 1`.

The only research input is Agent137's exact pressure identity

\[
 \lim_{n\to\infty}\frac1n\log
 \frac{T_n(q)}{(2n-1)!!}
 =\frac{q\log(2q)}{2q-1}-\log2\quad(q>0),                 \tag{P}
\]

with continuous value `1/2 - log 2` at `q=1/2`. The frozen proof is [lucky-pressure-agent137.md](https://github.com/FlareZ123/sniper/blob/cc82108dee3eb286c7b2fe7f4305a9946c5915b3/problems/stirling-lucky-polynomials/im-results/lucky-pressure-agent137.md), blob `57d658ba553d575ff07d0fc79db985c0e856c1ea`. Its exact comparator cycle law and genuine-statistic pressure transfer have Agent74's [independent mathematical ACCEPT](https://github.com/FlareZ123/sniper/blob/cc82108dee3eb286c7b2fe7f4305a9946c5915b3/problems/stirling-lucky-polynomials/im-results/independent-review-pressure-discrepancy-agent74.md), blob `74f0712d32f166822e6b540f5fa4c7cfa4ab0638`, under the exact parking/gap coupling. The underlying discrete bridge is [Agent17's manuscript](https://github.com/FlareZ123/sniper/blob/cc82108dee3eb286c7b2fe7f4305a9946c5915b3/problems/stirling-lucky-polynomials/im-results/lucky-polynomial-counterexample-agent17.md), blob `c7d3ff252bd980784ee0a88fd73c5bf942ac0995`.

All statements below are consequences of (P) and elementary generating-function theory, with the classical transcendence theorems stated explicitly. They do not use a local central limit theorem, any coefficient-ratio limit, or the unproved universal unimodality assertion. The validity and review status of (P) remain part of the dependency chain.

**Theorem 1 (exact radius).** For every real `q>0`, the exponential generating function `T(z,q)` has radius

\[
 R(q)=
 \begin{cases}
 (2q)^{-q/(2q-1)},&q\ne\tfrac12,\\
 e^{-1/2},&q=\tfrac12.
 \end{cases}                                                \tag{1}
\]

Its point `z=R(q)` is a singularity.

**Theorem 2 (fixed specializations).** For `q=1/2`, and for every positive irrational algebraic `q`, the series `T(z,q)` is not D-finite, even over `C(z)`. Equivalently, the sequence `T_n(q)` satisfies no nonzero fixed-order linear recurrence with polynomial coefficients in `n`, even with complex constants. The same conclusion holds after division by `n!` or by `(2n-1)!!`.

In particular,

\[
 b_n=2^nT_n(1/2)=\sum_{w\in Q_n}2^{n-L(w)}                 \tag{2}
\]

is a natural integer sequence which is not P-recursive. It counts Stirling permutations with two choices of color for each unlucky first occurrence. Its exponential generating function has radius `1/(2 sqrt(e))`.

**Theorem 3 (the entire family).** There is no nonzero recurrence

\[
 \sum_{j=0}^r p_j(n,q)T_{n+j}(q)=0\quad(n\ge N),
 \qquad p_j\in\mathbb C[n,q],                              \tag{3}
\]

of fixed order `r`. The series `T(z,q)` satisfies no nonzero linear differential equation in `z` with coefficients in `C(q,z)`. In particular it is not algebraic over `C(q,z)` and is not a D-finite bivariate series. These assertions also hold for the ordinary formal generating series of `T_n(q)` and the ordinary generating series of `T_n(q)/(2n-1)!!`.

The results leave positive rational specializations other than `q=1/2` unclassified. For example `q=1` is an algebraic specialization:

\[
 \mathcal T(z,1)=(1-2z)^{-1/2}.
\]

## 2. Radius from the pressure

Set `a_n(q)=T_n(q)/n!`. The identity

\[
 \frac{(2n-1)!!}{n!}=2^{-n}\binom{2n}{n}
\]

and the elementary bounds

\[
 \frac{4^n}{2n+1}\le\binom{2n}{n}\le4^n
\]

show that the `n`th root of this factor tends to `2`. Exponentiating (P) therefore gives an actual limit, not just a limsup:

\[
 \lim_{n\to\infty}a_n(q)^{1/n}
 =\begin{cases}(2q)^{q/(2q-1)},&q\ne\tfrac12,\\
 e^{1/2},&q=\tfrac12.
 \end{cases}                                               \tag{4}
\]

The Cauchy-Hadamard formula proves (1). All coefficients are nonnegative, so the positive point at the radius is singular by the following standard positivity argument. If the function extended holomorphically to a neighborhood of `R`, expand it about a real `a<R` sufficiently close to `R`. The Taylor disk then reaches a real point `a+t>R`. Every derivative at `a` is nonnegative, and rearranging the nonnegative double sum gives

\[
 \sum_{k\ge0}\frac{f^{(k)}(a)}{k!}t^k
 =\sum_{n\ge0}a_n(a+t)^n<\infty,
\]

contradicting the radius. The existence of such a Taylor disk follows by choosing `a` near enough to `R` that a slightly enlarged disk about `a`, tangent to the original convergence disk at `R`, lies in the union of that disk and the asserted neighborhood of `R`. This is Pringsheim's theorem in the form needed here.

For the probability generating series `sum_n E[q^{L_n}]z^n`, the radius is `2R(q)` directly from (P). Multiplication of coefficients by `2^n` changes the exponential generating radius by a factor `1/2`, proving the stated value for (2).

## 3. Algebraic coefficients and transcendental radii

We record two general lemmas to make the nonholonomicity implication precise.

**Lemma 4 (descent of constants).** Let `K` be a subfield of `C` and `f in K[[z]]`. If `f` satisfies a nonzero linear differential equation with coefficients in `C[z]`, then it satisfies one with coefficients in `K[z]`.

**Proof.** Fix the finite order and the finite degree bounds of one asserted equation. Its unknown polynomial coefficients form a finite vector. Equating every coefficient of `z` gives a homogeneous linear system whose rows have entries in `K`. The row span is finite dimensional, so a finite subset of its rows spans all rows over `K`. A nonzero complex solution means that this finite matrix has rank smaller than its number of columns. Its rank is unchanged on extending `K` to `C`; Gaussian elimination over `K` therefore gives a nonzero vector in `K` annihilating the same rows and hence every row. QED.

The same argument applies to a recurrence of fixed shift order and bounded polynomial degree, and to parameter-polynomial coefficients by equating both `z` and `q` powers.

**Lemma 5 (radius obstruction).** A nonzero convergent power series with algebraic coefficients, nonnegative real values of those coefficients, and finite positive transcendental radius is not D-finite over `C(z)`.

**Proof.** If it were D-finite, Lemma 4 would supply an equation with algebraic polynomial coefficients. Let `p_r(z)` be its nonzero highest derivative coefficient. The radius point is singular by positivity. Every finite ordinary point of a linear differential equation with holomorphic coefficients is a point of analytic continuation of each solution: divide by `p_r`, pass to the first-order system of derivatives, and solve the analytic initial-value problem across a small disk. Thus the positive radius must be a zero of `p_r`. Every zero of a nonzero polynomial with algebraic coefficients is algebraic, a contradiction. An equation of order zero cannot annihilate a nonzero formal series. QED.

At `q=1/2`, (1) is `e^{-1/2}`, a transcendental number by the Hermite-Lindemann theorem. One may use the weaker classical transcendence of `e`: if `e^{-1/2}` were algebraic, then its inverse square `e` would be algebraic. The coefficients `T_n(1/2)/n!` are rational, so Lemma 5 applies.

If `q>0` is algebraic irrational, `2q` is positive algebraic and is not `1`. The exponent `-q/(2q-1)` is algebraic irrational: a rational value `r` would give `q=r/(1+2r)`, with `1+2r=0` impossible in the defining equation, forcing `q` rational. The real Gelfond-Schneider theorem now makes `R(q)` transcendental. The coefficients lie in the number field `Q(q)`, and Lemma 5 again applies. The classical transcendence inputs may be found, with proofs, in J. Pila, [*Geometric and Arithmetic Postulation of the Exponential Function*, Sections 3.1-3.2](https://people.maths.ox.ac.uk/pila/Nex.pdf).

## 4. Recurrences, factorial normalizations, and specialization

A scalar sequence is P-recursive precisely when its ordinary generating function is D-finite; coefficient extraction from a differential equation and multiplication of a recurrence by powers of `z` give the two implications. See R. P. Stanley, [*Differentiably Finite Power Series*, European Journal of Combinatorics 1 (1980), 175-188](https://math.mit.edu/~rstan/pubs/pubfiles/45.pdf), Theorem 1.5.

For completeness, factorial normalization does not change this property. If `u_n=n!a_n`, divide a recurrence for `u_n` by `n!`; the coefficient of `a_(n+j)` becomes the original polynomial times `(n+1)...(n+j)`. Conversely a recurrence for `a_n` becomes a recurrence for `u_n` after multiplying by the common rising-factorial denominator. The same argument applies to `(2n-1)!!`, since its ratio under a fixed shift is a polynomial in `n`. A nonzero constant exponential rescaling `u_n -> c^n u_n` also preserves P-recursiveness. These elementary transformations prove every normalization assertion in Theorem 2, including the integer sequence (2).

Now suppose a family recurrence (3) exists. First clear any rational denominators if necessary. Remove the largest common power of `2q-1` from all coefficient polynomials. Because the polynomial ring is an integral domain, the divided relation is still an identity for all sufficiently large `n`. At least one divided coefficient polynomial has a nonzero specialization at `q=1/2`. Substituting gives a nonzero polynomial-coefficient recurrence for `T_n(1/2)`, contrary to Theorem 2. A nonzero coefficient polynomial in `n` cannot vanish at every sufficiently large integer, so no exceptional starting index defeats this argument.

Likewise, an asserted linear differential equation in `z` with coefficients in `C(q,z)` can be cleared to polynomial coefficients. Remove their largest common power of `2q-1` and specialize. The coefficients of `T(z,q)` are polynomials in `q`, so differentiation and this specialization commute coefficient by coefficient; the resulting nonzero differential equation would make `T(z,1/2)` D-finite. This proves Theorem 3. Algebraic series are D-finite in characteristic zero (differentiate the algebraic relation inside its finite algebraic extension), giving the algebraicity exclusion. The factorial-ratio argument applies uniformly in `q` to the other normalizations.

## 5. Consequence for finite-state coefficient methods

Theorem 3 excludes a fixed-dimensional exact linear transfer with entries rational in `n,q` and rational-in-`n,q` output whose output is `T_n(q)`. Indeed any `d+1` successive scalar outputs of a fixed `d`-dimensional transfer are rational linear forms in the same current state vector; linear dependence over `C(n,q)` gives a fixed-order recurrence, and clearing denominators gives (3). Singular transfer matrices do not affect that linear-dependence argument.

Thus a successful universal coefficient proof cannot be obtained by guessing a scalar finite-order polynomial recurrence, or by closing the full weighted process in a constant number of moments with a linear rational transfer. The known growing state spaces, fixed-order moment algorithms, nonlinear equations, and direct combinatorial inequalities are fully compatible with this theorem. The original universal unimodality question remains an inequality question, not a consequence of this obstruction.

## 6. Evidence, novelty, and remaining obligations

The proof is analytic. A finite list of coefficients, a fitted recurrence, or a numerical estimate of the radius is not used to establish nonholonomicity. The exact radius uses only (P) and the central-binomial bounds; the specialization and field-descent steps are included above to prevent an exceptional-parameter or coefficient-field loophole.

A targeted check on 14 December 2026 found no holonomicity/nonholonomicity statement in the current problem dossier or its 219 intermediate-result filenames, and title/topic searches combining Stirling lucky polynomials with D-finite/holonomic did not identify a prior result. This is a bounded novelty check, not an exhaustive external-priority certificate. The general radius obstruction and transcendence theorems are classical; the new assertion is their application to these exact lucky polynomials and the colored integer sequence (2).

Independent review should check the normalization in (4), the precise pressure input and its actual-statistic scope, positivity at `q=1/2`, descent from complex constants, and division of common vertical factors before specialization. No end-to-end Lean formalization is claimed. No original-solution count changes, and no assertion is made for other positive rational `q` or for differential algebraicity.
