import Std
open Lean.Grind

namespace MedialSidonMulti102
variable {K : Type} [Field K]

theorem normalized_midpoint_difference (a b p t h x y : K)
    (ha : a ≠ 0) (h2 : (2 : K) ≠ 0)
    (hx : a*x+b/2=t-p-a*h/2)
    (hy : a*y+b/2=t-p+a*h/2) :
    y-x=h ∧ a*(y*y-x*x)+b*(y-x)+2*h*p=2*h*t := by
  have hyx : y-x=h := by grind
  constructor
  · exact hyx
  · have hs : a*(y+x)+b=2*(t-p) := by grind
    calc
      a*(y*y-x*x)+b*(y-x)+2*h*p = (y-x)*(a*(y+x)+b)+2*h*p := by grind
      _ = 2*h*t := by grind

-- Finite witness in GF(9) = GF(3)[T]/(T^2+1), digit encoding a+3*b.
abbrev P := Nat × Nat × Nat

def D : List P := [(1,1,3),(0,1,0),(1,1,8),(0,2,4),(1,3,3),(1,7,7),
  (0,7,6),(0,2,8),(1,7,4),(0,8,2),(1,5,8)]

def sub9 (a b : Nat) : Nat := ((a%3+3-b%3)%3)+3*((a/3+3-b/3)%3)
def mul9 (a b : Nat) : Nat :=
  ((a%3*(b%3)+9-(a/3)*(b/3))%3)+3*((a%3*(b/3)+(a/3)*(b%3))%3)
def cube9 (a : Nat) := mul9 a (mul9 a a)
def difference (a b : P) : P := ((a.1+b.1)%2,sub9 a.2.1 b.2.1,sub9 a.2.2 b.2.2)
def differences : List P := D.flatMap fun a => (D.filter (· != a)).map (difference a)

def residual (swap u v : Nat) (a : P) : Nat × Nat :=
  let i := (a.1+swap)%2
  (i,sub9 (sub9 a.2.2 (mul9 u a.2.1)) (mul9 (mul9 (if i=0 then 1 else 4) v) (cube9 a.2.1)))
def cnt (swap u v i z : Nat) : Nat := (D.filter fun a => residual swap u v a == (i,z)).length
def mx (swap u v i : Nat) : Nat := ((List.range 9).map (cnt swap u v i)).foldl max 0
def param : List (Nat × Nat × Nat) := (List.range 2).flatMap fun s =>
  (List.range 9).flatMap fun u => (List.range 8).map fun v => (s,u,v+1)
def cap : Nat := (param.map fun (s,u,v) => mx s u v 0 + mx s u v 1).foldl max 0
def pointed (a : P) : Nat := (param.map fun (s,u,v) =>
  let (i,z) := residual s u v a
  cnt s u v i z + mx s u v (1-i)).foldl max 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_sidonicity : D.length = 11 ∧ differences.length = 110 ∧ differences.Nodup := by
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_full_cap : cap = 6 := by
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_safe_points : pointed (1,7,7)=5 ∧ pointed (0,2,8)=5 := by
  decide +kernel

theorem ratio_strict : 11 * 5 > 9 * 6 := by decide +kernel

#print axioms normalized_midpoint_difference
#print axioms witness_sidonicity
#print axioms witness_full_cap
#print axioms witness_safe_points
#print axioms ratio_strict
end MedialSidonMulti102
