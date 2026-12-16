import Std

-- The two index-17 leading equality colorings cannot be enlarged by one
-- point whose new cross-sums remain in the old sumset.
def sumset17 (A B : List Nat) : List Nat :=
  (A.flatMap fun a => B.map fun b => (a+b)%17).eraseDups

def extendable17 (B C : List Nat) : List Nat :=
  let A := B ++ C
  let S := sumset17 A B
  (List.range 17).filter fun x =>
    !(A.contains x) && (A.all fun a => S.contains ((x+a)%17))

example : extendable17 [5,6,7,8] [0,1,2] = [] := by decide
example : extendable17 [7,8] [0,1,2,3] = [] := by decide

-- Integer constraints for a critical singleton extension at index 19.
def lowNumerator19 : List (Nat × Nat × Nat) :=
  (List.range 19).flatMap fun s =>
  (List.range 19).flatMap fun r =>
  ((List.range 19).filter fun v =>
    r>0 && v>0 && 2*r+v<=s && s+2*v-1<=19 && s<19 &&
    17*r*v<19*s && 19*s<=17*r*v+2).map fun v => (r,v,s)

example : lowNumerator19 = [(2,5,9)] := by decide
example : 2*5-1+2*(2+5-1)>19 := by decide

-- The exact prime bases beat the uniform 1/6 gap used in the induction.
example : 6*(11-9)>=11 := by decide
example : 6*(19*13-17*12)>=17*13 := by decide

-- At j >=17 the smallest positive numerator already pays the singleton
-- interpolation cost: (j-1)/17 - 1 + 1/j >= 0.
theorem singleton_cost (j : Int) (hj : 17 <= j) :
    0 <= (j-1)*j - 17*j + 17 := by
  have h : 0 <= (j-17)*(j-1) := Int.mul_nonneg (by omega) (by omega)
  grind
