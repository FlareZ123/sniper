import Std
open Lean.Grind
namespace Pivot48
set_option linter.unusedSimpArgs false

/-- Boolean masks indexing squarefree coefficients of pivot variables. -/
inductive M : Nat → Type where
  | nil : M 0
  | cons {n : Nat} : Bool → M n → M (n+1)

inductive V (R : Type u) : Nat → Type u where
  | nil : V R 0
  | cons {n : Nat} : R → V R n → V R (n+1)

def top : (n : Nat) → M n
  | 0 => .nil
  | n+1 => .cons true (top n)

/-- Coefficient of a product of (x_i + a_i) in pivot mask m. -/
def productCoeff {R : Type u} [CommRing R] : {n : Nat} → V R n → M n → R
  | _, .nil, .nil => 1
  | _, .cons a as, .cons false m => a * productCoeff as m
  | _, .cons _ as, .cons true m => productCoeff as m

/-- All equations saying that (x_i - a_i) annihilates the coefficient array.
    Multiplication is square-zero in each pivot variable and coefficients
    belong to the commutative base ring of nonpivot variables. -/
def Ann {R : Type u} [CommRing R] : {n : Nat} → V R n → (M n → R) → Prop
  | _, .nil, _ => True
  | _, .cons a as, f =>
    (∀ m, a*f (.cons false m)=0 ∧ f (.cons false m)=a*f (.cons true m)) ∧
    Ann as (fun m => f (.cons false m)) ∧ Ann as (fun m => f (.cons true m))

def SquareKills {R : Type u} [CommRing R] : {n : Nat} → V R n → R → Prop
  | _, .nil, _ => True
  | _, .cons a as, g => a*a*g=0 ∧ SquareKills as g

theorem topCoeff {R : Type u} [CommRing R] (a : V R n) : productCoeff a (top n)=1 := by
  induction a with
  | nil => rfl
  | cons _ as ih => exact ih

theorem kills_scale {R : Type u} [CommRing R] (a : V R n) (g b : R)
    (h : SquareKills a g) : SquareKills a (b*g) := by
  induction a with
  | nil => trivial
  | cons a as ih =>
    obtain ⟨h0,h1⟩ := h
    exact ⟨by grind, ih h1⟩

/-- Every solution of the full pivot-annihilation system has a unique
    coefficient g at the all-pivot monomial, and is the coefficient array
    of g*product_i(x_i+a_i). Exactly the square-killing constraints remain. -/
theorem normalForm {R : Type u} [CommRing R] (a : V R n) (f : M n → R) :
    Ann a f ↔ (∀ m, f m = productCoeff a m * f (top n)) ∧ SquareKills a (f (top n)) := by
  induction a with
  | nil =>
    constructor
    · intro _
      refine ⟨?_, trivial⟩
      intro m; cases m; simp [productCoeff,top,Semiring.one_mul]
    · intro _; trivial
  | @cons n a as ih =>
    constructor
    · intro h
      obtain ⟨h0,h1,h2⟩ := h
      obtain ⟨hf,hg⟩ := (ih (fun m => f (.cons true m))).mp h2
      refine ⟨?_, ?_⟩
      · intro m; cases m with
        | cons b m =>
          cases b with
          | false =>
            rw [(h0 m).2, hf m]
            simp only [productCoeff, top]
            grind
          | true => exact hf m
      · refine ⟨?_,hg⟩
        have h00 := (h0 (top n)).1
        rw [(h0 (top n)).2] at h00
        simp only [top]
        grind
    · rintro ⟨hf,hg⟩
      obtain ⟨ha,hg'⟩ := hg
      simp only [top] at ha hg' hf
      refine ⟨?_,?_,?_⟩
      · intro m
        have hF := hf (.cons false m)
        have hT := hf (.cons true m)
        simp only [productCoeff] at hF hT
        exact ⟨by grind, by grind⟩
      · apply (ih (fun m => f (.cons false m))).mpr
        have htop := hf (.cons false (top n))
        simp only [productCoeff, topCoeff, Semiring.mul_one] at htop
        refine ⟨?_,?_⟩
        · intro m
          have hh := hf (.cons false m)
          simp only [productCoeff] at hh
          grind
        · rw [htop]
          exact kills_scale as _ _ hg'
      · exact (ih (fun m => f (.cons true m))).mpr ⟨fun m => hf (.cons true m),hg'⟩

/-- In characteristic different from two the coefficient constraints for a
    square-zero linear form force at most one nonzero coordinate. -/
theorem atMostOne {K : Type u} [Field K] (a : I → K) (h2 : (2:K) ≠ 0)
    (h : ∀ i j, i ≠ j → 2 * a i * a j = 0) :
    ∀ i j, a i ≠ 0 → a j ≠ 0 → i = j := by
  intro i j hi hj
  by_cases e : i=j
  · exact e
  · exfalso
    have hh := h i j e
    rcases Field.of_mul_eq_zero hh with h0 | h0
    · rcases Field.of_mul_eq_zero h0 with h1 | h1
      · exact h2 h1
      · exact hi h1
    · exact hj h0

/-- The factor 2 in a squarefree degree-two coefficient. -/
theorem crossCoeff {R : Type u} [CommRing R] (a b : R) : a*b+b*a = 2*a*b := by grind

#print axioms normalForm
#print axioms atMostOne
#print axioms crossCoeff
end Pivot48
