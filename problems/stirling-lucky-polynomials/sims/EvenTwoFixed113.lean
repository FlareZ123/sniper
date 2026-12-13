import Std

namespace EvenTwoFixed113

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp [fac, ih]

theorem fac_mono {a b : Nat} (h : a ≤ b) : fac a ≤ fac b := by
  induction b with
  | zero => simp [Nat.eq_zero_of_le_zero h]
  | succ b ih =>
    by_cases hab : a ≤ b
    · have h1 := ih hab
      have h2 : fac b ≤ (b+1)*fac b := by
        simpa using Nat.mul_le_mul_right (fac b) (show 1 ≤ b+1 by omega)
      exact Nat.le_trans h1 h2
    · have he : a = b+1 := by omega
      simp [he]

theorem fac_product (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    fac a * fac b ≤ fac (a+b-1) := by
  induction b with
  | zero => omega
  | succ b ih =>
    by_cases h : b=0
    · subst b; simp [fac]
    · have hb' : 1 ≤ b := by omega
      have h1 := ih hb'
      have h2 : b+1 ≤ a+b := by omega
      have he : a+(b+1)-1 = (a+b-1)+1 := by omega
      rw [he, fac, fac]
      calc
        fac a * ((b+1)*fac b) = (b+1)*(fac a*fac b) := by ac_rfl
        _ ≤ (a+b)*(fac (a+b-1)) := Nat.mul_le_mul h2 h1
        _ = (a+b-1+1)*(fac (a+b-1)) := by congr 1

theorem budget (p k M delta : Nat) (hd : delta ≤ 2) (hs : k+M = p+delta)
    (hk : (p+1)/2 < k) (hm : (p+1)/2 < M) :
    p % 2 = 0 ∧ k = (p+1)/2+1 ∧ M = (p+1)/2+1 ∧ delta = 2 := by omega

theorem fixed_bound (p k M delta b z : Nat) (hd : delta ≤ 2)
    (hs : k+M=p+delta) (hm : b+z=M)
    (hz : delta=2 → 1 ≤ z) (hb : delta=2 → 1 ≤ b) :
    min (fac k) (fac b * fac z) ≤ fac ((p+1)/2) := by
  by_cases hk : k ≤ (p+1)/2
  · exact Nat.le_trans (Nat.min_le_left ..) (fac_mono hk)
  · by_cases hM : M ≤ (p+1)/2
    · have hP : fac b * fac z ≤ fac M := by
        by_cases h0 : b=0
        · subst b; simp [fac] at hm ⊢; simp [hm]
        · by_cases h1 : z=0
          · subst z; simp [fac] at hm ⊢; simp [hm]
          · have hp := fac_product b z (by omega) (by omega)
            exact Nat.le_trans hp (fac_mono (by omega))
      exact Nat.le_trans (Nat.min_le_right ..) (Nat.le_trans hP (fac_mono hM))
    · obtain ⟨_,_,hM',hd'⟩ := budget p k M delta hd hs (by omega) (by omega)
      have hp := fac_product b z (hb hd') (hz hd')
      exact Nat.le_trans (Nat.min_le_right ..) (Nat.le_trans hp (fac_mono (by omega)))

theorem suffix_separation (q : Nat → Nat) (i j a b n x y : Nat)
    (hij : i<j) (ha : a≤n) (_hb : b≤n) (hqa : q a=i)
    (hs : ∀ s, b≤s → s≤n → j≤q s) (hxy : y<x) (hby : b≤y) :
    a<b ∧ y-b < x-a := by
  have hab : a<b := by
    by_cases h : a < b
    · exact h
    · have ht := hs a (by omega) ha
      omega
  omega

#print axioms fac_product
#print axioms budget
#print axioms fixed_bound
#print axioms suffix_separation
end EvenTwoFixed113
