# Kernel-checked finite arithmetic for the sharp twelve-facet construction

Companion to [the exact construction](sharp-twelve-facet-counterexample-agent39.md), unchanged proof blob `e49847402e2992695db75f6c8b6a79dff64b5607` and rational replay `83881f1bfa2cbe532769ff9422608b115d04c100`. The finite checks were reimplemented in Lean 4.36.0-rc2 (b35cb10), with transparent reduced fractions, cross multiplication, exact determinant/vertex/slack arithmetic, and exact interpolation. The checked aggregate is:

```lean
theorem complete_finite_certificate :
  supportCheck = true ∧ expectedCounts = true ∧ allFanCheck = true ∧
  allAreaCheck = true ∧ allContractCheck = true
```

Actual `#print axioms` output:

```
'Schneider12Facet39.complete_finite_certificate' depends on axioms: [propext, Classical.choice, Quot.sound]
```

All 142 component checks use `by decide` (kernel reduction), with no `sorry`, no `native_decide`, and no compiler-evaluation axioms in the aggregate. The generator inserts rational matrices and vertex lists obtained from the earlier exact Python replay, but the kernel independently checks every entry against the determinant and cycle formulas; the inserted data are not trusted hypotheses.

* 55 chunks exhaust all 220 triples of the 12 normals. The 60 singular, 20 feasible, 140 excluded counts are checked separately; feasible/excluded cases have strict margin 10^-7 throughout the support box.
* All 12 facet cycles are checked for length five, distinctness, equality to the complete feasible incident triple set, consecutive adjacency, and positive orientation.
* 36 coefficient-row checks cover the 432 entries of the 12 area quadratic forms, including antipodal equality. All six antipodal odd-area values are checked and strictly negative.
* 30 contraction checks verify the Jacobian and residual against the quadratic forms, and the six rows of each of the three norm bounds. The two scalar contraction inequalities are checked together. The support box and nondegeneracy check is separate.

The new contraction uses the explicit rounded rational matrix L (denominator 10^8), independently verified rather than requiring exact inversion. Write F(s)_i=s^T Q_i s+b_i, J=DF(s0), r=10^-10. The certificate establishes
||L F(s0)||_infty < eta=10^-11,
||I-LJ||_infty < delta=10^-5,
max_i sum_jk |sum_l L_il (Q_l)_jk| < C=100,
eta+delta*r+C*r^2<r, delta+2*C*r<1.
The map T(y)=y-LF(s0+y) therefore maps the closed infinity ball of radius r strictly into itself and is a contraction: its constant part has norm bounded by eta, its linear part by delta, its quadratic part by C||y||^2, and the quadratic difference by C(||y||+||z||)||y-z||. A real fixed point yields LF=0. Since ||I-LJ||<1, LJ is injective (LJx=0 implies ||x||<=delta||x||), hence invertible in dimension six; L is invertible, so F=0. The fixed point therefore yields precisely the exact support solution used in the unchanged manuscript, with both K and D in the certified fan box. No assumption of exact inversion is hidden.

The custom fraction representation stores an integer numerator and natural denominator minus one, so denominators are positive. Arithmetic uses gcd normalization, with integer division exact on the gcd; division by determinant is only used on verified nonzero triples (cycle vertices are feasible triples). Boolean comparisons are rational cross multiplications. This is a finite rational arithmetic formalization; the geometric implications, real fixed-point theorem, and general normal-fan lower bound remain rigorous prose rather than a full formalization of convex bodies in Lean.

## Reproduction

The following two sources are pinned:
- [Lean template](../sims/Schneider12Facet39.lean), blob `e62f2ca3488010e5f2ec1a72ede817255698cb59`. Its five direct standalone quick checks use native computation and are **not** the kernel-only theorem.
- [Kernel generator](../sims/Schneider12Facet39Kernel.py), blob `8b9884eeaa3e3c8c03d73efe57e5aa865695d565`.

With SymPy installed and Lean on PATH:

```sh
cd problems/schneider-blaschke-central-symmetral/sims
python3 Schneider12Facet39Kernel.py /tmp/schneider12-kernel
cd /tmp/schneider12-kernel
export LEAN_PATH="$PWD"
lean --error=hasSorry -o Schneider12Facet39Data.olean Schneider12Facet39Data.lean
lean --error=hasSorry -o Schneider12Facet39Fan.olean Schneider12Facet39Fan.lean
for i in 0 1 2 3 4 5; do
  lean --error=hasSorry -o Schneider12Facet39Area$i.olean Schneider12Facet39Area$i.lean || exit 1
done
lean --error=hasSorry -o Schneider12Facet39Contract.olean Schneider12Facet39Contract.lean
lean --error=hasSorry Schneider12Facet39All.lean
```

All commands completed successfully locally on 2026-12-13. The upper-bound witness is independent of the A68 and A9 constructions; the sharp minimum as a companion is already internally accepted via A39 lower bound and A68 upper bound with A130/A114 independent ACCEPTs. This new certificate does not add another original count, nor claim independent review of its own code.
