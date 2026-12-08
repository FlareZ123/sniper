import Std

namespace MeteredWindow2

-- All natural-number inequalities: no rounding, real-arithmetic axioms, or
-- certificate-specific evaluation is hidden in the block transfer.
theorem growthLower (A : Nat → Nat) (D H C p : Nat)
    (h0 : A p = C) (hstep : ∀ i ≥ p, H * A i ≤ D * A (i+1)) (l : Nat) :
    C * H^l ≤ A (p+l) * D^l := by
  induction l with
  | zero => simp [h0]
  | succ l ih =>
    have hs := hstep (p+l) (by omega)
    calc
      C * H^(l+1) = (C * H^l) * H := by rw [Nat.pow_succ]; ac_rfl
      _ ≤ (A (p+l) * D^l) * H := Nat.mul_le_mul_right _ ih
      _ = (H * A (p+l)) * D^l := by ac_rfl
      _ ≤ (D * A (p+l+1)) * D^l := Nat.mul_le_mul_right _ hs
      _ = A (p+(l+1)) * D^(l+1) := by rw [Nat.pow_succ, Nat.add_assoc]; ac_rfl

theorem blockComparison (K q r m D H C A S UK UR p : Nat)
    (hm : m = K*q+r) (hD : 0 < D) (hH : 0 < H)
    (hU : S ≤ UK^q*UR)
    (hfull : UK*D^K ≤ H^K)
    (hrem : UR*D^r*H^p ≤ C*D^p*H^r)
    (hlo : C*D^p*H^m ≤ A*D^m*H^p) : S ≤ A := by
  have h : S*D^m*H^p ≤ A*D^m*H^p := calc
    S*D^m*H^p ≤ (UK^q*UR)*D^m*H^p :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hU)
    _ = (UK*D^K)^q*(UR*D^r*H^p) := by
      rw [hm, Nat.pow_add, Nat.pow_mul, Nat.mul_pow]; ac_rfl
    _ ≤ (H^K)^q*(C*D^p*H^r) := Nat.mul_le_mul (Nat.pow_le_pow_left hfull _) hrem
    _ = C*D^p*H^m := by rw [hm, Nat.pow_add, Nat.pow_mul]; ac_rfl
    _ ≤ A*D^m*H^p := hlo
  exact Nat.le_of_mul_le_mul_right (Nat.le_of_mul_le_mul_right h (Nat.pow_pos hH)) (Nat.pow_pos hD)

-- Work with offsets from the right boundary. A preference offset p is
-- bounded below by the parked offset x; high preferences are p<j.
theorem highCountLe (j : Nat) (pairs : List (Nat × Nat))
    (h : ∀ z ∈ pairs, z.2 ≤ z.1) :
    (pairs.filter (fun z => z.1 < j)).length ≤
    (pairs.filter (fun z => z.2 < j)).length := by
  induction pairs with
  | nil => simp
  | cons z zs ih =>
    have hz := h z (by simp)
    have ht : ∀ w ∈ zs, w.2 ≤ w.1 := by
      intro w hw; exact h w (by simp [hw])
    have hi := ih ht
    by_cases hp : z.1 < j
    · have hq : z.2 < j := by omega
      simp [hp, hq]; omega
    · by_cases hq : z.2 < j <;> simp [hp, hq] <;> omega

theorem capacity (j : Nat) (pairs : List (Nat × Nat))
    (h : ∀ z ∈ pairs, z.2 ≤ z.1)
    (hd : (pairs.map Prod.snd).Nodup) :
    (pairs.filter (fun z => z.1 < j)).length ≤ j := by
  have hsub : ((pairs.map Prod.snd).filter (fun x => x < j)) ⊆ List.range j := by
    intro x hx
    exact List.mem_range.mpr (of_decide_eq_true (List.mem_filter.mp hx).2)
  have hn : ((pairs.map Prod.snd).filter (fun x => x < j)).Nodup := List.Nodup.sublist List.filter_sublist hd
  have hl := List.Nodup.length_le_of_subset hn hsub
  rw [List.length_range, List.filter_map, List.length_map] at hl
  exact Nat.le_trans (highCountLe j pairs h) hl

#print axioms growthLower
#print axioms blockComparison
#print axioms highCountLe
#print axioms capacity
end MeteredWindow2
