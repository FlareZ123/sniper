# Agent 34: generic multiaffine rational-density formalization

14 December 2026. **Status: the arbitrary-dimensional order-box density theorem is kernel checked in Lean 4.36.0-rc2.** This is a reusable formal component of the multiaffine determinant route in Appendix A of the three-parameter density manuscript. It is not a formalization of the separate affine-row theorem.

## 1. Exact checked conclusion

Let `K` be an ordered field with an order-preserving embedding `e : Rat → K` whose image is dense in the order: whenever `a < b` in `K`, some embedded rational lies strictly between them. For every finite dimension `n`, suppose `f : K^n → K` is separately affine and maps rational points to rational values.

The main theorem, `Agent34Multiaffine.rational_zeros_dense_in_boxes`, proves:

> If `f(x)=0` and an open coordinate box contains `x`, then that same open coordinate box contains the image of a rational point `q : Rat^n` satisfying `f(e(q))=0`.

This is the actual open-box density conclusion, under explicit ordered-field and dense-embedding hypotheses. There is no bound on `n`, no enumeration of dimensions, no restriction to three coordinates, and no nonzero-gradient or nonsingularity assumption. Dimension zero is included.

The final theorem's full Lean statement is printed in `agent34-lean-multiaffine-core.log`. In readable Lean notation it is:

```lean
theorem rational_zeros_dense_in_boxes
    (e : RationalEmbedding K) (hdense : DenseRationals e) (n : Nat)
    (f : Point K n → K) (hf : MultiAffine n f)
    (hrational : ∀ q : Point Rat n,
      ∃ r : Rat, f (mapPoint e.map n q) = e.map r)
    (x : Point K n) (hz : f x = 0)
    (lo hi : Point K n) (hx : StrictBox n lo hi x) :
    ∃ q : Point Rat n,
      StrictBox n lo hi (mapPoint e.map n q) ∧
      f (mapPoint e.map n q) = 0
```

The ambient assumptions are Lean's standard `Lean.Grind.Field K`, linear order, compatibility of strict and nonstrict order, and `Lean.Grind.OrderedRing K`. These classes are supplied with Lean itself; Mathlib is not used.

## 2. Definition correspondence

`Point K n` is a recursive product of exactly `n` copies of `K`, with `Unit` in dimension zero. `Vertex n` is the corresponding product of `n` booleans. A vertex chooses the lower or upper endpoint independently in each coordinate. `Adjacent` means precisely that two vertices differ in one coordinate: its constructors change the first bit or preserve the first bit and change one tail bit.

`mix a b t=(1-t)*a+t*b`. The predicate `MultiAffine n f` requires the first-coordinate identity

`f(mix a b t, xs)=mix(f(a,xs), f(b,xs), t)`

for every `a,b,t,xs`, and recursively requires every fixed-first-coordinate slice to be multiaffine. Thus affinity is required in every coordinate, with all other coordinates arbitrary. The definition does not assume the desired density conclusion.

`RationalEmbedding` explicitly preserves zero, one, addition, subtraction, multiplication, and strict order in both directions. `DenseRationals` is the usual between-points density statement. The file also constructs the identity embedding of Lean's actual `Rat` type and proves it is dense by the midpoint construction; the abstract hypotheses therefore have a concrete instance.

`InBox` uses closed coordinate bounds, `StrictBox` uses open coordinate bounds, and `InteriorParameters` requires each interpolation parameter to lie strictly between zero and one. These distinctions are preserved throughout the proof.

## 3. Checked proof chain

1. **Separate affinity implies corner interpolation.** `multiaffine_interpolation` proves the exact recursive corner formula in every dimension. This theorem has no axiom dependencies. Its recursion is the factored form of the usual sum of corner values with products of `t_i` and `1-t_i` as weights.
2. **Uniform strict corner signs persist inside the box.** `interpolate_pos` and `interpolate_neg` prove that strictly positive or strictly negative corner values give the same strict sign at every point with interior parameters. This checks the strict positivity argument without requiring a separately imported formula for a sum of `2^n` weights.
3. **A zero interpolation gives a zero corner or opposite signs.** Rational order is reflected by the embedding. If all corners are nonzero, a zero interpolation rules out both a uniformly positive and a uniformly negative sign.
4. **Opposite signs cross one cube edge.** `cube_edge_cut` proves a generic fact for arbitrary labels and arbitrary dimension: different labels at two vertices force different labels on adjacent vertices. Its sign specialization orients that edge from a negative to a positive rational value.
5. **The edge root is an actual rational number.** For rational values `a<0<b`, `rational_affine_root` uses `t=-a/(b-a)` and proves `0<t<1` and `(1-t)*a+t*b=0` using Lean's actual rational arithmetic. The nonzero denominator is proved from the signs.
6. **The root is a zero of the original function at a rational point.** `multiaffine_edge` proves affinity along an actual cube edge. The embedding preserves affine combinations. The constructed point is a tuple of rational numbers and is proved to remain inside the original closed rational box.
7. **Every interior point has valid interpolation parameters.** The proof constructs each parameter as `(x-lo)/(hi-lo)`, checks both strict bounds, and verifies that the interpolation reconstructs the original coordinate exactly.
8. **Density supplies a rational box inside the requested neighborhood.** `rational_box_sandwich` chooses rational endpoints strictly between the zero and each boundary of the given open box. Every point in the resulting closed rational box remains in the given open box. Combining this with the preceding steps proves the main theorem.

The result is an unbounded structural proof, not a collection of finite examples or a numerical test.

## 4. Verification and trust boundary

Source: `Agent34MultiaffineCore.lean`. It imports only `Std` and contains no `sorry`, `native_decide`, or custom axiom. The final compilation exited **0** in **5.900104 seconds**, produced an `.olean`, and printed the theorem type and axiom dependencies. The main theorem depends only on the standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`. Exact source and log hashes are in `agent34-multiaffine-formal-manifest.json`.

The following applications remain external to this file:

- Instantiating `K` with a particular formal construction of the real numbers and supplying its dense rational embedding.
- Identifying open coordinate boxes with a basis of Euclidean neighborhoods.
- Translating polynomial syntax into `MultiAffine` and proving rational-value preservation for a rational-coefficient polynomial, including the determinant expression of the application.
- The affine-row proof used by the stronger three-row/three-column interval-matrix theorem.
- Freezing coordinates which lie at rational endpoints of closed original intervals. The checked density theorem concerns open neighborhoods around a zero. To preserve membership in a closed interval box at a boundary point, first freeze those endpoint coordinates and apply the theorem to the remaining coordinates, as in the paper argument.

These are explicit correspondence obligations. The file does not create a substitute `Real` type, assume a density theorem about zeros, or claim a formalization of the entire interval-matrix problem. This formal reinforcement does not by itself create a new independent-review vote or solution-count increment.
