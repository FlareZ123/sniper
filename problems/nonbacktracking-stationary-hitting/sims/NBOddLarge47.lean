import Std
/- Scalar certificates for the odd-regular threshold theorem. Graph, determinant,
   branching and calculus arguments are in the manuscript. No native_decide. -/
namespace NBOddLarge47
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Exact cross-multiplied endpoint margins, from the formulas in the manuscript.
theorem high_margin : (0 : Int) < 2000*33179-44576000 := by decide
theorem moderate_left_margin : (0 : Int) < 2000*1751-1344000 := by decide
theorem moderate_right_margin : (0 : Int) < 2000*29021-224000 := by decide
theorem tiny_margin : (0 : Int) < 123 ∧ (0 : Int) < 102623 := by decide
theorem dense_margin : (0 : Int) < 347 := by decide
theorem ell_upper_margin : (200 : Int) ≤ 1792*(1792-2) := by decide

-- Coefficient-level check of shifted polynomial positivity.
def add : List Int → List Int → List Int
  | [],ys => ys
  | xs,[] => xs
  | x::xs,y::ys => (x+y)::add xs ys

def mul (xs ys : List Int) : List Int :=
  match xs with
  | [] => []
  | x::xt => add (ys.map (x*·)) (0::mul xt ys)

def shift (p : List Int) (a : Int) : List Int :=
  p.foldr (fun c acc => add [c] (mul [a,1] acc)) []

def num : List Int := mul [-2,1] [58,13,-41,-9,5]
def den : List Int := mul (mul (mul (mul [1,1] [2,1]) [-3,0,1]) [-2,0,1]) [-3,1,1]

def posCheck (p : List Int) : Bool := p.all fun c => decide (0≤c)

theorem gap_shift5 : posCheck (shift num 5) = true := by decide
theorem gap_lower_shift10 : posCheck (shift (add (mul [0,0,0,4] num) (den.map (-·))) 10) = true := by decide

#print axioms high_margin
#print axioms moderate_left_margin
#print axioms moderate_right_margin
#print axioms tiny_margin
#print axioms dense_margin
#print axioms ell_upper_margin
#print axioms gap_shift5
#print axioms gap_lower_shift10
end NBOddLarge47
