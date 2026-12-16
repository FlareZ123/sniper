import Std
namespace Prime3Linear45
abbrev F := Fin 3
abbrev V := F × F

def norm (a : V) : F := a.1*a.1+a.2*a.2

theorem unit_norm_iff_axis (a : V) : norm a=1 ↔ ((a.1=0 ∧ a.2≠0) ∨ (a.2=0 ∧ a.1≠0)) := by
  rcases a with ⟨x,y⟩
  revert x y
  decide

def axisLabel (x : F) : Bool := x != 2

def label (a : V) : Bool := axisLabel a.1 && axisLabel a.2

def bxor (a b : Bool) : Bool := a != b

theorem rowLabel (x y : F) : bxor (bxor (label (x,y)) (label (x+1,y))) (label (x+2,y)) = false := by
  revert x y
  decide

theorem colLabel (x y : F) : bxor (bxor (label (x,y)) (label (x,y+1))) (label (x,y+2)) = false := by
  revert x y
  decide

theorem originLabel : label (0,0)=true := by decide

/- The bad-normal edge matches first digits by a translation. With at most
   one excluded digit per endpoint, an active pair always exists. -/
def allowed (x : F) (bad : Option F) : Prop := bad ≠ some x

theorem activeBadEdge (a b : F) (shift : F) : ∃ x : F, x ≠ a ∧ x+shift ≠ b := by
  revert a b shift
  decide

theorem goodKernel (rx rz dz : F) : rx ≠ 0 →
  ∀ c : F, ∃ dx : F, rx*dx+rz*dz=c := by
  revert rx rz dz
  decide

def corner (a : V) : Prop := a.1 ≠ 0 ∧ a.2 ≠ 0

def axis (a : V) : Prop := (a.1=0 ∧ a.2≠0) ∨ (a.1≠0 ∧ a.2=0)

def add (a b : V) : V := (a.1+b.1,a.2+b.2)
def det (a b : V) : F := a.1*b.2-a.2*b.1

/- For a noncentral axis residue, a norm-one normal not parallel to the
   radial vector reaches the corner core. -/
theorem axisToCorner (a : V) : axis a → ∃ dx dz : F, norm (dx,dz)=1 ∧ det a (dx,dz)≠0 ∧ corner (add a (dx,dz)) := by
  rcases a with ⟨x,y⟩
  unfold axis norm det corner add
  revert x y
  decide

/- Each corner has two independent norm-one normals staying in the core. -/
theorem cornerTwoNormals (a : V) : corner a →
  ∃ dx dz ex ez : F, norm (dx,dz)=1 ∧ norm (ex,ez)=1 ∧ det (dx,dz) (ex,ez)≠0 ∧ corner (add a (dx,dz)) ∧ corner (add a (ex,ez)) := by
  rcases a with ⟨x,y⟩
  unfold corner norm det add
  revert x y
  decide

#print axioms unit_norm_iff_axis
#print axioms rowLabel
#print axioms colLabel
#print axioms originLabel
#print axioms activeBadEdge
#print axioms goodKernel
#print axioms axisToCorner
#print axioms cornerTwoNormals
end Prime3Linear45
