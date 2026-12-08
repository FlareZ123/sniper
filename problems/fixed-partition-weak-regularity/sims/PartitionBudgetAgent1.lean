import Std

namespace PartitionBudgetAgent1

theorem repeated_le_budget (m r missing singleton repeated uses : Nat)
    (labels : missing + singleton + repeated = m)
    (cells : singleton + uses = m+r) (multiple : 2*repeated ≤ uses) :
    repeated ≤ missing+r := by omega

theorem omitted_repeats_le_missing (r missing repeated : Nat)
    (h : repeated ≤ missing+r) : repeated - min repeated r ≤ missing := by omega

theorem exactly_two (m r singleton repeated uses : Nat)
    (labels : singleton + repeated = m)
    (cells : singleton + uses = m+r) (num_repeated : repeated = r) :
    uses = 2*repeated := by omega

theorem budget_account (E s single dup missingMass : Rat)
    (htri : s ≤ E + single + dup)
    (hs : single + missingMass ≤ E)
    (hd : dup ≤ missingMass) : s ≤ 2*E := by grind

theorem bound_h_sq (h t D : Rat)
    (hh0 : 0 ≤ h) (hh1 : h ≤ 1) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (hD : 0 ≤ D) (hht : h ≤ t+2*D) : h*h ≤ t*t+4*D := by
  by_cases hle : h ≤ t
  · have h1 := Rat.mul_le_mul_of_nonneg_right hle hh0
    have h2 := Rat.mul_le_mul_of_nonneg_left hle ht0
    grind
  · have hd : 0 ≤ h-t := by grind
    have hsum : h+t ≤ 2 := by grind
    have p := Rat.mul_le_mul_of_nonneg_left hsum hd
    have q : (h-t)*(h+t) = h*h-t*t := by grind
    have z : (h-t)*2 ≤ 4*D := by grind
    grind

theorem slack_lower (t α : Rat) (h0 : 0 ≤ t) (ha : 0 ≤ α)
    (h : t ≤ 1-α) : α ≤ 1-t*t := by
  have ht1 : t ≤ 1 := by grind
  have p := Rat.mul_le_mul_of_nonneg_right ht1 h0
  grind

theorem residual_bound (b α D labelErr h t : Rat)
    (hb : 0 ≤ b) (hb1 : b ≤ 1/16) (hD : 0 ≤ D)
    (hlabel : labelErr ≤ 3*D/2)
    (hh : h*h ≤ t*t+4*D) (ht : α ≤ 1-t*t) :
    b*(1-h*h)/4-labelErr ≥ b*α/4-2*D := by
  have p := Rat.mul_le_mul_of_nonneg_left hh hb
  have q := Rat.mul_le_mul_of_nonneg_left ht hb
  have r := Rat.mul_le_mul_of_nonneg_right hb1 hD
  grind

#print axioms repeated_le_budget
#print axioms omitted_repeats_le_missing
#print axioms exactly_two
#print axioms budget_account
#print axioms bound_h_sq
#print axioms slack_lower
#print axioms residual_bound
end PartitionBudgetAgent1
