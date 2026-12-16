import Lean
import Std

namespace HexagonMultiplicity6

-- Homogeneous integer coordinates; all denominators here are positive.
structure Pt where
  x : Int
  y : Int
  d : Int

def same (p q : Pt) : Bool := p.x*q.d == q.x*p.d && p.y*q.d == q.y*p.d
def dif (q p : Pt) : Int × Int := (q.x*p.d-p.x*q.d,q.y*p.d-p.y*q.d)
def det (p q : Int × Int) : Int := p.1*q.2-p.2*q.1
def dot (p q : Int × Int) : Int := p.1*q.1+p.2*q.2
def cross (p q r : Pt) : Int := det (dif q p) (dif r p)
def mid (p q : Pt) : Pt := ⟨p.x*q.d+q.x*p.d,p.y*q.d+q.y*p.d,2*p.d*q.d⟩
def strictSeg (m p q : Pt) : Bool :=
  decide (cross p q m = 0 ∧ 0 < dot (dif m p) (dif q p) ∧
          q.d*dot (dif m p) (dif q p) < m.d*dot (dif q p) (dif q p))

def p0 : Pt := ⟨0,0,1⟩
def p1 : Pt := ⟨1,0,1⟩
def p2 : Pt := ⟨437,296,400⟩
def p3 : Pt := ⟨46879,46435,43483⟩
def p4 : Pt := ⟨185,680,569⟩
def p5 : Pt := ⟨0,1,1⟩
def P : List Pt := [p0,p1,p2,p3,p4,p5]

def a0 : Pt := ⟨-307,0,296⟩
def a1 : Pt := ⟨9,0,8⟩
def a2 : Pt := ⟨307,592,296⟩
def b0 : Pt := ⟨-35,16,37⟩
def b1 : Pt := ⟨35,-16,37⟩
def b2 : Pt := ⟨45,64,37⟩
def c0 : Pt := ⟨0,-135,148⟩
def c1 : Pt := ⟨296,135,148⟩
def c2 : Pt := ⟨0,5,4⟩

def inTri (p a b c : Pt) : Bool := decide (0 ≤ cross a b p ∧ 0 ≤ cross b c p ∧ 0 ≤ cross c a p)
def edgeStrict (p q : Pt) : Bool := P.all (fun r => same r p || same r q || decide (0 < cross p q r))
def areaNumEq (a b c : Pt) (num den : Int) : Bool :=
  den*cross a b c == num*a.d*a.d*b.d*c.d

def dist2 (p q : Pt) : Int × Int := (dot (dif p q) (dif p q), p.d*p.d*q.d*q.d)
def leFrac (p q : Int × Int) : Bool := decide (p.1*q.2 ≤ q.1*p.2)
def maxFrac (p q : Int × Int) : Int × Int := if leFrac p q then q else p
def maxSide2 (a b c : Pt) : Int × Int := maxFrac (dist2 a b) (maxFrac (dist2 b c) (dist2 c a))
def eqFrac (p q : Int × Int) : Bool := p.1*q.2 == q.1*p.2
def ltFrac (p q : Int × Int) : Bool := decide (p.1*q.2 < q.1*p.2)

theorem denominators : (P ++ [a0,a1,a2,b0,b1,b2,c0,c1,c2]).all (fun p => decide (0<p.d)) = true := by decide

theorem hexagon_convex :
  (edgeStrict p0 p1 && edgeStrict p1 p2 && edgeStrict p2 p3 &&
  edgeStrict p3 p4 && edgeStrict p4 p5 && edgeStrict p5 p0) = true := by decide

theorem containment :
  P.all (fun p => inTri p a0 a1 a2 && inTri p b0 b1 b2 && inTri p c0 c1 c2) = true := by decide

theorem equal_areas : (areaNumEq a0 a1 a2 160 37 && areaNumEq b0 b1 b2 160 37 && areaNumEq c0 c1 c2 160 37) = true := by decide

theorem strict_midpoint_contacts :
  (strictSeg (mid a0 a1) p0 p1 && strictSeg (mid a1 a2) p2 p3 &&
  strictSeg (mid b1 b2) p1 p2 && strictSeg (mid b2 b0) p4 p5 &&
  strictSeg (mid c1 c2) p3 p4 && strictSeg (mid c2 c0) p5 p0) = true := by decide

theorem vertex_midpoint_contacts : (same (mid a2 a0) p5 && same (mid b0 b1) p0 && same (mid c0 c1) p1) = true := by decide

theorem strict_third_contact :
  P.all (fun p => (same p p5 || decide (0<cross a2 a0 p)) &&
                  (same p p0 || decide (0<cross b0 b1 p)) &&
                  (same p p1 || decide (0<cross c0 c1 p))) = true := by decide

theorem signatures : (eqFrac (maxSide2 a0 a1 a2) (181865,21904) &&
  eqFrac (maxSide2 b0 b1 b2) (8704,1369) &&
  eqFrac (maxSide2 c0 c1 c2) (40129,5476)) = true := by decide

theorem pairwise_noncongruent : (ltFrac (maxSide2 b0 b1 b2) (maxSide2 c0 c1 c2) &&
  ltFrac (maxSide2 c0 c1 c2) (maxSide2 a0 a1 a2)) = true := by decide

#print axioms denominators
#print axioms hexagon_convex
#print axioms containment
#print axioms equal_areas
#print axioms strict_midpoint_contacts
#print axioms vertex_midpoint_contacts
#print axioms strict_third_contact
#print axioms signatures
#print axioms pairwise_noncongruent
end HexagonMultiplicity6
