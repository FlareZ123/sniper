import Lean
open Lean
def localSlack (p d : Int) : Int := 2 * (42 - 2*p + 5*d)
theorem local_slack_nonneg (p d : Int)
    (hp : 0 <= p) (hple : p <= 28) (hd : 0 <= d)
    (hcase2 : 22 <= p -> p <= 26 -> 2 <= d)
    (hcase3 : 27 <= p -> 3 <= d) :
    0 <= localSlack p d := by
  unfold localSlack
  by_cases h : p <= 21
  · omega
  · by_cases h' : p <= 26
    · have h22 : 22 <= p := by omega
      have hd' := hcase2 h22 h'
      omega
    · have h27 : 27 <= p := by omega
      have hd' := hcase3 h27
      omega
theorem local_slack_even (p d : Int) :
    ∃ z : Int, localSlack p d = 2*z := by
  exact ⟨42 - 2*p + 5*d, rfl⟩
theorem nine_set_slack_residue (pX TX S : Int)
    (hS : S = 36*2184 - 940*pX - 30*TX) : S % 10 = 4 := by
  omega
theorem nine_set_slack_ge_four (pX TX S : Int)
    (hS : S = 36*2184 - 940*pX - 30*TX)
    (hnonneg : 0 <= S) : 4 <= S := by
  omega
#print axioms local_slack_nonneg
#print axioms local_slack_even
#print axioms nine_set_slack_residue
#print axioms nine_set_slack_ge_four
