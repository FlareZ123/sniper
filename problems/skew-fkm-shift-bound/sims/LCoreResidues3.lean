import Std

namespace LCoreResidues3

-- Polynomial division for a degree-four local residue replacement.
theorem fourth_identity (t k a b c d : Int) :
  (t+a)*(t+b)*(t+c)*(t+d) =
  (t+k)*(t*t*t+(a+b+c+d-k)*t*t+
    (a*b+a*c+a*d+b*c+b*d+c*d-k*(a+b+c+d)+k*k)*t+
    (a*b*c+a*b*d+a*c*d+b*c*d-k*(a*b+a*c+a*d+b*c+b*d+c*d)+k*k*(a+b+c+d)-k*k*k))+
  (a-k)*(b-k)*(c-k)*(d-k) := by grind

theorem radix_four (z q a b c d : Int) :
    q*z*z*z*z+z*z*z*a+z*z*1*b+z*1*1*c+1*1*1*d =
      q*z*z*z*z+a*z*z*z+b*z*z+c*z+d := by grind

theorem count_bound (k : Int) (hk : 2 ≤ k) :
    (k-1)*(k-1)*(k+1)*(k+1) ≤ k*k*k*k := by
  have h : 0 ≤ k*(k-2) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Nonnegative corner weights certify the multiaffine linear-cost bound.
def fcost (k x y z w : Int) : Int :=
  3*k*k-2*k*(x+y+z+w)+x*y+x*z+x*w+y*z+y*w+z*w

def w0 (k x y z w : Int) : Int := (k-x)*(k-y)*(k-z)*(k-w)
def w1 (k x y z w : Int) : Int :=
  x*(k-y)*(k-z)*(k-w)+y*(k-x)*(k-z)*(k-w)+z*(k-x)*(k-y)*(k-w)+w*(k-x)*(k-y)*(k-z)
def w2 (k x y z w : Int) : Int :=
  x*y*(k-z)*(k-w)+x*z*(k-y)*(k-w)+x*w*(k-y)*(k-z)+
  y*z*(k-x)*(k-w)+y*w*(k-x)*(k-z)+z*w*(k-x)*(k-y)
def w3 (k x y z w : Int) : Int :=
  x*y*z*(k-w)+x*y*w*(k-z)+x*z*w*(k-y)+y*z*w*(k-x)
def w4 (_k x y z w : Int) : Int := x*y*z*w

theorem corner_sum (k x y z w : Int) :
    w0 k x y z w+w1 k x y z w+w2 k x y z w+w3 k x y z w+w4 k x y z w = k*k*k*k := by
  simp [w0,w1,w2,w3,w4]
  grind

theorem fcost_weights (k x y z w : Int) :
    k*k*fcost k x y z w=3*w0 k x y z w+w1 k x y z w+w4 k x y z w := by
  simp [fcost,w0,w1,w4]
  grind

theorem prod4_nonneg (a b c d : Int) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hd : 0≤d) :
    0≤a*b*c*d := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg ha hb) hc) hd

