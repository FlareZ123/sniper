import Std

namespace TwoInteriorResidues3

-- Polynomial division by the factor whose residue is replaced.
theorem triple_identity (t k i j l : Int) :
    (t+i)*(t+j)*(t+l) =
      (t+k)*(t*t+(i+j+l-k)*t+(i*j+i*l+j*l-k*(i+j+l)+k*k)) +
      (i-k)*(j-k)*(l-k) := by grind

-- Positive and negative radix-cube digits use actual products of three offsets.
theorem positive_digits (z q a b h : Int) :
    q*z*z*z + z*z*a + z*1*b + 1*1*h = q*z*z*z+a*z*z+b*z+h := by grind

theorem negative_digits (z q a b h : Int) :
    q*(-z)*(-z)*(-z)+(-z)*(-z)*(-a)+(-z)*(-1)*(-b)+(-1)*(-1)*(-h) =
       -(q*z*z*z+a*z*z+b*z+h) := by grind

theorem constant_offset (k x y z : Int) :
    (k-x)*(k-y)+(k-x)*(k-z)+(k-y)*(k-z)-k*((k-x)+(k-y)+(k-z))+k*k =
      k*k-k*(x+y+z)+x*y+x*z+y*z := by grind

theorem constant_positive_identity (k x y z : Int) :
    k*(k*k-k*(x+y+z)+x*y+x*z+y*z) = (k-x)*(k-y)*(k-z)+x*y*z := by grind

