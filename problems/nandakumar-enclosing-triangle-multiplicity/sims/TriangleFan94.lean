import Std.Tactic

/-! Independent exact homogeneous-coordinate checks of A6's hexagon and A94's
rational octagon seed; algebraic core of the two tangent-fan expansion.
The real convexity/compactness and continuity bridges are proved in the manuscript. -/
namespace TriangleFan94

structure Pt where
  x : Int
  y : Int
  w : Int
  deriving Inhabited, DecidableEq

def ori (a b c : Pt) : Int :=
  a.x * (b.y*c.w-b.w*c.y) - a.y * (b.x*c.w-b.w*c.x) + a.w * (b.x*c.y-b.y*c.x)
def eqPt (a b : Pt) : Bool := a.x*b.w == b.x*a.w && a.y*b.w == b.y*a.w
def mid (a b : Pt) : Pt := ⟨a.x*b.w+b.x*a.w,a.y*b.w+b.y*a.w,2*a.w*b.w⟩
def strictBetween (a b q : Pt) : Bool := ori a b q == 0 &&
  (q.x*a.w-a.x*q.w)*(q.x*b.w-b.x*q.w) + (q.y*a.w-a.y*q.w)*(q.y*b.w-b.y*q.w) < 0
def ed (P : List Pt) (i : Nat) : Pt × Pt := (P[i]!,P[(i+1)%P.length]!)
def polyConvex (P : List Pt) : Bool := P.all (fun a => a.w>0) &&
  (List.range P.length).all (fun i => (List.range P.length).all (fun j =>
    if j == i || j == (i+1)%P.length then true else ori (ed P i).1 (ed P i).2 P[j]! > 0))
def containsAll (P T : List Pt) : Bool := T.all (fun a => a.w>0) &&
  (List.range 3).all (fun i => P.all (fun q => ori (ed T i).1 (ed T i).2 q >= 0))
def areaEq (T : List Pt) (a b : Int) : Bool :=
  b * ori T[0]! T[1]! T[2]! == 2*a*T[0]!.w*T[1]!.w*T[2]!.w

def flush (P T : List Pt) (i j : Nat) : Bool :=
  let (a,b) := ed T i
  let (p,q) := ed P j
  ori a b p == 0 && ori a b q == 0 && strictBetween p q (mid a b)
def third (P T : List Pt) (i j : Nat) : Bool :=
  let (a,b) := ed T i
  eqPt (mid a b) P[j]! && (List.range P.length).all (fun k =>
    if k==j then true else ori a b P[k]! > 0)

def lenSq (a b : Pt) : Int × Int :=
  ((a.x*b.w-b.x*a.w)^2+(a.y*b.w-b.y*a.w)^2,(a.w*b.w)^2)
def ltFrac (a b : Int × Int) : Bool := a.1*b.2 < b.1*a.2
def maxLen (T : List Pt) : Int × Int :=
  (List.range 3).foldl (fun s i => let z:=lenSq (ed T i).1 (ed T i).2; if ltFrac s z then z else s) (0,1)
def eqFrac (a b : Int × Int) : Bool := a.1*b.2 == b.1*a.2
def distinctLen (Ts : List (List Pt)) : Bool :=
  (List.range Ts.length).all (fun i => (List.range Ts.length).all (fun j =>
    if i==j then true else !eqFrac (maxLen Ts[i]!) (maxLen Ts[j]!)))

def H : List Pt := [⟨0,0,1⟩,⟨1,0,1⟩,⟨437,296,400⟩,⟨46879,46435,43483⟩,⟨185,680,569⟩,⟨0,1,1⟩]
def HT : List (List Pt) := [
  [⟨-307,0,296⟩,⟨9,0,8⟩,⟨307,592,296⟩],
  [⟨-35,16,37⟩,⟨35,-16,37⟩,⟨45,64,37⟩],
  [⟨0,-135,148⟩,⟨296,135,148⟩,⟨0,5,4⟩]]

theorem hexConvex : polyConvex H = true := by decide
theorem hexAreaContain : HT.all (fun t => containsAll H t && areaEq t 80 37) = true := by decide
theorem hexContacts : (flush H HT[0]! 0 0 && flush H HT[0]! 1 2 && third H HT[0]! 2 5 &&
    flush H HT[1]! 1 1 && flush H HT[1]! 2 4 && third H HT[1]! 0 0 &&
    flush H HT[2]! 1 3 && flush H HT[2]! 2 5 && third H HT[2]! 0 1) = true := by decide
theorem hexLengths : distinctLen HT = true := by decide

def O : List Pt := [⟨1,0,1⟩,⟨70042,70147,100105⟩,⟨0,1,1⟩,⟨-7021,7000,10021⟩,
  ⟨-1,0,1⟩,⟨-70084000,-70610323,100526323⟩,⟨0,-1,1⟩,⟨141093323,-140252000,200841323⟩]
