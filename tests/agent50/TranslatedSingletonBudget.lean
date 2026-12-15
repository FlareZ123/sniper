import Lean
set_option maxHeartbeats 0
namespace TranslatedSingletonBudget

def sumSupport (A : Int → Prop) (z : Int) : Prop :=
  ∃ x y, A x ∧ A y ∧ z = x + y

def diffSupport (A : Int → Prop) (z : Int) : Prop :=
  ∃ x y, A x ∧ A y ∧ z = x - y

def reflectionFringe (A : Int → Prop) (c x : Int) : Prop :=
  A x ∧ ¬ A (c - x)

theorem near_reflection_sum_cover (A : Int → Prop) (c z : Int)
    (h : sumSupport A z) :
    diffSupport A (c - z) ∨ sumSupport (reflectionFringe A c) z := by
  rcases h with ⟨x, y, hx, hy, hxy⟩
  by_cases hxq : A (c - x)
  · left
    refine ⟨c - x, y, hxq, hy, ?_⟩
    omega
  · by_cases hyq : A (c - y)
    · left
      refine ⟨x, c - y, hx, hyq, ?_⟩
      omega
    · right
      exact ⟨x, y, ⟨hx, hxq⟩, ⟨hy, hyq⟩, hxy⟩

theorem nonempty_reflection_budget (p r : Nat) (hp : 0 < p)
    (h : 2*r*p < p*(p+1)/2) : 4*r ≤ p := by
  have hfour : 4*r = 2*(2*r) := by omega
  have hmul : p*(4*r) < p*(p+1) := by
    calc
      p*(4*r) = 2*(2*r*p) := by rw [hfour]; ac_rfl
      _ < 2*(p*(p+1)/2) := Nat.mul_lt_mul_of_pos_left h (by omega)
      _ ≤ p*(p+1) := Nat.mul_div_le (p*(p+1)) 2
  by_cases hlt : 4*r < p+1
  · omega
  · have hp1 : p+1 ≤ 4*r := by omega
    have hle : p*(p+1) ≤ p*(4*r) := Nat.mul_le_mul_left p hp1
    omega

theorem empty_reflection_budget (m r : Nat) (hr : 0 < r) (hm : 2 ≤ m)
    (h : 2*r*m < (m-1)*(m-2)/2 + 1) : 4*r ≤ m := by
  by_cases hbad : m < 4*r
  · have hmle : m ≤ 4*r-1 := by omega
    have hprod : (m-1)*(m-2) ≤ m*(4*r-3) := by
      apply Nat.mul_le_mul
      · omega
      · omega
    have hthree : 2 ≤ 3*m := by omega
    have hsmall : m*(4*r-3)+2 ≤ 4*r*m := by
      calc
        m*(4*r-3)+2 ≤ m*(4*r-3)+3*m := Nat.add_le_add_left hthree _
        _ = m*((4*r-3)+3) := by rw [Nat.mul_add]
        _ = m*(4*r) := by congr 1; omega
        _ = 4*r*m := by ac_rfl
    have hdouble : 2*((m-1)*(m-2)/2 + 1) ≤ 4*r*m := by
      calc
        2*((m-1)*(m-2)/2 + 1)
            = 2*((m-1)*(m-2)/2)+2 := by omega
        _ ≤ (m-1)*(m-2)+2 := by
            have hdiv := Nat.mul_div_le ((m-1)*(m-2)) 2
            omega
        _ ≤ m*(4*r-3)+2 := by omega
        _ ≤ 4*r*m := hsmall
    have hbound : (m-1)*(m-2)/2 + 1 ≤ 2*r*m := by omega
    omega
  · omega

#print axioms near_reflection_sum_cover
#print axioms nonempty_reflection_budget
#print axioms empty_reflection_budget
end TranslatedSingletonBudget
