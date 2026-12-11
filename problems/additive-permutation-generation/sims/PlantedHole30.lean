import Std

namespace PlantedHole30

def bit (b : Bool) : Int := if b then 1 else 0

-- Literal triple survives iff no vertex was deleted.  Exact inclusion-exclusion.
theorem triple_survival (a b c : Bool) :
    bit (!(a || b || c)) = 1 - bit a - bit b - bit c +
      bit (a && b) + bit (a && c) + bit (b && c) - bit (a && b && c) := by
  cases a <;> cases b <;> cases c <;> decide

-- Internal pair count increments, with disjoint old/new vertex sets.
theorem pair_step (a b u v : Bool) (ha : (a && u) = false)
    (hb : (b && v) = false) :
    bit ((a || u) && (b || v)) - bit (a && b) =
      bit (u && v) + bit (u && b) + bit (a && v) := by
  cases a <;> cases b <;> cases u <;> cases v <;> simp_all <;> decide

-- Linearity says that a triple sharing two vertices with the newly
-- selected edge must be that edge itself, so all three are new.
theorem triple_step (a b c u v w : Bool)
    (ha : (a && u) = false) (hb : (b && v) = false)
    (hc : (c && w) = false)
    (huv : (u && v) = true -> w = true)
    (huw : (u && w) = true -> v = true)
    (hvw : (v && w) = true -> u = true) :
    bit ((a || u) && (b || v) && (c || w)) - bit (a && b && c) =
      bit (u && b && c) + bit (a && v && c) + bit (a && b && w) +
      bit (u && v && w) := by
  cases a <;> cases b <;> cases c <;> cases u <;> cases v <;> cases w <;>
    simp_all <;> decide

-- Pair-incidence mass outside the selected vertices equals the pair mass
-- less three times the fully selected triple mass, edge by edge.
theorem external_third (a b c : Bool) :
    bit (a && b && !c) + bit (a && !b && c) + bit (!a && b && c) =
      bit (a && b) + bit (a && c) + bit (b && c) - 3 * bit (a && b && c) := by
  cases a <;> cases b <;> cases c <;> decide

-- Ordered overlap masses reorganized into vertex, pair, and triple
-- squared-degree terms.  Coefficients are integer polynomial identities;
-- the same expansion holds over the rationals/reals by ring algebra.
theorem overlap_transform (s0 s1 s2 s3 q3 q4 q5 q6 : Int) :
    s0*q6 + s1*q5 + s2*q4 + s3*q3 - (s0+s1+s2+s3)*q3*q3 =
    (s0+s1+s2+s3)*(q6-q3*q3) + (s1+2*s2+3*s3)*(q5-q6) +
      (s2+3*s3)*(q4-2*q5+q6) + s3*(q3-3*q4+3*q5-q6) := by
  grind

-- Exact falling-factorial drift sum, in cleared integer form.
theorem cubic_drift (m : Nat) : 3 * (m * (m - 1)) + m*(m-1)*(m-2) =
    (m+1)*m*(m-1) := by
  cases m with
  | zero => decide
  | succ k =>
    cases k with
    | zero => decide
    | succ j => simp only [Nat.succ_sub_one]; grind

#print axioms triple_survival
#print axioms pair_step
#print axioms triple_step
#print axioms external_third
#print axioms overlap_transform
#print axioms cubic_drift
end PlantedHole30
