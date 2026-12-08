import Std.Tactic

-- Arithmetic consequences of the analytic core/twist and socle identities.
theorem one_action_residue (d a : Nat) (hd : 3 <= d) (ha : 1 <= a) :
    d <= (d-2)*a + (d-1) := by
  have hm := Nat.mul_le_mul_left (d-2) ha
  simp at hm
  omega

theorem one_action_residue_strict (d a : Nat) (hd : 4 <= d) (ha : 1 <= a) :
    d < (d-2)*a + (d-1) := by
  have hm := Nat.mul_le_mul_left (d-2) ha
  simp at hm
  omega

theorem two_action_lower (d s h : Nat) (hd : 3 <= d) (hs : 1 <= s) (hhs : s <= h) :
    d-1 <= 1 + h + (d-3)*s := by
  have hm := Nat.mul_le_mul_left (d-3) hs
  simp at hm
  omega

theorem two_action_equality (d s h : Nat) (hd : 3 <= d) (hs : 1 <= s) (hhs : s <= h) :
    (1 + h + (d-3)*s = d-1) <-> (s=1 /\ h=1) := by
  have hm := Nat.mul_le_mul_left (d-3) hs
  simp at hm
  constructor
  · intro he
    omega
  · intro he
    obtain ⟨rfl,rfl⟩ := he
    simp
    omega

theorem two_action_gap (d s h : Nat) (hd : 3 <= d) (hs : 1 <= s) (hhs : s <= h)
    (hn : ¬ (s=1 /\ h=1)) : d <= 1+h+(d-3)*s := by
  have hl := two_action_lower d s h hd hs hhs
  have he := two_action_equality d s h hd hs hhs
  omega

theorem high_image_gain (d k : Nat) (hk : 3 <= k) (hkd : k <= d) :
    d <= (d-k) + k*(k-1)/2 := by
  have hm : 2*k <= k*(k-1) := by
    have h := Nat.mul_le_mul_left k (show 2 <= k-1 by omega)
    simpa [Nat.mul_comm] using h
  omega

theorem multiple_rank_gain (d a : Nat) (hd : 3 <= d) (ha : 2 <= a) :
    d-1 <= (d-2)*a := by
  have hm := Nat.mul_le_mul_left (d-2) ha
  simp [Nat.mul_two] at hm
  omega

theorem first_principal_gap (p r : Nat) (hp : 2 <= p) (hr : p < r) (hr' : r < 2*p-1) :
    r ≠ p /\ r < 2*p-1 := by omega

theorem second_principal_gap (p r : Nat) (hp : 3 <= p) (hr : 2*p < r) (hr' : r < 3*p-2) :
    r ≠ 2*p-1 /\ r ≠ 2*p /\ r < 3*p-2 := by omega

#print axioms one_action_residue
#print axioms one_action_residue_strict
#print axioms two_action_lower
#print axioms two_action_equality
#print axioms two_action_gap
#print axioms high_image_gain
#print axioms multiple_rank_gain
#print axioms first_principal_gap
#print axioms second_principal_gap
