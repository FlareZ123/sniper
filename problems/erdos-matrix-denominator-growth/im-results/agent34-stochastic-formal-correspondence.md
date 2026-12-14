# Agent 34: finite stochastic contraction and positivity

14 December 2026. **Status: the full unbounded finite-matrix implication is kernel checked in Lean 4.36.0-rc2.** This closes the stochastic positivity bridge used in the counting construction. Previously frozen modules are unchanged.

## Checked theorem

For every positive dimension `n`, let `P` be an `n×n` stochastic matrix over an ordered field: its entries are nonnegative and every row sums to one. Suppose every pair of rows has a common nonnegative subrow of total mass at least `5/6`. If actual finite vectors satisfy

\[
u+Pu=c,\qquad \frac1{45m}\le c_i\le\frac1{25m},\qquad m>0,
\]

then every coordinate satisfies

\[
u_i\ge\frac1{2250m}>0.
\]

The theorem does not assume nonnegativity of `u`. It constructs the minimum and maximum indices internally. The scale `m` may be any positive field element, so a positive integer scale is a special case.

```lean
theorem stochastic_system_positive_finite (n : Nat) (hn : 0 < n)
    (P : Fin n → Fin n → K) (u c : Fin n → K)
    (hP : Stochastic n P) (hcommon : CommonMass n P)
    (hsystem : ∀ i, u i + applyMatrix n P u i = c i)
    (m : K) (hm : 0 < m)
    (hc : ∀ i, 1/(45*m) ≤ c i ∧ c i ≤ 1/(25*m)) :
    ∀ i, 1/(2250*m) ≤ u i ∧ 0 < u i
```

The ambient assumptions are Lean's standard `Lean.Grind.Field K`, linear order, compatibility of strict and nonstrict order, and `Lean.Grind.OrderedRing K`. Only `Std` is imported; Mathlib is not used.

## Actual finite sums and common mass

`finiteSum n f` is the sum over `Fin n`, defined by removing the first index and recursively summing the remaining indices. Addition, subtraction, scalar-multiplication, and monotonicity laws are proved in the file. `dot n a u` is `Σ_j a_j u_j`, and `applyMatrix n P u i` is exactly `Σ_j P_ij u_j`.

`Stochastic n P` means

```lean
∀ i, (∀ j, 0 ≤ P i j) ∧ finiteSum n (P i) = 1
```

`CommonMass n P` means that for every pair `i,k` there exists an actual vector `q : Fin n → K` satisfying

```lean
(∀ j, 0 ≤ q j ∧ q j ≤ P i j ∧ q j ≤ P k j) ∧
5 ≤ 6 * finiteSum n q
```

The mass inequality is exactly the denominator-cleared form of `Σ_jq_j≥5/6`. One may take `q_j=min(P_ij,P_kj)` in the familiar minimum-overlap formulation. The file accepts an explicit common-subrow witness and does not assume the contraction conclusion in that definition.

`Extrema n u imin imax` asserts `u_imin≤u_j≤u_imax` for every index. `exists_extrema` proves existence for every nonempty finite vector. `oscillation n u imin imax` is then `u_imax-u_imin`. The oscillation theorem uses such attaining indices; the final positivity theorem chooses them internally.

## Checked proof chain

For two stochastic rows `a,b` with common subrow `q`, the residual rows `a-q` and `b-q` are nonnegative and have equal mass `r=1-Σ_jq_j≤1/6`. If `L≤u_j≤U`, finite-sum monotonicity proves

\[
rL\le\sum_j(a_j-q_j)u_j\le rU,
\qquad
rL\le\sum_j(b_j-q_j)u_j\le rU.
\]

Subtracting cancels `Σ_jq_ju_j`, giving

\[
\sum_ja_ju_j-\sum_jb_ju_j\le r(U-L)\le(U-L)/6.
\]

`common_mass_contraction` proves this using the actual finite sums. `matrix_pairwise_contraction` applies it to arbitrary row indices. `matrix_oscillation_le_sixth` then proves the exact fractional inequality

\[
\operatorname{osc}(Pu)\le\operatorname{osc}(u)/6.
\]

Both denominator-cleared and fractional forms are checked.

For the system, put `L=min u`, `U=max u`, `W=U-L`, and suppose generally `a≤c_i≤b`. Subtracting the equations at maximum and minimum indices and applying the pairwise contraction gives `5W≤6(b-a)`. At a minimum index, row normalization gives `(Pu)_min≤U`, hence `a≤L+U`. Therefore

\[
10L=5(L+U)-5W\ge5a-6(b-a)=11a-6b.
\]

`stochastic_system_lower_bound` proves `11a-6b≤10u_i` for every coordinate. Substituting `a=1/(45m)` and `b=1/(25m)` gives the exact constant `1/(2250m)`. All nonzero-denominator conditions, multiplications by positive quantities, reciprocal conversion, and strict positivity are checked.

This is an unbounded structural proof over arbitrary finite vectors, with no numerical matrix examples substituted into the main theorem.

## Validation and application scope

`Agent34StochasticPositivity.lean` compiled with exit status **0**, produced an `.olean`, and printed the theorem type and dependency audit. Final compilation took **0.937568 seconds**. The principal theorems use only standard Lean `propext`, `Classical.choice`, and `Quot.sound`. There is no `sorry`, `native_decide`, or custom axiom. Source and log pins are in `agent34-stochastic-formal-manifest.json`.

The concrete counting construction must still establish its stochastic rows and common-subrow witnesses, its equation `u+Pu=c`, positive scale, and the stated `c` bounds. These are explicit application hypotheses. This file does not establish existence of a system solution, nor the separate determinant, distinctness, word-counting, or denominator-extraction arguments. It proves positivity of **every** solution satisfying the finite-matrix hypotheses.

No additional persistent reviewer identity or solution-count increment is claimed by this formal reinforcement.
