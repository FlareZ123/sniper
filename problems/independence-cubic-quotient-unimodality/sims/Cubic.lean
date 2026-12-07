import Std

-- Coefficient lists, increasing degree. Graph counting is proved in the manuscript.
def family (r : Nat) : List Nat :=
  [1, (r-1)^4 + 4*r, 6*r^2, 4*r^3, r^4]

def polyEval (p : List Int) (x : Int) : Int :=
  p.foldr (fun a b => a + x*b) 0

def mulLinear (p : List Int) : List Int :=
  (p ++ [0]).zipWith (· + ·) (0 :: p)

def quotient (r : Nat) : List Int :=
  let a : Int := (r-1)^4 + 4*r - 1
  [1, a, 6*(r : Int)^2-a, (r : Int)^4]

theorem four_coefficients : family 4 = [1,97,96,256,256] := by decide
theorem four_factor : mulLinear (quotient 4) = (family 4).map Int.ofNat := by decide
theorem four_quotient_at_neg_one : polyEval (quotient 4) (-1) = -351 := by decide
theorem four_not_unimodal : (97 : Nat) > 96 ∧ (96 : Nat) < 256 := by decide
theorem five_factor : mulLinear (quotient 5) = (family 5).map Int.ofNat := by decide
theorem five_quotient : quotient 5 = [1,275,-125,625] := by decide
theorem five_quotient_at_neg_one : polyEval (quotient 5) (-1) ≠ 0 := by decide

-- Unequal four cliques: 3, 4, 5, 5, joined with a 96-vertex clique.
theorem unequal_factor : mulLinear [1,112,-5,300] = [1,113,107,295,300] := by decide
theorem unequal_quotient_at_neg_one : polyEval [1,112,-5,300] (-1) ≠ 0 := by decide

#print axioms four_factor
#print axioms four_quotient_at_neg_one
#print axioms four_not_unimodal
#print axioms five_quotient
#print axioms unequal_factor
#print axioms unequal_quotient_at_neg_one
