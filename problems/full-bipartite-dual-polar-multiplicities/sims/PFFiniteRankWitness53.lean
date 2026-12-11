import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace PFFiniteRankWitness53

def coeff (r u : Rat) (D N : Nat) : Array Rat := Id.run do
  let mut a : Array Rat := (Array.range (N+1)).map fun j => if j==0 then 1 else 0
  let mut b : Array Rat := (Array.range (N+1)).map fun j => if j==0 || j==1 then 1 else if j==2 then u^2 else 0
  for d in [2:D+1] do
    let Q := r^(d-1)
    let t := (1-Q)*((u+u^2)*r+u^2*Q)
    let c := (Array.range (N+1)).map fun j =>
      r^j*b[j]! + (if j>=1 then r^(j-1)*b[j-1]! else 0) +
        (if j>=2 then u^2*Q^2*r^(j-2)*b[j-2]!+t*r^(2*(j-2))*a[j-2]! else 0)
    a := b
    b := c
  return if D==0 then (Array.range (N+1)).map fun j => if j==0 then 1 else 0 else b

def edges (r u : Rat) (D N : Nat) : Array Rat := Id.run do
  let c := coeff r u D N
  let mut h : Array Rat := #[1]
  for j in [1:N+1] do
    let mut x : Rat := 0
    for i in [1:j+1] do
      x := x + (-1 : Rat)^(i-1)*c[i]!*h[j-i]!
    h := h.push x
  return h

def witness (D : Nat) := edges (1/2) (1000/1917) D 4

theorem exact_rank4 : (witness 4)[1]! = 15/8 ∧ (witness 4)[2]! = 452512795/235192896 ∧
  (witness 4)[3]! = 718723385/627181056 ∧ (witness 4)[4]! = 5284514280331/55315698328866816 := by decide +kernel

theorem exact_rank5 : (witness 5)[1]! = 31/16 ∧ (witness 5)[2]! = 636405913/313590528 ∧
  (witness 5)[3]! = 18436093979/15052345344 ∧ (witness 5)[4]! = -642088101706373/885051173261869056 := by decide +kernel

theorem pf4_rank4_failure_rank5 : 0 < (witness 4)[1]! ∧ 0 < (witness 4)[2]! ∧
  0 < (witness 4)[3]! ∧ 0 < (witness 4)[4]! ∧ (witness 5)[4]! < 0 := by decide +kernel

#print axioms exact_rank4
#print axioms exact_rank5
#print axioms pf4_rank4_failure_rank5
end PFFiniteRankWitness53
