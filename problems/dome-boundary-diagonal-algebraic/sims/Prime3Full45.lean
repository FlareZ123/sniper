import Std
namespace Prime3Full45
abbrev V := Rat × Rat × Rat

def q (v : V) : Rat := 3*v.1*v.1+v.2.1*v.2.1+3*v.2.2*v.2.2
def b (v w : V) : Rat := 3*v.1*w.1+v.2.1*w.2.1+3*v.2.2*w.2.2
def add (v w : V) : V := (v.1+w.1,v.2.1+w.2.1,v.2.2+w.2.2)
def smul (c : Rat) (v : V) : V := (c*v.1,c*v.2.1,c*v.2.2)
def ey : V := (0,1,0)
def scaledReflect (w v : V) : V := add (smul (q w) v) (smul (-2*b v w) w)

set_option maxHeartbeats 500000 in
theorem scaledReflectionPreserves (v w : V) : q (scaledReflect w v) = q w * q w * q v := by
  rcases v with ⟨x,y,z⟩
  rcases w with ⟨a,c,d⟩
  simp only [q, scaledReflect, add, smul, b]
  grind

set_option maxHeartbeats 500000 in
theorem reflectUnitToAxis (v : V) (h : q v=1) :
  scaledReflect (add v ey) v = smul (-q (add v ey)) ey := by
  rcases v with ⟨x,y,z⟩
  unfold q at h
  unfold scaledReflect add smul b q ey
  apply Prod.ext
  · grind
  · apply Prod.ext <;> grind

abbrev F := Fin 3
abbrev W := F × F × F

def norm0 (a : W) : F := a.1*a.1+a.2.1*a.2.2
def unit0 (a : W) : Prop := norm0 a=1

def nilAt (p : Fin 4) : W := if p.val=3 then (0,0,1) else (-(Fin.ofNat 3 p.val),1,-(Fin.ofNat 3 p.val)^2)
def pairB (r a : W) : F := 2*r.1*a.1+r.2.1*a.2.2+r.2.2*a.2.1

theorem badEigenlinesAtMostTwo (r : W) : r ≠ (0,0,0) →
  ((List.finRange 4).filter (fun p => pairB r (nilAt p)==0)).length ≤ 2 := by
  rcases r with ⟨a,b,c⟩
  revert a b c
  decide

theorem anisotropicBinary (x z : F) : x*x+z*z=0 → x=0 ∧ z=0 := by
  revert x z
  decide

theorem equilateralAtAxis (a : V) (h : q a=1) (hy : a.2.1=1/2) : a.1*a.1+a.2.2*a.2.2=1/4 := by
  rcases a with ⟨x,y,z⟩
  unfold q at h
  grind

#print axioms scaledReflectionPreserves
#print axioms reflectUnitToAxis
#print axioms badEigenlinesAtMostTwo
#print axioms anisotropicBinary
#print axioms equilateralAtAxis
end Prime3Full45
