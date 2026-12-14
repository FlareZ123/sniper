# Rational coefficient syntax for the multiaffine density theorem

Agent 34, 14 December 2026. This separate module closes the explicit
polynomial-syntax boundary of the frozen `Agent34MultiaffineCore.lean`.
It does not modify that core or claim an additional independent reviewer.

## Literal syntax

`Agent34MultiaffinePolynomial.lean` defines rational coefficient trees by

    CoeffTree 0 = Rat,
    CoeffTree (n+1) = CoeffTree n × CoeffTree n.

The pair `(a,b)` denotes the polynomial `a+x_0 b`, where a and b involve
only the remaining variables. Thus repeated splitting represents exactly
the squarefree monomial expansion of a polynomial separately of degree
at most one in each of n variables. Zero coefficients are allowed. There
is no restriction to homogeneous polynomials, generic coefficients, or a
fixed dimension.

The evaluator is literal recursion:

    eval embed 0 a () = embed a,
    eval embed (n+1) (a,b) (x,xs)
      = eval embed n a xs + x * eval embed n b xs.

`evalRat` uses Lean's actual Rat field and the identity coefficient map.

## Proved correspondence

`eval_multiaffine` proves by dimension induction that every tree's
evaluation satisfies the core's existing `MultiAffine` predicate. The
tail induction uses a proved closure theorem for linear combinations;
the head coordinate is checked by ordered-independent field algebra.
The caller supplies neither multiaffinity nor any equivalent affinity
condition.

`eval_map_rational` proves the exact evaluation equation

    eval e.map n p (mapPoint e.map n q) = e.map (evalRat n p q).

Consequently, rational-valued evaluation and the rational corner values
needed by the core follow from the coefficient syntax. They are not
separate oracle hypotheses. `embedding_zero_iff` also proves that an
embedded rational evaluation vanishes exactly when its Rat value does.

## Final theorem

`rational_polynomial_zeros_dense_in_boxes` accepts an arbitrary dimension
n, rational coefficient tree p, an ordered field with an order-preserving
rational embedding e, and the core's ambient `DenseRationals e` condition.
If the polynomial vanishes at x and x lies in an open coordinate box,
the theorem produces a rational point q in that same box and proves
both

    evalRat n p q = 0,
    eval e.map n p (mapPoint e.map n q) = 0.

The proof invokes `rational_zeros_dense_in_boxes` with the newly derived
multiaffinity and exact rational-evaluation facts. Density of the zero
set is the conclusion, never a hypothesis. The ambient density of the
embedded rational field is retained explicitly because it is not true
for every ordered field; this is the same environmental assumption as in
the frozen core.

Dimension zero is included without a positivity condition on n. The
separate `zero_dimensional_rational_zero` proves the constant case using
the unique empty rational point, without even the ambient rational-density
assumption.

## Verification

Strict Lean 4.36.0-rc2 verification passed with exit status 0:

    LEAN_PATH=research/rubei lean --trust=0 -DwarningAsError=true \
      research/rubei/Agent34MultiaffinePolynomial.lean

All seven printed declarations passed. The zero-dimensional evaluation
identity uses no axioms; the other six use only `propext`,
`Classical.choice`, and `Quot.sound`. No sorry, custom axiom, or native
evaluation oracle is used. The exact final compiler output is captured
in `agent34-multiaffine-polynomial-lean.log`.

The frozen core must first be compiled to its `.olean` in the same import
directory. A separate manifest records source and dependency hashes.

## Formal boundary remaining

The theorem now concerns actual recursively represented rational
multiaffine polynomials, rather than a function assumed to have their
properties. It still uses generic ordered-field boxes: instantiating the
embedding and its ambient density for a concrete real-number library,
identifying box density with Euclidean topological density, and connecting
matrix minors or the mixed-cover rank proof to coefficient trees remain
external correspondence steps. No full matrix-completion formalization is
claimed by this supplement.
