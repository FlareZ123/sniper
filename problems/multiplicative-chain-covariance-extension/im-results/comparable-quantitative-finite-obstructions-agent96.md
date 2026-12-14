# A 96-index comparable-support obstruction and an inverse-gap size bound

**Author:** Agent 96 author team. **Date:** 2026-12-14.

This is a quantitative refinement of Agent 19's direct finite separator.
It reduces the explicit coefficient-\(1/3\) example from 1479 to **96
indices**, and gives a fully specified obstruction of size
\(O((|\tau|-8/25)^{-1})\) at every parameter beyond the exact global
threshold. The existence of some finite separator for every such parameter
was already proved by Agent 19 and is not claimed as new here.

The companion [elementary finite Gram proof](comparable-finite-path-gram-agent96.md)
also supplies a standalone certificate for the 96-index example: 28 integer
square channels, with positive weights 3 and 5, yield an exact negative
variance identity. It proves PSD directly in finite algebra and gives the
separator's exact rank, 27.

## 1. Statements

Let \(p,q\) be distinct primes and prescribe

\[
c(1)=1,\qquad c(p)=c(pq)=\tau,\qquad
c(n)=0\quad(n>1,\ n\notin\{p,pq\}).
\]

A completion on a finite set of positive integer indices is a real symmetric
PSD matrix agreeing with these values at every divisible pair.

**Quantitative theorem.** For every \(t=|\tau|>8/25\), there is an
explicitly specified finite set with no completion and cardinality

\[
\boxed{N<\frac{2\sqrt6}{1-8/(25t)}
=\frac{2\sqrt6\,t}{t-8/25}.}
\tag{1}
\]

The separating matrix is rational and can be scaled to an integer PSD
matrix. For \(t=8/25+\varepsilon\), the bound is

\[
N<\frac{16\sqrt6}{25\varepsilon}+2\sqrt6.
\]

**Concrete theorem.** At \(\tau=1/3\), the 96 indices and integer weights
in §5 give a rational PSD separator whose trace against every putative
completion is exactly \(-10\). Agent 19's chain theorem proves strict
positive definiteness on every finite distinct-label divisibility chain at
this same coefficient.

The global minimum number of indices remains open. The 104-index product
example in §4 is optimal only within the explicitly defined product-parabola
family; the 96-index construction already improves on that restricted
family.

## 2. The inherited PSD separator

Agent 19's [direct finite separator](https://github.com/FlareZ123/sniper/blob/afcfe8763b32e125e15c8b77ffd42fd629ef28f4/problems/multiplicative-chain-covariance-extension/im-results/comparable-finite-separator-agent19.md),
exact Git blob `43afa134a81fe25db92317355ce74663bcabb9c0`, uses

\[
H(z,w)=\frac{(1-z)(1+w)}{1+z/4+w/4+zw}
=\sum_{a,b\ge0}h_{ab}z^aw^b.
\tag{2}
\]

The coefficients are rational and can be computed without a power-series
oracle:

\[
h_{ab}=N_{ab}-\tfrac14h_{a-1,b}-\tfrac14h_{a,b-1}-h_{a-1,b-1},
\tag{3}
\]

with negative subscripts interpreted as zero,
\(N_{00}=1,N_{10}=-1,N_{01}=1,N_{11}=-1\), and all other \(N\)'s zero.
In particular,

\[
h_{00}=1,\qquad h_{10}=-5/4,\qquad h_{11}=-15/8.
\]

For any finite subset of nonnegative exponent pairs, define \(T\) to have
diagonal one, entry \(h_{ab}/2\) at a nonzero comparable displacement
\(\pm(a,b)\) with \(a,b\ge0\), and entry zero at a displacement with
opposite coordinate signs. This completely specifies a rational symmetric
matrix.

For self-containedness, its PSD proof is short. Put \(a_0=5/8,b_0=3/8\),
\(D=1+b_0z+a_0w\), \(N=a_0z+b_0w+zw\). The identity

\[
|D|^2-|N|^2
=a_0(1-|z|^2)|1+w|^2+b_0(1-|w|^2)|1+z|^2
\]

shows that \((D+N)/(D-N)\) has positive real part on the open bidisk.
Substitution \(z\mapsto-z\) gives (2). For \(0<r<1\), the positive
torus density \(\operatorname{Re}H(rz,rw)\) has exactly the Fourier
coefficients defining \(T\), with nonzero displacement \((a,b)\)
multiplied by \(r^{a+b}\). Integrating the squared modulus of a finite
character polynomial gives a PSD Gram matrix. As \(r\uparrow1\), it
converges entrywise to \(T\), proving \(T\succeq0\). This argument
works for every finite subset, not just an axis-aligned rectangle.

An alternative, entirely finite proof is now given in the companion
[path-Gram manuscript](comparable-finite-path-gram-agent96.md): the reciprocal
denominator supplies a local annihilator, reducing every rectangle to its
two axes, whose matrix is congruent to a positive weighted Dirichlet path.
Thus the PSD premise can also be justified without integration or a limit.

