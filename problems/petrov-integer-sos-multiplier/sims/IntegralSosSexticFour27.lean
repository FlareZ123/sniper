import Std

/-!
# Six literal integer-polynomial squares for 44 F_4
Agent 27, 2026-12-14. Here F_4=X^2(X^2-15)^2+X+4.
All polynomials are finite ascending integer coefficient lists; multiplication
is the ordinary Cauchy product. The exact six-square identity is checked by
kernel reduction. Least multiplier 44 and minimum length six are analytic
claims in the companion manuscript, outside this module's formal scope.
The polynomial-list conventions follow Agents130/25's checked modules.
-/

namespace IntegralSosSexticFour27

abbrev Poly := List Int

def coeff : Poly → Nat → Int
  | [], _ => 0
  | a :: _, 0 => a
  | _ :: p, n + 1 => coeff p n

def CoeffEq (p q : Poly) : Prop :=
  ∀ n : Nat, coeff p n = coeff q n

def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: add p q

def scale (c : Int) : Poly → Poly
  | [] => []
  | a :: p => (c * a) :: scale c p

def mul : Poly → Poly → Poly
  | [], _ => []
  | a :: p, q => add (scale a q) (0 :: mul p q)

def sumSquares : List Poly → Poly
  | [] => []
  | p :: ps => add (mul p p) (sumSquares ps)

def q : Poly := [-15, 0, 1]
def P : Poly := [0, -15, 0, 1]
def F : Poly := [4, 1, 225, 0, -30, 0, 1]

def witness : List Poly :=
  [[-7, 17, 1, -1], [-11, -14, 1, 1], [2, 1],
   [1, -75, 0, 5], [1, 60, 0, -4], [0, -15, 0, 1]]

/-- Actual coefficient semantics of X^2(X^2-15)^2+X+4. -/
theorem literal_family :
    F = add (mul (mul [0, 1] q) (mul [0, 1] q)) [4, 1] := by decide

/-- The six polynomials are exactly those in the displayed mathematical identity. -/
theorem six_polynomial_expansions :
    witness =
      [add (add (scale (-1) P) q) [8, 2],
       add (add P q) [4, 1],
       [2, 1],
       add (scale 5 P) [1],
       add (scale (-4) P) [1],
       P] := by decide

/-- Literal coefficient-list identity, including every coefficient. -/
theorem literal_identity :
    sumSquares witness = scale 44 F := by decide

theorem six_square_certificate :
    witness.length = 6 ∧ CoeffEq (sumSquares witness) (scale 44 F) := by
  constructor
  · rfl
  · intro n
    rw [literal_identity]

/-- Six genuine integer-polynomial squares for the exact target family member. -/
theorem m4_six_squares :
    ∃ ps : List Poly, ps.length = 6 ∧
      CoeffEq (sumSquares ps)
        (scale 44 (add
          (mul (mul [0, 1] [-15, 0, 1]) (mul [0, 1] [-15, 0, 1])) [4, 1])) := by
  refine ⟨witness, rfl, ?_⟩
  have h := six_square_certificate.2
  rw [literal_family] at h
  exact h

end IntegralSosSexticFour27

#print axioms IntegralSosSexticFour27.literal_family
#print axioms IntegralSosSexticFour27.six_polynomial_expansions
#print axioms IntegralSosSexticFour27.literal_identity
#print axioms IntegralSosSexticFour27.six_square_certificate
#print axioms IntegralSosSexticFour27.m4_six_squares
