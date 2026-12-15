import Std

/-! Literal spanning double-star counterexamples for Khamseh--Safareh P9.1.
No Mathlib, no sorry, no native_decide. The only finite check is the
13-class template; the arbitrary-order blowup and no-embedding proof are
deductive. A copy on exactly 2*a+2 vertices is a bijection from two centers
(indices 0,1) and two blocks of a leaves. -/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DoubleStarSpanning114

def template (x y : Fin 13) : Fin 3 :=
  let d := (x.val + 13 - y.val) % 13
  if d = 1 || d = 5 || d = 8 || d = 12 then 0
  else if d = 2 || d = 3 || d = 10 || d = 11 then 1
  else 2

theorem template_symmetric :
    ∀ x y : Fin 13, template x y = template y x := by decide

theorem template_witness :
    ∀ x y : Fin 13, ∀ c : Fin 3,
      (x = y ∨ template x y ≠ c) →
      ∃ z : Fin 13, z ≠ x ∧ z ≠ y ∧
        template x z = c ∧ template y z = c := by decide

def cls (n : Nat) (x : Fin n) : Fin 13 :=
  ⟨x.val % 13, Nat.mod_lt _ (by decide)⟩

def blowColor (n : Nat) (x y : Fin n) : Fin 3 :=
  if cls n x = cls n y then 0 else template (cls n x) (cls n y)

theorem blow_symmetric (n : Nat) (x y : Fin n) :
    blowColor n x y = blowColor n y x := by
  by_cases h : cls n x = cls n y
  · simp [blowColor, h]
  · simp [blowColor, h, Ne.symm h, template_symmetric (cls n x) (cls n y)]

theorem blow_witness (n : Nat) (hn : 13 ≤ n)
    (x y : Fin n) (c : Fin 3) (hc : blowColor n x y ≠ c) :
    ∃ w : Fin n, w ≠ x ∧ w ≠ y ∧
      blowColor n x w = c ∧ blowColor n y w = c := by
  have ht : cls n x = cls n y ∨ template (cls n x) (cls n y) ≠ c := by
    by_cases h : cls n x = cls n y
    · exact Or.inl h
    · exact Or.inr (by simpa [blowColor, h] using hc)
  obtain ⟨z, hzx, hzy, hxz, hyz⟩ :=
    template_witness (cls n x) (cls n y) c ht
  let w : Fin n := ⟨z.val, by have hz := z.isLt; omega⟩
  have hw : cls n w = z := by
    apply Fin.ext
    change z.val % 13 = z.val
    exact Nat.mod_eq_of_lt z.isLt
  have hwx : w ≠ x := by
    intro h
    exact hzx (by simpa [hw] using congrArg (cls n) h)
  have hwy : w ≠ y := by
    intro h
    exact hzy (by simpa [hw] using congrArg (cls n) h)
  refine ⟨w, hwx, hwy, ?_, ?_⟩
  · simp [blowColor, hw, Ne.symm hzx, hxz]
  · simp [blowColor, hw, Ne.symm hzy, hyz]

def center0 (a : Nat) : Fin (2*a+2) := ⟨0, by omega⟩
def center1 (a : Nat) : Fin (2*a+2) := ⟨1, by omega⟩

def HasAvoidingDoubleStar (a : Nat)
    (χ : Fin (2*a+2) → Fin (2*a+2) → Fin 3) : Prop :=
  ∃ (f : Fin (2*a+2) → Fin (2*a+2)) (c : Fin 3),
    (∀ i j, f i = f j → i = j) ∧
    (∀ w, ∃ i, f i = w) ∧
    χ (f (center0 a)) (f (center1 a)) ≠ c ∧
    (∀ i, 2 ≤ i.val →
      if i.val < a+2 then χ (f (center0 a)) (f i) ≠ c
      else χ (f (center1 a)) (f i) ≠ c)

theorem no_spanning_star (a : Nat) (ha : 6 ≤ a) :
    ¬ HasAvoidingDoubleStar a (blowColor (2*a+2)) := by
  intro h
  obtain ⟨f, c, _hinj, hsurj, hc, hleaves⟩ := h
  obtain ⟨w, hw0, hw1, hc0, hc1⟩ :=
    blow_witness (2*a+2) (by omega) (f (center0 a)) (f (center1 a)) c hc
  obtain ⟨i, hi⟩ := hsurj w
  have hne0 : i ≠ center0 a := by
    intro h
    apply hw0
    rw [← hi, h]
  have hne1 : i ≠ center1 a := by
    intro h
    apply hw1
    rw [← hi, h]
  have hv0 : i.val ≠ 0 := by
    intro h
    exact hne0 (Fin.ext h)
  have hv1 : i.val ≠ 1 := by
    intro h
    exact hne1 (Fin.ext h)
  have hh := hleaves i (by omega)
  by_cases hl : i.val < a+2
  · simp only [ite_eq_left hl, hi] at hh
    exact hh hc0
  · simp only [ite_eq_right hl, hi] at hh
    exact hh hc1

theorem spanning_counterexample (a : Nat) (ha : 6 ≤ a) :
    ∃ χ : Fin (2*a+2) → Fin (2*a+2) → Fin 3,
      (∀ x y, χ x y = χ y x) ∧ ¬ HasAvoidingDoubleStar a χ :=
  ⟨blowColor (2*a+2), blow_symmetric _, no_spanning_star a ha⟩

#print axioms template_symmetric
#print axioms template_witness
#print axioms spanning_counterexample

end DoubleStarSpanning114
