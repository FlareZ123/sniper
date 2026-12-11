import Std

/-! Independent 12-vertex counterexample to Batal Conjecture 4.4.
    Vertices `Fin 12` have ordinary label `v.val + 1`.
    The target group is exactly Z/2 x Z/6, with componentwise Fin addition.
    Generation is reachability by finite sums (inverses are positive multiples).
    No mathlib, external certificate, sorry, or native_decide. -/
namespace Batal12Agent103
set_option maxRecDepth 8192
set_option maxHeartbeats 0
set_option synthInstance.maxSize 4096
set_option synthInstance.maxHeartbeats 0

def neighbors (v : Fin 12) : List (Fin 12) :=
  match v.val with
  | 0 => [1,2,4,5,8]
  | 1 => [0,3,8,10]
  | 2 => [0,4,7,10]
  | 3 => [1,4,7,9]
  | 4 => [0,2,3,5,10]
  | 5 => [0,4,6,11]
  | 6 => [5,7,10]
  | 7 => [2,3,6,10]
  | 8 => [0,1,9,11]
  | 9 => [3,8,11]
  | 10 => [1,2,4,6,7]
  | _ => [5,8,9]

def Adj (v w : Fin 12) : Prop := w ∈ neighbors v
instance (v w : Fin 12) : Decidable (Adj v w) := inferInstanceAs (Decidable (w ∈ neighbors v))

theorem noLoops : ∀ v : Fin 12, ¬ Adj v v := by decide
theorem symmetric : ∀ v w : Fin 12, Adj v w ↔ Adj w v := by decide
theorem noDuplicates : ∀ v : Fin 12, (neighbors v).Nodup := by decide
theorem ordinaryMagic : ∀ v : Fin 12, ((neighbors v).map (fun w => w.val+1)).sum = 25 := by decide

def sumBool (f : Fin 12 → Bool) : List (Fin 12) → Bool
  | [] => false
  | v::vs => f v ^^ sumBool f vs

def BoolMagic (f : Fin 12 → Bool) : Prop :=
  ∀ v : Fin 12, sumBool f (neighbors v) = sumBool f (neighbors 0)

private theorem scalarEquationsFin : ∀ b0 b1 b2 b3 b4 b5 b6 b7 b8 b9 b10 b11 : Fin 2,
    ((b0.val == 1) ^^ ((b3.val == 1) ^^ ((b8.val == 1) ^^ ((b10.val == 1) ^^ false)))) = ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b5.val == 1) ^^ ((b8.val == 1) ^^ false))))) →
    ((b0.val == 1) ^^ ((b4.val == 1) ^^ ((b7.val == 1) ^^ ((b10.val == 1) ^^ false)))) = ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b5.val == 1) ^^ ((b8.val == 1) ^^ false))))) →
    ((b1.val == 1) ^^ ((b4.val == 1) ^^ ((b7.val == 1) ^^ ((b9.val == 1) ^^ false)))) = ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b5.val == 1) ^^ ((b8.val == 1) ^^ false))))) →
    ((b0.val == 1) ^^ ((b2.val == 1) ^^ ((b3.val == 1) ^^ ((b5.val == 1) ^^ ((b10.val == 1) ^^ false))))) = ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b5.val == 1) ^^ ((b8.val == 1) ^^ false))))) →
    ((b0.val == 1) ^^ ((b4.val == 1) ^^ ((b6.val == 1) ^^ ((b11.val == 1) ^^ false)))) = ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b5.val == 1) ^^ ((b8.val == 1) ^^ false))))) →
    ((b5.val == 1) ^^ ((b7.val == 1) ^^ ((b10.val == 1) ^^ false))) = ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b5.val == 1) ^^ ((b8.val == 1) ^^ false))))) →
    ((b2.val == 1) ^^ ((b3.val == 1) ^^ ((b6.val == 1) ^^ ((b10.val == 1) ^^ false)))) = ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b5.val == 1) ^^ ((b8.val == 1) ^^ false))))) →
    ((b0.val == 1) ^^ ((b1.val == 1) ^^ ((b9.val == 1) ^^ ((b11.val == 1) ^^ false)))) = ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b5.val == 1) ^^ ((b8.val == 1) ^^ false))))) →
    ((b3.val == 1) ^^ ((b8.val == 1) ^^ ((b11.val == 1) ^^ false))) = ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b5.val == 1) ^^ ((b8.val == 1) ^^ false))))) →
    ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b6.val == 1) ^^ ((b7.val == 1) ^^ false))))) = ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b5.val == 1) ^^ ((b8.val == 1) ^^ false))))) →
    ((b5.val == 1) ^^ ((b8.val == 1) ^^ ((b9.val == 1) ^^ false))) = ((b1.val == 1) ^^ ((b2.val == 1) ^^ ((b4.val == 1) ^^ ((b5.val == 1) ^^ ((b8.val == 1) ^^ false))))) →
    (b0.val == 1) = (b10.val == 1) ∧ (b1.val == 1) = false ∧ (b2.val == 1) = (b10.val == 1) ∧ (b3.val == 1) = false ∧ (b4.val == 1) = (b10.val == 1) ∧ (b5.val == 1) = false ∧ (b6.val == 1) = (b10.val == 1) ∧ (b7.val == 1) = false ∧ (b8.val == 1) = (b10.val == 1) ∧ (b9.val == 1) = false ∧ (b11.val == 1) = false := by decide

