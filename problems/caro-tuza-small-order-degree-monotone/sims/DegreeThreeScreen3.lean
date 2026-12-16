import Std
set_option warningAsError true
namespace DegreeThreeScreen3
-- Exact finite outer screen. For k small parts summing to A the
-- minimum squared sum is the balanced tuple; A is between k and 4k.
def F (p n : Nat) : Nat :=
  let t0 := p*(p+1)/2
  let q := (n-t0)/p
  let t := (n-t0)%p
  ((List.range p).map fun i => (q+i+1+(if i+1>p-t then 1 else 0))^2).sum

def minSq (k A : Nat) : Nat :=
  let q := A/k
  let t := A%k
  (k-t)*q*q+t*(q+1)*(q+1)

def unresolved (r n : Nat) : Bool :=
  let target := F r n
  (List.range (r-1)).any fun s0 =>
    let s := s0+1
    let margin := if s>=6 then 4 else 1
    (List.range (4*(r-s))).any fun a0 =>
      let A := a0+1
      let k := min A (r-s)
      n-A>=5*s && F s (n-A)+minSq k A+2<=target+margin

def residual (r lo hi : Nat) : List Nat :=
  ((List.range (hi-lo)).map (·+lo)).filter (unresolved r)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem screen12 : residual 12 161 164 = [] := by decide

#eval [(6, residual 6 26 61), (7, residual 7 41 75), (8, residual 8 59 90),
  (9, residual 9 80 107), (10, residual 10 104 124), (11, residual 11 131 143),
  (12, residual 12 161 164)]
#print axioms screen12
end DegreeThreeScreen3
