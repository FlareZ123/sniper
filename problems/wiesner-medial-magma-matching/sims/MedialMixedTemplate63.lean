import Std

namespace MedialMixedTemplate63

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def mul (a b : List Int) : List Int :=
  (List.range (a.length+b.length-1)).map fun j =>
    ((List.range a.length).map fun i => if i<=j then a[i]! * b[j-i]?.getD 0 else 0).sum

def poly : List Int :=
  let a : List Int := [25375,0,-5656,5656]
  let b : List Int := mul [19719,5656] [1,0,-2,0,1]
  let c := mul (mul a a) a
  (List.range 10).map fun j => 125*c[j]! - 2048*368^3*(b[j]?.getD 0)

def coeff : List Int := [29736743835491,-577275078639616,2659515649047768,2520242172904232,-1708195791336384,-1186091160639616,281790873448000,67851502656000,-67851502656000,22617167552000]

def binom (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a i => a * (n-i)) 1 / (List.range k).foldl (fun a i => a*(i+1)) 1

def shifted (i j : Nat) : Int :=
  ((List.range 10).map fun r => if j<=r then
    coeff[r]!*(binom r j:Int)*(i:Int)^(r-j)*16^(9-r) else 0).sum

def bernstein (i k : Nat) : Int :=
  ((List.range (k+1)).map fun j => shifted i j*(binom k j:Int)*(362880/(binom 9 j:Int))).sum

theorem polynomial_expansion : poly=coeff := by decide +kernel
theorem binomial_divisibility : (List.range 10).all (fun j => decide (362880 % binom 9 j=0))=true := by decide +kernel
theorem positive_bernstein : (List.range 16).all (fun i => (List.range 10).all (fun k => decide (bernstein i k>0)))=true := by decide +kernel
theorem constants : (707:Int)^2<2*500^2 ∧ (203:Int)*500>707*32 ∧ (203:Int)*125>368*32 := by decide +kernel

#print axioms polynomial_expansion
#print axioms binomial_divisibility
#print axioms positive_bernstein
#print axioms constants

end MedialMixedTemplate63
