import Lean
open Std Lean.Grind
namespace RankOne147
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

 theorem posSame (x y : R) (h : 0 < x*y) : (0 < x) = (0 < y) := by
  have h := OrderedRing.mul_pos_iff.mp h
  rcases h with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩ <;> grind

 theorem samePos (x y : R) (hx : x ≠ 0) (hy : y ≠ 0) (h : (0 < x) = (0 < y)) : 0 < x*y := by
  apply OrderedRing.mul_pos_iff.mpr
  by_cases hx' : 0 < x <;> grind

 omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
 theorem cycleIdentity (x₁ x₂ x₃ y₁ y₂ y₃ : R) :
  (x₁*y₁)*(x₂*y₂)*(x₃*y₃) = (x₁*y₂)*(x₂*y₃)*(x₃*y₁) := by grind

 theorem cycleObstruction (a b c d e f L U : R)
  (hL : 0 < L) (hLU : U < L)
  (ha : L ≤ a) (hb : L ≤ b) (hc : L ≤ c)
  (_hd : 0 < d) (he : 0 < e) (hf : 0 < f)
  (hdu : d ≤ U) (heu : e ≤ U) (hfu : f ≤ U) : a*b*c ≠ d*e*f := by
  have had : d < a := by grind
  have hbe : e < b := by grind
  have hcf : f < c := by grind
  have hb' : 0 < b := by grind
  have hc' : 0 < c := by grind
  have h₁ : d*e < a*e := OrderedRing.mul_lt_mul_of_pos_right had he
  have ha' : 0 < a := by grind
  have h₂ : a*e < a*b := OrderedRing.mul_lt_mul_of_pos_left hbe ha'
  have h₃ : d*e < a*b := by grind
  have h₄ : d*e*f < a*b*f := OrderedRing.mul_lt_mul_of_pos_right h₃ hf
  have hab : 0 < a*b := OrderedRing.mul_pos ha' hb'
  have h₅ : a*b*f < a*b*c := OrderedRing.mul_lt_mul_of_pos_left hcf hab
  grind

inductive Slot | a | b | c deriving DecidableEq

def next : Slot → Slot | .a => .b | .b => .c | .c => .a
def prev : Slot → Slot | .a => .c | .b => .a | .c => .b
inductive Node (V C : Type) | base : V → Node V C | occ : C → Slot → Node V C deriving DecidableEq
open Node

variable {V C : Type} (v : C → Slot → V)
def NAE (p q r : Prop) : Prop := ¬ (p = q ∧ q = r)
def Colorable : Prop := ∃ k : V → Prop, ∀ c, NAE (k (v c Slot.a)) (k (v c Slot.b)) (k (v c Slot.c))

variable [DecidableEq V] [DecidableEq C]
def center (i j : Node V C) : R :=
  if i = j then 6 else match i, j with
  | occ c s, base b => if v c s = b then 6 else 0
  | occ c s, occ d t => if c = d ∧ t = next s then -3 else 0
  | _, _ => 0

