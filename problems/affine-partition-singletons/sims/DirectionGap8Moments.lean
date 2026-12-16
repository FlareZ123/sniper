import Std

/-! Kernel-checked finite-field arithmetic for the quartic moment and
Veronese argument. The full geometric proof and 266m-node census are separate. -/
namespace DirectionGap8Moments

def elems : List Int := (List.range 17).map Int.ofNat
def nz : List Int := elems.drop 1
def fourth : List Int := [1,4,13,16]
def sorted (a : List Int) : List Int := a.mergeSort (fun a b => a ≤ b)
def powerSum (a : List Int) (e : Nat) : Int := (a.map (fun x => x^e)).sum % 17

def centeredFourSets : List (List Int) :=
  elems.flatMap fun a => (elems.filter (· > a)).flatMap fun b =>
  (elems.filter (· > b)).flatMap fun c =>
  let d := (-a-b-c)%17
  if c < d then [[a,b,c,d]] else []

def zeroSecond : List (List Int) := centeredFourSets.filter (fun a => powerSum a 2 == 0)
def fourthOrbits : List (List Int) := ((nz.map fun a => sorted (fourth.map fun b => a*b%17))).eraseDups

theorem centered_zero_second : zeroSecond = [[1,4,13,16],[2,8,9,15],[3,5,12,14],[6,7,10,11]] := by decide

theorem centered_zero_second_count : zeroSecond.length = 4 := by decide

theorem fourth_roots : (nz.filter (fun x => x^4%17 == 1)) = fourth := by decide

theorem fourth_power_fibers : fourth.all (fun r => (nz.filter (fun x => x^4%17 == r)).length == 4) = true := by decide

theorem fourth_power_values : ((nz.map (fun x => x^4%17)).eraseDups).all (fun x => fourth.contains x) = true := by decide

theorem low_third_zero : zeroSecond.all (fun a => powerSum a 3 == 0) = true := by decide

def isoLines : List (List Int) :=
  elems.flatMap fun a => elems.flatMap fun b => elems.flatMap fun c =>
    let d := (-a-b-c)%17
    let v := [a,b,c,d]
    if (v.find? (· != 0)) == some 1 && powerSum v 2 == 0 then [v] else []

def dot (a b : List Int) : Int := ((a.zipWith (· * ·) b).sum)%17
set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
theorem isotropic_line_count : isoLines.length = 18 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
theorem no_two_independent_isotropic_lines : isoLines.all (fun a =>
  isoLines.all (fun b => a == b || dot a b != 0)) = true := by decide

def projVer (e : Nat) (x : Nat) : List Int :=
  if x=17 then (List.replicate e 0) ++ [1]
  else (List.range (e+1)).map fun j => (Int.ofNat x)^j%17

def det3 (a b c : List Int) (i j k : Nat) : Int :=
  (a[i]! * (b[j]! * c[k]! - b[k]! * c[j]!) -
   a[j]! * (b[i]! * c[k]! - b[k]! * c[i]!) +
   a[k]! * (b[i]! * c[j]! - b[j]! * c[i]!)) % 17

def independent3 (e x y z : Nat) : Bool :=
  let a := projVer e x; let b := projVer e y; let c := projVer e z
  (List.range (e+1)).any fun i => (List.range (e+1)).any fun j =>
    (List.range (e+1)).any fun k => i<j && j<k && det3 a b c i j k != 0

def veronese3 (e : Nat) : Bool :=
  (List.range 18).all fun x => (List.range 18).all fun y =>
  (List.range 18).all fun z => !(x<y && y<z) || independent3 e x y z

set_option maxRecDepth 20000 in
set_option maxHeartbeats 20000000 in
theorem cubic_no_three_on_line : veronese3 3 = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 20000000 in
theorem quartic_no_three_on_line : veronese3 4 = true := by decide

theorem binomial_coeff_invertible :
  ([4,6,9,15,5,8,2,3] : List Int).all (fun a => nz.any (fun b => a*b%17==1)) = true := by decide

theorem finite_root_budget (collisions light simple : Nat)
    (hc : collisions ≤ 6) (hl : light = 9) (hs : light ≤ simple+collisions) : 3 ≤ simple := by omega

theorem four_roots_each (a b : Nat) (ha : a ≤ 4) (hb : b ≤ 4) (h : 8 ≤ a+b) :
    a = 4 ∧ b = 4 := by omega

theorem two_projective_roots_one_finite (a b : Nat) (ha : a ≤ 17) (hb : b ≤ 17) (h : a ≠ b) :
    a < 17 ∨ b < 17 := by omega

#print axioms centered_zero_second
#print axioms centered_zero_second_count
#print axioms fourth_roots
#print axioms fourth_power_fibers
#print axioms fourth_power_values
#print axioms low_third_zero
#print axioms isotropic_line_count
#print axioms no_two_independent_isotropic_lines
#print axioms cubic_no_three_on_line
#print axioms quartic_no_three_on_line
#print axioms binomial_coeff_invertible
#print axioms finite_root_budget
#print axioms four_roots_each
#print axioms two_projective_roots_one_finite
end DirectionGap8Moments
