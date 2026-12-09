import Std

namespace TaggedBinary39

def tri (l : Nat) : Nat := l*(l-1)/2
def F4 (h : Nat) : Nat := 15*(h/4)+2^(h%4)-1

theorem radical_small : ∀ h : Fin 17, 2≤h.val → F4 h.val ≤ 16*(h.val-1) := by decide
theorem radical_one : F4 1=1 := by decide
theorem radical_six : ∀ h : Fin 7, F4 h.val ≤ 18 := by decide
theorem radical_four : ∀ h : Fin 5, F4 h.val ≤ 15 := by decide

theorem positive_fiber : ∀ (w l h q : Fin 65),
    w.val≤4 → l.val≤w.val → (l.val=1 ∨ l.val=2) →
    0<h.val → h.val≤16 →
    15*(w.val-l.val) ≤ q.val+F4 h.val →
    w.val ≤ (q.val+w.val)/16+h.val+tri l.val := by
  intro w l h q hw hl hl12 hh hh16 hc
  have ht : tri l.val = l.val-1 := by
    rcases hl12 with h1|h2
    · simp [tri,h1]
    · simp [tri,h2]
  by_cases h1 : h.val=1
  · have hf : F4 h.val=1 := by rw [h1]; decide
    rw [hf] at hc
    omega
  · have h2 : 2≤h.val := by omega
    have hb := radical_small ⟨h.val,by omega⟩ h2
    simp only at hb
    omega

theorem large_two_row : ∀ (w e : Fin 9), w.val≤4 → e.val≤2*w.val →
    20<F4 e.val → w.val=4 ∧ (e.val=7 ∨ e.val=8) := by decide

theorem rank_bands (r L s : Nat) (hr : r=16*L+s) (hs : s<16) (hL : 4≤L) :
    min r (r-L+3)=r-L+3 ∧ min r (r-L+4)=r-L+4 := by omega

theorem rank_plateau (r L : Nat) (hL : L≤3) : min r (r-L+3)=r := by omega

#print axioms radical_small
#print axioms radical_one
#print axioms radical_six
#print axioms positive_fiber
#print axioms large_two_row
#print axioms rank_bands
#print axioms rank_plateau

end TaggedBinary39
