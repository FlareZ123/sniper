import Std

set_option warningAsError true

namespace SeparatedOrbit21

def selected (b : Bool) (x : Int) : Int := if b then x else 0

def majority (i j k : Bool) : Bool := (i && j) || (i && k) || (j && k)

def coeff (m b : Bool) : Int :=
  if m then (if b then 0 else -1) else (if b then 1 else 0)

/-- Every tagged subset of a three-label group of sum s has a representation
    as a constant (0 or s) plus at most one signed label. -/
theorem mask_identity (i j k : Bool) (a b c s : Int) (hs : a + b + c = s) :
    selected i a + selected j b + selected k c =
      selected (majority i j k) s + coeff (majority i j k) i * a +
      coeff (majority i j k) j * b + coeff (majority i j k) k * c := by
  cases i <;> cases j <;> cases k <;> simp [selected, majority, coeff] <;> omega

theorem coefficient_budget (i j k : Bool) :
    (coeff (majority i j k) i).natAbs +
    (coeff (majority i j k) j).natAbs +
    (coeff (majority i j k) k).natAbs <= 1 := by
  cases i <;> cases j <;> cases k <;> decide

theorem constant_only_mask (i j k : Bool)
    (h : (coeff (majority i j k) i).natAbs +
         (coeff (majority i j k) j).natAbs +
         (coeff (majority i j k) k).natAbs = 0) :
    (i = false /\ j = false /\ k = false) \/
    (i = true /\ j = true /\ k = true) := by
  cases i <;> cases j <;> cases k <;> simp [coeff, majority] at h <;> simp_all

/-- These are the two groups of the six actual hole labels of a switch. -/
theorem hole_group_sums (a b c C p q x K : Int)
    (hU : a + b + c = 0) (hK : K = b - C) (hx : x = K - p - q) :
    a + c + C = -K /\ x + p + q = K := by omega

theorem last_A_coordinate_unique (K p x q q' : Int)
    (h : x = K - p - q) (h' : x = K - p - q') : q = q' := by omega

/-- Given a fixed initial label, a signed mixed equation determines the
    final label, for each fixed shift. -/
theorem signed_endpoint_unique (s K u v v' : Int) (f g : Bool)
    (h : s = K + (if f then u else -u) + (if g then v else -v))
    (h' : s = K + (if f then u else -u) + (if g then v' else -v')) : v = v' := by
  cases f <;> cases g <;> simp_all <;> omega

theorem mask_pair_identity (i j k l m h : Bool) (a c C x p q K : Int)
    (hL : a + c + C = -K) (hR : x + p + q = K) :
    selected i a + selected j c + selected k C +
      selected l x + selected m p + selected h q =
    (selected (majority i j k) (-K) + selected (majority l m h) K) +
      (coeff (majority i j k) i * a + coeff (majority i j k) j * c +
       coeff (majority i j k) k * C) +
      (coeff (majority l m h) l * x + coeff (majority l m h) m * p +
       coeff (majority l m h) h * q) := by
  have h1 := mask_identity i j k a c C (-K) hL
  have h2 := mask_identity l m h x p q K hR
  omega

/-- Concrete exponents (scaled by 96): delta=1/6, eta=1/48, b=1/32.
    The batch target-set estimate uses max(1/2,5 delta)+eta+2b<1. -/
theorem example_exponents : max 48 (5 * 16) + 2 + 2 * 3 < (96 : Nat) /\ 16 + 3 * 3 < 96 := by decide

/-- Triple-only separation can reach delta=5/12 (same eta and b). -/
theorem triple_exponents : max 48 (2 * 40) + 2 + 2 * 3 < (96 : Nat) /\ 40 + 3 * 3 < 96 := by decide

#print axioms mask_identity
#print axioms coefficient_budget
#print axioms constant_only_mask
#print axioms hole_group_sums
#print axioms last_A_coordinate_unique
#print axioms signed_endpoint_unique
#print axioms mask_pair_identity
#print axioms example_exponents
#print axioms triple_exponents

end SeparatedOrbit21
