import Std

namespace QuaternionWitness29

/-! Exact finite arithmetic witnesses for the global directional theorem.
The modulo-101 specialization maps the Gaussian integer i to 10.
The polynomial definitions use low-to-high coefficient lists. -/
abbrev F := Fin 101
abbrev P := List F

def coef (p : P) (i : Nat) : F := p[i]?.getD 0
def padd (p q : P) : P := (List.range (max p.length q.length)).map (fun i => coef p i + coef q i)
def psub (p q : P) : P := (List.range (max p.length q.length)).map (fun i => coef p i - coef q i)
def pscale (a : F) (p : P) : P := p.map (a*·)
def pmul (p q : P) : P := (List.range (p.length+q.length-1)).map (fun i =>
  (List.range (i+1)).foldl (fun acc j => acc + coef p j * coef q (i-j)) 0)

structure VP where
  x : P
  y : P
  z : P

def pcross (a b : VP) : VP := ⟨psub (pmul a.y b.z) (pmul a.z b.y),
  psub (pmul a.z b.x) (pmul a.x b.z), psub (pmul a.x b.y) (pmul a.y b.x)⟩
def pdot (a b : VP) : P := padd (padd (pmul a.x b.x) (pmul a.y b.y)) (pmul a.z b.z)

def mat (a b c d e f g h j : F) (v : VP) : VP :=
  ⟨padd (padd (pscale a v.x) (pscale b v.y)) (pscale c v.z),
   padd (padd (pscale d v.x) (pscale e v.y)) (pscale f v.z),
   padd (padd (pscale g v.x) (pscale h v.y)) (pscale j v.z)⟩

-- Witness S=diag(-1,2,4), W=[[1,2,0],[0,1,1],[1,0,2]].
-- cof W = [[2,1,-1],[-4,2,2],[2,-1,1]].
def wm (sgn : F) (v : VP) : VP := mat sgn (2*sgn) 0 0 sgn sgn sgn 0 (2*sgn) v
def sm (v : VP) : VP := mat 100 0 0 0 2 0 0 0 4 v
def vm (sgn : F) (v : VP) : VP :=
  mat (2-sgn) (1-2*sgn) 100 97 (2+2*sgn) (2+2*sgn) (2+4*sgn) 100 (1+8*sgn) v

def Z : VP := ⟨[1,0,100],[10,0,10],[0,2]⟩
def E0 : VP := ⟨[0,100],[0,10],[1,0]⟩
def E1 : VP := ⟨[100,0],[91,0],[0,100]⟩

def cyclicFG (sgn : F) : P × P :=
  let b := wm sgn Z
  let c := vm sgn Z
  let v := pcross b c
  let h := pdot v (sm c)
  (psub h (pscale 10 (pdot v (pcross c (wm sgn E0)))),
   psub (0::h) (pscale 10 (pdot v (pcross c (wm sgn E1)))))

def bezout (sgn : F) (a b : P) (i : Nat) : F :=
  coef (padd (pmul a (cyclicFG sgn).1) (pmul b (cyclicFG sgn).2)) i

theorem plusCoeffs : (cyclicFG 1).1 = [76,66,40,49,46,78,8,8] ∧
    (cyclicFG 1).2 = [22,87,97,50,83,57,0,77] := by decide

theorem minusCoeffs : (cyclicFG 100).1 = [92,28,42,74,21,3,58,25] ∧
    (cyclicFG 100).2 = [75,51,70,5,32,90,20,100] := by decide

theorem plusBezout : ∀ i : Fin 14,
    bezout 1 [51,47,60,39,88,9,98] [58,98,91,4,16,2,100] i.val =
      (if i.val=0 then 1 else 0) := by decide

theorem minusBezout : ∀ i : Fin 14,
    bezout 100 [72,61,44,47,98,44,5] [10,10,89,33,36,52,24] i.val =
      (if i.val=0 then 1 else 0) := by decide

-- Exact real-part and squared-radius witness from S=diag(0,-5,-4),
-- W=diag(6,3,3). a is the selected axis; b,c are cyclic successors.
def gap (a b c u : Rat) : Rat := u^2-(b-a)*(c-a)
def hVal (a b c u v w : Rat) : Rat :=
  -((b-a)+(c-a)+(2*u*v*w-v^2*(c-a)-w^2*(b-a))/gap a b c u)/2
def axisTS (a b c u v w : Rat) : Rat × Rat :=
  let h := hVal a b c u v w
  (a-h, v^2+w^2-gap a b c u-h^2)

theorem plusAxes :
  axisTS 0 (-5) (-4) 6 3 3 = (45/32,23/1024) ∧
  axisTS (-5) (-4) 0 3 3 6 = (11/8,23/64) ∧
  axisTS (-4) 0 (-5) 3 6 3 = (43/26,23/676) := by simp [axisTS,hVal,gap] <;> grind

theorem minusAxes :
  axisTS 0 (-5) (-4) (-6) (-3) (-3) = (-171/32,-27193/1024) ∧
  axisTS (-5) (-4) 0 (-3) (-3) (-6) = (-205/8,-24601/64) ∧
  axisTS (-4) 0 (-5) (-3) (-6) (-3) = (-173/26,16871/676) := by simp [axisTS,hVal,gap] <;> grind

theorem positiveGaps : gap 0 (-5) (-4) 6=16 ∧ gap (-5) (-4) 0 3=4 ∧ gap (-4) 0 (-5) 3=13 := by simp [gap] <;> grind

-- Direct determinant expression specialized to a diagonal S and W and
-- an axis. The other two diagonal entries of the slice are mixed by i u.
def axisDet (a b c u v w t s : Rat) : Rat :=
  let x := a-t; let y := b-t; let z := c-t
  let e1 := x+y+z
  let e2 := x*y+x*z+y*z-u^2
  let e3 := x*(y*z-u^2)
  let Q := v^2+w^2
  let q1 := y*v^2+z*w^2+2*u*v*w
  let q2 := (y*v+u*w)^2+(z*w+u*v)^2
  s^3+(e1^2-2*e2-2*Q)*s^2+((e2-Q)^2-2*e1*(e3-q1)-4*q2)*s+(e3-q1)^2

theorem sixOrdinary : axisDet 0 (-5) (-4) 6 3 3 (45/32) (23/1024)=0 ∧
    axisDet (-5) (-4) 0 3 3 6 (11/8) (23/64)=0 ∧
    axisDet (-4) 0 (-5) 3 6 3 (43/26) (23/676)=0 := by simp [axisDet] <;> grind

theorem sixHidden : 0 < axisDet 0 (-5) (-4) (-6) (-3) (-3) (45/32) (23/1024) ∧
    0 < axisDet (-5) (-4) 0 (-3) (-3) (-6) (11/8) (23/64) ∧
    0 < axisDet (-4) 0 (-5) (-3) (-6) (-3) (43/26) (23/676) := by simp [axisDet] <;> grind

-- Real Jacobian determinant of F(z,bar z) at z=0,1,i for the positive witness.
-- At 0, f'=-27i, g=81i. At 1 and i, f'+bar(z)g'=216i, g=648i.
theorem northJacobian : (-27 : Int)^2-81^2 = -5832 := by decide

theorem equatorJacobian : (216 : Int)^2-648^2 = -373248 := by decide

#print axioms equatorJacobian
#print axioms plusCoeffs
#print axioms minusCoeffs
#print axioms plusBezout
#print axioms minusBezout
#print axioms plusAxes
#print axioms minusAxes
#print axioms positiveGaps
#print axioms sixOrdinary
#print axioms sixHidden
#print axioms northJacobian
end QuaternionWitness29
