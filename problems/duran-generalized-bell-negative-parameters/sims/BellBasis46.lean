import Std

namespace BellBasis46

-- A list c_0,...,c_d represents the falling-factorial polynomial
-- c_0 + x*(c_1 + (x-1)*(c_2 + ...)).
def evalFall (x : Rat) : List Rat → Rat
  | [] => 0
  | c :: cs => c + x * evalFall (x-1) cs

-- Componentwise addition, padding the shorter list with zeros.
def addCoeffs : List Rat → List Rat → List Rat
  | [], bs => bs
  | as, [] => as
  | a :: as, b :: bs => (a+b) :: addCoeffs as bs

-- Multiplication of c_j by phi+j.
def diagonal (phi : Rat) : List Rat → List Rat
  | [] => []
  | c :: cs => (phi*c) :: diagonal (phi+1) cs

-- Coefficient update c'_j = c_(j-1)+(phi+j)c_j.
def update (phi : Rat) (cs : List Rat) : List Rat :=
  addCoeffs (diagonal phi cs) (0 :: cs)

theorem eval_add (x : Rat) (as bs : List Rat) :
    evalFall x (addCoeffs as bs) = evalFall x as + evalFall x bs := by
  induction as generalizing x bs with
  | nil => simp [addCoeffs, evalFall] <;> grind
  | cons a as ih =>
    cases bs with
    | nil => simp [addCoeffs, evalFall] <;> grind
    | cons b bs =>
      simp only [addCoeffs, evalFall, ih]
      grind

theorem eval_diag_shift (x phi : Rat) (cs : List Rat) :
    evalFall x (diagonal phi cs) + x*evalFall (x-1) cs =
      (x+phi)*evalFall x cs := by
  induction cs generalizing x phi with
  | nil => simp [diagonal, evalFall] <;> grind
  | cons c cs ih =>
    simp only [diagonal, evalFall]
    have h := ih (x-1) (phi+1)
    grind

theorem eval_update (x phi : Rat) (cs : List Rat) :
    evalFall x (update phi cs) = (x+phi)*evalFall x cs := by
  rw [update, eval_add]
  simp only [evalFall]
  have h := eval_diag_shift x phi cs
  grind

def bellCoeffs : List Rat → List Rat
  | [] => [1]
  | phi :: ps => update phi (bellCoeffs ps)

-- Exact source identity: falling-factorial coefficients of product_i (x+phi_i).
theorem source_falling_identity (x : Rat) (ps : List Rat) :
    evalFall x (bellCoeffs ps) = (ps.map (fun phi => x+phi)).prod := by
  induction ps with
  | nil => simp [bellCoeffs, evalFall] <;> grind
  | cons phi ps ih =>
    simp only [bellCoeffs, eval_update, List.map_cons, List.prod_cons, ih]

end BellBasis46
#print axioms BellBasis46.eval_add
#print axioms BellBasis46.eval_diag_shift
#print axioms BellBasis46.eval_update
#print axioms BellBasis46.source_falling_identity
