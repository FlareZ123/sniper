import Std
namespace MedialProjectiveBarrier63
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def mul (a b : List Int) : List Int :=
  (List.range (a.length+b.length-1)).map fun j =>
    ((List.range a.length).map fun i => if i<=j then a[i]! * b[j-i]?.getD 0 else 0).sum

def poly : List Int :=
  let a := mul (mul [250,-589,0,250] [250,-589,0,250]) [0,0,1]
  let b := (List.range a.length).map fun j => a[j]! - if j=0 then 589*250 else 0
  let c := mul b [-1,0,1]
  (List.range c.length).map fun j => c[j]! + if j=2 then 62500 else 0

def coeff : List Int := [147250,0,-147250,294500,-284421,-419500,641421,125000,-357000,0,62500]

def binom (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a i => a * (n-i)) 1 / (List.range k).foldl (fun a i => a*(i+1)) 1

def shifted (i j : Nat) : Int :=
  ((List.range 11).map fun r => if j<=r then
    coeff[r]!*(binom r j:Int)*(i:Int)^(r-j)*(100:Int)^(10-r) else 0).sum

def bernstein (i k : Nat) : Int :=
  ((List.range (k+1)).map fun j => shifted i j*(binom k j:Int)*(3628800/(binom 10 j:Int))).sum

theorem polynomial_expansion : poly=coeff := by decide +kernel
theorem binomial_divisibility : (List.range 11).all (fun j => decide (3628800 % binom 10 j=0))=true := by decide +kernel
theorem positive_bernstein : (List.range 30).all (fun i => (List.range 11).all (fun k => decide (bernstein (130+i) k>0)))=true := by decide +kernel
theorem lower_t : (13/10 : Rat)^2 < (589/250)/(589/250-1) := by decide +kernel
theorem upper_t : (589/250 : Rat) < (8/5)^2 := by decide +kernel
theorem lower_p_positive : (13/10 : Rat)*(589/250-(13/10)^2)<1 := by decide +kernel
theorem monotone_margin : (589/250 : Rat) < 3*(13/10)^2 := by decide +kernel
theorem theta_reduction_margin : (589/250 : Rat) < 3 := by decide +kernel
#print axioms polynomial_expansion
#print axioms binomial_divisibility
#print axioms positive_bernstein
#print axioms lower_t
#print axioms upper_t
#print axioms lower_p_positive
#print axioms monotone_margin
#print axioms theta_reduction_margin
end MedialProjectiveBarrier63
