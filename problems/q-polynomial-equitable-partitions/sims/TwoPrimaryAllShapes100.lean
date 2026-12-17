import Std

namespace TwoPrimaryAllShapes100

variable {R : Type}

def PEq (a b c d : R) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem pair_shift {a b c : R} (h : PEq a b b c) : a = c := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact h1.trans h2
  · exact h1

theorem pair_scalar {a b c : R} (h : PEq a b c c) : a = c ∧ b = c := by
  rcases h with h | h <;> exact h

theorem shifted_overlap {a b c d e : R} (h : PEq a b c d)
    (k : PEq b c d e) : a = c ∧ b = d := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact ⟨h1,h2⟩
  · rcases k with ⟨k1,k2⟩ | ⟨k1,k2⟩
    · exact ⟨h1.trans k1.symm |>.trans h2,k1⟩
    · exact ⟨h1.trans k2.symm,h2.trans k2⟩

inductive Axis where
  | m1 | m2 | c1 | c2 | pure12
  deriving DecidableEq

/-- Grade pair at a mixed immediate outside background of minimum j. -/
def productGrades (a : Axis) (j : Nat) : Nat × Nat :=
  match a with
  | .m1 | .pure12 => (j+1,j+2)
  | .m2 => (j+2,j+3)
  | .c1 => (j+1,j+1)
  | .c2 => (j+2,j+2)

def Match (f : Nat → R) (a : Axis) (j : Nat) : Prop :=
  PEq (f j) (f (j+1)) (f (productGrades a j).1) (f (productGrades a j).2)

/-- Half-primary A2 bridge, case with outside M1 and M2. A scalar C1 axis
    additionally compares an outside minimum-three block to scalar C4. -/
theorem half_A2_mixed (f : Nat → R) (a : Axis)
    (h1 : Match f a 1) (h2 : Match f a 2)
    (h3 : a = .c1 → ∃ j, PEq (f 3) (f j) (f 4) (f 4)) : f 2 = f 4 := by
  cases a with
  | m1 => exact pair_shift h2
  | pure12 => exact pair_shift h2
  | m2 => exact (shifted_overlap h1 h2).2
  | c2 => exact (pair_scalar h2).1
  | c1 =>
    rcases h3 rfl with ⟨j,hj⟩
    exact (pair_scalar h2).1.trans (pair_scalar hj).1

/-- Axis sheet minima (up to orientation). -/
def axisMinima (a : Axis) : Nat × Nat :=
  match a with
  | .m1 | .c1 => (1,1)
  | .m2 | .c2 => (2,2)
  | .pure12 => (1,2)

/-- With outside scalar C2 and C3, oriented shifts give the same A2 bridge. -/
theorem half_A2_scalar (f : Nat → R) (a : Axis)
    (h2 : f 2 = f (2+(axisMinima a).2))
    (h3 : f 3 = f (3+(axisMinima a).2)) : f 2 = f 4 := by
  cases a with
  | m1 => exact h2.trans h3
  | c1 => exact h2.trans h3
  | m2 => exact h2
  | c2 => exact h2
  | pure12 => exact h2

/-- A nonzero multiple of the outside-order times a sufficiently large half-order
    cannot satisfy the retained-primitive short Fourier bound. -/
theorem short_gap (u q b x : Nat) (hu : b < u) (hq : 0 < q)
    (hx : 0 < x) (hb : x ≤ b*q) (hd : u*q ∣ x) : False := by
  have hl := Nat.le_of_dvd hx hd
  have hh := Nat.mul_lt_mul_of_pos_right hu hq
  omega

/-- Replace one anchored letter of a valid word by its translate, without
    changing length; the total frequency changes by exactly the translation.
    Integer additive frequencies can represent lifts of cyclic frequencies. -/
def Valid (S : Int → Prop) (w : List Int) : Prop := ∀ x ∈ w, S x

theorem shift_word (S A : Int → Prop) (u : Int) (w : List Int)
    (hv : Valid S w) (ha : ∃ x ∈ w, A x)
    (hclosed : ∀ x, A x → S (x+u)) :
    ∃ v, Valid S v ∧ v.length = w.length ∧ v.sum = w.sum+u := by
  induction w with
  | nil => simp at ha
  | cons x w ih =>
    by_cases hax : A x
    · refine ⟨(x+u)::w, ?_, by simp, ?_⟩
      · intro y hy
        simp only [List.mem_cons] at hy
        rcases hy with he | hm
        · subst y; exact hclosed x hax
        · exact hv y (List.mem_cons_of_mem _ hm)
      · simp only [List.sum_cons]; omega
    · have htail : ∃ y ∈ w, A y := by
        rcases ha with ⟨y,hy,hay⟩
        simp only [List.mem_cons] at hy
        rcases hy with he | hm
        · subst y; exact False.elim (hax hay)
        · exact ⟨y,hm,hay⟩
      have hvw : Valid S w := fun y hy => hv y (List.mem_cons_of_mem _ hy)
      rcases ih hvw htail with ⟨v,hv',hlen,hsum⟩
      refine ⟨x::v, ?_, ?_, ?_⟩
      · intro y hy
        simp only [List.mem_cons] at hy
        rcases hy with he | hm
        · subst y; exact hv x (by simp)
        · exact hv' y hm
      · simp only [List.length_cons,hlen]
      · simp only [List.sum_cons,hsum]; omega

/-- Absorbing translations into anchored firsts makes the minimum word length
    invariant when both endpoint shortest words have an anchor. -/
theorem minimum_translation (S A : Int → Prop) (ell : Int → Nat) (x u : Int)
    (wx wy : List Int)
    (vx : Valid S wx) (vy : Valid S wy)
    (sx : wx.sum = x) (sy : wy.sum = x+u)
    (lx : wx.length = ell x) (ly : wy.length = ell (x+u))
    (ax : ∃ a ∈ wx, A a) (ay : ∃ a ∈ wy, A a)
    (forward : ∀ a, A a → S (a+u)) (back : ∀ a, A a → S (a+(-u)))
    (minimal : ∀ w, Valid S w → ell w.sum ≤ w.length) : ell (x+u) = ell x := by
  rcases shift_word S A u wx vx ax forward with ⟨w1,v1,l1,s1⟩
  rcases shift_word S A (-u) wy vy ay back with ⟨w2,v2,l2,s2⟩
  have h1 := minimal w1 v1
  have h2 := minimal w2 v2
  have hs1 : w1.sum = x+u := s1.trans (by rw [sx])
  have hs2 : w2.sum = x := by rw [s2,sy]; omega
  rw [hs1,l1,lx] at h1
  rw [hs2,l2,ly] at h2
  exact Nat.le_antisymm h1 h2

theorem axis_drop (ell : Int → Nat) (x u : Int)
    (hinv : ell (x+u) = ell x) (haxis : ell x ≤ 2) (hhigh : ell (x+u) = 3) : False := by
  omega

/-- Abstract absorption gate: a pure degree-two witness at a unit-bearing
    translate must be first-supported if diagonal sheet-minimum two is absent. -/
theorem absorb_gate (S P D : Prop) (hp : P) (h : P → S ∨ D) (hd : ¬ D) : S := by
  rcases h hp with hs | hbad
  · exact hs
  · exact False.elim (hd hbad)

#print axioms shifted_overlap
#print axioms half_A2_mixed
#print axioms half_A2_scalar
#print axioms short_gap
#print axioms shift_word
#print axioms minimum_translation
#print axioms axis_drop
#print axioms absorb_gate

end TwoPrimaryAllShapes100
