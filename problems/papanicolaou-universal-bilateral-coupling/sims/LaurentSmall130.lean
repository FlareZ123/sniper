import Std
namespace LaurentSmall130

-- Exact direct scalar Riccati coefficient recurrence. Four exponent
-- coordinates identify monomials; all operations are kernel reducible.
structure Exp where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving BEq, Hashable, Repr, DecidableEq, Ord

def Exp.plus (u v : Exp) : Exp := ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.d+v.d⟩
def freq (s : Int × Int × Int × Int) (m : Exp) : Int :=
  s.1*Int.ofNat m.a+s.2.1*Int.ofNat m.b+s.2.2.1*Int.ofNat m.c+s.2.2.2*Int.ofNat m.d
def Exp.deg (m : Exp) : Nat := m.a+m.b+m.c+m.d
def Exp.sub (m u : Exp) : Exp := ⟨m.a-u.a,m.b-u.b,m.c-u.c,m.d-u.d⟩
def subExps (m : Exp) : List Exp :=
  (List.range (m.a+1)).flatMap fun a =>
  (List.range (m.b+1)).flatMap fun b =>
  (List.range (m.c+1)).flatMap fun c =>
  (List.range (m.d+1)).map fun d => ⟨a,b,c,d⟩

-- C(m,t) is the coefficient of m in w_(2*deg(m)-1+t).
-- Fuel >= deg(m)+t suffices: derivation decreases t, multiplication
-- decreases degree in each factor. This is the literal recurrence, not a
-- check of precomputed answer polynomials.
def coeff (s : Int × Int × Int × Int) : Nat → Exp → Nat → Int
  | 0, _, _ => 0
  | n+1,m,t =>
    if m.deg=0 then 0
    else if m.deg=1 then -( -freq s m)^t
    else
      let dv := if t=0 then 0 else -freq s m*coeff s n m (t-1)
      dv-(subExps m).foldl (fun r u =>
        if u.deg=0 ∨ u=m then r else
          r+(List.range (t+1)).foldl (fun q a =>
            q+coeff s n u a * coeff s n (m.sub u) (t-a)) 0) 0

def mean (s : Int × Int × Int × Int) (j : Nat) : List (Exp × Int) :=
  let D := (j+1)/2
  (subExps ⟨D,D,D,D⟩).filterMap fun m =>
    if m.deg>0 ∧ m.deg≤D ∧ freq s m=0 then
      let t := j+1-2*m.deg
      let c := coeff s (m.deg+t) m t
      if c=0 then none else some (m,c)
    else none

-- Common even means vanish by the general formal Riccati symmetry in the
-- manuscript; these also check the literal coefficients through the bounds.
def S2 : Int × Int × Int × Int := (-2,-1,1,2)
def S3 : Int × Int × Int × Int := (-6,-4,2,3)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem s2_h3 : mean S2 3 = [(⟨0,1,1,0⟩,-2),(⟨1,0,0,1⟩,-2)] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem s2_h5 : mean S2 5 = [(⟨0,1,1,0⟩,-2),(⟨0,2,0,1⟩,-6),(⟨1,0,0,1⟩,-8),(⟨1,0,2,0⟩,-6)] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem s2_h7 : mean S2 7 = [(⟨0,1,1,0⟩,-2),(⟨0,2,0,1⟩,-30),(⟨0,2,2,0⟩,-30),(⟨1,0,0,1⟩,-32),(⟨1,0,2,0⟩,-30),(⟨1,1,1,1⟩,-120),(⟨2,0,0,2⟩,-30)] := by decide

def eval4 (p : List (Exp × Int)) (a b c d : Int) : Int :=
  p.foldl (fun r t => r+t.2*a^t.1.a*b^t.1.b*c^t.1.c*d^t.1.d) 0

-- Polynomial identity; transfer to complex coefficients by the same algebra.
theorem opposite_elimination (A B C : Rat) (h3 : -2*(A+B)=0)
    (h5 : -8*A-2*B-6*C=0) :
    -32*A-2*B-30*C-30*(A*A+B*B)-120*A*B = 60*A*A := by grind

 theorem s2_sharp :
    eval4 (mean S2 3) 1 1 2 (-2)=0 ∧ eval4 (mean S2 5) 1 1 2 (-2)=0 ∧
    eval4 (mean S2 7) 1 1 2 (-2)=240 := by
  rw [s2_h3,s2_h5,s2_h7]
  decide

-- Substitute a=-15/4, c=-2*b, d=1; reduce b powers using b^3=15/16.
-- The coefficients of 1,b,b^2 are scaled by 4^6*16^2 to stay integral.
def s3Eval (p : List (Exp × Int)) : Int × Int × Int :=
  p.foldl (fun r t =>
    let m := t.1
    let e := m.b+m.c
    let v := t.2*(-15)^m.a*(-2)^m.c*15^(e/3)*4^(6-m.a)*16^(2-e/3)
    if e%3=0 then (r.1+v,r.2.1,r.2.2)
    else if e%3=1 then (r.1,r.2.1+v,r.2.2)
    else (r.1,r.2.1,r.2.2+v)) (0,0,0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem s3_h5 : mean S3 5 = [(⟨0,1,2,0⟩,-6),(⟨1,0,0,2⟩,-6)] := by decide
 theorem s3_sharp_5 : s3Eval (mean S3 5) = (0,0,0) := by
  rw [s3_h5]
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem s3_h7 : mean S3 7 = [(⟨0,1,2,0⟩,-120),(⟨1,0,0,2⟩,-270),(⟨1,0,3,0⟩,-20)] := by decide
 theorem s3_sharp_7 : s3Eval (mean S3 7) = (0,0,0) := by
  rw [s3_h7]
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem s3_h9 : mean S3 9 = [(⟨0,1,2,0⟩,-2016),(⟨0,2,1,2⟩,-420),(⟨1,0,0,2⟩,-10206),(⟨1,0,3,0⟩,-1120)] := by decide
 theorem s3_sharp_9 : s3Eval (mean S3 9) = (0,0,0) := by
  rw [s3_h9]
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem s3_h11 : mean S3 11 = [(⟨0,1,2,0⟩,-32640),(⟨0,2,1,2⟩,-34020),(⟨0,2,4,0⟩,-630),(⟨1,0,0,2⟩,-371790),(⟨1,0,3,0⟩,-47040),(⟨1,1,2,2⟩,-7560),(⟨2,0,0,4⟩,-630)] := by decide
 theorem s3_sharp_11 : s3Eval (mean S3 11) = (106109337600,0,0) := by
  rw [s3_h11]
  decide

#print axioms s2_h3
#print axioms s2_h5
#print axioms s2_h7
#print axioms opposite_elimination
#print axioms s2_sharp
#print axioms s3_h5
#print axioms s3_h7
#print axioms s3_h9
#print axioms s3_h11
#print axioms s3_sharp_5
#print axioms s3_sharp_7
#print axioms s3_sharp_9
#print axioms s3_sharp_11
end LaurentSmall130
