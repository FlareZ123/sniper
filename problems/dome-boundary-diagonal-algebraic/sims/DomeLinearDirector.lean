import Std

/-- The nonnegative sorted absolute-coordinate patterns of a displacement between
nearest FCC sites of two points at distance one, with unique nearest sites. -/
theorem fcc_abs_patterns (a b c : Int)
    (hc : 0 ≤ c) (hcb : c ≤ b) (hba : b ≤ a)
    (hab : a + b ≤ 3) (he : (a+b+c) % 2 = 0) :
    (a = 0 ∧ b = 0 ∧ c = 0) ∨
    (a = 1 ∧ b = 1 ∧ c = 0) ∨
    (a = 2 ∧ b = 0 ∧ c = 0) ∨
    (a = 2 ∧ b = 1 ∧ c = 1) := by omega

def sq (a b c : Int) : Int := a*a+b*b+c*c

/-- A unit FCC direction, a double axial displacement, and a (2,1,1)
    displacement all have explicit length-two paths of unit FCC steps. -/
theorem fcc_representatives :
    sq 1 0 1 = 2 ∧ sq 0 1 (-1) = 2 ∧
    (1+0 : Int) = 1 ∧ (0+1 : Int) = 1 ∧ (1+(-1) : Int) = 0 ∧
    sq 1 1 0 = 2 ∧ sq 1 (-1) 0 = 2 ∧
    (1+1 : Int) = 2 ∧ (1+(-1) : Int) = 0 ∧
    (1+1 : Int) = 2 ∧ (1+0 : Int) = 1 ∧ (0+1 : Int) = 1 := by decide

/-- FCC basis directions and all pairwise differences have squared integer norm 2. -/
theorem fcc_basis_units :
    sq 1 1 0 = 2 ∧ sq 1 0 1 = 2 ∧ sq 0 1 1 = 2 ∧
    sq 0 1 (-1) = 2 ∧ sq 1 0 (-1) = 2 ∧ sq 1 (-1) 0 = 2 := by decide

/-- The two small-loop lengths in the lattice-band construction use at most 51 holes. -/
theorem local_hole_bound (n : Nat) (h : n = 5 ∨ n = 7) :
    n*n+2*n-12 ≤ 51 := by rcases h with rfl | rfl <;> decide

#print axioms fcc_abs_patterns
#print axioms fcc_representatives
#print axioms fcc_basis_units
#print axioms local_hole_bound
