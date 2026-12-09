import Std

namespace SubcubePrecision100

-- The leading per-vertex dimension rate r/q^r decreases for r>=1.
-- Cross-multiplied statement, avoiding real division.
theorem dimension_rate_step (q r : Nat) (hq : 2 <= q) (hr : 1 <= r) :
    (r+1)*q^r <= r*q^(r+1) := by
  have h := Nat.mul_le_mul_left r hq
  have hrq : r+1 <= r*q := by omega
  rw [Nat.pow_succ, Nat.mul_comm (q^r) q, ← Nat.mul_assoc]
  exact Nat.mul_le_mul_right (q^r) hrq

-- For a candidate face cut into actual-tile intersections, the sum
-- of their volumes equals the number of blocks plus the deficiency.
def volume (q : Nat) : List Nat → Nat
  | [] => 0
  | j::js => q^j + volume q js

def deficiency (q : Nat) : List Nat → Nat
  | [] => 0
  | j::js => (q^j-1) + deficiency q js

theorem volume_deficiency (q : Nat) (hq : 0 < q) (js : List Nat) :
    volume q js = js.length + deficiency q js := by
  induction js with
  | nil => rfl
  | cons j js ih =>
    have hp : 0 < q^j := Nat.pow_pos hq
    simp only [volume, deficiency, List.length_cons]
    omega

-- The overlap codimension gain is strictly stronger than the
-- leading monomer exponent whenever a nontrivial block is present.
theorem strict_overlap_rate (alpha j k : Rat) (ha : 0 < alpha)
    (h : alpha*k <= j) : alpha*(k-1) < j := by grind

def sumDim : List Nat → Rat
  | [] => 0
  | j::js => (j : Rat) + sumDim js

def sumDef (q : Nat) : List Nat → Rat
  | [] => 0
  | j::js => ((q^j-1 : Nat) : Rat) + sumDef q js

def termBudget (q : Nat) (beta : Rat) : List Nat → Prop
  | [] => True
  | j::js => beta*((q^j-1 : Nat) : Rat) <= (j : Rat) ∧ termBudget q beta js

theorem aggregate_overlap_budget (q : Nat) (beta : Rat) (js : List Nat)
    (h : termBudget q beta js) : beta*sumDef q js <= sumDim js := by
  induction js with
  | nil => simp [sumDef,sumDim]
  | cons j js ih =>
    have h1 := h.1
    have h2 := ih h.2
    simp only [sumDef,sumDim]
    grind

-- The root constraint cancels the implicit derivative terms in the
-- free-energy derivative.  This is the algebraic numerator identity;
-- differentiation and integration over the reals are in the manuscript.
theorem pressure_cancel (u z f du : Rat) (h : z*u+f=1) :
    du*(-1+z*u+f)=0 := by grind

-- Exact binary mixed leading constant: b^2 + b^4/2 = 1.
theorem binary_coefficient_identity (b : Rat)
    (h : b*b+(b*b)*(b*b)/2=1) : (b*b+1)*(b*b+1)=3 := by grind

theorem binary_root_positive (x : Rat) (hx : 0 <= x)
    (h : x+x*x/2=1) : 0 < x ∧ x < 1 := by
  have hsq := Rat.mul_nonneg hx hx
  constructor
  · by_cases he : x=0
    · grind
    · grind
  · by_cases hlt : x < 1
    · exact hlt
    · have hge : 1 <= x := by grind
      have hm := Rat.mul_le_mul_of_nonneg_right hge hx
      grind

theorem binary_square_entropy_gap : (1/2 : Rat) < 2/3 := by grind

end SubcubePrecision100
#print axioms SubcubePrecision100.dimension_rate_step
#print axioms SubcubePrecision100.volume_deficiency
#print axioms SubcubePrecision100.strict_overlap_rate
#print axioms SubcubePrecision100.aggregate_overlap_budget
#print axioms SubcubePrecision100.pressure_cancel
#print axioms SubcubePrecision100.binary_coefficient_identity
#print axioms SubcubePrecision100.binary_root_positive
#print axioms SubcubePrecision100.binary_square_entropy_gap
