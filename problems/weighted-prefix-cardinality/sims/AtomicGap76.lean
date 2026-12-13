import Std

namespace AtomicGap76

-- A high boundary gap cannot occur internally and strictly advances the
-- initial-run coordinate. Hence the high-edge matrix is nilpotent.
theorem high_edge (i j b A K i' : Nat)
    (hb : 1 <= b) (hA : i + j <= A) (hK : A + b <= K)
    (hgap : K <= j + i') : i < i' := by omega

-- Along a boundary chain the removed exterior runs do not overlap.
theorem two_gap_exponents (A0 A1 A2 i1 j0 j1 i2 : Nat)
    (h0 : j0 <= A0) (h1 : i1 + j1 <= A1) (h2 : i2 <= A2) :
    (j0+i1)+(j1+i2) <= A0+A1+A2 := by omega

theorem chain_b_exponent (b0 b1 b2 : Nat)
    (h0 : 1 <= b0) (h1 : 1 <= b1) (h2 : 1 <= b2) :
    1 <= b0+b1+b2-2 := by omega

-- Grouping repeated internal occurrences: r * 3^(-r) <= 3^(-r/2).
-- This is the exact integer version r^2 <= 3^r of the entropy step.
theorem square_le_pow_three (r : Nat) : r*r <= 3^r := by
  cases r with
  | zero => decide
  | succ r =>
    induction r with
    | zero => decide
    | succ r ih =>
      cases r with
      | zero => decide
      | succ r =>
        have h1 : (r+3)*(r+3) <= 3*((r+2)*(r+2)) := by
          grind [Nat.mul_add, Nat.add_mul]
        calc
          (r+3)*(r+3) <= 3*((r+2)*(r+2)) := h1
          _ <= 3*3^(r+2) := Nat.mul_le_mul_left 3 ih
          _ = 3^(r+2)*3 := Nat.mul_comm ..
          _ = 3^(r+3) := (Nat.pow_succ 3 (r+2)).symm

-- If the evaluated quadratic lower bound is nonnegative, the exact
-- integer-scaled quadratic certificate needs only rearrangement.
theorem quadratic_scaled (D E L : Nat)
    (h : 2*E*E <= 4*L*D + E*E) : E*E <= 4*L*D := by
  have h2 : 2*E*E = E*E+E*E := by grind [Nat.mul_add, Nat.add_mul]
  omega

-- The rational substitution theta = e/(2*l) reduces to this polynomial identity.
theorem quadratic_identity (e l d : Int) :
    4*l*d + e*e - 2*e*e = 4*l*d - e*e := by
  grind

#print axioms high_edge
#print axioms two_gap_exponents
#print axioms chain_b_exponent
#print axioms square_le_pow_three
#print axioms quadratic_scaled
#print axioms quadratic_identity
end AtomicGap76