theorem fcost_bounds (k x y z w : Int) (hk : 0<k)
    (hx : 0≤x ∧ x≤k) (hy : 0≤y ∧ y≤k) (hz : 0≤z ∧ z≤k) (hw : 0≤w ∧ w≤k) :
    0≤fcost k x y z w ∧ fcost k x y z w≤3*k*k := by
  have h0 : 0≤w0 k x y z w := by
    unfold w0
    exact prod4_nonneg _ _ _ _ (by omega) (by omega) (by omega) (by omega)
  have h1 : 0≤w1 k x y z w := by
    unfold w1
    have a := prod4_nonneg x (k-y) (k-z) (k-w) (by omega) (by omega) (by omega) (by omega)
    have b := prod4_nonneg y (k-x) (k-z) (k-w) (by omega) (by omega) (by omega) (by omega)
    have c := prod4_nonneg z (k-x) (k-y) (k-w) (by omega) (by omega) (by omega) (by omega)
    have d := prod4_nonneg w (k-x) (k-y) (k-z) (by omega) (by omega) (by omega) (by omega)
    omega
  have h2 : 0≤w2 k x y z w := by
    unfold w2
    have a := prod4_nonneg x y (k-z) (k-w) (by omega) (by omega) (by omega) (by omega)
    have b := prod4_nonneg x z (k-y) (k-w) (by omega) (by omega) (by omega) (by omega)
    have c := prod4_nonneg x w (k-y) (k-z) (by omega) (by omega) (by omega) (by omega)
    have d := prod4_nonneg y z (k-x) (k-w) (by omega) (by omega) (by omega) (by omega)
    have e := prod4_nonneg y w (k-x) (k-z) (by omega) (by omega) (by omega) (by omega)
    have f := prod4_nonneg z w (k-x) (k-y) (by omega) (by omega) (by omega) (by omega)
    omega
  have h3 : 0≤w3 k x y z w := by
    unfold w3
    have a := prod4_nonneg x y z (k-w) (by omega) (by omega) (by omega) (by omega)
    have b := prod4_nonneg x y w (k-z) (by omega) (by omega) (by omega) (by omega)
    have c := prod4_nonneg x z w (k-y) (by omega) (by omega) (by omega) (by omega)
    have d := prod4_nonneg y z w (k-x) (by omega) (by omega) (by omega) (by omega)
    omega
  have h4 : 0≤w4 k x y z w := by
    unfold w4
    exact prod4_nonneg _ _ _ _ (by omega) (by omega) (by omega) (by omega)
  have hs := corner_sum k x y z w
  have hf := fcost_weights k x y z w
  have hk2 : 0<k*k := Int.mul_pos hk hk
  have hlow : 0≤k*k*fcost k x y z w := by omega
  have hhigh : k*k*fcost k x y z w≤3*(k*k*k*k) := by omega
  constructor
  · exact Int.nonneg_of_mul_nonneg_right hlow hk2
  · have hh : k*k*(fcost k x y z w-3*k*k)≤0 := by grind
    have hn := Int.nonpos_of_mul_nonpos_right hh hk2
    omega

theorem constant_difference (k x y z w : Int) :
    k*(k*k*k-k*k*(x+y+z+w)+k*(x*y+x*z+x*w+y*z+y*w+z*w)-(x*y*z+x*y*w+x*z*w+y*z*w)) =
    w0 k x y z w-w4 k x y z w := by
  simp [w0,w4]
  grind

-- Kernel-evaluated finite budget rows, independent integer implementation.
def choose (n k : Nat) : Nat := if k≤n then (List.range (min k (n-k))).foldl (fun x i => x*(n-i)/(i+1)) 1 else 0
def I (n : Nat) : Int := Int.ofNat n
abbrev Quad := Int × Int × Int × Int

def digit (k a b c d m : Int) : Quad :=
  let s1 := a+b+c+d
  let s2 := a*b+a*c+a*d+b*c+b*d+c*d
  let s3 := a*b*c+a*b*d+a*c*d+b*c*d
  (m,m*(s1-k),m*(s2-k*s1+k*k),m*(s3-k*s2+k*k*s1-k*k*k))

def add4 (a b : Quad) : Quad :=
  (a.1+b.1,a.2.1+b.2.1,a.2.2.1+b.2.2.1,a.2.2.2+b.2.2.2)

def cost (K k A : Nat) : Quad :=
  if A==0 then (0,0,0,0) else
  let z := if k==0 then K else k
  let q := A/(z^4)
  let rem := A%(z^4)
  let a := rem/(z^3)
  let b := (rem%(z^3))/(z*z)
  let c := (rem%(z*z))/z
  let d := rem%z
  let off := fun j : Nat => if k==0 then I j else I k-I j
  let row := fun a b c d m => digit (I k) (off a) (off b) (off c) (off d) (I m)
  add4 (add4 (row z z z z q) (row z z z a (if a==0 then 0 else 1)))
    (add4 (row z z 1 b (if b==0 then 0 else 1))
      (add4 (row z 1 1 c (if c==0 then 0 else 1)) (row 1 1 1 d (if d==0 then 0 else 1))))

