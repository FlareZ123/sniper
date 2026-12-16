import Std

/- Exact finite algebra underlying the residue-degree-two congruence theorem. -/
namespace Prime3Quadratic45
abbrev F := Fin 3
abbrev K := F × F
abbrev V := K × K
abbrev A := F × F × F × F

def kadd (a b : K) : K := (a.1+b.1,a.2+b.2)
def kmul (a b : K) : K := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
def norm (a : V) : K := kadd (kmul a.1 a.1) (kmul a.2 a.2)
def coord (a : A) : V := ((a.1,a.2.2.1+a.2.2.2),(a.2.1,a.2.2.1-a.2.2.2))
def invcoord (a : V) : A := (a.1.1,a.2.1,2*(a.1.2+a.2.2),2*(a.1.2-a.2.2))
def e1 : A := (1,0,0,0)
def e2 : A := (0,1,0,0)
def e3 : A := (0,0,1,0)
def e4 : A := (0,0,0,1)
def axes : List A := [e1,e2,e3,e4,(2,0,0,0),(0,2,0,0),(0,0,2,0),(0,0,0,2)]

theorem coordinate_inverse (a : A) : invcoord (coord a) = a := by
  rcases a with ⟨a,b,c,d⟩
  revert a b c d
  decide

theorem inverse_coordinate (a : V) : coord (invcoord a) = a := by
  rcases a with ⟨⟨a,b⟩,⟨c,d⟩⟩
  revert a b c d
  decide

theorem unit_norm_iff_axes (a : A) : norm (coord a) = (1,0) ↔ a ∈ axes := by
  rcases a with ⟨a,b,c,d⟩
  revert a b c d
  decide

theorem quadratic_cross (a : A) : (norm (coord a)).2 = 2*((a.1+a.2.1)*a.2.2.1+(a.1-a.2.1)*a.2.2.2) := by
  rcases a with ⟨a,b,c,d⟩
  revert a b c d
  decide

theorem bilinear_nondegenerate (u v : F) : (u+v=0 ∧ u-v=0) ↔ (u=0 ∧ v=0) := by
  revert u v
  decide

def dot (a b : V) : K := kadd (kmul a.1 b.1) (kmul a.2 b.2)
def det (a b : V) : K := kadd (kmul a.1 b.2) (kmul (2,0) (kmul a.2 b.1))
def basis : Fin 4 → A := fun j => if j=0 then e1 else if j=1 then e2 else if j=2 then e3 else e4

theorem axes_pairwise_nonparallel (i j : Fin 4) : i ≠ j → det (coord (basis i)) (coord (basis j)) ≠ (0,0) := by
  revert i j
  decide

/- A nonzero linear functional on F_3 has one zero in each affine line.
   The following check is the small affine-row intersection step. -/
def val2 (r s c x y : F) : F := r*x+s*y+c

def pts2 : List (F × F) := (List.finRange 3).flatMap (fun x => (List.finRange 3).map (fun y => (x,y)))
def active2 (r s c : F) : List (F × F) := pts2.filter (fun p => val2 r s c p.1 p.2 ≠ 0)

theorem affine_row_size (r s c : F) : r ≠ 0 ∨ s ≠ 0 → (active2 r s c).length = 6 := by
  revert r s c
  decide

theorem two_active_rows_intersect (r s c r' s' c' : F) :
  (r ≠ 0 ∨ s ≠ 0) → (r' ≠ 0 ∨ s' ≠ 0) →
  (pts2.filter (fun p => val2 r s c p.1 p.2 ≠ 0 ∧ val2 r' s' c' p.1 p.2 ≠ 0)).length ≥ 3 := by
  revert r s c r' s' c'
  decide

/- Each Fourier row on F_3^4 is supported on all four nonzero coordinate
   characters; there are exactly 2^4 such rows. -/
def pts4 : List A := (List.finRange 3).flatMap fun a => (List.finRange 3).flatMap fun b => (List.finRange 3).flatMap fun c => (List.finRange 3).map fun d => (a,b,c,d)
def survives (a : A) : Bool := decide (a.1 ≠ 0 ∧ a.2.1 ≠ 0 ∧ a.2.2.1 ≠ 0 ∧ a.2.2.2 ≠ 0)
theorem surviving_characters : (pts4.filter survives).length = 16 := by decide

#print axioms coordinate_inverse
#print axioms inverse_coordinate
#print axioms unit_norm_iff_axes
#print axioms quadratic_cross
#print axioms bilinear_nondegenerate
#print axioms axes_pairwise_nonparallel
#print axioms affine_row_size
#print axioms two_active_rows_intersect
#print axioms surviving_characters
end Prime3Quadratic45
