# Exact summation-by-parts bridge, Agent61

## Scope and theorem

`SummationByParts61.lean` proves a universal algebraic identity over an arbitrary
field, with no numerical rows and no analytic hypotheses.  Its principal
source-expression theorem is

\[
\operatorname{cells}(k+1)-F_1
=w_{k+1}F_{k+2}-(1+w_1)F_1+\operatorname{correction}(k),
\qquad k\in\mathbb N,
\]

where the two transparent recursive folds have the intended meanings

\[
\operatorname{cells}(j)=\sum_{m=1}^{j}w_m(F_{m+1}-F_m),\qquad
\operatorname{correction}(j)=\sum_{m=2}^{j+1}(w_{m-1}-w_m)F_m.
\]

The definitions establish these finite-sum meanings directly: both folds have
zero as their empty value; the successor equation adds precisely the last
displayed summand.  No library summation convention or hidden index shift is
used.  In particular, neither fold reads `w 0` or `F 0`.

The `k = 0` identity is the single-cell equality
`w 1 * (F 2 - F 1) - F 1 = w 1 * F 2 - (1 + w 1) * F 1`.
The induction step adds the next weighted cell and the corresponding weight
difference.  Lean's ordinary `grind` proof reconstructs the polynomial
equalities; `omega` proves the natural-number index equalities.

For `n ≥ 2`, setting `k = n - 2` gives

\[
\operatorname{cells}(n-1)-F_1
=w_{n-1}F_n-(1+w_1)F_1+
  \operatorname{correction}(n-2).
\]

The endpoint theorem substitutes an explicit hypothesis `B = F n`.  Thus the
case `n = 2`, including its empty correction sum, is covered without any
exception.

## Exact correspondence to the evaluator

The scalar loop `correctionLoop` retains the four evolving arguments of
`ResidualArithmetic61.lean`'s `differenceLoop`: remaining count, current index,
previous weight, and accumulated result.  One step computes

```
weight := w m
result' := result + (previousWeight - weight) * F m
loop count (m + 1) weight result'
```

This is also exactly the scalar update used by `finite_review61.py`'s loop over
`range(2, n)`.  The only changes from the interval evaluator are replacing its
interval primitives by the corresponding exact field operations and replacing
its power/endpoint routines by arbitrary sequences `w` and `F`.

The proved invariant says that, when `k` correction terms have already been
added, consuming `count` more terms yields exactly the fold with `k + count`
terms:

\[
\operatorname{loop}\bigl(\mathrm{count},k+2,w_{k+1},
  I+\operatorname{correction}(k)\bigr)
=I+\operatorname{correction}(k+\mathrm{count}).
\]

In particular, the evaluator's actual initial state is faithfully specialized:

\[
\operatorname{loop}\bigl(n-2,2,w_1,
  w_{n-1}B-(1+w_1)F_1\bigr)
=\operatorname{cells}(n-1)-F_1
\quad(n\ge2,\ B=F_n).
\]

It consumes exactly the indices `2, ..., n - 1`.  It does not duplicate the
endpoint `n`, omit the first correction, or read an undefined previous weight.

For the mathematical residual, the intended interpretation is

\[
w_m=[m(m+1)]^{-a},\qquad
F_m=\int_0^{m/n}u^{a-1}(1-u)^{-a}\,du,\qquad B=F_n.
\]

The substitution `u = x/n` makes the original weighted cell integral
`w_m (F_(m+1) - F_m)`, and its right-hand comparison integral is `F_1`.
This analytic interpretation is stated here for correspondence; its improper
integrability, change of variables, and interval enclosure are not formalized
by this file.  The newly proved algebraic identity requires none of those
analytic facts and applies once the endpoint values have that interpretation.

## Expected statements and checking boundary

`SummationByParts61.expected.json` contains six independently stated expected
propositions, each universally quantified over the field and the arbitrary
sequences.  It spells out the indices, endpoint condition, initialization, and
both sides of every equality.  It references only the transparent recursive
fold definitions where a finite sum or a loop is needed; no theorem name,
proposition alias, stored truth value, or implication with an assumed conclusion
is used as an expected proposition.

The source contains no `sorry`, `admit`, `native_decide`, axiom declaration,
external oracle, imported interval engine, or stored numerical certificate.
All six proofs use induction, exact equality rewriting, `omega`, and ordinary
`grind` proof terms.  Compilation and the separate expected-type/axiom audit
remain the responsibility of the dispatched Lean runner; local source creation
alone is not a kernel-verification claim.
