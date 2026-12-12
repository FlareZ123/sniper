import Lean

/-! Independent algebraic kernel checks for the I=6 disk obstruction.
These are polynomial identities over Int, not a formalization of Euclidean topology
or valued-field specialization. The integer identities transfer to characteristic 0
by their coefficient identities, and modulo a prime by reduction. -/
namespace DomeReview50

theorem oppositeGramFactors (u v : Int) :
  u*v*((4-u)*(4-v)-4) = u^2*v^2 - 4*u^2*v - 4*u*v^2 + 12*u*v := by grind

-- The expanded determinant of the doubled four-neighbor Gram matrix.
theorem gramDet (u v : Int) :
  2*2*2*2
  -2*2*1*1
  -2*1*1*2
  +2*1*1*(2-v)
  +2*(2-v)*1*1
  -2*(2-v)*2*(2-v)
  -1*1*2*2
  +1*1*1*1
  +1*1*(2-u)*2
  -1*1*1*1
  -1*(2-v)*(2-u)*1
  +1*(2-v)*2*1
  +(2-u)*1*1*2
  -(2-u)*1*1*(2-v)
  -(2-u)*2*(2-u)*2
  +(2-u)*2*1*1
  +(2-u)*(2-v)*(2-u)*(2-v)
  -(2-u)*(2-v)*1*1
  -1*1*1*1
  +1*1*2*(2-v)
  +1*2*(2-u)*1
  -1*2*2*1
  -1*1*(2-u)*(2-v)
  +1*1*1*1 =
  u*v*((4-u)*(4-v)-4) := by grind

-- Useful fraction-free consequences of (4-u)(4-v)=4.
theorem oppositeNumerator (u v : Int) (h : (4-u)*(4-v)=4) :
  (4-u)*v = 12-4*u := by grind

theorem oppositeDenominator (u v : Int) (h : (4-u)*(4-v)=4) :
  4-u ≠ 0 := by intro h0; rw [h0] at h; simp at h

theorem involutionCleared (u : Int) :
  12*(4-u)-4*(12-4*u) = 4*u ∧ 4*(4-u)-(12-4*u)=4 := by constructor <;> grind

-- Reflection/circumcenter scalar factors after clearing denominators.
theorem reflectionMidpoint (u p r v w h : Int)
  (hh : (4-u)*(h+w-2*v)=2*(p+r-2*v)) :
  (4-u)*h = (4-u)*(2*v-w)+2*(p+r-2*v) := by grind

theorem squaredDistExpand (mx my mz nx ny nz d : Int) :
  (d*mx+nx)^2+3*(d*my+ny)^2+3*(d*mz+nz)^2 =
  d^2*(mx^2+3*my^2+3*mz^2)+2*d*(mx*nx+3*my*ny+3*mz*nz)+(nx^2+3*ny^2+3*nz^2) := by grind

theorem circleNorm (x y : Int) : (x*x-y*y)^2+(2*x*y)^2=(x*x+y*y)^2 := by grind

theorem crossOrthogonal1 (ex ey ez wx wy wz : Int) :
  ex*(3*(ey*wz-ez*wy))+3*ey*(ez*wx-ex*wz)+3*ez*(ex*wy-ey*wx)=0 := by grind

theorem crossOrthogonal2 (ex ey ez wx wy wz : Int) :
  wx*(3*(ey*wz-ez*wy))+3*wy*(ez*wx-ex*wz)+3*wz*(ex*wy-ey*wx)=0 := by grind

theorem crossNorm (ex ey ez wx wy wz : Int) :
  (3*(ey*wz-ez*wy))^2+3*(ez*wx-ex*wz)^2+3*(ex*wy-ey*wx)^2 =
  (ex^2+3*ey^2+3*ez^2)*(wx^2+3*wy^2+3*wz^2)-(ex*wx+3*ey*wy+3*ez*wz)^2 := by grind

