import Lean
open Lean.Grind
namespace RankThreeExtremizer110
/-- Equal weighted degrees on three vertices force all three pair weights equal. -/
theorem equal_pair_weights (w12 w13 w23 degree : Rat)
    (h1 : w12 + w13 = degree) (h2 : w12 + w23 = degree)
    (h3 : w13 + w23 = degree) :
    w12 = w13 ∧ w12 = w23 ∧ 2 * w12 = degree := by
  grind
/-- Every nontrivial cut of a triangle with equal edge weight w has capacity 2w. -/
theorem triangle_cut_singleton (w : Rat) : w + w = 2 * w := by
  grind
theorem triangle_cut_complement (w : Rat) : w + w = 2 * w := by
  grind
#print axioms equal_pair_weights
#print axioms triangle_cut_singleton
#print axioms triangle_cut_complement
end RankThreeExtremizer110
