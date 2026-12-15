import Std
namespace BilinearOneSurplus129
abbrev V3 := Nat × Nat × Nat
def dot3 (a b : V3) : Nat := (a.1*b.1 + a.2.1*b.2.1 + a.2.2*b.2.2) % 3
def P3 : List V3 := [(1,0,0),(1,0,1),(1,0,2),(1,1,0),(1,1,1),(1,1,2),(1,2,0),(1,2,1),(1,2,2),(0,1,0),(0,1,1),(0,1,2),(0,0,1)]
def A : List V3 := [(1,0,0),(0,1,0)]
def B : List V3 := [(0,0,1),(0,1,0),(0,1,1)]
def leftNbrs (x : V3) : List V3 := B.filter (fun y => dot3 x y != 0)
def rightNbrs (y : V3) : List V3 := A.filter (fun x => dot3 x y != 0)
def allLeftZerosValid : Bool := P3.all (fun x => x ∈ A || decide ((leftNbrs x).length ≥ 2))
def allRightZerosValid : Bool := P3.all (fun y => y ∈ B || decide ((rightNbrs y).length ≥ 1))
def leftUniqueWitness (x y : V3) : Bool := !(x ∈ A) && (dot3 x y != 0) && B.all (fun z => dot3 x z == 0 || z == y)
def rightUniqueWitness (y x : V3) : Bool := !(y ∈ B) && (dot3 x y != 0) && A.all (fun z => dot3 z y == 0 || z == x)
def leftUniqueTo (y : V3) : Bool := P3.any (fun x => leftUniqueWitness x y)
def rightUniqueTo (x : V3) : Bool := P3.any (fun y => rightUniqueWitness y x)
theorem all_left_zeros_valid : allLeftZerosValid = true := by decide
theorem all_right_zeros_valid : allRightZerosValid = true := by decide
theorem claimed_KR_radical_not_forced : leftUniqueTo (0,0,1) = false := by decide
theorem left_radical_KL_is_forced : rightUniqueTo (1,0,0) = true := by decide
theorem middle_basis_is_forced : rightUniqueTo (0,1,0) = true := by decide
theorem support_weight_is_twelve : 3 + 3 + 2 + 2 + 2 = 12 := by decide
end BilinearOneSurplus129
#print axioms BilinearOneSurplus129.all_left_zeros_valid
#print axioms BilinearOneSurplus129.all_right_zeros_valid
#print axioms BilinearOneSurplus129.claimed_KR_radical_not_forced
#print axioms BilinearOneSurplus129.left_radical_KL_is_forced
#print axioms BilinearOneSurplus129.middle_basis_is_forced
