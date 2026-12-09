import Std

namespace IntervalRoundingAgent7

theorem mass_endpoint_poly (n : Int) :
  (26*(n+5)-9)^2 - 225*(2*(n+5)^2+3*(n+5)) =
    226*n^2+1117*n+16 := by
  grind

theorem mass_shrink (m : Nat) (hm : 5 ≤ m) :
    45*(2*m*m+3*m) ≤ 13*(3*m)*(3*m) := by
  have h := Nat.mul_le_mul_right (27*m) hm
  grind

end IntervalRoundingAgent7

namespace IntervalRoundingAgent7

theorem exchange_count_strict (p q K d : Nat)
    (hp : p+2 ≤ K) (hq : K+1 ≤ q) (hd : d ≤ 1) :
    p < p+q+d-K ∧ p+q+d-K < q := by omega

theorem endpoint_square (m : Int) (hm : 5 ≤ m) :
    225*(2*m^2+3*m) ≤ (26*m-9)^2 := by
  have h := mass_endpoint_poly (m-5)
  have hn : 0 ≤ m-5 := by omega
  have hs : 0 ≤ (m-5)^2 := by have hh := Int.mul_nonneg hn hn; grind
  grind

theorem right_endpoint_slack (m : Nat) (hm : 5 ≤ m) :
    36*m+9 ≤ 9*m*m := by
  have h := Nat.mul_le_mul_right (9*m) hm
  grind

theorem vertex_shrink (F k : Nat) (h : 2*k+1 ≤ F) : k < F := by omega

theorem vertex_potential_identity (t k : Rat) :
  2*t*t+8*k*k-8*t*k = 2*(t-2*k)^2 := by grind

def frac (ss : List Nat) : Nat := (ss.filter (fun s => decide (1 < s))).length

theorem support_surplus (ss : List Nat) (h : ∀ s ∈ ss, 1 ≤ s) :
    ss.length + frac ss ≤ ss.sum := by
  induction ss with
  | nil => decide
  | cons s ss ih =>
    have hs := h s (by simp)
    have ht : ∀ a ∈ ss, 1 ≤ a := fun a ha => h a (by simp [ha])
    have hi := ih ht
    unfold frac at hi ⊢
    by_cases h2 : 1 < s <;> simp [h2] <;> omega

#print axioms mass_endpoint_poly
#print axioms mass_shrink
#print axioms exchange_count_strict
#print axioms endpoint_square
#print axioms right_endpoint_slack
#print axioms vertex_potential_identity
#print axioms support_surplus
end IntervalRoundingAgent7