def Feasible (err : R) : Prop := ∃ x y : Node V C → R,
  ∀ i j, center v i j - err ≤ x i * y j ∧ x i * y j ≤ center v i j + err

 omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
 theorem center_diag (i : Node V C) : center (R:=R) v i i = 6 := by simp [center]
 omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
 theorem center_tie (c : C) (s : Slot) : center (R:=R) v (occ c s) (base (v c s)) = 6 := by simp [center]
 omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
 theorem center_cycle (c : C) (s : Slot) : center (R:=R) v (occ c s) (occ c (next s)) = -3 := by
  cases s <;> simp [center,next]

 theorem soundness (err : R) (gap : err+err < 9) (h : Feasible v err) : Colorable v := by
  obtain ⟨x,y,h⟩ := h
  have d : ∀ i, 6-err ≤ x i*y i := by
    intro i
    simpa [center_diag] using (h i i).1
  have t : ∀ c s, 6-err ≤ x (occ c s)*y (base (v c s)) := by
    intro c s
    simpa [center_tie] using (h (occ c s) (base (v c s))).1
  have cy : ∀ c s, x (occ c s)*y (occ c (next s)) ≤ -3+err := by
    intro c s
    simpa [center_cycle] using (h (occ c s) (occ c (next s))).2
  have dpos : ∀ i, 0 < x i*y i := by intro i; have := d i; grind
  have tpos : ∀ c s, 0 < x (occ c s)*y (base (v c s)) := by intro c s; have := t c s; grind
  have sx : ∀ i, (0 < x i) = (0 < y i) := fun i => posSame _ _ (dpos i)
  have nx : ∀ i, x i ≠ 0 := by
    intro i hzero; have hi := dpos i; rw [hzero, Semiring.zero_mul] at hi; grind
  have ny : ∀ i, y i ≠ 0 := by
    intro i hzero; have hi := dpos i; rw [hzero, Semiring.mul_zero] at hi; grind
  have st : ∀ c s, (0 < x (occ c s)) = (0 < x (base (v c s))) := by
    intro c s
    exact (posSame _ _ (tpos c s)).trans (sx (base (v c s))).symm
  refine ⟨fun i => 0 < x (base i), ?_⟩
  intro j hj
  obtain ⟨h₁,h₂⟩ := hj
  have e₁ : (0 < x (occ j Slot.a)) = (0 < x (occ j Slot.b)) := (st j Slot.a).trans (h₁.trans (st j Slot.b).symm)
  have e₂ : (0 < x (occ j Slot.b)) = (0 < x (occ j Slot.c)) := (st j Slot.b).trans (h₂.trans (st j Slot.c).symm)
  have p₁ : 0 < x (occ j Slot.a)*y (occ j Slot.b) := samePos _ _ (nx _) (ny _) (e₁.trans (sx _))
  have p₂ : 0 < x (occ j Slot.b)*y (occ j Slot.c) := samePos _ _ (nx _) (ny _) (e₂.trans (sx _))
  have p₃ : 0 < x (occ j Slot.c)*y (occ j Slot.a) := samePos _ _ (nx _) (ny _) ((e₁.trans e₂).symm.trans (sx _))
  have hL : 0 < (6:R)-err := by grind
  have hLU : -3+err < (6:R)-err := by grind
  exact cycleObstruction _ _ _ _ _ _ _ _ hL hLU (d _) (d _) (d _) p₁ p₂ p₃
    (cy j Slot.a) (cy j Slot.b) (cy j Slot.c) (cycleIdentity _ _ _ _ _ _)

section Witness
open Classical
noncomputable local instance (p : Prop) : Decidable p := Classical.propDecidable p
noncomputable def xfac (k : V → Prop) (i : Node V C) : R := match i with
 | base b => if k b then 1 else -1
 | occ c s => (if k (v c s) then 1 else -1) * (if k (v c (prev s)) = k (v c s) then 2 else 1)