theorem circleEliminate (L H l h b : Int) (h1 : L+b*H=0) (h2 : l+b*h=0) :
  L^2-b^2*H^2=0 ∧ l^2-b^2*h^2=0 ∧ L*h-l*H=0 := by
  have e1 : L = -(b*H) := by omega
  have e2 : l = -(b*h) := by omega
  rw [e1,e2]
  constructor
  · grind
  constructor <;> grind

-- Three equal signed unit chords: Chebyshev/triple-angle relation.
theorem tripleChord (y : Int) : 3*(4-y)-4=8-3*y := by grind

-- Given a common position, contraction/retriangulation preserves every incident edge's length.
theorem zeroEdgeFanGuard {V X : Type} (pos : V → X) (dist : X → X → Nat)
  (x y z : V) (h : pos x = pos y) (hu : dist (pos x) (pos z) = 0 ∨ dist (pos x) (pos z) = 1) :
  dist (pos y) (pos z) = 0 ∨ dist (pos y) (pos z) = 1 := by
  simpa only [←h] using hu

-- Euler and face-edge incidence for a triangulated disk, b=4.
theorem eulerFaces (i e f : Int) (hχ : (i+4)-e+f=1) (hinc : 3*f=2*e-4) :
  f=2*i+2 ∧ e=3*i+5 := by omega

-- Exact coordinate identities for four prescribed centers.
def q (v : Int × Int × Int) : Int := v.1^2+3*v.2.1^2+3*v.2.2^2
def B (v w : Int × Int × Int) : Int := v.1*w.1+3*v.2.1*w.2.1+3*v.2.2*w.2.2
def sub (v w : Int × Int × Int) : Int × Int × Int := (v.1-w.1,v.2.1-w.2.1,v.2.2-w.2.2)
def add (v w : Int × Int × Int) : Int × Int × Int := (v.1+w.1,v.2.1+w.2.1,v.2.2+w.2.2)
def twice (v : Int × Int × Int) : Int × Int × Int := (2*v.1,2*v.2.1,2*v.2.2)
def outer : Array (Int × Int × Int) := #[(-10,0,0),(0,20,10),(10,0,0),(0,-20,10)]
def mid : Array (Int × Int × Int) := #[(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]
def uvec : Array (Int × Int × Int) := #[(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]
def vvec : Array (Int × Int × Int) := #[(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)]
def coordsOK : Bool := (List.range 4).all fun i =>
  let a := outer[i]!
  let b := outer[(i+1)%4]!
  let d := sub b a
  let u := uvec[i]!
  let v := vvec[i]!
  q d == 1600 && twice mid[i]! == add a b && q u == 1200 && q v == 1200 && B d u == 0 && B d v == 0 && B u v == 0

theorem coordinates : coordsOK = true := by decide

theorem diagonals : q (sub outer[0]! outer[2]!)=400 ∧ q (sub outer[1]! outer[3]!)=4800 := by decide

-- Independently replay the six resultant Bezout identities as coefficient convolution.
def coeff (a b : List Nat) (k : Nat) : Nat :=
  (List.range (k+1)).foldl (fun s i => s + a[i]?.getD 0 * b[k-i]?.getD 0) 0

def bezout (p : Nat) (a b g h : List Nat) : Bool :=
  (a.length == 17 && b.length == 17 && (a[16]?.getD 0 % p != 0 || b[16]?.getD 0 % p != 0)) &&
  (List.range (max (a.length+g.length) (b.length+h.length))).all (fun k =>
    (coeff a g k + coeff b h k)%p == (if k==0 then 1 else 0))

theorem collar0 : bezout 7 [4, 0, 0, 0, 2, 4, 3, 0, 2, 4, 0, 4, 6, 2, 3, 6, 5] [1, 3, 3, 0, 3, 5, 6, 5, 4, 2, 5, 6, 2, 1, 3, 3, 5] [1, 0, 2, 4, 3, 4, 4, 4, 1, 6, 4, 5, 5, 5, 0, 3] [4, 2, 2, 0, 3, 1, 2, 1, 1, 2, 3, 5, 6, 0, 1, 4] = true := by decide

