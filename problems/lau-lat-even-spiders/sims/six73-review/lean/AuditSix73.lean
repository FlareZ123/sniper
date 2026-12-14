import SpiderSix6

namespace SixReview73

theorem original_exact_two_closed_type :
    ∀ (k : Nat), 3 ≤ k →
      ((∃ (h H O : Nat) (ls : List SpiderSix6.Leg),
          SpiderSix6.Two k h H O ls) ↔ k ≤ 38) :=
  SpiderSix6.exact_two

theorem original_universal_exclusion_closed_type :
    ∀ (k h H O : Nat) (ls : List SpiderSix6.Leg), 39 ≤ k →
      ¬ SpiderSix6.Two k h H O ls :=
  SpiderSix6.no_two

#check @SpiderSix6.exact_two
#check @SpiderSix6.no_two
#print SpiderSix6.Two
#print SpiderSix6.RowOK
#print axioms SpiderSix6.cutoff_poly
#print axioms SpiderSix6.no_two
#print axioms SpiderSix6.exact_two
#print axioms original_exact_two_closed_type
#print axioms original_universal_exclusion_closed_type

end SixReview73