noncomputable def yfac (k : V → Prop) (i : Node V C) : R := match i with
 | base b => if k b then 2 else -2
 | occ c s => (if k (v c s) then 1 else -1) * (if k (v c (prev s)) = k (v c s) then 1 else 2)

 omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] [DecidableEq V] [DecidableEq C] in
 theorem diagWitness (k : V → Prop) (i : Node V C) : xfac (R:=R) v k i * yfac (R:=R) v k i = (2:R) := by
  cases i with
  | base b => by_cases h : k b <;> simp [xfac,yfac,h] <;> grind
  | occ c s =>
    by_cases h : k (v c s) <;> by_cases q : k (v c (prev s)) <;>
      simp [xfac,yfac,h,q] <;> grind
 omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] [DecidableEq V] [DecidableEq C] in
 theorem xValues (k : V → Prop) (i : Node V C) :
  xfac (R:=R) v k i = 1 ∨ xfac (R:=R) v k i = -1 ∨ xfac (R:=R) v k i = 2 ∨ xfac (R:=R) v k i = -2 := by
  cases i with
  | base b => by_cases h : k b <;> simp [xfac,h]
  | occ c s =>
    by_cases h : k (v c s) <;> by_cases q : k (v c (prev s)) <;>
      simp [xfac,h,q] <;> grind
 omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] [DecidableEq V] [DecidableEq C] in
 theorem yValues (k : V → Prop) (i : Node V C) :
  yfac (R:=R) v k i = 1 ∨ yfac (R:=R) v k i = -1 ∨ yfac (R:=R) v k i = 2 ∨ yfac (R:=R) v k i = -2 := by
  cases i with
  | base b => by_cases h : k b <;> simp [yfac,h]
  | occ c s =>
    by_cases h : k (v c s) <;> by_cases q : k (v c (prev s)) <;>
      simp [yfac,h,q] <;> grind
 omit [DecidableEq V] [DecidableEq C] in
 theorem backWitness (k : V → Prop) (i j : Node V C) :
    (-4:R) ≤ xfac (R:=R) v k i * yfac (R:=R) v k j ∧ xfac (R:=R) v k i * yfac (R:=R) v k j ≤ 4 := by
  rcases xValues (R:=R) v k i with h|h|h|h <;>
  rcases yValues (R:=R) v k j with q|q|q|q <;> rw [h,q] <;> grind
 omit [DecidableEq V] [DecidableEq C] in
 theorem tieWitness (k : V → Prop) (c : C) (s : Slot) :
    (2:R) ≤ xfac (R:=R) v k (occ c s) * yfac (R:=R) v k (base (v c s)) ∧
    xfac (R:=R) v k (occ c s) * yfac (R:=R) v k (base (v c s)) ≤ 10 := by
  by_cases h : k (v c s) <;> by_cases q : k (v c (prev s)) <;>
    simp [xfac,yfac,h,q] <;> grind
 omit [DecidableEq V] [DecidableEq C] in
 theorem cycleWitness (k : V → Prop) (c : C) (s : Slot)
    (h : NAE (k (v c .a)) (k (v c .b)) (k (v c .c))) :
    (-7:R) ≤ xfac (R:=R) v k (occ c s) * yfac (R:=R) v k (occ c (next s)) ∧
    xfac (R:=R) v k (occ c s) * yfac (R:=R) v k (occ c (next s)) ≤ 1 := by
  cases s <;>
    by_cases ha : k (v c .a) <;> by_cases hb : k (v c .b) <;> by_cases hc : k (v c .c) <;>
      simp_all [NAE,xfac,yfac,next,prev] <;> grind

 theorem completeness (h : Colorable v) : Feasible v (4:R) := by
  obtain ⟨k,hk⟩ := h
  refine ⟨xfac (R:=R) v k, yfac (R:=R) v k, ?_⟩
  intro i j
  by_cases hij : i = j
  · subst j
    rw [center_diag, diagWitness]; grind
  · cases i with
    | base b =>
      cases j with
      | base d =>
        simp only [center,ite_eq_right hij]
        have h := backWitness (R:=R) v k (base b) (base d)
        grind
      | occ d t =>
        simp only [center,ite_eq_right hij]
        have h := backWitness (R:=R) v k (base b) (occ d t)
        grind
    | occ c s =>
      cases j with
      | base b =>
        by_cases ht : v c s = b
        · subst b
          rw [center_tie]
          have h := tieWitness (R:=R) v k c s
          grind
        · simp only [center,ite_eq_right hij,ite_eq_right ht]
          have h := backWitness (R:=R) v k (occ c s) (base b)
          grind
      | occ d t =>
        by_cases ht : c = d ∧ t = next s
        · obtain ⟨hc,hs⟩ := ht; subst d; subst t
          rw [center_cycle]
          have h := cycleWitness (R:=R) v k c s (hk c)
          grind
        · simp only [center,ite_eq_right hij,ite_eq_right ht]
          have h := backWitness (R:=R) v k (occ c s) (occ d t)
          grind
end Witness

theorem iff_at_four : Colorable v ↔ Feasible v (4:R) := by
  constructor
  · exact completeness v
  · apply soundness v 4
    grind
end RankOne147
#print axioms RankOne147.soundness
#print axioms RankOne147.completeness
#print axioms RankOne147.iff_at_four
