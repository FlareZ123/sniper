import WheelThirty92

namespace WheelLift92
open WheelThirty92

def idx {m : Nat} (hm : 30 ≤ m) (t : P) (j : J) : Fin m := ⟨6*t.val+j.val, by omega⟩
def prevW {m : Nat} (i : Fin m) : Fin m := ⟨(i.val+m-1)%m, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) i.isLt)⟩
def nextW {m : Nat} (i : Fin m) : Fin m := ⟨(i.val+1)%m, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) i.isLt)⟩
def rim {m : Nat} (hm : 30 ≤ m) (w : Fin m → C) : Rim := fun t j => w (idx hm t j)
def wheelRule {m : Nat} (i : Fin m) (h a b : C) : C :=
  if hi : i.val < 30 then
    blockGuess ⟨i.val/6,by omega⟩ ⟨i.val%6,Nat.mod_lt _ (by decide)⟩ h a b
  else 0

theorem idx_rule {m : Nat} (hm : 30 ≤ m) (t : P) (j : J) (h a b : C) :
    wheelRule (idx hm t j) h a b = blockGuess t j h a b := by
  have hlt : 6*t.val+j.val < 30 := by omega
  have hdiv : (6*t.val+j.val)/6 = t.val := by omega
  have hmod : (6*t.val+j.val)%6 = j.val := by omega
  have hlt' : (idx hm t j).val < 30 := hlt
  unfold wheelRule
  rw [dif_pos hlt']
  change blockGuess ⟨(6*t.val+j.val)/6,by omega⟩ ⟨(6*t.val+j.val)%6,by omega⟩ h a b = blockGuess t j h a b
  have t_eq : (⟨(6*t.val+j.val)/6,by omega⟩ : P) = t := Fin.ext hdiv
  have j_eq : (⟨(6*t.val+j.val)%6,by omega⟩ : J) = j := Fin.ext hmod
  rw [t_eq,j_eq]

theorem next_idx {m : Nat} (hm : 30 ≤ m) (t : P) (j : J) (hj : j.val < 5) :
    nextW (idx hm t j) = idx hm t (next j) := by
  apply Fin.ext
  have h1 : 6*t.val+j.val+1 < m := by omega
  have h2 : j.val+1 < 6 := by omega
  simp [nextW,idx,next,Fin.val_ofNat,Nat.mod_eq_of_lt h1,Nat.mod_eq_of_lt h2]
  omega

theorem prev_idx {m : Nat} (hm : 30 ≤ m) (t : P) (j : J) (hj : 0 < j.val) :
    prevW (idx hm t j) = idx hm t (prev j) := by
  apply Fin.ext
  have h1 : 6*t.val+j.val-1 < m := by omega
  have h2 : j.val+5 = 6+(j.val-1) := by omega
  have h3 : 6*t.val+j.val+m-1 = m+(6*t.val+j.val-1) := by omega
  simp [prevW,idx,prev,Fin.val_ofNat,h2,h3,Nat.add_mod,Nat.mod_eq_of_lt h1]
  omega

theorem rimProper {m : Nat} (hm : 30 ≤ m) (w : Fin m → C) (hw : ∀ i, w i ≠ w (nextW i)) : Proper (rim hm w) := by
  intro t
  have h0 := hw (idx hm t 0)
  have h1 := hw (idx hm t 1)
  have h2 := hw (idx hm t 2)
  have h3 := hw (idx hm t 3)
  have h4 := hw (idx hm t 4)
  rw [next_idx hm t 0 (by decide)] at h0
  rw [next_idx hm t 1 (by decide)] at h1
  rw [next_idx hm t 2 (by decide)] at h2
  rw [next_idx hm t 3 (by decide)] at h3
  rw [next_idx hm t 4 (by decide)] at h4
  exact ⟨h0,h1,h2,h3,h4⟩

theorem blockHit_wheel {m : Nat} (hm : 30 ≤ m) (w : Fin m → C) (h : C) (hh : Hit (rim hm w) h) :
    ∃ i : Fin m, wheelRule i h (w (prevW i)) (w (nextW i)) = w i := by
  obtain ⟨t,j,hj⟩ := hh
  refine ⟨idx hm t j, ?_⟩
  rw [idx_rule]
  unfold rim at hj
  by_cases h0 : j = 0
  · subst j
    rw [next_idx hm t 0 (by decide)]
    unfold blockGuess at hj ⊢
    rw [end0 _ (ren t (w (prevW (idx hm t 0)))) (ren t (w (idx hm t (prev 0))))]
    exact hj
  by_cases h5 : j = 5
  · subst j
    rw [prev_idx hm t 5 (by decide)]
    unfold blockGuess at hj ⊢
    rw [end5 _ _ (ren t (w (nextW (idx hm t 5)))) (ren t (w (idx hm t (next 5))))]
    exact hj
  have h0' : 0 < j.val := by
    have hh : j.val ≠ 0 := fun h => h0 (Fin.ext h)
    omega
  have h5' : j.val < 5 := by
    have hh : j.val ≠ 5 := fun h => h5 (Fin.ext h)
    omega
  rw [prev_idx hm t j h0',next_idx hm t j h5']
  exact hj

noncomputable def wheelHub {m : Nat} (hm : 30 ≤ m) (w : Fin m → C) : C := hubGuess (rim hm w)

-- Literal wheel game: one color per vertex; each rim rule has only the hub and
-- its two cyclic neighbors as input; the hub sees the whole rim. The conclusion
-- covers every proper coloring of every wheel with at least thirty rim vertices.
theorem wheel_strategy (m : Nat) (hm : 30 ≤ m) (w : Fin m → C) (h : C)
    (proper : ∀ i, w i ≠ w (nextW i)) (spokes : ∀ i, w i ≠ h) :
    (∃ i : Fin m, wheelRule i h (w (prevW i)) (w (nextW i)) = w i) ∨ wheelHub hm w = h := by
  have hp : Possible (rim hm w) h := fun t j => spokes (idx hm t j)
  rcases block_winning (rim hm w) (rimProper hm w proper) h hp with hit|hub
  · exact Or.inl (blockHit_wheel hm w h hit)
  · exact Or.inr hub

#print axioms wheel_strategy
end WheelLift92
