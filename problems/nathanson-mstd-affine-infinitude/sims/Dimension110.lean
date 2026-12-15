import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Dimension110
abbrev P := Int × Int × Int
def add (p q : P) : P := (p.1+q.1,p.2.1+q.2.1,p.2.2+q.2.2)
def neg (p : P) : P := (-p.1,-p.2.1,-p.2.2)
def a : P := (1,0,0)
def z : P := (0,0,0)
def core15pos : List P := [(-4,0,-1),(3,2,0),(5,0,0),(3,-2,0),(0,-2,-1),(4,0,-1),(0,0,1)]
def sym (l : List P) := l ++ l.map neg
def core15 := sym core15pos
def core17 := sym (core15pos ++ [(0,2,-1)])
def core19 := sym (core15pos ++ [(0,2,-1),(4,-2,-1)])
def sums (l r : List P) := (l.flatMap fun p => r.map (add p)).eraseDups
def shifts (l : List P) := (l.map (add a)) ++ (l.map (add (neg a)))
def goodCore (B : List P) (n s : Nat) : Bool :=
  let A := a :: B
  let BB := sums B B
  A.eraseDups.length == n &&
  (sums A A).length == s && (sums A (A.map neg)).length == s-1 &&
  !(BB.contains (add a a)) && (shifts B).all BB.contains

theorem core15_ok : goodCore core15 15 96 = true := by decide
theorem core17_ok : goodCore core17 17 112 = true := by decide
theorem core19_ok : goodCore core19 19 128 = true := by decide

def b : P := (3,0,-1)
def c : P := (-1,0,1)
def U := [z,b]
def V := [z,c]
def W := [a]
def difference (l r : List P) := sums l (r.map neg)
def avoid (l : List P) := !(difference l l).contains (add a a)
def triangleGood : Bool :=
  (shifts U).all ((sums U core15 ++ difference W V).contains) &&
  (shifts V).all ((sums V core15 ++ difference W U).contains) &&
  (shifts W).all ((sums W core15 ++ sums U V).contains) &&
  avoid U && avoid V && avoid W && U.eraseDups.length == 2 && V.eraseDups.length == 2 && W.length == 1

theorem triangle_ok : triangleGood = true := by decide

def P3 : List P := [z,(1,2,1),(2,2,0)]
def P4 : List P := [z,(1,2,1),(2,2,2),(3,0,1)]
def axisGood (P' : List P) (n : Nat) := P'.eraseDups.length == n && (shifts P').all (sums P' core15).contains && avoid P'

theorem axis3_ok : axisGood P3 3 = true := by decide
theorem axis4_ok : axisGood P4 4 = true := by decide

def det (p q r : P) : Int := p.1*(q.2.1*r.2.2-q.2.2*r.2.1)-p.2.1*(q.1*r.2.2-q.2.2*r.1)+p.2.2*(q.1*r.2.1-q.2.1*r.1)
theorem core_rank_witness : core15.contains (5,0,0) = true ∧ core15.contains (3,2,0) = true ∧ core15.contains (0,0,1) = true ∧ det (5,0,0) (3,2,0) (0,0,1) = 10 := by decide
#print axioms core15_ok
#print axioms core17_ok
#print axioms core19_ok
#print axioms triangle_ok
#print axioms axis3_ok
#print axioms axis4_ok
#print axioms core_rank_witness
end Dimension110
