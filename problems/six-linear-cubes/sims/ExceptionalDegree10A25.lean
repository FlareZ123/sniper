import Std

/-! Arithmetic of the Newton scale exclusions in the degree-ten theorem.
Valuations in the first two checks are measured in units of 1/6; in
ramification nine they are measured in units of 1/18. The polynomial
factorization and valued-field reasoning are given in the manuscript. -/
namespace ExceptionalDegree10A25

-- If the last degree-ten intercept term has valuation 2/3, at any
-- strictly more negative scale than -1/6 it dominates the previous terms.
theorem top_dominates (j : Nat) (s v D : Int) (hD : D > 0) (hs : s < -D)
    (hj : j < 10)
    (hv : (j = 0 ∨ j = 3 ∨ j = 6) ∧ v ≥ 0 ∨
          (j = 2 ∨ j = 5 ∨ j = 8) ∧ v ≥ 2*D ∨
          (j = 1 ∨ j = 4 ∨ j = 7) ∧ v ≥ 4*D ∨
          j = 9 ∧ v ≥ 6*D) :
    v + (j : Int)*s > 4*D + 10*s := by
  rcases hv with ⟨h,hv⟩ | ⟨h,hv⟩ | ⟨h,hv⟩ | ⟨h,hv⟩
  · rcases h with rfl | rfl | rfl <;> omega
  · rcases h with rfl | rfl | rfl <;> omega
  · rcases h with rfl | rfl | rfl <;> omega
  · subst j; omega

-- Bounds for the factor L at the degree-ten scale. The coefficient of
-- degree 3 has zero valuation, that of degree 10 has positive valuation.
def lBounds : List Int := [0,4,8,0,4,8,6,4,8,6,10]
def shiftedBounds : List Int := (List.range 11).map fun (j : Nat) => lBounds[j]!+3-Int.ofNat j
theorem scale3 : shiftedBounds.all (fun z => z >= 0) = true := by decide
theorem top_positive : shiftedBounds[10]! > 0 := by decide

-- h=7, pi^9=3, t=unit*rho^-1 with rho^18=3.
-- Leading coefficient valuations after scaling, in units of 1/18.
def e9Bounds : List Int := [0,4,8,12,16,20,6,10,14,18,22]
def e9Shift : List Int := (List.range 11).map fun (j : Nat) => e9Bounds[j]!-Int.ofNat j
theorem e9_L_scale : e9Shift.all (fun z => z>=0) = true ∧ e9Shift[6]! = 0 := by decide

-- The two low-weight intercepts have t^9 as their unique least-valuation
-- monomial; the t^9 and t^10 terms of their sum cancel at residue level.
def lowBounds : List Int := [0,4,8,12,16,20,24,10,14,0,4]
def lowShift : List Int := (List.range 11).map fun (j : Nat) => lowBounds[j]!-Int.ofNat j
theorem e9_low_min : lowShift[9]! = -9 ∧
    ((List.range 11).filter (fun j => j != 9)).all (fun j => lowShift[j]! > -9) = true := by decide

def sumBounds : List Int := [0,4,8,12,16,20,24,10,14,18,22]
def sumShift : List Int := (List.range 11).map fun (j : Nat) => sumBounds[j]!-Int.ofNat j
theorem e9_sum_unit : ((List.range 10).map (fun j => j+1)).all (fun j => sumShift[j]! > 0) = true := by decide

theorem half_not_integer (n : Int) : 18*n ≠ 9 := by omega

end ExceptionalDegree10A25
#print axioms ExceptionalDegree10A25.top_dominates
#print axioms ExceptionalDegree10A25.scale3
#print axioms ExceptionalDegree10A25.top_positive
#print axioms ExceptionalDegree10A25.e9_L_scale
#print axioms ExceptionalDegree10A25.e9_low_min
#print axioms ExceptionalDegree10A25.e9_sum_unit
#print axioms ExceptionalDegree10A25.half_not_integer