def OT : List (List Pt) := [
  [⟨0,7,3⟩,⟨-10,-7,7⟩,⟨10,-7,7⟩],
  [⟨70147063,60063,30063000⟩,⟨-70287147,100209853,70147000⟩,⟨-70006853,-100209853,70147000⟩],
  [⟨-17573563,-30063,7531500⟩,⟨17643647,-25104853,17573500⟩,⟨17503353,25104853,17573500⟩],
  [⟨180567,-70441567,30189000⟩,⟨100628677,70862323,70441000⟩,⟨-100628677,70019677,70441000⟩]]

theorem octConvex : polyConvex O = true := by decide
theorem octAreaContain : OT.all (fun t => containsAll O t && areaEq t 100 21) = true := by decide
theorem octContacts : (flush O OT[0]! 2 0 && flush O OT[0]! 0 3 && third O OT[0]! 1 6 &&
    flush O OT[1]! 2 6 && flush O OT[1]! 0 1 && third O OT[1]! 1 4 &&
    flush O OT[2]! 2 2 && flush O OT[2]! 0 5 && third O OT[2]! 1 0 &&
    flush O OT[3]! 2 4 && flush O OT[3]! 0 7 && third O OT[3]! 1 2) = true := by decide
theorem octLengths : distinctLen OT = true := by decide

open Lean.Grind
variable {F : Type} [Field F]
def det2 (a b : F × F) : F := a.1*b.2-a.2*b.1
def vsum (a b : F × F) : F × F := (a.1+b.1,a.2+b.2)
def smul (t : F) (a : F × F) : F × F := (t*a.1,t*a.2)
def scalar (a b : F × F) : F := a.1*b.1+a.2*b.2
def rotX (x y : F × F) (c s : F) := vsum (smul c x) (smul s y)
def rotY (x y : F × F) (c s : F) := vsum (smul (-s) x) (smul c y)

theorem rotateDet (x y : F × F) (c s : F) (h : c*c+s*s=1) :
    det2 (rotX x y c s) (rotY x y c s) = det2 x y := by
  rcases x with ⟨a,b⟩; rcases y with ⟨d,e⟩
  simp [det2,rotX,rotY,vsum,smul]
  grind

theorem rotateCross (x y : F × F) (c s d t : F) :
    det2 (rotX x y c s) (rotY x y d t) = (c*d+s*t)*det2 x y := by
  rcases x with ⟨a,b⟩; rcases y with ⟨g,h⟩
  simp [det2,rotX,rotY,vsum,smul]
  grind

theorem rotateSame (x y : F × F) (c s d t : F) :
    det2 (rotX x y c s) (rotX x y d t) = (c*t-s*d)*det2 x y ∧
    det2 (rotY x y c s) (rotY x y d t) = (c*t-s*d)*det2 x y := by
  rcases x with ⟨a,b⟩; rcases y with ⟨g,h⟩
  simp [det2,rotX,rotY,vsum,smul]
  grind

theorem fanAnchor (x y : F × F) (c s v l : F)
    (h : c*(1-v*l)-v*s=1) :
    det2 (rotX (vsum x (smul l y)) y c s) (vsum y (smul v x)) = det2 x y := by
  rcases x with ⟨a,b⟩; rcases y with ⟨d,e⟩
  simp [det2,rotX,vsum,smul]
  grind

theorem shearDet (x y : F × F) (l : F) : det2 (vsum x (smul l y)) y = det2 x y := by
  rcases x with ⟨a,b⟩; rcases y with ⟨d,e⟩
  simp [det2,vsum,smul]
  grind

theorem pairedRetune (u v b c : F) (h : v*b+u*c+(u*v-1)*b*c=0) :
    (1+v*b)*(1+u*c)-b*c=1 := by grind

-- Algebraic identity for the two endpoint side-sum difference, cleared of all denominators.
-- X=(5/7,5/3), Y=(-5/7,5/3), v=-2/5, and lambda=r*(5*r-2)/(1-r^2).
-- Let C=(1-r^2)/(1+r^2), S=2r/(1+r^2). The side-sum difference is
-- 800*r^3*(25*r^2+4)/(21*(1-r^2)*(1+r^2)^2).
theorem endpointNumerator (r : F) :
    let A := 1-r*r
    let B := 1+r*r
    let L := r*(5*r-2)
    -- (sum difference) * 441 * A^2 * B^2, using squared norm 1450/441, dot 1000/441
    16*(2*r)^2*(1000*A*A+1450*L*A) +
      8*(2000*L*A+1450*L*L)*(2*r)*A =
    16800*r^3*(25*r*r+4)*A := by
  dsimp
  grind

#print axioms hexConvex
#print axioms hexAreaContain
#print axioms hexContacts
#print axioms hexLengths
#print axioms octConvex
#print axioms octAreaContain
#print axioms octContacts
#print axioms octLengths
#print axioms rotateDet
#print axioms rotateCross
#print axioms rotateSame
#print axioms fanAnchor
#print axioms shearDet
#print axioms pairedRetune
#print axioms endpointNumerator
end TriangleFan94
