import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace ZeroFreeCube15

def residues (p : Nat) : List Int := (List.range p).map Int.ofNat

def pairPossible (p : Nat) (s t u : Int) : Bool :=
  ((2*u - 3*s*t + s^3) % Int.ofNat p == 0) &&
    (residues p).any (fun d => ((d*d - (2*t-s*s)) % Int.ofNat p == 0))

def fiveEqualZero (p : Nat) : Bool :=
  (residues p).any (fun x => (residues p).any (fun y =>
    pairPossible p (-(1+x+y)) (-(1+x*x+y*y)) (-(1+x^3+y^3))))

def fourEqualZero (p : Nat) (c : Int) : Bool :=
  -- The exceptional fifth coordinate is 0 or, by scaling, 1.
  (residues p).any (fun x => pairPossible p (-(1+x)) (-(1+x*x)) (-(1+x^3))) ||
  (residues p).any (fun x => (residues p).any (fun y =>
    pairPossible p (-(c+x+y)) (-(c+x*x+y*y)) (-(c+x^3+y^3))))

theorem no11 : fourEqualZero 11 3 = false := by decide
theorem no23a : fiveEqualZero 23 = false := by decide
theorem no23b : fourEqualZero 23 2 = false := by decide
theorem no47 : fiveEqualZero 47 = false := by decide

theorem pair_cube (x y : Int) :
  2*(x^3+y^3) = 3*(x+y)*(x*x+y*y)-(x+y)^3 := by grind

theorem pair_square (x y : Int) :
  (x-y)^2 = 2*(x*x+y*y)-(x+y)^2 := by grind

theorem witness11 :
  (58:Int)^3 + 104^3 + 111^3 - 6^3 - 39^3 - 138^3 = 0 ∧
  (104:Int)^2*(-306) + 111^2*(-254) + 6^2*(-26) + 39^2*(-98) + 138^2*346 = 0 ∧
  (104:Int)*(-306)^2 + 111*(-254)^2 - 6*(-26)^2 - 39*(-98)^2 - 138*346^2 = 0 ∧
  (-306:Int)^3 + (-254)^3 + (-26)^3 + (-98)^3 + 346^3 = -4576712 ∧
  (-4576712:Int)%9 = 4 ∧ (-4576712:Int)%11 = 3 := by decide

#print axioms no11
#print axioms no23a
#print axioms no23b
#print axioms no47
#print axioms pair_cube
#print axioms pair_square
#print axioms witness11
end ZeroFreeCube15
