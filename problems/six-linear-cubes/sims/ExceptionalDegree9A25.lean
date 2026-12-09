import Std

/-! Small finite-field certificate for the ramification-nine branch of the
fixed-slope affine six-cube obstruction. `Fin 3` is the residue field.
The manuscript proves the ramified coefficient and Newton-scale bridges. -/
namespace ExceptionalDegree9A25
abbrev F := Fin 3
abbrev V := F × F × F × F

def vs : List V := (List.range 81).map fun n =>
  (Fin.ofNat 3 n, Fin.ofNat 3 (n/3), Fin.ofNat 3 (n/9), Fin.ofNat 3 (n/27))

def sum (v : V) : F := v.1 + v.2.1 + v.2.2.1 + v.2.2.2
def dot (v w : V) : F := v.1*w.1 + v.2.1*w.2.1 + v.2.2.1*w.2.2.1 + v.2.2.2*w.2.2.2
def times (v w : V) : V := (v.1*w.1,v.2.1*w.2.1,v.2.2.1*w.2.2.1,v.2.2.2*w.2.2.2)
def sq (v : V) : V := times v v

def profiles : List V := [(1,2,0,0),(1,1,1,0),(1,1,2,2)]
def x (v : V) : F := v.1+v.2.1
def y (v : V) : F := v.1+v.2.2.1
def z (v : V) : F := v.2.1+v.2.2.1
def m2 (v : V) : F := x v*x v+y v*y v+z v*z v
def admissible (v w : V) : Bool :=
  sum v == 0 && m2 v != 0 && x v*y v*z v == 0 && dot w v == 0 && dot w (sq v) == 0

def shapes : List (V × V) := profiles.flatMap fun w =>
  (vs.filter fun v => admissible v w).map fun v => (v,w)

def firstGate (v w p : V) : Bool :=
  sum p == 0 && dot v p == 0 && dot (sq v) p == 0 && dot w p == 0 && dot (times w v) p == 0

-- All eight normalized linear shapes.
theorem shape_count : shapes.length = 8 := by decide

theorem shape_list : shapes = [
  ((2,2,1,1),(1,2,0,0)), ((0,0,2,1),(1,2,0,0)),
  ((0,0,1,2),(1,2,0,0)), ((1,1,2,2),(1,2,0,0)),
  ((2,1,2,1),(1,1,2,2)), ((1,2,2,1),(1,1,2,2)),
  ((2,1,1,2),(1,1,2,2)), ((1,2,1,2),(1,1,2,2))] := by decide

-- The surviving first correction can only be an opposite pair
-- supported on the two zero-weight coordinates of a repeated sign shape.
def firstCheck : Bool := shapes.all fun vw =>
  vs.all fun p => !firstGate vw.1 vw.2 p || p == (0,0,0,0) ||
    (vw.2 == (1,2,0,0) && vw.1.1 == vw.1.2.1 && vw.1.1 != 0 &&
      vw.1.2.2.1 == -vw.1.1 && vw.1.2.2.2 == -vw.1.1 &&
      p.1 == 0 && p.2.1 == 0 && p.2.2.1+p.2.2.2 == 0)

-- Avoid relying on native reflection: these are closed finite checks.
theorem first_check : firstCheck = true := by decide

-- For the repeated sign shape, the second mixed term contradicts
-- either the constant equation (carry zero) or highest equation (carry one).
def secondCheck : Bool := shapes.all fun vw =>
  vs.all fun p => !firstGate vw.1 vw.2 p || p == (0,0,0,0) ||
    (sum (sq p) != 0 && dot vw.1 (sq p) != 0 &&
      vs.all fun q => sum q != 0 || dot (sq vw.1) q == 0)
theorem second_check : secondCheck = true := by decide

-- In the exceptional shape with two zero leading coefficients,
-- the first gate has no nonzero vector. In every other shape v_i^2=1.
def finalCheck : Bool := shapes.all fun vw =>
  sq vw.1 == (1,1,1,1) || vs.all fun q => !firstGate vw.1 vw.2 q || q == (0,0,0,0)
theorem final_check : finalCheck = true := by decide

-- Ramification nine, unit first-order shape, and the cubic T^2 support.
theorem h_choices : (List.range 9).filter (fun h => h%3 != 0 && (6*h)%9 == 6) = [1,4,7] := by decide

theorem residue_indices : [(8*1)%9,(7*1)%9,(6*1)%9,(5*1)%9,
  (2*4)%9,(4*4)%9,(6*4)%9,(8*4)%9,
  (5*7)%9,(1*7)%9,(6*7)%9,(2*7)%9] =
  ([8,7,6,5,8,7,6,5,8,7,6,5] : List Nat) := by decide

end ExceptionalDegree9A25
#print axioms ExceptionalDegree9A25.shape_count
#print axioms ExceptionalDegree9A25.shape_list
#print axioms ExceptionalDegree9A25.first_check
#print axioms ExceptionalDegree9A25.second_check
#print axioms ExceptionalDegree9A25.final_check
#print axioms ExceptionalDegree9A25.h_choices
#print axioms ExceptionalDegree9A25.residue_indices