/-- The entire scalar binary magic space consists of zero and odd-label parity. -/
theorem scalarRigidity (f : Fin 12 → Bool) (h : BoolMagic f) :
  ∀ v : Fin 12, f v = (if v.val % 2 = 0 then f 10 else false) := by
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  have h5 := h 5
  have h6 := h 6
  have h7 := h 7
  have h8 := h 8
  have h9 := h 9
  have h10 := h 10
  have h11 := h 11
  change (f 0 ^^ (f 3 ^^ (f 8 ^^ (f 10 ^^ false)))) = (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 5 ^^ (f 8 ^^ false))))) at h1
  change (f 0 ^^ (f 4 ^^ (f 7 ^^ (f 10 ^^ false)))) = (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 5 ^^ (f 8 ^^ false))))) at h2
  change (f 1 ^^ (f 4 ^^ (f 7 ^^ (f 9 ^^ false)))) = (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 5 ^^ (f 8 ^^ false))))) at h3
  change (f 0 ^^ (f 2 ^^ (f 3 ^^ (f 5 ^^ (f 10 ^^ false))))) = (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 5 ^^ (f 8 ^^ false))))) at h4
  change (f 0 ^^ (f 4 ^^ (f 6 ^^ (f 11 ^^ false)))) = (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 5 ^^ (f 8 ^^ false))))) at h5
  change (f 5 ^^ (f 7 ^^ (f 10 ^^ false))) = (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 5 ^^ (f 8 ^^ false))))) at h6
  change (f 2 ^^ (f 3 ^^ (f 6 ^^ (f 10 ^^ false)))) = (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 5 ^^ (f 8 ^^ false))))) at h7
  change (f 0 ^^ (f 1 ^^ (f 9 ^^ (f 11 ^^ false)))) = (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 5 ^^ (f 8 ^^ false))))) at h8
  change (f 3 ^^ (f 8 ^^ (f 11 ^^ false))) = (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 5 ^^ (f 8 ^^ false))))) at h9
  change (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 6 ^^ (f 7 ^^ false))))) = (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 5 ^^ (f 8 ^^ false))))) at h10
  change (f 5 ^^ (f 8 ^^ (f 9 ^^ false))) = (f 1 ^^ (f 2 ^^ (f 4 ^^ (f 5 ^^ (f 8 ^^ false))))) at h11
  have he : f 0 = f 10 ∧ f 1 = false ∧ f 2 = f 10 ∧ f 3 = false ∧
      f 4 = f 10 ∧ f 5 = false ∧ f 6 = f 10 ∧ f 7 = false ∧
      f 8 = f 10 ∧ f 9 = false ∧ f 11 = false := by
    let b (i : Fin 12) : Fin 2 := if f i then 1 else 0
    have hb (i : Fin 12) : ((b i).val == 1) = f i := by
      unfold b
      cases f i <;> rfl
    have H := scalarEquationsFin (b 0) (b 1) (b 2) (b 3) (b 4) (b 5) (b 6) (b 7) (b 8) (b 9) (b 10) (b 11)
    simp only [hb] at H
    exact H h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11
  obtain ⟨e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e11⟩ := he
  have allv : ∀ v : Fin 12, v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨
    v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 ∨ v = 11 := by decide
  intro v
  rcases allv v with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    first | exact e0 | exact e1 | exact e2 | exact e3 | exact e4 | exact e5 |
      exact e6 | exact e7 | exact e8 | exact e9 | rfl | exact e11

abbrev Gamma := Fin 2 × Fin 6

