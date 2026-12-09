import Std
namespace Central23ArithmeticAgent19
def choose (n k : Nat) : Nat := (List.range k).foldl (fun a i => a*(n-i)/(i+1)) 1
def first (p j : Nat) : Bool := (List.range j).all (fun i => choose (46-i) (23-i) % p == 0) && choose (46-j) (23-j) % p != 0
example : first 2 15 = true := by decide
example : first 3 20 = true := by decide
example : first 5 22 = true := by decide
example : choose 46 23 = 16*27*25*13*29*31*37*41*43 := by decide
example : (List.range 24).filter (fun b => b%16 == 15) = [15] := by decide
example : 2^22 > choose 46 23 / (29*31*37*41*43) := by decide
end Central23ArithmeticAgent19
