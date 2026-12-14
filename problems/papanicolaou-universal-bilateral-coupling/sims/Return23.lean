import Lean
namespace Return23

def words : Nat → List (List Int)
  | 0 => [[]]
  | n+1 => (words n).map (fun w => 2::w) ++ (words n).map (fun w => (-1)::w)

def sums (a : Int) : List Int → List Int
  | [] => []
  | x::xs => (a+x)::sums (a+x) xs

def primitive (w : List Int) : Bool :=
  let ss := sums 0 w
  ss.getLast? == some 0 && ss.dropLast.all (· != 0)

def returns (n : Nat) : List (List Int) := (words n).filter primitive

theorem no_return_2 : returns 2 = [] := by decide
theorem exact_first_returns : returns 3 = [[2,-1,-1],[-1,2,-1],[-1,-1,2]] := by decide
theorem no_returns_4_5 : returns 4 = [] ∧ returns 5 = [] := by decide
theorem return_length (h j : Nat) (he : 2*h=j) : h+j=3*h := by omega
theorem first_return_identity (k : Rat) :
    (k-1)*(k-2)/2 - (k*k-4) + (k+1)*(k+2)/2 = 6 := by grind

#print axioms no_return_2
#print axioms exact_first_returns
#print axioms no_returns_4_5
#print axioms return_length
#print axioms first_return_identity
end Return23
