import Std
import Std.Tactic

namespace HexAperiodicFlip33

def det (x y : Int × Int) : Int := x.1*y.2-x.2*y.1
def sub (x y : Int × Int) : Int × Int := (x.1-y.1,x.2-y.2)

-- For two heights, adjacent triangle gradient jumps are parallel.
-- The local mixed stress symmetry difference is an exact telescoper.
theorem mixed_corner_telescopes (a a' b b' : Int × Int)
    (h : det (sub a a') (sub b b') = 0) :
    det a (sub b b') - det b (sub a a') =
      det a b - det a' b' := by
  rcases a with ⟨ax, ay⟩
  rcases a' with ⟨ux, uy⟩
  rcases b with ⟨bx, byy⟩
  rcases b' with ⟨vx, vy⟩
  simp only [det, sub] at *
  grind

-- Put the rhombus corners at (0,0),(1,0),(0,1),(1,1) in
-- its own affine coordinates. P,A,B,Q are its four heights.
def old1 (P A _B Q : Int) : Int × Int := (A-P,Q-A)
def old2 (P _A B Q : Int) : Int × Int := (Q-B,B-P)
def new1 (P A B _Q : Int) : Int × Int := (A-P,B-P)
def new2 (_P A B Q : Int) : Int × Int := (Q-B,Q-A)

-- If all triangles outside the rhombus in the fan of P have a common
-- affine gradient g, the two sides from P determine it uniquely.
theorem flip_removes_corner (P A B Q gx gy : Int)
    (hA : gx=A-P) (hB : gy=B-P) :
    new1 P A B Q = (gx,gy) := by
  simp [new1, hA, hB]

-- The opposite diagonal can carry curvature iff the original one can.
-- If the flipped region is affine, so was the original region.
theorem flip_affine_iff (P A B Q : Int) :
    (old1 P A B Q = old2 P A B Q) ↔
      (new1 P A B Q = new2 P A B Q) := by
  simp only [old1,old2,new1,new2,Prod.mk.injEq]
  omega

theorem flip_affine_exact (P A B Q : Int) :
    (new1 P A B Q = new2 P A B Q) ↔ P+Q=A+B := by
  simp only [new1,new2,Prod.mk.injEq]
  omega

-- A graph flip has no newly active vertices: the four corners were
-- already active. Losing the offending vertex strictly reduces count.
theorem support_descent (before after : Nat)
    (h : after + 1 <= before) : after < before := by omega

-- All-long diagonal closed quadrilaterals: their four step directions
-- pair as opposites. Long directions in original axial coordinates.
def longDirs : List (Int × Int) := [(2,1),(1,2),(-1,1),(-2,-1),(-1,-2),(1,-1)]
def plus (a b : Int × Int) : Int × Int := (a.1+b.1,a.2+b.2)
def opposite (a b : Int × Int) : Bool := a.1+b.1==0 && a.2+b.2==0
def closed4 (a b c d : Int × Int) : Bool :=
  plus (plus a b) (plus c d) == (0,0)
def paired4 (a b c d : Int × Int) : Bool :=
  (opposite a b && opposite c d) ||
  (opposite a c && opposite b d) ||
  (opposite a d && opposite b c)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem long_four_pairing :
    longDirs.all (fun a => longDirs.all (fun b =>
      longDirs.all (fun c => longDirs.all (fun d =>
        !closed4 a b c d || paired4 a b c d)))) = true := by decide

end HexAperiodicFlip33

#print axioms HexAperiodicFlip33.mixed_corner_telescopes
#print axioms HexAperiodicFlip33.flip_removes_corner
#print axioms HexAperiodicFlip33.flip_affine_iff
#print axioms HexAperiodicFlip33.flip_affine_exact
#print axioms HexAperiodicFlip33.support_descent
#print axioms HexAperiodicFlip33.long_four_pairing
