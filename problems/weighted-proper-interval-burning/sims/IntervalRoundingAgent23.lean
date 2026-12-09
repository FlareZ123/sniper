import Std

namespace IntervalRoundingAgent23

def high (r : Nat) (ds : List Nat) : Nat :=
  (ds.filter (fun d => decide (r ≤ d))).length

theorem high_le_length (r : Nat) (ds : List Nat) : high r ds ≤ ds.length := by
  exact List.length_filter_le _ _

theorem high_zero_of_lt (r : Nat) (ds : List Nat) (h : ∀ d ∈ ds, d < r) :
    high r ds = 0 := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    have hd := h d (by simp)
    have ht : ∀ a ∈ ds, a < r := fun a ha => h a (by simp [ha])
    simpa [high, Nat.not_le.mpr hd] using ih ht

theorem split_one_load (r old : Nat) (pieces : List Nat)
    (h : ∀ d ∈ pieces, d ≤ old) :
    high r pieces ≤ (if r ≤ old then 1 else 0) + (pieces.length - 1) := by
  by_cases hr : r ≤ old
  · have hh := high_le_length r pieces
    simp only [if_pos hr]
    omega
  · have hh := high_zero_of_lt r pieces (fun d hd => by have := h d hd; omega)
    simp [if_neg hr, hh]

theorem quantile_load (old new : Nat → Nat) (r rep q : Nat)
    (hrep : rep ≤ r) (hmono : ∀ i j, i ≤ j → new j ≤ new i)
    (hpreserve : new rep ≤ old rep) (hbin : old rep ≤ old r + q) :
    new r ≤ old r + q := by
  exact Nat.le_trans (hmono rep r hrep) (Nat.le_trans hpreserve hbin)

def fractionalCount (ss : List Nat) : Nat :=
  (ss.filter (fun s => decide (1 < s))).length

theorem support_count (ss : List Nat) (h : ∀ s ∈ ss, 1 ≤ s) :
    ss.length + fractionalCount ss ≤ ss.sum := by
  induction ss with
  | nil => decide
  | cons s ss ih =>
    have hs := h s (by simp)
    have ht : ∀ a ∈ ss, 1 ≤ a := fun a ha => h a (by simp [ha])
    have hi := ih ht
    unfold fractionalCount at hi ⊢
    by_cases h2 : 1 < s <;> simp [h2] <;> omega

theorem fractional_blocks (ss : List Nat) (m : Nat)
    (h : ∀ s ∈ ss, 1 ≤ s) (hcap : ss.sum ≤ ss.length + m) :
    fractionalCount ss ≤ m := by
  have := support_count ss h
  omega

theorem phase_shrink (F t k m Fnext : Nat)
    (hk : 2*k ≤ t) (hm : 2*t*m ≤ F+2*t)
    (ht : 6*t ≤ F) (hn : Fnext ≤ k*m) : 3*Fnext ≤ F := by
  have h1 := Nat.mul_le_mul_right m hk
  have h2 := Nat.mul_le_mul_left 2 h1
  have h3 := Nat.mul_le_mul_left 4 hn
  have h4 : 4 * (k*m) ≤ F+2*t := by
    simp only [Nat.mul_assoc] at h2 hm ⊢
    omega
  have h5 : 4*Fnext ≤ F+2*t := Nat.le_trans h3 h4
  omega

theorem phase_cost (t k cuts q : Nat)
    (ht : 0 < t) (hk : 3*t ≤ 8*k) (hc : cuts*k ≤ t*t)
    (hq : q ≤ 2*t) : cuts+q ≤ 5*t := by
  have h1 := Nat.mul_le_mul_left cuts hk
  have h2 := Nat.mul_le_mul_left 8 hc
  have h3 : (3*cuts)*t ≤ (8*t)*t := by
    calc
      (3*cuts)*t = cuts*(3*t) := by ac_rfl
      _ ≤ cuts*(8*k) := h1
      _ = 8*(cuts*k) := by ac_rfl
      _ ≤ 8*(t*t) := h2
      _ = (8*t)*t := by ac_rfl
  have h4 := Nat.le_of_mul_le_mul_right h3 ht
  omega

theorem slot_feasible (H i demand load : Nat) (hi : i+1 ≤ load)
    (hc : load ≤ H-demand) : demand+i+1 ≤ H := by omega

#print axioms high_le_length
#print axioms high_zero_of_lt
#print axioms split_one_load
#print axioms quantile_load
#print axioms support_count
#print axioms fractional_blocks
#print axioms phase_shrink
#print axioms phase_cost
#print axioms slot_feasible

end IntervalRoundingAgent23
