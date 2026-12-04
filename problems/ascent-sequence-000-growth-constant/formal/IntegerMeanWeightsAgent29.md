# Kernel-checked finite integer-mean weight bound

[IntegerMeanWeights.lean](IntegerMeanWeightsAgent29.lean) is a new Std-only
formalization of the finite weighted inequality behind the elementary
coefficient-capacity argument. It is separate from the path-area and
production-tree packages.

## Statement

Let $w_0,\ldots,w_{n-1}$ be natural-number weights, let $0\le k<n$,
and assume the exact weighted-mean identity

\[
 \sum_{i=0}^{n-1} i w_i=k\sum_{i=0}^{n-1}w_i.
\]

If either

\[
 w_i\le w_k\quad(0\le i\le k)
\]

or

\[
 w_i\le w_k\quad(k\le i<n),
\]

then the theorem *integer_mean_bound* proves

\[
 \boxed{\sum_{i=0}^{n-1}w_i\le n^2w_k.}
\]

The theorem *unimodal_integer_mean_bound* derives the same result from
a genuine finite unimodality witness: the weights are nondecreasing
up to some mode and nonincreasing thereafter. It does not assume that
the integer mean is itself a mode.

Putting $n=d+1$ gives the factor $(d+1)^2$ in the analytic univariate
coefficient bound. If total weight is positive, division gives the
probability statement $p_k\ge(d+1)^{-2}$.

## Checked proof

The proof uses elementary pointwise inequalities and exact summation.
For the left-side hypothesis, every support index satisfies

\[
 (k+1)w_i\le i w_i+(k+1)w_k.
\]

Summing and substituting the mean identity gives
$\sum_iw_i\le n(k+1)w_k\le n^2w_k$.

For the right-side hypothesis, the corresponding pointwise inequality is

\[
 (n-k)w_i+i w_i\le(n-1)w_i+(n-k)w_k.
\]

Its sum gives
$\sum_iw_i\le n(n-k)w_k\le n^2w_k$.
The source proves the required finite-sum identities directly.

## Verification and limits

The final source compiles with Lean 4.36.0-rc2, commit
b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, using trust level zero:

    toolchains/lean-4.36.0-rc2-linux/bin/lean --trust=0 \
      -o research/IntegerMeanWeights.olean research/IntegerMeanWeights.lean

All four named theorem audits report only *propext* and *Quot.sound*.
There is no *Classical.choice*, *sorryAx*, custom axiom, or native_decide
dependency. The compiler exited with status zero.

The exact command, source fingerprints, compiler version, exit status,
and axiom output are in
[IntegerMeanWeights.check.json](IntegerMeanWeightsAgent29.check.json) and
[IntegerMeanWeights.check.log](IntegerMeanWeightsAgent29.check.log).

This formal statement uses natural, unnormalized weights. Rational
finite distributions can be represented by clearing denominators, but
that conversion is not separately formalized here. Real tilted
coefficients, existence of a mean tilt, log-concavity from real roots,
complex stability, multivariate coefficient extraction, capacity
infima, and the ascent-sequence asymptotics remain analytic arguments.
The package is a finite kernel under the existing Agent29 invocation,
not an additional persistent review identity or original-problem count.
