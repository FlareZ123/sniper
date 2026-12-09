import Std

namespace Necklace25

def totalP (xs : List (Nat × Nat)) : Nat := (xs.map Prod.fst).sum
def totalE (xs : List (Nat × Nat)) : Nat := (xs.map Prod.snd).sum

theorem excess_sum_of_pointwise (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, 2 * x.1 ≤ x.2) : 2 * totalP xs ≤ totalE xs := by
  induction xs with
  | nil => simp [totalP, totalE]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ x ∈ xs, 2 * x.1 ≤ x.2 := by
      intro x hx
      exact h x (by simp [hx])
    have hi := ih hx
    simp [totalP, totalE] at hi ⊢
    omega

theorem exists_low_excess (xs : List (Nat × Nat))
    (h : totalE xs < 2 * totalP xs) :
    ∃ x ∈ xs, x.2 < 2 * x.1 := by
  by_cases hn : ∃ x ∈ xs, x.2 < 2 * x.1
  · exact hn
  · have hw : ∀ x ∈ xs, 2 * x.1 ≤ x.2 := by
      intro x hx
      by_cases hf : 2 * x.1 ≤ x.2
      · exact hf
      · exact False.elim (hn ⟨x, hx, by omega⟩)
    have hh := excess_sum_of_pointwise xs hw
    omega

theorem half_sum_le (xs : List Nat) :
    2 * (xs.map (fun x => x / 2)).sum ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp
    omega

theorem local_extra_budget (xs : List Nat) (p : Nat)
    (h : xs.sum < 2*p) :
    (xs.map (fun x => x / 2)).sum ≤ p-1 := by
  have hh := half_sum_le xs
  omega

theorem incident_half_budget (ds : List Nat) (p : Nat)
    (h : (ds.map (fun d => d-2)).sum < 2*p)
    (hdeg : ∀ d ∈ ds, 2 ≤ d) :
    (ds.map (fun d => d/2)).sum ≤ ds.length+p-1 := by
  have hh : (ds.map (fun d => d/2)).sum =
      ds.length + (ds.map (fun d => (d-2)/2)).sum := by
    induction ds with
    | nil => simp
    | cons d ds ih =>
      have hd := hdeg d (by simp)
      have ht : ∀ e ∈ ds, 2 ≤ e := by
        intro e he
        exact hdeg e (by simp [he])
      have htl : (ds.map (fun d => d-2)).sum < 2*p := by
        simp at h
        omega
      have he := ih htl ht
      simp at he ⊢
      omega
  have he := local_extra_budget (ds.map (fun d => d-2)) p h
  simp [List.map_map, Function.comp_def] at he
  omega

-- The degree-excess identity gives strict slack as soon as a component exists.
theorem strict_global_excess (e v c p : Nat)
    (hc : 0 < c) (hcycle : e+c ≤ v+p) (hdeg : v ≤ e) :
    2*(e-v) < 2*p := by omega

-- Integer rounded counts in a common unit interval differ by at most one.
theorem rounded_count_diff (a b q : Nat)
    (ha : q ≤ a ∧ a ≤ q+1) (hb : q ≤ b ∧ b ≤ q+1) :
    (a : Int) - (b : Int) ≤ 1 := by omega

-- Per-threshold value contribution is bounded by the gap only if the
-- higher-valued bundle actually meets the threshold.
theorem threshold_contribution (a b q g : Nat)
    (ha : q ≤ a ∧ a ≤ q+1) (hb : q ≤ b ∧ b ≤ q+1) :
    (g : Int) * ((a : Int)-(b : Int)) ≤ if a = 0 then 0 else (g : Int) := by
  by_cases hz : a = 0
  · simp [hz]
    exact Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
  · simp [hz]
    have hd := rounded_count_diff a b q ha hb
    have hm := Int.mul_le_mul_of_nonneg_left hd (show 0 ≤ (g : Int) by omega)
    simpa using hm

#print axioms exists_low_excess
#print axioms local_extra_budget
#print axioms incident_half_budget
#print axioms strict_global_excess
#print axioms rounded_count_diff
#print axioms threshold_contribution
end Necklace25
