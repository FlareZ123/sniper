import Std
namespace SunAlternating111
structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr
def mul (A B : Mat) : Mat := ⟨A.a*B.a+A.b*B.c,A.a*B.b+A.b*B.d,A.c*B.a+A.d*B.c,A.c*B.b+A.d*B.d⟩
def one : Mat := ⟨1,0,0,1⟩
def scale (s : Int) (A : Mat) : Mat := ⟨s*A.a,s*A.b,s*A.c,s*A.d⟩
def tr (A : Mat) : Int := A.a+A.d
def M (d : Int) : Mat := ⟨d,-1,d*(d-1),-d⟩
def R := mul (M 1) (M 2)
def A := mul (M 0) (M 2)
def D := mul (M 1) (M 3)
def pow (r : Nat) : Mat := match r with
  | 0 => one
  | r+1 => mul (pow r) R
theorem transfer_constants :
    mul (M 1) (M 1) = one ∧ mul (M 2) (M 2) = scale 2 one ∧
    pow 2 = ⟨-2,2,-4,2⟩ ∧ pow 4 = scale (-4) one ∧
    tr (pow 0) = 2 ∧ tr (pow 1) = 2 ∧ tr (pow 2) = 0 ∧ tr (pow 3) = -4 ∧
    tr (mul (mul (M 0) (M 3)) R) = -6 ∧
    tr (mul (mul (M 2) (M 1)) R) = 4 ∧ 2 * tr A = -4 ∧ tr D = 0 := by decide
theorem residue_moment_constants :
    tr (mul A D) = -6 ∧
    tr (mul (mul (mul A (pow 1)) D) (pow 3)) = 8 ∧
    tr (mul (mul (mul A (pow 2)) D) (pow 2)) = 8 ∧
    tr (mul (mul (mul A (pow 3)) D) (pow 1)) = 24 := by decide
theorem pinned_constants :
    (pow 2).a = -2 ∧ (mul (M 2) (pow 2)).b = 2 ∧
    (mul (mul (M 2) (M 1)) (mul (M 2) (M 1))).a = 2 := by decide
theorem row_growth (x y b c : Nat)
    (hbx : x ≤ b) (hby : y ≤ b) (hcx : x+1 ≤ c) (hcy : y ≤ c)
    (heq : x = y → b = x → x+2 ≤ c)
    (hnear : y = x+1 → y+1 ≤ b ∨ y+1 ≤ c) : x+y+2 ≤ b+c := by
  by_cases h : x = y
  · by_cases hb : b = x
    · have hh := heq h hb; omega
    · omega
  · by_cases hn : y = x+1
    · rcases hnear hn with h1 | h2 <;> omega
    · omega
theorem same_shared_tight (u v w : Int)
    (_hu : u ≠ 0) (_hv : v ≠ 0) (_huv : u ≠ v)
    (hw : w ≠ 0) (hwv : w ≠ v)
    (h1 : w = 0 ∨ w = u ∨ w = v)
    (h2 : w+u-v = 0 ∨ w+u-v = u ∨ w+u-v = v) : w = u ∧ v = 2*u := by
  rcases h1 with h | h | h
  · contradiction
  · subst w; constructor
    · rfl
    · rcases h2 with h | h | h <;> omega
  · contradiction
theorem switched_shared_tight (u v w : Int)
    (hw : w ≠ 0) (hwv : w ≠ -v)
    (h : w = 0 ∨ w = u-v ∨ w = -v) : w = u-v := by omega
theorem incompatible_midpoints (a b c : Int)
    (h1 : a+c = 2*b) (h2 : c-b = 2*(c-a)) : a = b := by omega
theorem switched_midpoint (a b c : Int)
    (h : 3*(2*a+b+c) = 4*(a+b+c)) : 2*a = b+c := by omega
def blockSums (l r : Nat) : List Nat :=
  (List.range 3).flatMap fun a => [0,2].flatMap fun b =>
    (List.range 3).filterMap fun c =>
      if a != l && a != b && c != b && c != r then some (a+b+c) else none
theorem block_middle : (blockSums 1 1).contains 2 = true ∧
    (blockSums 1 1).contains 4 = true := by decide
theorem block_extremes :
    ([0,2].all fun l => [0,2].all fun r =>
      [2,3,4].all fun s => (blockSums l r).contains s) = true := by decide
#print axioms transfer_constants
#print axioms residue_moment_constants
#print axioms pinned_constants
#print axioms row_growth
#print axioms same_shared_tight
#print axioms switched_shared_tight
#print axioms incompatible_midpoints
#print axioms switched_midpoint
#print axioms block_middle
#print axioms block_extremes
end SunAlternating111