theorem constant_bounds (k x y z : Int) (hk : 0 < k)
    (hx : 0 ≤ x ∧ x ≤ k) (hy : 0 ≤ y ∧ y ≤ k) (hz : 0 ≤ z ∧ z ≤ k) :
    0 ≤ k*k-k*(x+y+z)+x*y+x*z+y*z ∧
      k*k-k*(x+y+z)+x*y+x*z+y*z ≤ k*k := by
  have hp : 0 ≤ (k-x)*(k-y)*(k-z) := Int.mul_nonneg
    (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have hq : 0 ≤ x*y*z := Int.mul_nonneg (Int.mul_nonneg hx.1 hy.1) hz.1
  have hxy : 0 ≤ x*(k-y) := Int.mul_nonneg hx.1 (by omega)
  have hxz : 0 ≤ z*(k-x) := Int.mul_nonneg hz.1 (by omega)
  have hyz : 0 ≤ y*(k-z) := Int.mul_nonneg hy.1 (by omega)
  have hl := constant_positive_identity k x y z
  have hnon : 0 ≤ k*(k*k-k*(x+y+z)+x*y+x*z+y*z) := by omega
  constructor
  · exact Int.nonneg_of_mul_nonneg_right hnon hk
  · have he : k*k-k*(x+y+z)+x*y+x*z+y*z =
        k*k-(x*(k-y)+z*(k-x)+y*(k-z)) := by grind
    omega

theorem cube_count_bound (k : Int) (hk : 2 ≤ k) :
    2*(k-1)*(k+1)*(k+1) ≤ 3*k*k*k := by
  have h : 0 ≤ k*k*(k-2) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  grind

theorem quad_digit_one (K a : Int) (hK : 1 ≤ K) (ha : 0 < a ∧ a < K) :
    K ≤ K+a ∧ K*(K+a) ≤ 2*K*a+K*K := by
  have h : 0 ≤ K*a := Int.mul_nonneg (by omega) (by omega)
  grind

theorem quad_digit_two (K b : Int) (hK : 1 ≤ K) (hb : 0 < b ∧ b < K) :
    K*(1+b) ≤ 2*b+K*K ∧ 0 ≤ 1+b := by
  have h : 0 ≤ K*(K-b-1) := Int.mul_nonneg (by omega) (by omega)
  grind

-- A kernel-evaluated finite budget checker, using integer binomial arithmetic.
def fac (n : Nat) : Nat := (List.range n).foldl (fun x i => x*(i+1)) 1

def choose (n k : Nat) : Nat := if k≤n then (List.range (min k (n-k))).foldl (fun x i => x*(n-i)/(i+1)) 1 else 0

def I (n : Nat) : Int := Int.ofNat n

def digit (k i j l : Int) (m : Int) : Int × Int × Int :=
  (m,m*(i+j+l-k),m*(i*j+i*l+j*l-k*(i+j+l)+k*k))

def add3 (a b : Int × Int × Int) : Int × Int × Int :=
  (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)

def cost (K k absA : Nat) : Int × Int × Int :=
  if absA==0 then (0,0,0) else
  let z := if k==0 then K else k
  let q := absA/(z*z*z)
  let x := absA%(z*z*z)
  let a := x/(z*z)
  let b := (x%(z*z))/z
  let h := x%z
  let off := fun j : Nat => if k==0 then I j else I k-I j
  let row := fun i j l m => digit (I k) (off i) (off j) (off l) (I m)
  add3 (add3 (row z z z q) (row z z a (if a==0 then 0 else 1)))
       (add3 (row z 1 b (if b==0 then 0 else 1)) (row 1 1 h (if h==0 then 0 else 1)))

def budgets (r s : Nat) : Bool :=
  let R := max r s
  let S := min r s
  let K := max R 3 - 1
  let n := r+s
  let p := n+2
  let B := I (choose n s)
  let BU := I (choose n (S-1)+choose n (S+1))
  let D := I n*B-BU
  let M := B+BU-I (R*choose (n-1) (S-1))
  let A := fun k : Nat => R*S*choose (R-1) k*choose (S-1) k
  let T := I ((List.range S).foldl (fun x k => x+A k) 0)
  let G := I (choose p r)
  let Z := I (p*(n+1))*B/2
  let d := I p*D-Z+G
  let e := I p*(D+M)-Z+I (s-1)*G
  let c := I p*(M+T)-I s*G
  let cs := (List.range S).foldl (fun acc k =>
    add3 acc (cost K k (p*(if k==0 then 1 else k-1)*A k))) (0,0,0)
  let U := d-cs.1
  let E := e-cs.2.1
  let C := c-cs.2.2
  let q := C / I (K*K)
  let x := C % I (K*K)
  let a := x / I K
  let b := x % I K
  let am : Int := if a==0 then 0 else 1
  let bm : Int := if b==0 then 0 else 1
  let m := q+am+bm
  let ee := 2*I K*q+am*(I K+a)+bm*(1+b)
  decide (0≤C ∧ 0≤E-ee ∧ E-ee≤I K*(U-m))

-- Thirty disjoint kernel-reduced rows, exactly r=2..31, s=1..31.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row2 : (List.range 31).all (fun s => budgets 2 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row3 : (List.range 31).all (fun s => budgets 3 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row4 : (List.range 31).all (fun s => budgets 4 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row5 : (List.range 31).all (fun s => budgets 5 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row6 : (List.range 31).all (fun s => budgets 6 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row7 : (List.range 31).all (fun s => budgets 7 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row8 : (List.range 31).all (fun s => budgets 8 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row9 : (List.range 31).all (fun s => budgets 9 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row10 : (List.range 31).all (fun s => budgets 10 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row11 : (List.range 31).all (fun s => budgets 11 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row12 : (List.range 31).all (fun s => budgets 12 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row13 : (List.range 31).all (fun s => budgets 13 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row14 : (List.range 31).all (fun s => budgets 14 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row15 : (List.range 31).all (fun s => budgets 15 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row16 : (List.range 31).all (fun s => budgets 16 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row17 : (List.range 31).all (fun s => budgets 17 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row18 : (List.range 31).all (fun s => budgets 18 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row19 : (List.range 31).all (fun s => budgets 19 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row20 : (List.range 31).all (fun s => budgets 20 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row21 : (List.range 31).all (fun s => budgets 21 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row22 : (List.range 31).all (fun s => budgets 22 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row23 : (List.range 31).all (fun s => budgets 23 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row24 : (List.range 31).all (fun s => budgets 24 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row25 : (List.range 31).all (fun s => budgets 25 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row26 : (List.range 31).all (fun s => budgets 26 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row27 : (List.range 31).all (fun s => budgets 27 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row28 : (List.range 31).all (fun s => budgets 28 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row29 : (List.range 31).all (fun s => budgets 29 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row30 : (List.range 31).all (fun s => budgets 30 (s+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row31 : (List.range 31).all (fun s => budgets 31 (s+1)) = true := by decide

end TwoInteriorResidues3

#print axioms TwoInteriorResidues3.triple_identity
#print axioms TwoInteriorResidues3.constant_bounds
#print axioms TwoInteriorResidues3.cube_count_bound
#print axioms TwoInteriorResidues3.quad_digit_one
#print axioms TwoInteriorResidues3.quad_digit_two
#print axioms TwoInteriorResidues3.finite_budget_row2
#print axioms TwoInteriorResidues3.finite_budget_row3
#print axioms TwoInteriorResidues3.finite_budget_row4
#print axioms TwoInteriorResidues3.finite_budget_row5
#print axioms TwoInteriorResidues3.finite_budget_row6
#print axioms TwoInteriorResidues3.finite_budget_row7
#print axioms TwoInteriorResidues3.finite_budget_row8
#print axioms TwoInteriorResidues3.finite_budget_row9
#print axioms TwoInteriorResidues3.finite_budget_row10
#print axioms TwoInteriorResidues3.finite_budget_row11
#print axioms TwoInteriorResidues3.finite_budget_row12
#print axioms TwoInteriorResidues3.finite_budget_row13
#print axioms TwoInteriorResidues3.finite_budget_row14
#print axioms TwoInteriorResidues3.finite_budget_row15
#print axioms TwoInteriorResidues3.finite_budget_row16
#print axioms TwoInteriorResidues3.finite_budget_row17
#print axioms TwoInteriorResidues3.finite_budget_row18
#print axioms TwoInteriorResidues3.finite_budget_row19
#print axioms TwoInteriorResidues3.finite_budget_row20
#print axioms TwoInteriorResidues3.finite_budget_row21
#print axioms TwoInteriorResidues3.finite_budget_row22
#print axioms TwoInteriorResidues3.finite_budget_row23
#print axioms TwoInteriorResidues3.finite_budget_row24
#print axioms TwoInteriorResidues3.finite_budget_row25
#print axioms TwoInteriorResidues3.finite_budget_row26
#print axioms TwoInteriorResidues3.finite_budget_row27
#print axioms TwoInteriorResidues3.finite_budget_row28
#print axioms TwoInteriorResidues3.finite_budget_row29
#print axioms TwoInteriorResidues3.finite_budget_row30
#print axioms TwoInteriorResidues3.finite_budget_row31
