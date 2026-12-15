import Std

set_option maxHeartbeats 0
namespace AnchoredCrossTailAgent6

def cross (X Y : Nat → Prop) (s : Nat) : Prop :=
  ∃ i j : Nat, X i ∧ Y j ∧ i+j=s

def shift (X : Nat → Prop) (l i : Nat) : Prop :=
  i=0 ∨ ∃ u : Nat, X u ∧ i=l+u

-- All representations, including those using the two forced zeros.
theorem cross_shift_classification (X Y : Nat → Prop) (l d s : Nat) (hs : 0 < s) :
  cross (shift X l) (shift Y (l+d)) s ↔
    (∃ i : Nat, X i ∧ s=l+i) ∨
    (∃ j : Nat, Y j ∧ s=l+d+j) ∨
    (∃ t : Nat, cross X Y t ∧ s=2*l+d+t) := by
  constructor
  · rintro ⟨i,j,hi,hj,hij⟩
    rcases hi with h0 | ⟨u,hu,heu⟩ <;> rcases hj with h1 | ⟨v,hv,hev⟩
    · omega
    · exact Or.inr (Or.inl ⟨v,hv,by omega⟩)
    · exact Or.inl ⟨u,hu,by omega⟩
    · exact Or.inr (Or.inr ⟨u+v,⟨u,v,hu,hv,rfl⟩,by omega⟩)
  · rintro (⟨i,hi,he⟩ | ⟨j,hj,he⟩ | ⟨t,⟨i,j,hi,hj,hij⟩,he⟩)
    · exact ⟨l+i,0,Or.inr ⟨i,hi,rfl⟩,Or.inl rfl,by omega⟩
    · exact ⟨0,l+d+j,Or.inl rfl,Or.inr ⟨j,hj,rfl⟩,by omega⟩
    · exact ⟨l+i,l+d+j,Or.inr ⟨i,hi,rfl⟩,Or.inr ⟨j,hj,rfl⟩,by omega⟩

theorem before_first (X Y : Nat → Prop) (l d s : Nat) (hs : 0 < s) (hsl : s < l) :
  ¬ cross (shift X l) (shift Y (l+d)) s := by
  rw [cross_shift_classification X Y l d s hs]
  rintro (⟨i,hi,he⟩ | ⟨j,hj,he⟩ | ⟨t,ht,he⟩) <;> omega

theorem between_firsts (X Y : Nat → Prop) (l d i : Nat) (hl : 0 < l) (hi : i < d) :
  cross (shift X l) (shift Y (l+d)) (l+i) ↔ X i := by
  rw [cross_shift_classification X Y l d (l+i) (by omega)]
  constructor
  · rintro (⟨j,hj,he⟩ | ⟨j,hj,he⟩ | ⟨t,ht,he⟩)
    · have h : j=i := by omega
      simpa [h] using hj
    · omega
    · omega
  · intro h; exact Or.inl ⟨i,h,rfl⟩

theorem pre_cross_pair (X Y : Nat → Prop) (l d j : Nat) (hl : 0 < l) (hj : j < l) :
  cross (shift X l) (shift Y (l+d)) (l+d+j) ↔ X (d+j) ∨ Y j := by
  rw [cross_shift_classification X Y l d (l+d+j) (by omega)]
  constructor
  · rintro (⟨i,hi,he⟩ | ⟨i,hi,he⟩ | ⟨t,ht,he⟩)
    · left; have h : i=d+j := by omega
      simpa [h] using hi
    · right; have h : i=j := by omega
      simpa [h] using hi
    · omega
  · rintro (h | h)
    · exact Or.inl ⟨d+j,h,by omega⟩
    · exact Or.inr (Or.inl ⟨j,h,rfl⟩)

theorem after_cross (X Y : Nat → Prop) (l d t : Nat) (hl : 0 < l) :
  cross (shift X l) (shift Y (l+d)) (2*l+d+t) ↔
    X (l+d+t) ∨ Y (l+t) ∨ cross X Y t := by
  rw [cross_shift_classification X Y l d (2*l+d+t) (by omega)]
  constructor
  · rintro (⟨i,hi,he⟩ | ⟨j,hj,he⟩ | ⟨u,hu,he⟩)
    · left; have h : i=l+d+t := by omega
      simpa [h] using hi
    · right; left; have h : j=l+t := by omega
      simpa [h] using hj
    · right; right; have h : u=t := by omega
      simpa [h] using hu
  · rintro (h | h | h)
    · exact Or.inl ⟨l+d+t,h,by omega⟩
    · exact Or.inr (Or.inl ⟨l+t,h,by omega⟩)
    · exact Or.inr (Or.inr ⟨t,h,rfl⟩)

theorem after_cross_hole (X Y : Nat → Prop) (l d t : Nat) (hl : 0 < l) :
  (¬ cross (shift X l) (shift Y (l+d)) (2*l+d+t)) ↔
    ¬ X (l+d+t) ∧ ¬ Y (l+t) ∧ ¬ cross X Y t := by
  rw [after_cross X Y l d t hl]
  simp only [not_or]

-- Exact predictability: all suffix indices needed to determine t are
-- strictly smaller than the fresh indices being tilted.
theorem cross_predictable (X Y X' Y' : Nat → Prop) (l d t : Nat) (hl : 0 < l)
    (hx : ∀ i, i < l+d+t → (X i ↔ X' i))
    (hy : ∀ i, i < l+t → (Y i ↔ Y' i)) : cross X Y t ↔ cross X' Y' t := by
  constructor
  · rintro ⟨i,j,hi,hj,he⟩
    exact ⟨i,j,(hx i (by omega)).mp hi,(hy j (by omega)).mp hj,he⟩
  · rintro ⟨i,j,hi,hj,he⟩
    exact ⟨i,j,(hx i (by omega)).mpr hi,(hy j (by omega)).mpr hj,he⟩

def a : Rat := 5/19
def b : Rat := 10/29
def rstar : Rat := 14/5
def c1 (r : Rat) : Rat := (1+r)/2
def c2 (r : Rat) : Rat := (3+r)/4
def lam (r : Rat) : Rat := r*c2 r/4

theorem density_and_moment_legal :
    a = 1/(1+rstar) ∧ b = 2/(3+rstar) ∧
    (1-b)*(3/2) = 57/58 ∧ (1-b)*(3/2) < 1 ∧
    (1-a)*(b+(1-b)*(3/2)) = 1078/1102 ∧
    (1-a)*(b+(1-b)*(3/2)) < 1 ∧ c2 rstar = 29/20 ∧ c2 rstar < 3/2 := by decide +kernel

theorem root_bracket : lam (11/4) < 1 ∧ 1 < lam rstar ∧ c1 rstar / 2 < 1 := by decide +kernel

#print axioms cross_shift_classification
#print axioms before_first
#print axioms between_firsts
#print axioms pre_cross_pair
#print axioms after_cross
#print axioms after_cross_hole
#print axioms cross_predictable
#print axioms density_and_moment_legal
#print axioms root_bracket
end AnchoredCrossTailAgent6
