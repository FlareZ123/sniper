import Std

namespace RomanReview143

variable {C Z : Type}

def adj (p q : Z → C) (R : Z → Z → Prop) : Sum C Z → Sum C Z → Prop
  | .inl _, .inl _ => False
  | .inl c, .inr z => p z = c ∨ q z = c
  | .inr z, .inl c => p z = c ∨ q z = c
  | .inr z, .inr w => R z w

def label : Sum C Z → Nat
  | .inl _ => 2
  | .inr _ => 0

def DR (E : Sum C Z → Sum C Z → Prop) (f : Sum C Z → Nat) : Prop :=
  (∀ v, f v ≤ 3) ∧
  (∀ v, f v = 0 → (∃ w, E v w ∧ f w = 3) ∨
    ∃ x y, x ≠ y ∧ E v x ∧ E v y ∧ f x = 2 ∧ f y = 2) ∧
  (∀ v, f v = 1 → ∃ w, E v w ∧ 2 ≤ f w)

def Total (E : Sum C Z → Sum C Z → Prop) (A : List C) (W : List Z) : Prop :=
  ∀ v, ∃ w, E v w ∧ (match w with | .inl c => c ∈ A | .inr z => z ∈ W)

theorem plantedDR (p q : Z → C) (R : Z → Z → Prop)
    (distinct : ∀ z, p z ≠ q z) : DR (adj p q R) label := by
  refine ⟨?_, ?_, ?_⟩
  · intro v; cases v <;> simp [label]
  · intro v hv
    cases v with
    | inl c => simp [label] at hv
    | inr z =>
      right
      refine ⟨.inl (p z), .inl (q z), ?_, ?_, ?_, rfl, rfl⟩
      · intro h; exact distinct z (Sum.inl.inj h)
      · exact Or.inl rfl
      · exact Or.inr rfl
  · intro v hv; cases v <;> simp [label] at hv

theorem symmetric (p q : Z → C) (R : Z → Z → Prop)
    (h : ∀ x y, R x y → R y x) : ∀ x y, adj p q R x y → adj p q R y x := by
  intro x y he; cases x <;> cases y
  · exact he
  · exact he
  · exact he
  · exact h _ _ he

theorem irreflexive (p q : Z → C) (R : Z → Z → Prop)
    (h : ∀ z, ¬ R z z) : ∀ v, ¬ adj p q R v v := by
  intro v; cases v
  · exact id
  · exact h _

theorem totalCoreBudget (p q : Z → C) (R : Z → Z → Prop)
    (cores A : List C) (W : List Z) (hn : cores.Nodup)
    (ht : Total (adj p q R) A W) : cores.length ≤ 2 * W.length := by
  have sub : cores ⊆ W.flatMap (fun z => [p z,q z]) := by
    intro c _
    obtain ⟨v,hv,hm⟩ := ht (.inl c)
    cases v with
    | inl x => exact False.elim hv
    | inr z =>
      apply List.mem_flatMap.mpr
      refine ⟨z,hm,?_⟩
      rcases hv with h|h <;> simp [h]
  have len : ∀ l : List Z, (l.flatMap (fun z => [p z,q z])).length = 2*l.length := by
    intro l
    induction l with
    | nil => simp
    | cons z l ih => simp [ih, List.flatMap_cons]; omega
  simpa only [len W] using hn.length_le_of_subset sub

theorem totalMiss (p q : Z → C) (R : Z → Z → Prop)
    (A : List C) (W : List Z) (ht : Total (adj p q R) A W)
    (z : Z) (hp : p z ∉ A) (hq : q z ∉ A) : ∃ w ∈ W, R z w := by
  obtain ⟨v,hv,hm⟩ := ht (.inr z)
  cases v with
  | inl c =>
    rcases hv with h|h
    · exact False.elim (hp (h.symm ▸ hm))
    · exact False.elim (hq (h.symm ▸ hm))
  | inr w => exact ⟨w,hm,hv⟩

theorem plantedWeight (cores : List C) (zeros : List Z) :
    ((cores.map Sum.inl ++ zeros.map Sum.inr).map (label : Sum C Z → Nat)).sum = 2*cores.length := by
  have hc : ∀ l : List C, ((l.map Sum.inl).map (label : Sum C Z → Nat)).sum = 2*l.length := by
    intro l; induction l with
    | nil => simp
    | cons c l ih =>
      rw [List.map_cons, List.map_cons, List.sum_cons, ih, List.length_cons]
      simp [label]; omega
  have hz : ∀ l : List Z, ((l.map Sum.inr).map (label : Sum C Z → Nat)).sum = 0 := by
    intro l; induction l with
    | nil => simp
    | cons z l ih =>
      rw [List.map_cons, List.map_cons, List.sum_cons, ih]
      simp [label]
  rw [List.map_append, List.sum_append, hc, hz, Nat.add_zero]

theorem ratioDisproof (a td dr : Nat) (h1 : dr ≤ 2*a) (h2 : 4*a < 3*td) : 2*dr < 3*td := by omega

-- Integer cross-multiplication of the sampling exponent estimate.
theorem exponentBound (a w t d : Nat) (hd : 1024 ≤ d)
    (ht : a+t = 2*w) (hw : 3*w ≤ 4*a) :
    400*(w*t)+4*(a*w) ≤ d*(a*a) := by
  have ht' : 3*t ≤ 5*a := by omega
  have hwt : 9*(w*t) ≤ 20*(a*a) := by
    calc
      9*(w*t) = (3*w)*(3*t) := by change (3*3)*(w*t) = _; ac_rfl
      _ ≤ (4*a)*(5*a) := Nat.mul_le_mul hw ht'
      _ = 20*(a*a) := by change _ = (4*5)*(a*a); ac_rfl
  have haw : 3*(a*w) ≤ 4*(a*a) := by
    calc
      3*(a*w) = a*(3*w) := by ac_rfl
      _ ≤ a*(4*a) := Nat.mul_le_mul_left a hw
      _ = 4*(a*a) := by ac_rfl
  have hD : 1024*(a*a) ≤ d*(a*a) := Nat.mul_le_mul_right (a*a) hd
  omega

def d : Nat := 4096
def r : Nat := d-2
def L : Nat := 3*2^20
def a : Nat := (d+1)*L
def m : Nat := d*a/2

-- All logarithmic envelopes in the proof are reduced to these exact integers.
theorem parameters : d % 4 = 0 ∧ a % 3 = 0 ∧ m % 2 = 0 ∧
    3924 < d+1 ∧ m/2 > 2+6*r ∧ 2*(2*r+1) < 2^15 ∧
    m+1 < 2^45 ∧ 4*a/3+1 < 2^35 ∧
    r*(15+8*r*45)+(35+46*r) < 3*a := by decide

end RomanReview143
#print axioms RomanReview143.plantedDR
#print axioms RomanReview143.symmetric
#print axioms RomanReview143.irreflexive
#print axioms RomanReview143.totalCoreBudget
#print axioms RomanReview143.totalMiss
#print axioms RomanReview143.plantedWeight
#print axioms RomanReview143.ratioDisproof
#print axioms RomanReview143.exponentBound
#print axioms RomanReview143.parameters
