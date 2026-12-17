import Std

namespace QuadraticFiber33

/-- The coefficient-pair model of the quadratic algebra F[sqrt d]. -/
structure Quad (d : Rat) where
  re : Rat
  im : Rat
  deriving DecidableEq, Repr

def ofCoeffs {d : Rat} (a b : Rat) : Quad d := ⟨a, b⟩

def add {d : Rat} (x y : Quad d) : Quad d :=
  ⟨x.re + y.re, x.im + y.im⟩

def square {d : Rat} (x : Quad d) : Quad d :=
  ⟨x.re * x.re + d * x.im * x.im, 2 * x.re * x.im⟩

def sumThreeSquares (d u₁ u₂ u₃ v₁ v₂ v₃ : Rat) : Quad d :=
  add (add (square (ofCoeffs u₁ v₁)) (square (ofCoeffs u₂ v₂)))
      (square (ofCoeffs u₃ v₃))

theorem sumThreeSquares_components (d u₁ u₂ u₃ v₁ v₂ v₃ : Rat) :
    sumThreeSquares d u₁ u₂ u₃ v₁ v₂ v₃ =
      ⟨u₁^2 + u₂^2 + u₃^2 + d * (v₁^2 + v₂^2 + v₃^2),
       2 * (u₁*v₁ + u₂*v₂ + u₃*v₃)⟩ := by
  simp [sumThreeSquares, add, square, ofCoeffs]
  <;> grind

theorem unit_edge_coefficients (d u₁ u₂ u₃ v₁ v₂ v₃ : Rat)
    (h : sumThreeSquares d u₁ u₂ u₃ v₁ v₂ v₃ = ⟨1, 0⟩) :
    u₁*v₁ + u₂*v₂ + u₃*v₃ = 0 ∧
    u₁^2 + u₂^2 + u₃^2 + d * (v₁^2 + v₂^2 + v₃^2) = 1 := by
  rw [sumThreeSquares_components] at h
  simp only [Quad.mk.injEq] at h
  constructor <;> grind

end QuadraticFiber33
