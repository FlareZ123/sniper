import Std

namespace HypertreeRepair40

theorem charge_base :
    ∀ d : Fin 6, let r := 6-d.val; let a := 9*r
      32*9*a ≥ (51+32*r)*(10+a) := by decide

theorem charge_monotone_cross (r a a0 : Nat)
    (hr : r ≤ 6) (ha : a0 ≤ a)
    (h : 32*9*a0 ≥ (51+32*r)*(10+a0)) :
    32*9*a ≥ (51+32*r)*(10+a) := by
  have hcoef : 51 + 32*r ≤ 32*9 := by omega
  obtain ⟨z, rfl⟩ := Nat.exists_eq_add_of_le ha
  simp only [Nat.mul_add] at *
  have hz : (51+32*r)*z ≤ (32*9)*z := Nat.mul_le_mul_right z hcoef
  omega

theorem large_charge (a : Nat) (h : 19 ≤ a) :
    32*9*a ≥ 51*(10+a) := by omega

theorem support_too_large : 29*51 > 46*32 := by decide

theorem total_excess_first (a dm : Nat)
    (h : 9*a ≤ 46+dm) (hd : 9*dm ≤ 28*a) : a ≤ 7 := by omega

theorem no_small_degree (a d : Nat) (ha : a ≤ 7)
    (hc : 72 ≤ 9*d+a) : 8 ≤ d := by omega

theorem total_excess_second (a : Nat) (h : 9*a ≤ 46) : a ≤ 5 := by omega

theorem large_excess_rank (a g b : Nat) (ha : 4 ≤ a)
    (hg : 27+9*a ≤ g) (hb : b+a ≤ 63) : b < g := by omega

theorem a3_schur (g h b : Nat) (hg : 54 ≤ g) (hh : 127 ≤ h+2*g)
    (hb : b ≤ 60) (hbg : g ≤ b) : 56*h > 140*(b-g)+117 := by omega

theorem degree_two_budget (tL tR H : Nat)
    (hH : 12 ≤ H) (h : 84+H ≤ 80+tL+tR) : 16 ≤ tL+tR := by omega

theorem dominance_exclusive (l r h : Nat)
    (hh : h ≤ 3) (hs : l+r+h ≤ 10) : ¬(7 ≤ l+h ∧ 7 ≤ r+h) := by omega

theorem repeated_label_bound (s t u : Nat) (hs : s ≤ 10) (ht : t ≤ 10)
    (h : 17+u ≤ s+t) : u ≤ 3 := by omega

theorem repeated_label_bound_one_large (s t u : Nat) (h : s+t ≤ 21)
    (hu : 17+u ≤ s+t) : u ≤ 4 := by omega

theorem complementary_labels (a b : Nat) (ha : a ≤ 3) (hb : b ≤ 3)
    (h : 0 < a → 0 < b → a=1 ∧ b=1) : a+b ≤ 3 := by
  by_cases ha0 : a=0
  · omega
  by_cases hb0 : b=0
  · omega
  obtain ⟨ha1,hb1⟩ := h (by omega) (by omega)
  omega

theorem triangle_overload (u : Nat) (hu : u ≤ 1) : 3*10 < 2*17-u := by omega

theorem disjoint_multi_overload (c : Nat) (hc : 2 ≤ c) (hc3 : c ≤ 3) :
    10 < (17-(5+c))+(1+c) := by omega

theorem disjoint_split_overload : 10 < (17-7)+2 := by decide

theorem small_dominant_split (tL tR mL mR : Nat)
    (h : 16 ≤ tL+tR) (hl : tL ≤ 6) (hr : tR ≤ 10)
    (hmL : tL ≤ 3*(mL-1)) (hmR : tR ≤ 3*(mR-1))
    (hm : mL+mR ≤ 8) : tL=6 ∧ tR=10 ∧ mL=3 ∧ mR=5 := by omega

theorem star_capacity (t u c S : Nat) (ht : 7 ≤ t) (hu : u ≤ 1)
    (hc : c ≤ 10) (h : c+t+3*(17-c) ≤ S+u) : 37 ≤ S := by omega

theorem final_star_contradiction (T C H : Nat)
    (hC : C+T ≤ 20) (hH : 18 ≤ H+C) (hB : 84+H ≤ 80+T) : False := by omega

theorem weighted_local_excess_two (s : Nat) (h : s ≤ 62) (ha : 56 ≤ s-9) : False := by omega

theorem weighted_local_excess_one (tL tR H : Nat)
    (hL : tL ≤ 11) (hR : tR ≤ 11) (hH : 11 ≤ H)
    (h : 84+H ≤ 71+tL+tR) : False := by omega

theorem general_q_eight_large (q T : Nat) (hq : 10 ≤ q)
    (h : 12*q+12 ≤ 8*(q+3)+T) (ht : T ≤ 2*(q+3)) : False := by omega

#print axioms charge_base
#print axioms charge_monotone_cross
#print axioms large_charge
#print axioms support_too_large
#print axioms total_excess_first
#print axioms no_small_degree
#print axioms total_excess_second
#print axioms large_excess_rank
#print axioms a3_schur
#print axioms degree_two_budget
#print axioms dominance_exclusive
#print axioms repeated_label_bound
#print axioms repeated_label_bound_one_large
#print axioms complementary_labels
#print axioms triangle_overload
#print axioms disjoint_multi_overload
#print axioms disjoint_split_overload
#print axioms small_dominant_split
#print axioms star_capacity
#print axioms final_star_contradiction
#print axioms weighted_local_excess_two
#print axioms weighted_local_excess_one
#print axioms general_q_eight_large

end HypertreeRepair40