def gadd (x y : Gamma) : Gamma := (x.1 + y.1, x.2 + y.2)
def zero : Gamma := (0,0)
def p1 (x : Gamma) : Bool := x.1.val == 1
def p2 (x : Gamma) : Bool := x.2.val % 2 == 1

theorem p1_add (a b : Gamma) : p1 (gadd a b) = (p1 a ^^ p1 b) := by
  have h : ∀ a b : Fin 2, ((a+b).val == 1) = ((a.val == 1) ^^ (b.val == 1)) := by decide
  exact h a.1 b.1
theorem p2_add (a b : Gamma) : p2 (gadd a b) = (p2 a ^^ p2 b) := by
  have h : ∀ a b : Fin 6, ((a+b).val % 2 == 1) = ((a.val % 2 == 1) ^^ (b.val % 2 == 1)) := by decide
  exact h a.2 b.2

def sumG (f : Fin 12 → Gamma) : List (Fin 12) → Gamma
  | [] => zero
  | v::vs => gadd (f v) (sumG f vs)

def GroupMagic (f : Fin 12 → Gamma) : Prop :=
  ∀ v : Fin 12, sumG f (neighbors v) = sumG f (neighbors 0)

def Generates (f : Fin 12 → Gamma) : Prop :=
  ∀ g : Gamma, ∃ vs : List (Fin 12), sumG f vs = g

theorem p1_sum (f : Fin 12 → Gamma) (vs : List (Fin 12)) :
  p1 (sumG f vs) = sumBool (fun v => p1 (f v)) vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih => simp [sumG, sumBool, p1_add, ih]

theorem p2_sum (f : Fin 12 → Gamma) (vs : List (Fin 12)) :
  p2 (sumG f vs) = sumBool (fun v => p2 (f v)) vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih => simp [sumG, sumBool, p2_add, ih]

theorem boolMagic1 (f : Fin 12 → Gamma) (h : GroupMagic f) : BoolMagic (fun v => p1 (f v)) := by
  intro v
  rw [← p1_sum, ← p1_sum, h v]
theorem boolMagic2 (f : Fin 12 → Gamma) (h : GroupMagic f) : BoolMagic (fun v => p2 (f v)) := by
  intro v
  rw [← p2_sum, ← p2_sum, h v]

/-- Every finite sum projects either to zero or to the projection of vertex 11. -/
theorem sumProjection (f : Fin 12 → Gamma) (h : GroupMagic f) (vs : List (Fin 12)) :
    (p1 (sumG f vs), p2 (sumG f vs)) = (false,false) ∨
    (p1 (sumG f vs), p2 (sumG f vs)) = (p1 (f 10), p2 (f 10)) := by
  have h1 := scalarRigidity _ (boolMagic1 f h)
  have h2 := scalarRigidity _ (boolMagic2 f h)
  induction vs with
  | nil => left; rfl
  | cons v vs ih =>
    simp only [sumG, p1_add, p2_add, h1 v, h2 v]
    split <;> rcases ih with hh|hh <;>
      have ha := congrArg Prod.fst hh <;> have hb := congrArg Prod.snd hh <;>
      dsimp only at ha hb <;> rw [ha,hb] <;> simp

/-- Literal non-generation of the 12-element group, not just affine generation. -/
theorem noGeneratingMagic (f : Fin 12 → Gamma) (h : GroupMagic f) : ¬ Generates f := by
  intro hg
  obtain ⟨xs,hxs⟩ := hg (1,0)
  obtain ⟨ys,hys⟩ := hg (0,1)
  have hx := sumProjection f h xs
  have hy := sumProjection f h ys
  rw [hxs] at hx
  rw [hys] at hy
  have ex : (p1 ((1,0) : Gamma),p2 ((1,0) : Gamma)) = (true,false) := by decide
  have ey : (p1 ((0,1) : Gamma),p2 ((0,1) : Gamma)) = (false,true) := by decide
  rw [ex] at hx
  rw [ey] at hy
  rcases hx with hx|hx <;> rcases hy with hy|hy
  · contradiction
  · contradiction
  · contradiction
  · have hh := hx.trans hy.symm
    contradiction

#print axioms noLoops
#print axioms symmetric
#print axioms noDuplicates
#print axioms ordinaryMagic
#print axioms scalarRigidity
#print axioms p1_add
#print axioms p2_add
#print axioms sumProjection
#print axioms noGeneratingMagic
end Batal12Agent103
