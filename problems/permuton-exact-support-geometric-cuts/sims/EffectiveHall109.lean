import Std
namespace EffectiveHall109
theorem cross_balance (a aa ab ba : Nat)
    (hr : aa + ab = a) (hc : aa + ba = a) : ab = ba := by omega
theorem gate_upper (a aa ab ba f : Nat)
    (hr : aa + ab = a) (hc : aa + ba = a) (hg : ba <= f) : ab <= f := by omega
theorem gate_attained (a b f : Nat) (ha : f <= a) (hb : f <= b) :
    (a-f)+f=a ∧ f+(a-f)=a ∧ (b-f)+f=b ∧ f+(b-f)=b := by omega
theorem nonnegative_cost_zero (xs : List Nat) (h : xs.sum = 0) :
    ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    simp only [List.sum_cons] at h
    have ha : a = 0 := by omega
    have hs : as.sum = 0 := by omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with hx | hx
    · omega
    · exact ih hs x hx
theorem strict_edge_absent (w d : Nat) (h : w*d = 0) (hd : 0 < d) : w=0 := by
  rcases Nat.mul_eq_zero.mp h with hw | hz
  · exact hw
  · omega
theorem two_child_geometry (l r c : Nat) (h : l + 2*c <= r) :
    l <= l+c ∧ l+c <= r-c ∧ r-c <= r ∧ (l+c)-l=c ∧ r-(r-c)=c := by omega
theorem rational_threshold (num den : Nat) (h : 0 < num) (hd : 0 < den) :
    0 < num*den := Nat.mul_pos h hd
theorem diagonal_residual (a b m : Nat) (ha : m <= a) (hb : m <= b) :
    m + (a-m) = a ∧ m + (b-m) = b := by omega
#print axioms cross_balance
#print axioms gate_upper
#print axioms gate_attained
#print axioms nonnegative_cost_zero
#print axioms strict_edge_absent
#print axioms two_child_geometry
#print axioms rational_threshold
#print axioms diagonal_residual
end EffectiveHall109
