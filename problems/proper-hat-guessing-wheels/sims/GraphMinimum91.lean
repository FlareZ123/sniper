import Std
set_option warningAsError true

namespace GraphMinimum91

/-- One step in the signed excess comparison. The integer denominator is
    allowed to depend on the added vertex. -/
theorem normalized_step {k s ia ib iu da db du : Int}
    (hk : 0 < k) (hs : 0 <= s) (ha : 0 < ia)
    (hI : k * iu = k * ia - s * ib)
    (hD : k * da - s * db <= k * du)
    (hprev : db * ia <= da * ib) : da * iu <= du * ia := by
  have h1 := Int.mul_le_mul_of_nonneg_left hprev hs
  have h2 := Int.mul_le_mul_of_nonneg_right hD (Int.le_of_lt ha)
  have h3 : k * (da * iu) = k * da * ia - s * (da * ib) := by
    calc
      k * (da * iu) = da * (k * iu) := by ac_rfl
      _ = da * (k * ia - s * ib) := by rw [hI]
      _ = _ := by rw [Int.mul_sub]; congr 1 <;> ac_rfl
  have h4 : (k * da - s * db) * ia = k * da * ia - s * (db * ia) := by
    rw [Int.sub_mul]; congr 1 <;> ac_rfl
  have h5 : k * du * ia = k * (du * ia) := by ac_rfl
  rw [h4, h5] at h2
  have h6 : k * (da * iu) <= k * (du * ia) := by omega
  exact Int.le_of_mul_le_mul_left h6 hk

theorem normalized_trans {ia ib ic da db dc : Int}
    (hb : 0 < ib) (hab : da * ib <= db * ia)
    (hbc : db * ic <= dc * ib) (ha : 0 <= ia) (hc : 0 <= ic) :
    da * ic <= dc * ia := by
  have h1 := Int.mul_le_mul_of_nonneg_right hab hc
  have h2 := Int.mul_le_mul_of_nonneg_right hbc ha
  have e1 : da * ib * ic = ib * (da * ic) := by ac_rfl
  have e2 : db * ia * ic = db * ic * ia := by ac_rfl
  have e3 : dc * ib * ia = ib * (dc * ia) := by ac_rfl
  rw [e1,e2] at h1
  rw [e3] at h2
  exact Int.le_of_mul_le_mul_left (Int.le_trans h1 h2) hb

/-- Heterogeneous vertex-dependent rates, and signed excesses. -/
theorem normalized_excess {A : Type} (rank : A → Nat) (sub : A → A → Prop)
    (I D : A → Int)
    (hpos : ∀ a, 0 < I a)
    (hparent : ∀ a u, sub a u → a ≠ u →
      ∃ v t k s, sub a v ∧ sub t v ∧ rank v < rank u ∧
        0 < k ∧ 0 <= s ∧
        k * I u = k * I v - s * I t ∧
        k * D v - s * D t <= k * D u) :
    ∀ a u, sub a u → D a * I u <= D u * I a := by
  have h : ∀ n : Nat, ∀ u, rank u = n → ∀ a, sub a u →
      D a * I u <= D u * I a := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro u hu a hau
      by_cases he : a = u
      · subst a; exact Int.le_refl _
      · obtain ⟨v,t,k,s,hav,htv,hr,hk,hs,hi,hd⟩ := hparent a u hau he
        have hv : rank v < n := by omega
        have hav' := ih (rank v) hv v rfl a hav
        have htv' := ih (rank v) hv v rfl t htv
        have hvu := normalized_step hk hs (hpos v) hi hd htv'
        exact normalized_trans (hpos v) hav' hvu (Int.le_of_lt (hpos a)) (Int.le_of_lt (hpos u))
  exact fun a u ha => h (rank u) u rfl a ha

/-- The nonnegative weighted sum of local contraction excesses. -/
theorem correction_nonneg {A : Type} (L : List A) (c d : A → Int)
    (hc : ∀ a ∈ L, 0 <= c a) (hd : ∀ a ∈ L, 0 <= d a) :
    0 <= (L.map (fun a => c a * d a)).sum := by
  induction L with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 := Int.mul_nonneg (hc a (by simp)) (hd a (by simp))
    have h2 := ih (fun x hx => hc x (by simp [hx])) (fun x hx => hd x (by simp [hx]))
    omega

/-- Exact partition-counting identities plus the one-hit capacity inequality
    imply the vertex-dependent excess recurrence. -/
theorem contraction_step {k s fs fu ft js ju jt cf cj : Int}
    (_hk : 0 < k) (hs : 0 <= s)
    (hF : k * (fs-fu) <= s * (ft-cf))
    (hJ : k * (js-ju) = s * (jt-cj))
    (hc : cj <= cf) :
    k * (fs-js) - s * (ft-jt) <= k * (fu-ju) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hc hs
  rw [Int.mul_sub, Int.mul_sub] at hF
  rw [Int.mul_sub, Int.mul_sub] at hJ
  simp only [Int.mul_sub]
  omega

/-- If every contracted independent-hit baseline is nonnegative, the same
    comparison gives the stronger positivity baseline. -/
theorem baseline_step {k s js ju jt cj : Int}
    (hs : 0 <= s) (hc : 0 <= cj)
    (hJ : k * (js-ju) = s * (jt-cj)) :
    k * js - s * jt <= k * ju := by
  have h1 := Int.mul_nonneg hs hc
  rw [Int.mul_sub, Int.mul_sub] at hJ
  omega

/-- One-coordinate decrease of an independence-polynomial weight preserves
    positivity, in an arbitrary common integer scale. -/
theorem lower_weight_positive {old new removed delta : Int}
    (hold : 0 < old) (hr : 0 < removed) (hd : 0 <= delta)
    (hnew : new = old + delta * removed) : 0 < new := by
  have h := Int.mul_nonneg hd (Int.le_of_lt hr)
  omega

/-- The normalized comparison forces any edge overlap to vanish at equality. -/
theorem overlap_zero {ie iu de du : Int}
    (hi : 0 < iu) (hd : 0 <= de)
    (h : de * iu <= du * ie) (hz : du = 0) : de = 0 := by
  by_cases he : de = 0
  · exact he
  · have hp : 0 < de := by omega
    have hpos := Int.mul_pos hp hi
    rw [hz, Int.zero_mul] at h
    omega

end GraphMinimum91
#print axioms GraphMinimum91.normalized_step
#print axioms GraphMinimum91.normalized_excess
#print axioms GraphMinimum91.correction_nonneg
#print axioms GraphMinimum91.contraction_step
#print axioms GraphMinimum91.baseline_step
#print axioms GraphMinimum91.lower_weight_positive
#print axioms GraphMinimum91.overlap_zero
