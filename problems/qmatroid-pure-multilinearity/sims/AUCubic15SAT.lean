import Std

/- Finite binary constant-label cubic obstruction. BitVec 3 uses
   F_8 = F_2[X]/(X^3+X+1). The field/geometry bridge is analytic. -/
namespace AUCubic15
abbrev K := BitVec 3
abbrev Mat := BitVec 9

def xtime (x : K) : K := (x <<< 1) ^^^ (if x.getLsbD 2 then 3#3 else 0#3)
def mul (a b : K) : K :=
  (if b.getLsbD 0 then a else 0#3) ^^^
  (if b.getLsbD 1 then xtime a else 0#3) ^^^
  (if b.getLsbD 2 then xtime (xtime a) else 0#3)
def sq (a : K) : K := mul a a
def tr (a : K) : Bool := (a ^^^ sq a ^^^ sq (sq a)).getLsbD 0

def ev (A : Mat) (x : K) : K :=
  (if x.getLsbD 0 then A.extractLsb' 0 3 else 0#3) ^^^
  (if x.getLsbD 1 then A.extractLsb' 3 3 else 0#3) ^^^
  (if x.getLsbD 2 then A.extractLsb' 6 3 else 0#3)

def ell (m : BitVec 7) (x y : K) (affine : Bool) : Bool :=
  Bool.xor (Bool.xor (Bool.xor (m.getLsbD 0 && x.getLsbD 0) (m.getLsbD 1 && x.getLsbD 1)) (m.getLsbD 2 && x.getLsbD 2))
  (Bool.xor (Bool.xor (Bool.xor (m.getLsbD 3 && y.getLsbD 0) (m.getLsbD 4 && y.getLsbD 1)) (m.getLsbD 5 && y.getLsbD 2)) (m.getLsbD 6 && affine))

def row (G H : Mat) (b : K) (m : BitVec 7) (x y r : K) (rhs : Bool) : Bool :=
  (b ^^^ ev G x ^^^ ev H y != r) || (ell m x y true == rhs)

def tau (G H : Mat) (m : BitVec 7) (z x y : K) : Bool :=
  ell m x y false == tr (mul z (ev G x ^^^ ev H y))

def invG (G : Mat) : Bool :=
  (ev G 1#3 != 0#3) &&
  (ev G 2#3 != 0#3) &&
  (ev G 3#3 != 0#3) &&
  (ev G 4#3 != 0#3) &&
  (ev G 5#3 != 0#3) &&
  (ev G 6#3 != 0#3) &&
  (ev G 7#3 != 0#3)

def avoid2 (G H : Mat) (b : K) (m : BitVec 7) : Bool :=
  row G H b m 0#3 1#3 0#3 true &&
  row G H b m 0#3 1#3 2#3 true &&
  row G H b m 0#3 1#3 4#3 true &&
  row G H b m 0#3 1#3 6#3 true &&
  row G H b m 2#3 1#3 0#3 true &&
  row G H b m 2#3 1#3 2#3 false &&
  row G H b m 2#3 1#3 4#3 false &&
  row G H b m 2#3 1#3 6#3 true &&
  row G H b m 4#3 1#3 0#3 true &&
  row G H b m 4#3 1#3 2#3 true &&
  row G H b m 4#3 1#3 4#3 false &&
  row G H b m 4#3 1#3 6#3 false &&
  row G H b m 6#3 1#3 0#3 true &&
  row G H b m 6#3 1#3 2#3 false &&
  row G H b m 6#3 1#3 4#3 true &&
  row G H b m 6#3 1#3 6#3 false &&
  row G H b m 0#3 2#3 0#3 true &&
  row G H b m 0#3 2#3 3#3 true &&
  row G H b m 0#3 2#3 5#3 true &&
  row G H b m 0#3 2#3 6#3 true &&
  row G H b m 1#3 2#3 0#3 true &&
  row G H b m 1#3 2#3 3#3 false &&
  row G H b m 1#3 2#3 5#3 true &&
  row G H b m 1#3 2#3 6#3 false &&
  row G H b m 2#3 2#3 0#3 true &&
  row G H b m 2#3 2#3 3#3 true &&
  row G H b m 2#3 2#3 5#3 false &&
  row G H b m 2#3 2#3 6#3 false &&
  row G H b m 3#3 2#3 0#3 true &&
  row G H b m 3#3 2#3 3#3 false &&
  row G H b m 3#3 2#3 5#3 false &&
  row G H b m 3#3 2#3 6#3 true &&
  row G H b m 0#3 3#3 0#3 true &&
  row G H b m 0#3 3#3 1#3 true &&
  row G H b m 0#3 3#3 2#3 true &&
  row G H b m 0#3 3#3 3#3 true &&
  row G H b m 2#3 3#3 0#3 true &&
  row G H b m 2#3 3#3 1#3 false &&
  row G H b m 2#3 3#3 2#3 true &&
  row G H b m 2#3 3#3 3#3 false &&
  row G H b m 5#3 3#3 0#3 true &&
  row G H b m 5#3 3#3 1#3 true &&
  row G H b m 5#3 3#3 2#3 false &&
  row G H b m 5#3 3#3 3#3 false &&
  row G H b m 7#3 3#3 0#3 true &&
  row G H b m 7#3 3#3 1#3 false &&
  row G H b m 7#3 3#3 2#3 false &&
  row G H b m 7#3 3#3 3#3 true &&
  row G H b m 0#3 4#3 0#3 true &&
  row G H b m 0#3 4#3 2#3 true &&
  row G H b m 0#3 4#3 5#3 true &&
  row G H b m 0#3 4#3 7#3 true &&
  row G H b m 1#3 4#3 0#3 true &&
  row G H b m 1#3 4#3 2#3 false &&
  row G H b m 1#3 4#3 5#3 false &&
  row G H b m 1#3 4#3 7#3 true &&
  row G H b m 4#3 4#3 0#3 true &&
  row G H b m 4#3 4#3 2#3 false &&
  row G H b m 4#3 4#3 5#3 true &&
  row G H b m 4#3 4#3 7#3 false &&
  row G H b m 5#3 4#3 0#3 true &&
  row G H b m 5#3 4#3 2#3 true &&
  row G H b m 5#3 4#3 5#3 false &&
  row G H b m 5#3 4#3 7#3 false &&
  row G H b m 0#3 5#3 0#3 true &&
  row G H b m 0#3 5#3 1#3 true &&
  row G H b m 0#3 5#3 4#3 true &&
  row G H b m 0#3 5#3 5#3 true &&
  row G H b m 3#3 5#3 0#3 true &&
  row G H b m 3#3 5#3 1#3 false &&
  row G H b m 3#3 5#3 4#3 false &&
  row G H b m 3#3 5#3 5#3 true &&
  row G H b m 4#3 5#3 0#3 true &&
  row G H b m 4#3 5#3 1#3 false &&
  row G H b m 4#3 5#3 4#3 true &&
  row G H b m 4#3 5#3 5#3 false &&
  row G H b m 7#3 5#3 0#3 true &&
  row G H b m 7#3 5#3 1#3 true &&
  row G H b m 7#3 5#3 4#3 false &&
  row G H b m 7#3 5#3 5#3 false &&
  row G H b m 0#3 6#3 0#3 true &&
  row G H b m 0#3 6#3 3#3 true &&
  row G H b m 0#3 6#3 4#3 true &&
  row G H b m 0#3 6#3 7#3 true &&
  row G H b m 1#3 6#3 0#3 true &&
  row G H b m 1#3 6#3 3#3 true &&
  row G H b m 1#3 6#3 4#3 false &&
  row G H b m 1#3 6#3 7#3 false &&
  row G H b m 6#3 6#3 0#3 true &&
  row G H b m 6#3 6#3 3#3 false &&
  row G H b m 6#3 6#3 4#3 false &&
  row G H b m 6#3 6#3 7#3 true &&
  row G H b m 7#3 6#3 0#3 true &&
  row G H b m 7#3 6#3 3#3 false &&
  row G H b m 7#3 6#3 4#3 true &&
  row G H b m 7#3 6#3 7#3 false &&
  row G H b m 0#3 7#3 0#3 true &&
  row G H b m 0#3 7#3 1#3 true &&
  row G H b m 0#3 7#3 6#3 true &&
  row G H b m 0#3 7#3 7#3 true &&
  row G H b m 3#3 7#3 0#3 true &&
  row G H b m 3#3 7#3 1#3 true &&
  row G H b m 3#3 7#3 6#3 false &&
  row G H b m 3#3 7#3 7#3 false &&
  row G H b m 5#3 7#3 0#3 true &&
  row G H b m 5#3 7#3 1#3 false &&
  row G H b m 5#3 7#3 6#3 false &&
  row G H b m 5#3 7#3 7#3 true &&
  row G H b m 6#3 7#3 0#3 true &&
  row G H b m 6#3 7#3 1#3 false &&
  row G H b m 6#3 7#3 6#3 true &&
  row G H b m 6#3 7#3 7#3 false

def avoid4 (G H : Mat) (b : K) (m : BitVec 7) : Bool :=
  row G H b m 0#3 1#3 0#3 true &&
  row G H b m 0#3 1#3 2#3 true &&
  row G H b m 0#3 1#3 4#3 true &&
  row G H b m 0#3 1#3 6#3 true &&
  row G H b m 2#3 1#3 0#3 true &&
  row G H b m 2#3 1#3 2#3 false &&
  row G H b m 2#3 1#3 4#3 true &&
  row G H b m 2#3 1#3 6#3 false &&
  row G H b m 4#3 1#3 0#3 true &&
  row G H b m 4#3 1#3 2#3 false &&
  row G H b m 4#3 1#3 4#3 false &&
  row G H b m 4#3 1#3 6#3 true &&
  row G H b m 6#3 1#3 0#3 true &&
  row G H b m 6#3 1#3 2#3 true &&
  row G H b m 6#3 1#3 4#3 false &&
  row G H b m 6#3 1#3 6#3 false &&
  row G H b m 0#3 3#3 0#3 true &&
  row G H b m 0#3 3#3 2#3 true &&
  row G H b m 0#3 3#3 5#3 true &&
  row G H b m 0#3 3#3 7#3 true &&
  row G H b m 1#3 3#3 0#3 true &&
  row G H b m 1#3 3#3 2#3 false &&
  row G H b m 1#3 3#3 5#3 true &&
  row G H b m 1#3 3#3 7#3 false &&
  row G H b m 2#3 3#3 0#3 true &&
  row G H b m 2#3 3#3 2#3 true &&
  row G H b m 2#3 3#3 5#3 false &&
  row G H b m 2#3 3#3 7#3 false &&
  row G H b m 3#3 3#3 0#3 true &&
  row G H b m 3#3 3#3 2#3 false &&
  row G H b m 3#3 3#3 5#3 false &&
  row G H b m 3#3 3#3 7#3 true &&
  row G H b m 0#3 4#3 0#3 true &&
  row G H b m 0#3 4#3 1#3 true &&
  row G H b m 0#3 4#3 4#3 true &&
  row G H b m 0#3 4#3 5#3 true &&
  row G H b m 2#3 4#3 0#3 true &&
  row G H b m 2#3 4#3 1#3 false &&
  row G H b m 2#3 4#3 4#3 false &&
  row G H b m 2#3 4#3 5#3 true &&
  row G H b m 5#3 4#3 0#3 true &&
  row G H b m 5#3 4#3 1#3 false &&
  row G H b m 5#3 4#3 4#3 true &&
  row G H b m 5#3 4#3 5#3 false &&
  row G H b m 7#3 4#3 0#3 true &&
  row G H b m 7#3 4#3 1#3 true &&
  row G H b m 7#3 4#3 4#3 false &&
  row G H b m 7#3 4#3 5#3 false &&
  row G H b m 0#3 5#3 0#3 true &&
  row G H b m 0#3 5#3 3#3 true &&
  row G H b m 0#3 5#3 4#3 true &&
  row G H b m 0#3 5#3 7#3 true &&
  row G H b m 1#3 5#3 0#3 true &&
  row G H b m 1#3 5#3 3#3 false &&
  row G H b m 1#3 5#3 4#3 false &&
  row G H b m 1#3 5#3 7#3 true &&
  row G H b m 4#3 5#3 0#3 true &&
  row G H b m 4#3 5#3 3#3 false &&
  row G H b m 4#3 5#3 4#3 true &&
  row G H b m 4#3 5#3 7#3 false &&
  row G H b m 5#3 5#3 0#3 true &&
  row G H b m 5#3 5#3 3#3 true &&
  row G H b m 5#3 5#3 4#3 false &&
  row G H b m 5#3 5#3 7#3 false &&
  row G H b m 0#3 6#3 0#3 true &&
  row G H b m 0#3 6#3 1#3 true &&
  row G H b m 0#3 6#3 6#3 true &&
  row G H b m 0#3 6#3 7#3 true &&
  row G H b m 3#3 6#3 0#3 true &&
  row G H b m 3#3 6#3 1#3 true &&
  row G H b m 3#3 6#3 6#3 false &&
  row G H b m 3#3 6#3 7#3 false &&
  row G H b m 4#3 6#3 0#3 true &&
  row G H b m 4#3 6#3 1#3 false &&
  row G H b m 4#3 6#3 6#3 false &&
  row G H b m 4#3 6#3 7#3 true &&
  row G H b m 7#3 6#3 0#3 true &&
  row G H b m 7#3 6#3 1#3 false &&
  row G H b m 7#3 6#3 6#3 true &&
  row G H b m 7#3 6#3 7#3 false &&
  row G H b m 0#3 7#3 0#3 true &&
  row G H b m 0#3 7#3 3#3 true &&
  row G H b m 0#3 7#3 5#3 true &&
  row G H b m 0#3 7#3 6#3 true &&
  row G H b m 1#3 7#3 0#3 true &&
  row G H b m 1#3 7#3 3#3 true &&
  row G H b m 1#3 7#3 5#3 false &&
  row G H b m 1#3 7#3 6#3 false &&
  row G H b m 6#3 7#3 0#3 true &&
  row G H b m 6#3 7#3 3#3 false &&
  row G H b m 6#3 7#3 5#3 false &&
  row G H b m 6#3 7#3 6#3 true &&
  row G H b m 7#3 7#3 0#3 true &&
  row G H b m 7#3 7#3 3#3 false &&
  row G H b m 7#3 7#3 5#3 true &&
  row G H b m 7#3 7#3 6#3 false &&
  row G H b m 0#3 2#3 0#3 true &&
  row G H b m 0#3 2#3 1#3 true &&
  row G H b m 0#3 2#3 2#3 true &&
  row G H b m 0#3 2#3 3#3 true &&
  row G H b m 3#3 2#3 0#3 true &&
  row G H b m 3#3 2#3 1#3 false &&
  row G H b m 3#3 2#3 2#3 true &&
  row G H b m 3#3 2#3 3#3 false &&
  row G H b m 5#3 2#3 0#3 true &&
  row G H b m 5#3 2#3 1#3 true &&
  row G H b m 5#3 2#3 2#3 false &&
  row G H b m 5#3 2#3 3#3 false &&
  row G H b m 6#3 2#3 0#3 true &&
  row G H b m 6#3 2#3 1#3 false &&
  row G H b m 6#3 2#3 2#3 false &&
  row G H b m 6#3 2#3 3#3 true

def traceZero (G H : Mat) (m : BitVec 7) : Bool :=
  (tau G H m 0#3 0#3 1#3 && tau G H m 0#3 0#3 2#3 && tau G H m 0#3 0#3 4#3) ||
  (tau G H m 1#3 1#3 1#3 && tau G H m 1#3 2#3 2#3 && tau G H m 1#3 4#3 4#3) ||
  (tau G H m 2#3 2#3 1#3 && tau G H m 2#3 4#3 2#3 && tau G H m 2#3 3#3 4#3) ||
  (tau G H m 3#3 3#3 1#3 && tau G H m 3#3 6#3 2#3 && tau G H m 3#3 7#3 4#3) ||
  (tau G H m 4#3 4#3 1#3 && tau G H m 4#3 3#3 2#3 && tau G H m 4#3 6#3 4#3) ||
  (tau G H m 5#3 5#3 1#3 && tau G H m 5#3 1#3 2#3 && tau G H m 5#3 2#3 4#3) ||
  (tau G H m 6#3 6#3 1#3 && tau G H m 6#3 7#3 2#3 && tau G H m 6#3 5#3 4#3) ||
  (tau G H m 7#3 7#3 1#3 && tau G H m 7#3 5#3 2#3 && tau G H m 7#3 1#3 4#3)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem local2 (G H : Mat) (b : K) (m : BitVec 7)
    (hG : invG G = true) (hA : avoid2 G H b m = true) :
    traceZero G H m = true := by
  simp only [invG, avoid2, traceZero, row, tau, ell, ev, tr, sq, mul, xtime] at *
  bv_decide (config := {timeout := 120})

#print axioms local2

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem local4 (G H : Mat) (b : K) (m : BitVec 7)
    (hG : invG G = true) (hA : avoid4 G H b m = true) :
    traceZero G H m = true := by
  simp only [invG, avoid4, traceZero, row, tau, ell, ev, tr, sq, mul, xtime] at *
  bv_decide (config := {timeout := 120})

#print axioms local4

end AUCubic15
