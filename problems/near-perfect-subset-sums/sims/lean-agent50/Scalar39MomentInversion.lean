import Scalar39MomentBridge

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

-- A finite-field point indicator, checked for all residue labels.
theorem indicator11 (a x : Nat) (ha:a<11) (hx:x<11) :
    ((List.range 11).map fun k => a^k*x^(10-k)).sum%11 = if a=x then 0 else 1 :=
  (show ∀ (a x:Fin 11), ((List.range 11).map fun k => a.val^k*x.val^(10-k)).sum%11 = if a.val=x.val then 0 else 1 by decide +kernel) ⟨a,ha⟩ ⟨x,hx⟩

theorem sum_map_indicator (xs : List Nat) (x : Nat) :
    (xs.map fun a => if a=x then 0 else 1).sum + xs.count x=xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    by_cases h:a=x <;> simp [h,List.count_cons] <;> omega

theorem moment_invert (xs : List Nat) (hm:xs.length=78) (hv:∀ a∈xs,a<11) (x : Nat) (hx:x<11) :
    xs.count x%11=(12-((List.range 11).map fun k => (labelMoment xs k%11)*x^(10-k)).sum%11)%11 := by
  have he : ((List.range 11).map fun k => (labelMoment xs k%11)*x^(10-k)).sum%11 =
      (xs.map fun a => if a=x then 0 else 1).sum%11 := by
    calc
      _ = ((List.range 11).map fun k => labelMoment xs k*x^(10-k)).sum%11 := by
        apply sum_map_modEq
        intro k hk
        rw [Nat.mul_mod (labelMoment xs k%11),Nat.mod_mod,← Nat.mul_mod]
      _ = (xs.map fun a => ((List.range 11).map fun k => a^k*x^(10-k)).sum).sum%11 := by
        rw [sum_swap_nat]
        congr 1
        congr 1
        apply List.map_congr_left
        intro k hk
        rw [sum_map_scale_right_nat,labelMoment]
      _ = _ := by
        apply sum_map_modEq
        intro a ha
        rw [indicator11 a x (hv a ha) hx]
        split <;> decide
  rw [he]
  have hs := sum_map_indicator xs x
  rw [hm] at hs
  omega

-- Convert indexed label lists to their exact multiplicity vectors.
def profile (xs : List Nat) : List Nat := (List.range 11).map xs.count

theorem profile_length (xs : List Nat) : (profile xs).length=11 := by simp [profile]

theorem getD_profile (xs : List Nat) (x : Nat) (hx:x<11) : (profile xs).getD x 0=xs.count x := by
  simp [profile,List.getD_eq_getElem?_getD,List.getElem?_map,List.getElem?_range,hx]

theorem profile_perm (xs : List Nat) (hv:∀ a∈xs,a<11) : (labels (profile xs)).Perm xs := by
  apply List.perm_iff_count.mpr
  intro x
  rw [labels_count]
  by_cases hx:x<11
  · exact getD_profile xs x hx
  · have hnot:x∉xs := fun h => hx (hv x h)
    have he:x≥(profile xs).length := by rw [profile_length]; omega
    simp [List.getD_eq_getElem?_getD,List.getElem?_eq_none he,List.count_eq_zero.mpr hnot]

theorem profile_sum (xs : List Nat) (hv:∀ a∈xs,a<11) : (profile xs).sum=xs.length := by
  have h := (profile_perm xs hv).length_eq
  rw [labels_eq,highLabels_length] at h
  exact h

#print axioms moment_invert
#print axioms profile_perm
#print axioms profile_sum
end Scalar39Agent50