def budgets (R S : Nat) : Bool :=
  let K := max R 3 - 1
  let n := R+S
  let p := n+3
  let P := p*(p-1)
  let B := I (choose n S)
  let BU := I (choose n (S-1)+choose n (S+1))
  let D := I n*B-BU
  let M := B+BU-I (R*choose (n-1) (S-1))
  let A := fun k : Nat => R*S*choose (R-1) k*choose (S-1) k
  let T := I ((List.range S).foldl (fun x k => x+A k) 0)
  let TT := (List.range S).foldl (fun x k => x+(2-I k)*I (A k)) (0:Int)
  let GR := I (p*choose (n+2) S)
  let GS := I (p*choose (n+2) R)
  let Z := I (P*(n+1))*B/6
  let d := I P*D-4*Z+GR+GS
  let e := I P*(2*D+M)-9*Z+I R*GR+I S*GS
  let f := I P*(D+2*M+T)-5*Z-GR-GS
  let c := I P*(M+TT)-I R*GR-I S*GS
  let cs := (List.range S).foldl (fun acc k =>
    add4 acc (cost K k (P*(if k==0 then 1 else (k-1)^2)*A k))) (0,0,0,0)
  let U := d-cs.1
  let E := e-cs.2.1
  let F := f-cs.2.2.1
  let C := c-cs.2.2.2
  let q := C / I (K^3)
  let rem := C % I (K^3)
  let a := rem / I (K*K)
  let b := (rem % I (K*K)) / I K
  let h := rem % I K
  let am : Int := if a==0 then 0 else 1
  let bm : Int := if b==0 then 0 else 1
  let hm : Int := if h==0 then 0 else 1
  let U2 := U-q-am-bm-hm
  let E2 := E-3*I K*q-am*(2*I K+a)-bm*(I K+1+b)-hm*(2+h)
  let F2 := F-3*I (K*K)*q-am*(I (K*K)+2*I K*a)-bm*(I K+I K*b+b)-hm*(1+2*h)
  let q2 := F2 / I (K*K)
  let x2 := F2 % I (K*K)
  let a2 := x2 / I K
  let b2 := x2 % I K
  let am2 : Int := if a2==0 then 0 else 1
  let bm2 : Int := if b2==0 then 0 else 1
  let m2 := q2+am2+bm2
  let ee2 := 2*I K*q2+am2*(I K+a2)+bm2*(1+b2)
  decide (0≤C ∧ 0≤F2 ∧ 0≤E2-ee2 ∧ E2-ee2≤I K*(U2-m2))