theorem collar1 : bezout 7 [4, 4, 6, 1, 4, 5, 6, 6, 4, 1, 4, 3, 0, 3, 0, 2, 0] [2, 1, 5, 0, 3, 4, 1, 2, 1, 2, 4, 5, 4, 4, 6, 1, 2] [4, 1, 0, 1, 3, 1, 3, 3, 2, 0, 4, 0, 1, 1, 4, 6] [3, 6, 0, 6, 4, 1, 0, 5, 3, 3, 5, 2, 5, 6, 1] = true := by decide

theorem collar2 : bezout 11 [9, 0, 8, 2, 0, 7, 4, 5, 1, 3, 9, 9, 5, 2, 2, 1, 9] [9, 6, 1, 3, 4, 5, 9, 1, 0, 3, 6, 4, 7, 7, 9, 0, 2] [7, 9, 0, 0, 6, 8, 2, 7, 8, 10, 1, 8, 7, 1, 7, 8] [9, 7, 4, 6, 2, 2, 1, 5, 5, 0, 8, 7, 5, 3, 3, 8] = true := by decide

theorem collar3 : bezout 11 [6, 3, 7, 9, 0, 3, 3, 9, 8, 2, 4, 7, 9, 8, 6, 6, 3] [7, 5, 4, 2, 6, 5, 5, 0, 9, 9, 3, 7, 6, 4, 3, 2, 5] [3, 10, 5, 8, 6, 7, 0, 0, 3, 4, 6, 9, 3, 9, 9] [7, 4, 2, 6, 5, 10, 1, 8, 6, 0, 2, 3, 2, 4, 10] = true := by decide

theorem collar4 : bezout 11 [9, 5, 1, 8, 4, 6, 9, 10, 0, 8, 6, 7, 7, 4, 9, 0, 2] [9, 0, 8, 9, 0, 4, 4, 6, 1, 8, 9, 2, 5, 9, 2, 10, 9] [9, 4, 4, 5, 2, 9, 1, 6, 5, 0, 8, 4, 5, 8, 3, 3] [7, 2, 0, 0, 6, 3, 2, 4, 8, 1, 1, 3, 7, 10, 7, 3] = true := by decide

theorem collar5 : bezout 11 [7, 7, 3, 9, 10, 0, 1, 3, 5, 8, 4, 10, 9, 6, 3, 3, 1] [7, 3, 1, 1, 5, 8, 3, 0, 7, 3, 6, 1, 4, 5, 2, 4, 9] [3, 3, 7, 5, 10, 2, 5, 1, 1, 4, 7, 1, 1, 8, 9, 10] [5, 6, 9, 1, 7, 10, 6, 0, 6, 7, 5, 4, 5, 3, 2, 5] = true := by decide

end DomeReview50

#print axioms DomeReview50.oppositeGramFactors
#print axioms DomeReview50.gramDet
#print axioms DomeReview50.oppositeNumerator
#print axioms DomeReview50.oppositeDenominator
#print axioms DomeReview50.involutionCleared
#print axioms DomeReview50.reflectionMidpoint
#print axioms DomeReview50.squaredDistExpand
#print axioms DomeReview50.circleNorm
#print axioms DomeReview50.crossOrthogonal1
#print axioms DomeReview50.crossOrthogonal2
#print axioms DomeReview50.crossNorm
#print axioms DomeReview50.circleEliminate
#print axioms DomeReview50.tripleChord
#print axioms DomeReview50.zeroEdgeFanGuard
#print axioms DomeReview50.eulerFaces
#print axioms DomeReview50.coordinates
#print axioms DomeReview50.diagonals
#print axioms DomeReview50.collar0
#print axioms DomeReview50.collar1
#print axioms DomeReview50.collar2
#print axioms DomeReview50.collar3
#print axioms DomeReview50.collar4
#print axioms DomeReview50.collar5
