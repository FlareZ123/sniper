import Std
/-! Scheme-level algebra for Rossmann--Voll sparse matrix universality.
All identities hold over arbitrary commutative rings, not just fields.
The geometric bundle and Grothendieck-ring arguments remain mathematical.
-/
namespace GeomSparse112
abbrev Pt (A : Type) := A × A × A
variable {A : Type} [Lean.Grind.CommRing A]
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def det (p q r : Pt A) : A :=
  p.1*(q.2.1*r.2.2-q.2.2*r.2.1) - p.2.1*(q.1*r.2.2-q.2.2*r.1)
    + p.2.2*(q.1*r.2.1-q.2.1*r.1)
def scale (s : A) (p : Pt A) : Pt A := (s*p.1,s*p.2.1,s*p.2.2)
def meet (p a b c d : Pt A) : Prop := det a b p=0 ∧ det c d p=0
def unimodular (p : Pt A) : Prop := ∃ a b c : A, a*p.1+b*p.2.1+c*p.2.2=1
def unit (s : A) : Prop := ∃ t : A, s*t=1

def X : Pt A := (1,0,0)
def Y : Pt A := (0,1,0)
def O : Pt A := (0,0,1)
def U : Pt A := (1,1,1)
def E : Pt A := (1,0,1)
def H : Pt A := (0,1,1)
def D : Pt A := (1,-1,0)
def Dplus : Pt A := (1,1,0)
def Ax (a : A) : Pt A := (a,0,1)
def Up (a : A) : Pt A := (a,1,1)
def Dir (a : A) : Pt A := (a,1,0)
def Vert (a : A) : Pt A := (0,a,1)
def XY (a b : A) : Pt A := (a,b,1)

theorem det_scale (s t : A) (p q r : Pt A) :
    det (scale s p) (scale t q) r = s*t*det p q r := by
  simp only [scale,det]
  grind

theorem unit_cancel_zero (s x : A) (hs : unit s) : s*x=0 ↔ x=0 := by
  rcases hs with ⟨t,ht⟩
  constructor
  · intro h
    calc
      x = (s*t)*x := by grind
      _ = t*(s*x) := by grind
      _ = 0 := by grind
  · intro h
    grind

theorem scaled_det_zero (s t : A) (p q r : Pt A) (hs : unit s) (ht : unit t) :
    det (scale s p) (scale t q) r=0 ↔ det p q r=0 := by
  rw [det_scale]
  have he : s*t*det p q r = s*(t*det p q r) := by grind
  rw [he,unit_cancel_zero s _ hs,unit_cancel_zero t _ ht]

theorem scale_unit_of_unimodular (s : A) (p : Pt A) (h : unimodular (scale s p)) : unit s := by
  rcases p with ⟨x,y,z⟩
  rcases h with ⟨a,b,c,h⟩
  simp only [scale] at h
  exact ⟨a*x+b*y+c*z,by grind⟩

theorem frame_E (x y z : A) : meet (x,y,z) U Y O X ↔ x=z ∧ y=0 := by
  simp only [meet,det,U,Y,O,X]
  grind

theorem frame_H (x y z : A) : meet (x,y,z) U X O Y ↔ x=0 ∧ y=z := by
  simp only [meet,det,U,X,O,Y]
  grind

theorem frame_D (x y z : A) : meet (x,y,z) E H X Y ↔ x+y=0 ∧ z=0 := by
  simp only [meet,det,E,H,X,Y]
  grind

theorem frame_Dplus (x y z : A) : meet (x,y,z) O U X Y ↔ x=y ∧ z=0 := by
  simp only [meet,det,O,U,X,Y]
  grind

theorem frame_neg (x y z : A) : meet (x,y,z) H Dplus O X ↔ x+z=0 ∧ y=0 := by
  simp only [meet,det,H,Dplus,O,X]
  grind

theorem lift_up (a x y z : A) : meet (x,y,z) (Ax a) Y H X ↔ x=a*z ∧ y=z := by
  simp only [meet,det,Ax,Y,H,X]
  grind

theorem direction (a x y z : A) : meet (x,y,z) O (Up a) X Y ↔ x=a*y ∧ z=0 := by
  simp only [meet,det,O,Up,X,Y]
  grind

theorem add_up (a b x y z : A) : meet (x,y,z) (Ax a) (Dir b) H X ↔ x=(a+b)*z ∧ y=z := by
  simp only [meet,det,Ax,Dir,H,X]
  constructor
  · intro ⟨h1,h2⟩
    have hy : y=z := by grind
    subst y
    exact ⟨by grind,rfl⟩
  · intro ⟨h1,h2⟩
    subst x
    subst y
    constructor <;> grind

theorem project_axis (a b x y z : A) : meet (x,y,z) (XY a b) Y O X ↔ x=a*z ∧ y=0 := by
  simp only [meet,det,XY,Y,O,X]
  grind

theorem to_vertical (b x y z : A) : meet (x,y,z) (Ax b) D O Y ↔ x=0 ∧ y=b*z := by
  simp only [meet,det,Ax,D,O,Y]
  constructor
  · intro ⟨h1,h2⟩
    have hx : x=0 := by grind
    subst x
    exact ⟨rfl,by grind⟩
  · intro ⟨h1,h2⟩
    subst x
    subst y
    constructor <;> grind

theorem mult_up (a b x y z : A) : meet (x,y,z) O (Dir a) (Vert b) X ↔ x=(a*b)*z ∧ y=b*z := by
  simp only [meet,det,O,Dir,Vert,X]
  constructor
  · intro ⟨h1,h2⟩
    have hy : y=b*z := by grind
    subst y
    exact ⟨by grind,rfl⟩
  · intro ⟨h1,h2⟩
    subst x
    subst y
    constructor <;> grind

theorem axis_zero (a s : A) (hs : unit s) : s*a=0 ↔ a=0 := unit_cancel_zero s a hs

#print axioms det_scale
#print axioms unit_cancel_zero
#print axioms scaled_det_zero
#print axioms scale_unit_of_unimodular
#print axioms frame_E
#print axioms frame_H
#print axioms frame_D
#print axioms frame_Dplus
#print axioms frame_neg
#print axioms lift_up
#print axioms direction
#print axioms add_up
#print axioms project_axis
#print axioms to_vertical
#print axioms mult_up
#print axioms axis_zero
end GeomSparse112