-- All 1485 cases R=2..55 and S=2..R, one theorem for each R.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row2 : (List.range 1).all (fun s => budgets 2 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row3 : (List.range 2).all (fun s => budgets 3 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row4 : (List.range 3).all (fun s => budgets 4 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row5 : (List.range 4).all (fun s => budgets 5 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row6 : (List.range 5).all (fun s => budgets 6 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row7 : (List.range 6).all (fun s => budgets 7 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row8 : (List.range 7).all (fun s => budgets 8 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row9 : (List.range 8).all (fun s => budgets 9 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row10 : (List.range 9).all (fun s => budgets 10 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row11 : (List.range 10).all (fun s => budgets 11 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row12 : (List.range 11).all (fun s => budgets 12 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row13 : (List.range 12).all (fun s => budgets 13 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row14 : (List.range 13).all (fun s => budgets 14 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row15 : (List.range 14).all (fun s => budgets 15 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row16 : (List.range 15).all (fun s => budgets 16 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row17 : (List.range 16).all (fun s => budgets 17 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row18 : (List.range 17).all (fun s => budgets 18 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row19 : (List.range 18).all (fun s => budgets 19 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row20 : (List.range 19).all (fun s => budgets 20 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row21 : (List.range 20).all (fun s => budgets 21 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row22 : (List.range 21).all (fun s => budgets 22 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row23 : (List.range 22).all (fun s => budgets 23 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row24 : (List.range 23).all (fun s => budgets 24 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row25 : (List.range 24).all (fun s => budgets 25 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row26 : (List.range 25).all (fun s => budgets 26 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row27 : (List.range 26).all (fun s => budgets 27 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row28 : (List.range 27).all (fun s => budgets 28 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row29 : (List.range 28).all (fun s => budgets 29 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row30 : (List.range 29).all (fun s => budgets 30 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row31 : (List.range 30).all (fun s => budgets 31 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row32 : (List.range 31).all (fun s => budgets 32 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row33 : (List.range 32).all (fun s => budgets 33 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row34 : (List.range 33).all (fun s => budgets 34 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row35 : (List.range 34).all (fun s => budgets 35 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row36 : (List.range 35).all (fun s => budgets 36 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row37 : (List.range 36).all (fun s => budgets 37 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row38 : (List.range 37).all (fun s => budgets 38 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row39 : (List.range 38).all (fun s => budgets 39 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row40 : (List.range 39).all (fun s => budgets 40 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row41 : (List.range 40).all (fun s => budgets 41 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row42 : (List.range 41).all (fun s => budgets 42 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row43 : (List.range 42).all (fun s => budgets 43 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row44 : (List.range 43).all (fun s => budgets 44 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row45 : (List.range 44).all (fun s => budgets 45 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row46 : (List.range 45).all (fun s => budgets 46 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row47 : (List.range 46).all (fun s => budgets 47 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row48 : (List.range 47).all (fun s => budgets 48 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row49 : (List.range 48).all (fun s => budgets 49 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row50 : (List.range 49).all (fun s => budgets 50 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row51 : (List.range 50).all (fun s => budgets 51 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row52 : (List.range 51).all (fun s => budgets 52 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row53 : (List.range 52).all (fun s => budgets 53 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row54 : (List.range 53).all (fun s => budgets 54 (s+2)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_budget_row55 : (List.range 54).all (fun s => budgets 55 (s+2)) = true := by decide

end LCoreResidues3

#print axioms LCoreResidues3.fourth_identity
#print axioms LCoreResidues3.radix_four
#print axioms LCoreResidues3.count_bound
#print axioms LCoreResidues3.fcost_bounds
#print axioms LCoreResidues3.constant_difference
#print axioms LCoreResidues3.finite_budget_row2
#print axioms LCoreResidues3.finite_budget_row3
#print axioms LCoreResidues3.finite_budget_row4
#print axioms LCoreResidues3.finite_budget_row5
#print axioms LCoreResidues3.finite_budget_row6
#print axioms LCoreResidues3.finite_budget_row7
#print axioms LCoreResidues3.finite_budget_row8
#print axioms LCoreResidues3.finite_budget_row9
#print axioms LCoreResidues3.finite_budget_row10
#print axioms LCoreResidues3.finite_budget_row11
#print axioms LCoreResidues3.finite_budget_row12
#print axioms LCoreResidues3.finite_budget_row13
#print axioms LCoreResidues3.finite_budget_row14
#print axioms LCoreResidues3.finite_budget_row15
#print axioms LCoreResidues3.finite_budget_row16
#print axioms LCoreResidues3.finite_budget_row17
#print axioms LCoreResidues3.finite_budget_row18
#print axioms LCoreResidues3.finite_budget_row19
#print axioms LCoreResidues3.finite_budget_row20
#print axioms LCoreResidues3.finite_budget_row21
#print axioms LCoreResidues3.finite_budget_row22
#print axioms LCoreResidues3.finite_budget_row23
#print axioms LCoreResidues3.finite_budget_row24
#print axioms LCoreResidues3.finite_budget_row25
#print axioms LCoreResidues3.finite_budget_row26
#print axioms LCoreResidues3.finite_budget_row27
#print axioms LCoreResidues3.finite_budget_row28
#print axioms LCoreResidues3.finite_budget_row29
#print axioms LCoreResidues3.finite_budget_row30
#print axioms LCoreResidues3.finite_budget_row31
#print axioms LCoreResidues3.finite_budget_row32
#print axioms LCoreResidues3.finite_budget_row33
#print axioms LCoreResidues3.finite_budget_row34
#print axioms LCoreResidues3.finite_budget_row35
#print axioms LCoreResidues3.finite_budget_row36
#print axioms LCoreResidues3.finite_budget_row37
#print axioms LCoreResidues3.finite_budget_row38
#print axioms LCoreResidues3.finite_budget_row39
#print axioms LCoreResidues3.finite_budget_row40
#print axioms LCoreResidues3.finite_budget_row41
#print axioms LCoreResidues3.finite_budget_row42
#print axioms LCoreResidues3.finite_budget_row43
#print axioms LCoreResidues3.finite_budget_row44
#print axioms LCoreResidues3.finite_budget_row45
#print axioms LCoreResidues3.finite_budget_row46
#print axioms LCoreResidues3.finite_budget_row47
#print axioms LCoreResidues3.finite_budget_row48
#print axioms LCoreResidues3.finite_budget_row49
#print axioms LCoreResidues3.finite_budget_row50
#print axioms LCoreResidues3.finite_budget_row51
#print axioms LCoreResidues3.finite_budget_row52
#print axioms LCoreResidues3.finite_budget_row53
#print axioms LCoreResidues3.finite_budget_row54
#print axioms LCoreResidues3.finite_budget_row55