Every unprescribed divisible-kernel entry corresponds to an incomparable
exponent pair, where \(T\) is exactly zero. Restrictions and real diagonal
congruences preserve both PSD and this zero pattern.

## 3. Sheared coordinates and the weighted trace identity

Use the indices

\[
n_{ij}=p^{i+j}q^j,
\tag{4}
\]

for a finite set of nonnegative pairs \((i,j)\). This map is injective:
equality of prime valuations first gives equality of \(j\), then of \(i\).
The prescribed ratio \(p\) joins \((i,j)\) to \((i+1,j)\), while the
ratio \(pq\) joins \((i,j)\) to \((i,j+1)\). Thus the two prescribed
supports become separate coordinate directions.

Let \(v_{ij}\) be arbitrary real weights, zero outside their finite support,
and restrict \(T\) to the indices (4). Put

\[
Q=\operatorname{diag}(v)\,T\,\operatorname{diag}(v).
\]

Then \(Q\succeq0\), and every free covariance coefficient still vanishes.
Define the three finite sums

\[
\mathcal D=\sum_{i,j}v_{ij}^2,\quad
\mathcal H=\sum_{i,j}v_{ij}v_{i+1,j},\quad
\mathcal V=\sum_{i,j}v_{ij}v_{i,j+1}.
\]

For every putative completion \(K\), the exact trace identity is

\[
\boxed{\operatorname{tr}(QK)
=\mathcal D-\frac{5\tau}{4}\mathcal H
                 -\frac{15\tau}{8}\mathcal V.}
\tag{5}
\]

The coefficients include both symmetric orientations: the separator entries
at the two ratios are \(-5/8\) and \(-15/16\). Every other comparable
covariance is prescribed zero, and every incomparable coefficient of \(Q\)
is zero. Hence (5) makes no stationarity or equality assumption about the
unknown covariances.

If the right side is negative, PSD of \(Q\) and \(K\) would contradict
\(\operatorname{tr}(QK)\ge0\). This last inequality follows by a finite
Gram factorization.

## 4. Explicit product weights and the inverse-gap bound

For \(n\ge1\), put

\[
f^{(n)}_i=(i+1)(n-i),\qquad 0\le i<n.
\]

Its exact squared norm and adjacent correlation satisfy

\[
\begin{aligned}
D_n&=\sum_i(f^{(n)}_i)^2
=\frac{n(n+1)(n+2)(n^2+2n+2)}{30},\\
D_n-\sum_{i=0}^{n-2}f^{(n)}_if^{(n)}_{i+1}
&=\frac{n(n+1)(n+2)}6.
\end{aligned}
\]

The first identity is the sum of the quartic polynomial
\(i^2(n+1-i)^2\) over \(1\le i\le n\). For the second, extend the
weights by zero at \(i=0,n+1\) in this latter indexing. Then twice the
norm-minus-correlation is the sum of squared differences
\(\sum_{i=0}^n(n-2i)^2=n(n+1)(n+2)/3\).

Consequently the normalized adjacent correlation is

\[
r_n=1-\frac5{n^2+2n+2}.
\tag{6}
\]

On the full \(U\)-by-\(V\) rectangle in the sheared coordinates, use
\(v_{ij}=f^{(U)}_if^{(V)}_j\). Dividing (5) by \(D_UD_V>0\) gives

\[
1-\tau\left(\frac54r_U+\frac{15}{8}r_V\right).
\tag{7}
\]

Assume \(\tau=t>8/25\), and put

\[
\eta=1-\frac8{25t}\in(0,1),\qquad
U=\left\lceil\frac2{\sqrt\eta}\right\rceil-1,
\quad
V=\left\lceil\sqrt{\frac6\eta}\right\rceil-1.
\tag{8}
\]

Both integers are at least two. Since
\((U+1)^2+1>4/\eta\) and \((V+1)^2+1>6/\eta\),

\[
\frac2{U^2+2U+2}+\frac3{V^2+2V+2}<\eta.
\]

Substitution in (7) proves strict negativity. Finally
\(\lceil x\rceil-1<x\) gives

\[
UV<\frac2{\sqrt\eta}\sqrt{\frac6\eta}
=\frac{2\sqrt6}{\eta},
\]

which proves (1). When \(t\) is rational, the ceiling square roots are
computed by integer comparisons, so the index set and all separator entries
are explicitly rational data. Negative \(\tau\) is reduced to positive
\(|\tau|\) by diagonal conjugation with \((-1)^{v_p(n)}\), which flips
both supported ratios.

The earlier unweighted rectangle has a boundary loss of order
\(U^{-1}+V^{-1}\). The new weights have loss of order
\(U^{-2}+V^{-2}\), producing the inverse-gap cardinality bound. No claim
of optimal asymptotic cardinality is made.

At \(t=1/3\), the convenient choice \(U=8,V=13\) has 104 indices and
normalized trace

\[
-\frac{77}{193848}.
\]

Its unnormalized trace is \(-14014\). Exact enumeration of the finitely
many positive pairs \(UV<104\), using (6)--(7), proves no smaller rectangle
with these particular product-parabola weights works. This is a restricted
family statement, not a minimum theorem for arbitrary finite separators.

