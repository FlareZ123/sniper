import Lean
namespace Return132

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

def pathAbs (w : List Int) : List Nat := ((sums 0 w).dropLast).map Int.natAbs

def pathBoundScaled (w : List Int) : Nat := (48 / (pathAbs w).prod) * (pathAbs w).sum

def recipProductScaled (w : List Int) : Int := 48 / ((sums 0 w).dropLast).prod

theorem primitive_counts : (returns 3).length=3 ∧ (returns 6).length=6 ∧ (returns 9).length=21 := by decide

theorem length_six_sum : (returns 6).all (fun w => 48 % (pathAbs w).prod == 0) = true ∧
    ((returns 6).map pathBoundScaled).sum = 224 := by decide

theorem reversal_cancellation : (returns 6).all (fun w => 48 % ((sums 0 w).dropLast).prod == 0) = true ∧
    ((returns 6).map recipProductScaled).sum = 0 := by decide

-- A returning word with h forward steps and j backward steps has length 3h.
theorem return_length (h j : Nat) (he : 2*h=j) : h+j=3*h := by omega

-- Intermediate times divisible by three have nonzero multiple-of-three
-- displacement, so their absolute values are at least three.
theorem multiple_of_three (x : Int) (h : x%3=0) (hn : x≠0) : 3≤x.natAbs := by omega

-- Clear denominators in the exact leading coefficient identity.
theorem first_return_identity (k : Rat) :
    (k-1)*(k-2)/2 - (k*k-4) + (k+1)*(k+2)/2 = 6 := by grind

-- Uniform small tail ratio for K >= 2(1+r).
theorem tail_ratio (r K : Rat) (hr : 0≤r) (hk : 2*(1+r)≤K) :
    8*r*r ≤ (3*K*K*K)/2 := by
  have hK : 0≤K := by grind
  have h1 : 0≤1+r := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right hk h1
  have h3 := Rat.mul_le_mul_of_nonneg_right hk hK
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 hK
  have h5 := Rat.mul_le_mul_of_nonneg_right h2 hK
  have h6 := Rat.mul_le_mul_of_nonneg_right hk (show 0≤(1+r)*(1+r) by exact Rat.mul_nonneg h1 h1)
  have h7 : 0≤r*r := Rat.mul_nonneg hr hr
  have h8 : 0≤r*r*r := Rat.mul_nonneg h7 hr
  grind

theorem relative_error_margin : (7/6 : Rat)+7/48+64/189 = 4993/3024 ∧ (4993/3024 : Rat)<2 := by grind

#print axioms primitive_counts
#print axioms length_six_sum
#print axioms reversal_cancellation
#print axioms return_length
#print axioms multiple_of_three
#print axioms first_return_identity
#print axioms tail_ratio
#print axioms relative_error_margin
end Return132
