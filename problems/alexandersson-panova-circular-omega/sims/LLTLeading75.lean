import Std

namespace LLTLeading75

-- A cycle visiting at least two distinct marked-path components absorbs
-- strictly more weight than any single visited marked path.
theorem center_gt_path (L a b Li ai bi : Nat)
    (hL : Li < L) (ha : ai ≤ a) (hb : bi ≤ b) :
    bi + Li + ai < L + a + b := by omega

-- Equality at maximal central size forces all available suffix weight,
-- all cycle weight, and a longest incoming prefix.
theorem center_eq_components (L a b a' b' : Nat)
    (ha : a' ≤ a) (hb : b' ≤ b)
    (heq : L + a' + b' = L + a + b) : a' = a ∧ b' = b := by omega

-- A central part in a run of equal maximal parts has no eligible weak
-- cut block after it except in the prescribed tail: those parts are
-- strictly smaller than the central part.
theorem weakCut_in_tail (p i start len : Nat)
    (hstart : start ≤ p) (hcenter : p < start + len)
    (hi : p < i) (hnotrun : ¬ (start ≤ i ∧ i < start + len)) :
    start + len ≤ i := by omega

-- Extremal tail length equals minimal cut count, so all surviving
-- contributions have the same sign.
theorem weakCut_exact (k kmin tail : Nat)
    (hmin : kmin ≤ k) (hupper : k ≤ tail) (htail : tail = kmin) :
    k = kmin := by omega

def signed (parity : Nat) (w : Int) : Int :=
  if parity % 2 = 0 then w else -w

theorem sum_positive (ws : List Int) (hne : ws ≠ [])
    (hp : ∀ w ∈ ws, 0 < w) : 0 < ws.sum := by
  induction ws with
  | nil => contradiction
  | cons w ws ih =>
    have hw : 0 < w := hp w (by simp)
    have ht : ∀ x ∈ ws, 0 < x := by
      intro x hx
      exact hp x (by simp [hx])
    cases ws with
    | nil => simpa using hw
    | cons v vs =>
      have h := ih (by simp) ht
      simp only [List.sum_cons] at h ⊢
      omega

theorem signed_sum (ws : List Int) (p : Nat) :
    (ws.map (signed p)).sum = signed p ws.sum := by
  induction ws with
  | nil => simp [signed]
  | cons w ws ih =>
    simp only [List.map_cons, List.sum_cons, ih, signed]
    split <;> omega

-- The coefficient of the selected normalized power-sum basis element
-- cannot cancel: each surviving ordered partition contributes a
-- strictly positive root weight with the same parity.
theorem extremal_nonzero (ws : List Int) (p : Nat)
    (hne : ws ≠ []) (hp : ∀ w ∈ ws, 0 < w) :
    (ws.map (signed p)).sum ≠ 0 := by
  rw [signed_sum]
  have h := sum_positive ws hne hp
  unfold signed
  split <;> omega

#print axioms center_gt_path
#print axioms center_eq_components
#print axioms weakCut_in_tail
#print axioms weakCut_exact
#print axioms sum_positive
#print axioms signed_sum
#print axioms extremal_nonzero
end LLTLeading75
