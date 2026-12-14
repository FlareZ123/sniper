# ProjectionScalar69: successful scalar proof audit

**Status:** Successful Lean compilation, exact expected-statement matching, selected-declaration axiom audit, and `leanchecker` replay with trusted imports. This is a formal certificate for the scalar lemmas used in the projection argument. It is **not** a Lean formalization of regular-polygon containment or of the complete geometric theorem.

## Frozen source and successful run

| Item | Exact value |
| --- | --- |
| Source | [`ProjectionScalar69.lean`](../../sims/ProjectionScalar69.lean) |
| Source revision | [`0f39c20915272d584db5f68efc7f8ffea66909b1`](https://github.com/FlareZ123/sniper/commit/0f39c20915272d584db5f68efc7f8ffea66909b1) |
| Source Git blob | `897da07e30294538109bb2cd357c7dedf95aae4c` |
| Source SHA-256 | `9666f6a43bed34854ba57596e987031ab3fec837793c30a0f222b69a277e945b` |
| Successful workflow run | [49337841605](https://github.com/FlareZ123/sniper/actions/runs/49337841605) |
| Successful job | [151824485274](https://github.com/FlareZ123/sniper/actions/runs/49337841605/job/151824485274) |
| Evidence artifact | [16780829226](https://github.com/FlareZ123/sniper/actions/runs/49337841605/artifacts/16780829226) |
| Downloaded artifact ZIP SHA-256 | `592f321daf07491c8154d267fe4a3e72532e166382124f94f021639976674627` |
| Lean version | `4.36.0-rc2`, compiler commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a` |

The immutable [source at the audited revision](https://github.com/FlareZ123/sniper/blob/0f39c20915272d584db5f68efc7f8ffea66909b1/problems/coprime-regular-polygon-contacts/sims/ProjectionScalar69.lean) is the authoritative code for this evidence. The checked local source reproduces both its Git blob and SHA-256 above; the downloaded ZIP reproduces the listed artifact digest.

The retained evidence is:

- [Statement-audit manifest](manifest.json): `statements-match-within-allowlist`.
- [Named-declaration and kernel-replay manifest](named-audit/manifest.json): `audited-within-allowlist`.
- [Exact expected statements](expected-statements.json): the four independently supplied target signatures used for matching.

The manifests refer to additional logs and generated files in the original artifact. Those references do not imply that every original artifact member is retained beside this README.

## What the formal model actually says

The source imports `Std` and `Lean`. It works over a generic type `R` equipped with `Lean.Grind.CommRing R`. The inequality lemmas additionally require the displayed linear-order and ordered-ring structures:

```lean
[LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R]
[Lean.Grind.OrderedRing R]
```

These are explicit hypotheses of the theorem statements. The file does not construct the real numbers or instantiate this interface with a formal Euclidean plane.

The definition

```lean
def normSq (x y : R) : R := x ^ 2 + y ^ 2
```

is literally the sum of two coordinate squares. For real coordinates this is the squared Euclidean norm, but the code itself uses this explicit polynomial. It does not conceal a geometric conclusion in a custom predicate.

Similarly, `weightedSlack` is the explicit finite sum of products of pairs in a list:

```lean
def weightedSlack : List (R × R) → R
  | [] => 0
  | p :: ps => p.1 * p.2 + weightedSlack ps
```

The pair components represent a weight and a slack when the theorem is applied geometrically. The definition itself has no polygon or convex-combination assumption.

## Four selected declarations

All names below have the prefix `ProjectionScalar69.`. Their complete Lean signatures, including universe parameters and every typeclass hypothesis, appear in [expected-statements.json](expected-statements.json); the statement check matched all four.

| Declaration | Exact mathematical content | Use in the hand argument |
| --- | --- | --- |
| `midpoint_normSq_identity` | (N(x+td,y+te)+N(x-td,y-te)=2N(x,y)+2t^2N(d,e)), where (N(x,y)=x^2+y^2). No order is required. | The algebraic identity behind two-sided scale perturbations. |
| `one_direction_strictly_increases` | If (t\ne0) and (d\ne0\lor e\ne0), at least one of the two perturbed squared norms is strictly larger than (N(x,y)). | Excludes a local radius maximum when the required two feasible opposite scale perturbations exist. Feasibility is not a conclusion of this lemma. |
| `pair_elimination` | If (A>0), (C<0), (As+Br\le1), and (Cs+Dr\le1), then ((AD-CB)r\le A-C). | Cancels the translation coordinate (s) by multiplying the two inequalities by (-C) and (A). |
| `weightedSlack_zero_forces_each_zero` | If every listed weight is strictly positive, every listed slack is nonnegative, and their weighted sum is zero, every listed slack is zero. | Transfers an active supporting inequality to every positive-weight constituent of a convex decomposition. |

Two scope details matter when applying these statements. The elimination lemma proves the undivided inequality; it does not assert positivity of (AD-CB), a quotient formula, feasibility, or attainment. It also assumes strict opposite signs for (A,C), so a zero-dual-weight boundary case needs a separate argument. The weighted-slack lemma does not require the weights to sum to one; in a convex-combination application, normalization and linearity must separately establish that the weighted slack is zero. Terms with zero weights must be discarded before using its conclusion.

## Audit coverage and trust boundary

The successful evidence records four distinct checks:

1. **Compilation:** the complete source module compiled with exit code zero.
2. **Expected-statement matching:** all four selected declarations matched the supplied target signatures, with statement-check exit code zero.
3. **Selected-declaration axiom audit:** every selected declaration had an empty `outside_allowlist` list. Each reported exactly `propext`, `Classical.choice`, and `Quot.sound`. No `sorryAx` or additional axiom appears in these reported dependency sets.
4. **Kernel replay:** `leanchecker --verbose SniperAuditSource` completed with exit code zero. Its recorded scope is exactly **`module-with-trusted-imports`**. This replay trusts the imported modules; it is not an independent replay of their entire transitive import closure.

The statement manifest also records the source-local definitions on which the selected types depend. The two norm statements depend on the displayed `normSq`; the weighted-slack statement depends on the displayed recursive definition and its generated helpers; the elimination statement has no source-local definition dependency. All reported local dependency frontiers are empty. Inspecting these definitions is part of checking that the matching types express the intended scalar claims.

There are **nine theorem declarations** in the source, and the complete module compiled. Only the four in the table were selected for the expected-statement and named axiom audit. The five further compiled supporting theorems are `pair_elimination_identity`, `normSq_nonneg`, `normSq_pos`, `pair_denominator_pos`, and `weightedSlack_nonneg`. They must not be presented as five additional independently matched targets.

## Remaining geometric formalization

The [projection-rigidity manuscript](../projection-rigidity-agent69.md) supplies the geometric argument in prose. This audit leaves the following connections outside Lean:

- Definitions of positive-radius regular polygons, their sides, containment, incidences, distinct boundary contacts, reflection axes, and the identification of complex scale with the two scalar coordinates.
- The four-dimensional containment polytope, its boundedness and interior, the correct supporting rows and lattice model, polar duality, and the imported Smilansky facet classification.
- Existence of the convex decompositions and feasible perturbations to which the scalar lemmas are applied, including the treatment of zero coefficients and collapsed placements.
- The argument ruling out a positive-dimensional face with constant nonzero scale, uniqueness of the centre over a projected vertex, the two alternating radial orbits, and the correspondence with strict local maxima.
- The translation from parameter placements to actual inner polygons, all local/global counts, and the original maximum-contact and equality-symmetry conclusions.

The formal progress is therefore precise: the scalar identities, strict-increase implication, elimination inequality, and positive-weight slack implication above have passed the recorded checks with their intended algebraic definitions. The complete polygon model and the geometric implications remain hand-proved and require their own formalization and review.

