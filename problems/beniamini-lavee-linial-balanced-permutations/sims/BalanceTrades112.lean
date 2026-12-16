import Std

namespace BalanceTrades112

-- Pattern coordinates: 123,132,213,231,312,321.
def pattern3 (a b c : Nat) : Nat :=
  if a < b then
    if b < c then 0 else if a < c then 1 else 3
  else
    if a < c then 2 else if b < c then 4 else 5

def countAt (xs : List Nat) (k : Nat) : Int :=
  Int.ofNat ((xs.filter (fun x => x == k)).length)

def prof4 (a b c d : Nat) (k : Nat) : Int :=
  countAt [pattern3 a b c, pattern3 a b d, pattern3 a c d,
    pattern3 b c d] k

def asc4 (a b c d : Nat) : Nat :=
  (if a < b then 1 else 0) + (if a < c then 1 else 0) +
  (if a < d then 1 else 0) + (if b < c then 1 else 0) +
  (if b < d then 1 else 0) + (if c < d then 1 else 0)

def profileList (a b c d : Nat) : List Int :=
  (List.range 6).map (prof4 a b c d)

theorem trade1 : asc4 4 2 1 3 = asc4 4 1 3 2 ∧
    profileList 4 2 1 3 = [0,0,1,0,2,1] ∧
    profileList 4 1 3 2 = [0,1,0,0,2,1] := by decide

theorem trade2 : asc4 4 3 1 2 = asc4 4 2 3 1 ∧
    profileList 4 3 1 2 = [0,0,0,0,2,2] ∧
    profileList 4 2 3 1 = [0,0,0,1,1,2] := by decide

theorem trade3 : asc4 2 1 4 3 = asc4 1 3 4 2 ∧
    profileList 2 1 4 3 = [0,2,2,0,0,0] ∧
    profileList 1 3 4 2 = [1,2,0,1,0,0] := by decide

theorem trade4 : asc4 3 4 1 2 = asc4 2 4 3 1 ∧
    profileList 3 4 1 2 = [0,0,0,2,2,0] ∧
    profileList 2 4 3 1 = [0,1,0,2,0,1] := by decide

-- These coefficients give the integral inverse of the four profile trades.
theorem lattice_decomp (z1 z2 z3 z4 z5 z6 : Int)
    (ht : z1 + z2 + z3 + z4 + z5 + z6 = 0)
    (ha : 3*z1 + 2*z2 + 2*z3 + z4 + z5 = 0) :
    let c1 := -z3-2*z1
    let c2 := z4-z1
    let c3 := z1
    let c4 := z2+z3+2*z1
    z1 = c3 ∧ z2 = c1+c4 ∧ z3 = -c1-2*c3 ∧
    z4 = c2+c3 ∧ z5 = -c2-2*c4 ∧ z6 = c4 := by
  dsimp
  omega

-- Literal six outside-position/value contrasts for an ascending versus descending pair.
theorem before_low (a b y : Nat) (h1 : y < a) (h2 : a < b) :
    pattern3 y a b = 0 ∧ pattern3 y b a = 1 := by
  unfold pattern3
  split <;> split <;> simp_all <;> omega

theorem before_mid (a b y : Nat) (h1 : a < y) (h2 : y < b) :
    pattern3 y a b = 2 ∧ pattern3 y b a = 3 := by
  unfold pattern3
  split <;> split <;> simp_all <;> omega

theorem before_high (a b y : Nat) (h1 : a < b) (h2 : b < y) :
    pattern3 y a b = 4 ∧ pattern3 y b a = 5 := by
  unfold pattern3
  split <;> split <;> simp_all <;> omega

theorem after_low (a b y : Nat) (h1 : y < a) (h2 : a < b) :
    pattern3 a b y = 3 ∧ pattern3 b a y = 5 := by
  have hyb : y < b := Nat.lt_trans h1 h2
  simp [pattern3, h2, Nat.not_lt_of_ge (Nat.le_of_lt hyb),
    Nat.not_lt_of_ge (Nat.le_of_lt h1), Nat.not_lt_of_ge (Nat.le_of_lt h2)]

theorem after_mid (a b y : Nat) (h1 : a < y) (h2 : y < b) :
    pattern3 a b y = 1 ∧ pattern3 b a y = 4 := by
  unfold pattern3
  split <;> split <;> simp_all <;> omega

theorem after_high (a b y : Nat) (h1 : a < b) (h2 : b < y) :
    pattern3 a b y = 0 ∧ pattern3 b a y = 2 := by
  unfold pattern3
  split <;> split <;> simp_all <;> omega

-- Scaled three-band coefficient matrix, and two-position separation.
theorem band_det : (1:Int)*(4*1-1*2)-2*(1*1-1*3)+3*(1*2-4*3) = -24 := by decide

theorem band_kernel (a b c : Int)
    (h1 : a+2*b+3*c=0) (h2 : a+4*b+c=0) (h3 : 3*a+2*b+c=0) :
    a=0 ∧ b=0 ∧ c=0 := by omega

theorem position_kernel (a b : Int) (h1 : a+3*b=0) (h2 : 3*a+b=0) :
    a=0 ∧ b=0 := by omega

theorem contrast_kernel (a b c d e f : Int)
    (h1 : a-b=0) (h2 : c-d=0) (h3 : e-f=0)
    (h4 : d-f=0) (h5 : b-e=0) (_h6 : a-c=0) :
    a=b ∧ b=c ∧ c=d ∧ d=e ∧ e=f := by omega

#print axioms trade1
#print axioms trade2
#print axioms trade3
#print axioms trade4
#print axioms lattice_decomp
#print axioms before_low
#print axioms before_mid
#print axioms before_high
#print axioms after_low
#print axioms after_mid
#print axioms after_high
#print axioms band_det
#print axioms band_kernel
#print axioms position_kernel
#print axioms contrast_kernel

end BalanceTrades112