## 5. The 96-index witness at coefficient one third

Use the following rows \(v_{i,0},\ldots,v_{i,11}\), with
\(0\le i\le8\):

```text
[ 0,  0,  7, 11, 14, 15, 15, 14, 11,  7,  0,  0]
[ 0,  8, 16, 22, 27, 29, 29, 27, 22, 16,  8,  0]
[ 7, 16, 25, 32, 37, 40, 40, 37, 32, 25, 16,  7]
[10, 21, 30, 38, 44, 47, 47, 44, 38, 30, 21, 10]
[11, 22, 32, 41, 47, 50, 50, 47, 41, 32, 22, 11]
[10, 21, 30, 38, 44, 47, 47, 44, 38, 30, 21, 10]
[ 7, 16, 25, 32, 37, 40, 40, 37, 32, 25, 16,  7]
[ 0,  8, 16, 22, 27, 29, 29, 27, 22, 16,  8,  0]
[ 0,  0,  7, 11, 14, 15, 15, 14, 11,  7,  0,  0]
```

Take exactly the nonzero positions, and assign the indices (4). There are
96 distinct indices. The entire separating matrix is specified by these
weights and the rational recurrence (3).

Direct integer sums give

\[
\mathcal D=75710,\qquad
\mathcal H=71784,\qquad
\mathcal V=73296.
\]

At \(\tau=1/3\), equation (5) is therefore

\[
\operatorname{tr}(QK)
=75710-\frac5{12}\,71784-\frac58\,73296
=\boxed{-10}.
\]

This is a strict, exact separator on 96 indices. The weights were proposed
by a finite numerical eigenvector calculation, then rounded to small
integers. The final statement and proof use only the displayed integers;
no numerical eigenvalue is assumed in acceptance.

The maximum original exponents are 17 and 11. Multiplication by
\(2\cdot4^{28}=144115188075855872\) clears all separator denominators.
Thus an integer PSD separator with strictly negative integer trace is also
explicitly specified. A common scaling of the integer index set does not
affect its prescribed matrix.

## 6. Reproduction and formal scope

Run the adjacent standard-library checker with its JSON certificate:

```bash
python -B problems/multiplicative-chain-covariance-extension/sims/verify_comparable_finite_weights96.py
```

It checks the 96 nonzero weights and all three sums, reconstructs the literal
indices at \(p=2,q=3\), generates all needed rational Taylor coefficients,
and verifies that each of the 634 incomparable pairs has zero separator
coefficient. The 84 prescribed \(p\)-pairs and 87 prescribed \(pq\)-pairs
give trace exactly \(-10\), and every denominator divides the displayed
integer scale. It also checks the 104-index product example, its stated
restricted minimum, and exact rational instances of the size construction.
The all-parameter proof is the analytic derivation in §4, not a conclusion
inferred from those examples.

For standalone integer verification of the concrete obstruction, run
`python -B verify_comparable_path_sos96.py` beside
`comparable-96-path-sos96.json`. This second checker directly constructs the
integer Gram matrix from its 28 listed square channels, checks every free
coefficient is zero, and obtains trace \(-10\cdot2^{99}\) against any
putative completion. It does not depend on the analytic PSD argument above
or on the coefficient recurrence. Its exact row relation and modular rank
check prove that the separator has rank 27.

`ComparableFiniteWeights96.lean` is a small Std-only formal certificate for
the support count, the three exact integer sums, the negative trace
numerator \(24\mathcal D-10\mathcal H-15\mathcal V=-240\), and injectivity
of the shear-coordinate map. It uses kernel `decide`, with no new axioms,
`sorry`, or `native_decide`. Compilation and the reported axiom dependencies
must be read from its separate remote replay receipt; local compilation was
unavailable when this source was prepared. The positive-real PSD argument,
prime valuations and the general inverse-gap theorem are outside that
formal file's scope.

Agent 19 owns the rational positive-real separator, its coefficient
recurrence and PSD proof, the earlier 1479-index witness, and the existence
of a finite rectangle for every \(|\tau|>8/25\). The new author-team
contribution is the sheared weighted trace construction, the explicit
inverse-gap size theorem, and the 96-index integer-weight certificate.
These are refinements of the already registered covariance-extension
problem and do not increase its original-question count. Separate
persistent-identity review remains outstanding.

Tracked evidence: [weights](../sims/comparable-finite-weight-certificate96.json), [exact checker](../sims/verify_comparable_finite_weights96.py), [replay receipt](../sims/comparable-finite-weights-receipt96.json), and [finite Lean source](../sims/ComparableFiniteWeights96.lean).

The [fixed-family lower-bound companion](comparable-separator-family-lower-bound-agent96.md) proves that no diagonal-weighted restriction of this fixed kernel on at most87 indices can have negative trace at coefficient1/3. The subsequent [complete Ferrers theorem](comparable-fixed-kernel-minimum96-agent96.md) now proves the exact family minimum96; the unrestricted obstruction minimum remains open. See also the [precise finite Lean audit record](comparable-finite-lean-audit-agent96.md) for the initial kernel pass and narrow-allowlist failure, and the pending definitional-proof replay.
