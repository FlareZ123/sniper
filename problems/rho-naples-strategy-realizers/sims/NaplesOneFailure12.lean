import Std

namespace NaplesOneFailure12

def shiftedPref (t : Nat → Nat) (i : Nat) : Nat := if t i = 0 then i else t i

def Crosses (t : Nat → Nat) (i u : Nat) : Prop := 0 < t i ∧ t i ≤ u ∧ u < i

instance (t : Nat → Nat) (i u : Nat) : Decidable (Crosses t i u) :=
  inferInstanceAs (Decidable (0 < t i ∧ t i ≤ u ∧ u < i))

theorem shifted_pref_iff (t : Nat → Nat) (i u : Nat) (ht : t i < i) :
    shiftedPref t i ≤ u ↔ i ≤ u ∨ Crosses t i u := by
  unfold shiftedPref Crosses
  by_cases h : t i = 0
  · simp [h]
  · simp only [h, ite_false]
    omega

def lowCount (t : Nat → Nat) (u : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => lowCount t u k + if shiftedPref t (k+1) ≤ u then 1 else 0

def crossingCount (t : Nat → Nat) (u : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => crossingCount t u k + if Crosses t (k+1) u then 1 else 0

theorem low_count_identity (t : Nat → Nat) (u k : Nat)
    (ht : ∀ i, 0 < i → t i < i) :
    lowCount t u k = min k u + crossingCount t u k := by
  induction k with
  | zero => simp [lowCount, crossingCount]
  | succ k ih =>
    simp only [lowCount, crossingCount, ih, shifted_pref_iff t (k+1) u (ht (k+1) (by omega))]
    by_cases hku : k+1 ≤ u
    · have hnot : ¬ Crosses t (k+1) u := by unfold Crosses; omega
      simp [hku, hnot, Nat.min_eq_left (show k ≤ u by omega)]
      omega
    · have hk : u ≤ k := by omega
      simp [hku, Nat.min_eq_right hk, Nat.min_eq_right (show u ≤ k+1 by omega)]
      omega

theorem no_cross_low_active (t : Nat → Nat) (i u : Nat)
    (hgap : ¬ Crosses t i u) (ht : 0 < t i) (hlow : t i ≤ u) : i ≤ u := by
  unfold Crosses at hgap
  omega

theorem active_cutoff (e t : Nat) (ht : 0 < t) : (e+t)-(t-1)=e+1 := by omega

-- At a gap, every low active car occurs at index <= u. Its cutoff e+1
-- means a destination beyond e+u would require u already occupied sites.
theorem no_low_active_overflow (i u occupied : Nat)
    (hgap : i ≤ u) (hprior : occupied ≤ i-1) (hi : 0 < i) : ¬ u ≤ occupied := by omega

-- Capacity of a positive initial segment when e is a permanently free site.
theorem missing_slot_capacity (dest : List Nat) (e b : Nat)
    (he : 1 ≤ e) (heb : e ≤ b) (hd : dest.Nodup)
    (hr : ∀ x ∈ dest, 1 ≤ x ∧ x ≤ b ∧ x ≠ e) : dest.length ≤ b-1 := by
  have hem : e ∈ List.range' 1 b := by
    rw [List.mem_range']
    exact ⟨e-1, by omega, by omega⟩
  have hs : dest ⊆ (List.range' 1 b).erase e := by
    intro x hx
    obtain ⟨hx1,hxb,hxe⟩ := hr x hx
    rw [List.mem_erase_of_ne hxe, List.mem_range']
    exact ⟨x-1, by omega, by omega⟩
  have hh := hd.length_le_of_subset hs
  rwa [List.length_erase_of_mem hem, List.length_range'] at hh

-- Inversion-table transformation: an arc crosses the cut iff the inversion
-- entry exceeds the number of earlier positions after that cut.
def invEntry (t : Nat → Nat) (i : Nat) : Nat := if t i=0 then 0 else i-t i

theorem inv_cut_iff (t : Nat → Nat) (i u : Nat) (hi : u < i) :
    Crosses t i u ↔ i-u-1 < invEntry t i := by
  unfold Crosses invEntry
  by_cases h : t i = 0
  · simp [h]
  · simp only [h, ite_false]
    omega

-- General boundary logic for the co-principal success up-set.
theorem co_principal_of_witnesses {n : Nat} (S : (Fin n → Nat) → Prop)
    (mono : ∀ x y, (∀ i, x i ≤ y i) → S x → S y)
    (f r : Fin n → Nat) (hf : ¬ S f)
    (hs : ∀ j, f j < r j → S (fun i => if i=j then f j+1 else 0)) :
    S r ↔ ∃ j, f j < r j := by
  classical
  constructor
  · intro h
    by_cases hc : ∃ j, f j < r j
    · exact hc
    · exfalso
      apply hf
      apply mono r f _ h
      intro i
      by_cases hn : r i ≤ f i
      · exact hn
      · exact False.elim (hc ⟨i, by omega⟩)
  · rintro ⟨j,hj⟩
    apply mono _ r _ (hs j hj)
    intro i
    by_cases h : i=j
    · subst i; simp; omega
    · simp [h]

#print axioms shifted_pref_iff
#print axioms low_count_identity
#print axioms no_cross_low_active
#print axioms active_cutoff
#print axioms no_low_active_overflow
#print axioms missing_slot_capacity
#print axioms inv_cut_iff
#print axioms co_principal_of_witnesses
end NaplesOneFailure12
