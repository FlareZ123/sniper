import Std

/-! Finite rational certificates for the affine rank-three parameter rows.
    The endpoint-projected Hall criterion is proved in
    endpoint-spectral-agent38.md. Only its finite arithmetic is checked here. -/
namespace Affine16

structure Params where
  n : Int
  k : Int
  lam : Int
  mu : Int
  deriving Repr

def complement (p : Params) : Params :=
  ⟨p.n, p.n-p.k-1, p.n-2*p.k+p.mu-2, p.n-2*p.k+p.lam⟩

def Q (x : Int) : Rat := Rat.ofInt x

def projectionTerms (B N A p q : Rat) : Rat × Rat :=
  let D := B*N*N-A*A
  if D = 0 then (p*p/N,A*p*p/(N*N))
  else
    let a := (B*N*p-A*q)/D
    let b := (N*q-A*p)/D
    (a*p+b*q,a*q+B*b*p)

def projectionSlack (p : Params) (e : Int) : Rat :=
  let c := p.lam-p.mu
  let B := Q (c*c+4*(p.k-p.mu))
  let K := Q (2*p.k-c)
  let n := Q p.n
  let (l1,m1) := projectionTerms B (2-4/n) (Q (4*e-2*c)-4*K/n) (-2/n) (2-2*K/n)
  let (l2,m2) := projectionTerms B 2 (Q (-4*e-2*c)) 0 2
  let L := 1/n+l1+l2
  let M := K/n+m1-m2
  let m := if e=1 then p.k-p.lam-1 else p.k-p.mu
  let d := max 0 (p.mu-p.lam-e)
  let s := m+1
  let a := max (d+1) (s-(1/L).floor)
  let h := M*M-B*L*L
  let z := if h >= 0 then a*(s-a) else (s/2)*(s-s/2)
  h*Q z-B*(1-L*Q s)

def shiftedSlack (p : Params) (e : Int) : Int :=
  let c := p.lam-p.mu
  let B := c*c+4*(p.k-p.mu)
  let K := 2*p.k-c
  let m := if e=1 then p.k-p.lam-1 else p.k-p.mu
  let d := max 0 (p.mu-p.lam-e)
  K*K*(d+1)*(m-d)-B*(p.n-d-1)*(p.n-m+d)

def allSlacks (p : Params) : List Rat :=
  [projectionSlack p 1, projectionSlack p 0,
   projectionSlack (complement p) 1, projectionSlack (complement p) 0]

def positive (p : Params) : Prop :=
  0 < projectionSlack p 1 ∧ 0 < projectionSlack p 0 ∧
  0 < projectionSlack (complement p) 1 ∧ 0 < projectionSlack (complement p) 0

set_option maxHeartbeats 10000000 in
theorem v64k18 : positive ⟨64,18,2,6⟩ := by unfold positive; decide +kernel
set_option maxHeartbeats 10000000 in
theorem v64k27 : positive ⟨64,27,10,12⟩ := by unfold positive; decide +kernel
set_option maxHeartbeats 10000000 in
theorem v256k102 : positive ⟨256,102,38,42⟩ := by unfold positive; decide +kernel
set_option maxHeartbeats 10000000 in
theorem v729k224 : positive ⟨729,224,61,72⟩ := by unfold positive; decide +kernel
set_option maxHeartbeats 10000000 in
theorem v15625k7560 : positive ⟨15625,7560,3655,3660⟩ := by unfold positive; decide +kernel

theorem v4096complement : 0 < shiftedSlack (complement ⟨4096,1575,614,600⟩) 1 ∧
          0 < shiftedSlack (complement ⟨4096,1575,614,600⟩) 0 := by decide +kernel

#eval allSlacks ⟨64,18,2,6⟩
#eval allSlacks ⟨64,27,10,12⟩
#eval allSlacks ⟨256,102,38,42⟩
#eval allSlacks ⟨729,224,61,72⟩
#eval allSlacks ⟨15625,7560,3655,3660⟩
#eval (shiftedSlack (complement ⟨4096,1575,614,600⟩) 1, shiftedSlack (complement ⟨4096,1575,614,600⟩) 0)
#print axioms v64k18
#print axioms v64k27
#print axioms v256k102
#print axioms v729k224
#print axioms v15625k7560
#print axioms v4096complement
end Affine16
