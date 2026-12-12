import Std.Tactic

namespace BlockProduct32
-- Quantitative slack in the small-defect case of the triple product lemma.
theorem tiny_slack : (2 : Nat) * 2048 * 3072^2 < 10^20 := by decide
theorem minority_slack : (1023 : Nat) > 2*55 := by decide
theorem two_positive_slack : (49 : Nat) <= 1+48 := by decide

-- If Q >= 12 then Q/2 - 3 >= Q/4 (four times the inequality).
theorem large_product_slack (Q : Nat) (h : Q >= 12) : 2*Q >= Q+12 := by omega

-- Clipping a falling-factorial slot costs at most a constant times 1/m.
theorem slot_denominator (m h : Nat) (hm : h < m) (hh : h <= 2) : m <= 3*(m-h) := by omega

-- Sampling noise summed over all selections charges each removed vertex
-- at most three times its inverse initial class size.
theorem profile_noise (r : Nat) (hr : r <= 3) : r*r <= 3*r := by
  have h := Nat.mul_le_mul_right r hr
  exact h

-- Telescoping the integer budget along a single class.
theorem count_budget (m : Nat) (rs : List Nat) (h : rs.sum <= m)
    (hr : forall r, r ∈ rs -> r <= 3) : (rs.map (fun r => r*r)).sum <= 3*m := by
  induction rs generalizing m with
  | nil => simp
  | cons r rs ih =>
    simp only [List.sum_cons] at h
    have htail : rs.sum <= m-r := by omega
    have hrt : forall x, x ∈ rs -> x <= 3 := by
      intro x hx
      exact hr x (by simp [hx])
    have ht := ih (m-r) htail hrt
    have hq := profile_noise r (hr r (by simp))
    simp only [List.map_cons, List.sum_cons]
    omega

#print axioms tiny_slack
#print axioms minority_slack
#print axioms two_positive_slack
#print axioms large_product_slack
#print axioms slot_denominator
#print axioms profile_noise
#print axioms count_budget
end BlockProduct32
