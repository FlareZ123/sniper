import Std

set_option warningAsError true

namespace FullereneSpectral78

def sign (s : Bool) : Int := if s then -1 else 1

def allowed (m : Bool) (x y : Bool) : Bool := (x != y) == m

-- Algebra of the positive/negative spectral pair, over integer scalars.
theorem paired_mask (m x y : Bool) (k : Int) :
    k + sign m * sign x * sign y * k =
      if allowed m x y then 2*k else 0 := by
  cases m <;> cases x <;> cases y <;> simp [sign, allowed] <;> omega

theorem allowed_unique (m x : Bool) :
    allowed m x (if m then !x else x) = true := by
  cases m <;> cases x <;> decide

theorem forbidden_other (m x : Bool) :
    allowed m x (if m then x else !x) = false := by
  cases m <;> cases x <;> decide

-- Exact edge-energy identity; no geometric approximation in this lemma.
theorem edge_quadratic (a b : Int) :
    (a-b)*(a-b) = a*a + b*b - 2*(a*b) := by
  simp [Int.mul_sub, Int.mul_comm]
  omega

def sqSum (p : List (Int × Int)) : Int :=
  (p.map (fun (a,b) => (a-b)*(a-b))).sum

def endpointSq (p : List (Int × Int)) : Int :=
  (p.map (fun (a,b) => a*a+b*b)).sum

def crossSum (p : List (Int × Int)) : Int :=
  (p.map (fun (a,b) => a*b)).sum

theorem edge_sum (p : List (Int × Int)) :
    sqSum p = endpointSq p - 2*crossSum p := by
  induction p with
  | nil => simp [sqSum, endpointSq, crossSum]
  | cons ab p ih =>
    cases ab with
    | mk a b =>
      simp only [sqSum, endpointSq, crossSum, List.map_cons, List.sum_cons] at ih ⊢
      rw [edge_quadratic]
      omega

-- Multiplicity-normalized return profile: the quadratic density identity
-- for any individual scalar. Summation plus stochasticity/symmetry yields
-- the trace formula in the manuscript.
theorem density_square (N p : Int) :
    (N*p-1)*(N*p-1) = (N*p)*(N*p) - 2*(N*p) + 1 := by
  have h := edge_quadratic (N*p) 1
  simp only [Int.mul_one] at h
  omega

#print axioms paired_mask
#print axioms allowed_unique
#print axioms forbidden_other
#print axioms edge_quadratic
#print axioms edge_sum
#print axioms density_square
end FullereneSpectral78
