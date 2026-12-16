import Lean

/-! Supporting algebra for the counterexample to MO 84877. The field
extension, polynomial degree, and word-reduction arguments are in the
manuscript; these declarations check the norm and cone obstructions. -/
namespace QuaternionWord141
open Lean.Grind
variable {R : Type} [CommRing R]

structure CPair (R : Type) where
  re : R
  im : R
  deriving DecidableEq

def normSq (a : CPair R) : R := a.re*a.re+a.im*a.im

def cmul (a b : CPair R) : CPair R :=
  ⟨a.re*b.re-a.im*b.im, a.re*b.im+a.im*b.re⟩

def cscale (s : R) (a : CPair R) : CPair R := ⟨s*a.re,s*a.im⟩

def cube (a : CPair R) : CPair R := cmul (cmul a a) a

theorem norm_mul (a b : CPair R) :
    normSq (cmul a b) = normSq a * normSq b := by
  cases a; cases b; simp [normSq,cmul]; grind

theorem norm_scale (s : R) (a : CPair R) :
    normSq (cscale s a) = s*s*normSq a := by
  cases a; simp [normSq,cscale]; grind

theorem norm_cube (a : CPair R) : normSq (cube a) = normSq a ^ 3 := by
  simp [cube,norm_mul]; grind

theorem scaled_factor_norm (t r s : R) (hs : s*s=3) :
    normSq (⟨2*t+r,s*r⟩ : CPair R) = 4*(t*t+t*r+r*r) := by
  simp [normSq]; grind

theorem geometric_sum_three (t r : R) :
    t^3 + (r-t)*(t*t+t*r+r*r) = r^3 := by grind

-- Twice the counterexample: F(z,w)=(z^3,w(T+(1+i*s)r/2)).
-- Clearing the factor 2 avoids introducing a field or square roots.
theorem counterexample_norm (z w : CPair R) (s : R) (hs : s*s=3) :
    let t := normSq z
    let r := t+normSq w
    normSq (cscale 2 (cube z)) +
      normSq (cmul w ⟨2*t+r,s*r⟩) = 4*r^3 := by
  dsimp
  rw [norm_scale,norm_cube,norm_mul,scaled_factor_norm _ _ _ hs]
  grind

structure V2 (R : Type) where
  a : R
  b : R
  deriving DecidableEq
structure M2 (R : Type) where
  a : R
  b : R
  c : R
  d : R
  deriving DecidableEq

def perp (v : V2 R) : V2 R := ⟨-v.b,v.a⟩
def dot2 (u v : V2 R) : R := u.a*v.a+u.b*v.b
def outer (u v : V2 R) : M2 R := ⟨u.a*v.a,u.a*v.b,u.b*v.a,u.b*v.b⟩
def mm (A B : M2 R) : M2 R :=
  ⟨A.a*B.a+A.b*B.c,A.a*B.b+A.b*B.d,A.c*B.a+A.d*B.c,A.c*B.b+A.d*B.d⟩
def mv (A : M2 R) (v : V2 R) : V2 R := ⟨A.a*v.a+A.b*v.b,A.c*v.a+A.d*v.b⟩
def adj (A : M2 R) : M2 R := ⟨A.d,-A.b,-A.c,A.a⟩
def sm (s : R) (A : M2 R) : M2 R := ⟨s*A.a,s*A.b,s*A.c,s*A.d⟩
def det (A : M2 R) : R := A.a*A.d-A.b*A.c

def col (u v : V2 R) : V2 R := ⟨u.a^2*v.a,u.b^2*v.b⟩
def row (u v : V2 R) : V2 R := ⟨u.a*v.a^2,u.b*v.b^2⟩

-- X=[[z,w],[-bar w,bar z]]=u*v^T; at det X=0 the complex matrix of F is
-- [[z^3,w*z*bar z],[-bar w*z*bar z,bar z^3]].
def nullCubic (X : M2 R) : M2 R := ⟨X.a^3,X.b*X.a*X.d,X.c*X.a*X.d,X.d^3⟩

theorem null_cubic_rank_one (u v : V2 R) :
    nullCubic (outer u v) = outer (col u v) (row u v) := by
  cases u; cases v; simp [nullCubic,outer,col,row]; congr <;> grind

theorem adj_outer (u v : V2 R) :
    adj (outer u v) = outer (perp v) (perp u) := by
  cases u; cases v; simp [adj,outer,perp]; congr <;> grind

theorem outer_product (u v w z : V2 R) :
    mm (outer u v) (outer w z) = sm (dot2 v w) (outer u z) := by
  cases u; cases v; cases w; cases z
  simp [mm,outer,sm,dot2]; congr <;> grind

theorem middle_factor (u v w z : V2 R) (A : M2 R) :
    mm (mm (outer u v) A) (outer w z) =
      sm (dot2 v (mv A w)) (outer u z) := by
  cases u; cases v; cases w; cases z; cases A
  simp [mm,outer,sm,dot2,mv]; congr <;> grind

theorem mixed_factor_coeffs (a b c d u v : R) :
    dot2 (⟨u,v⟩ : V2 R) (mv ⟨a,b,c,d⟩ (perp ⟨u,v⟩)) =
      b*u*u+(d-a)*u*v-c*v*v := by
  simp [dot2,mv,perp]; grind

theorem other_mixed_factor_coeffs (a b c d u v : R) :
    dot2 (perp (⟨u,v⟩ : V2 R)) (mv ⟨a,b,c,d⟩ ⟨u,v⟩) =
      c*u*u+(d-a)*u*v-b*v*v := by
  simp [dot2,mv,perp]; grind

-- At a fixed first spinor, the two second-spinor choices give E11 and E22;
-- at a fixed second spinor, the same is true. No common image line exists.
theorem cone_four_witnesses :
    nullCubic (outer (⟨1,1⟩ : V2 R) ⟨1,0⟩) = ⟨1,0,0,0⟩ ∧
    nullCubic (outer (⟨1,1⟩ : V2 R) ⟨0,1⟩) = ⟨0,0,0,1⟩ ∧
    nullCubic (outer (⟨1,0⟩ : V2 R) ⟨1,1⟩) = ⟨1,0,0,0⟩ ∧
    nullCubic (outer (⟨0,1⟩ : V2 R) ⟨1,1⟩) = ⟨0,0,0,1⟩ := by
  simp [nullCubic,outer]; grind

-- Matrices with a common rank-one left factor have columns in a single line.
-- These specific two output matrices have independent nonzero columns.
theorem left_factor_no_common_line (l r s : V2 R)
    (hne : (1:R) ≠ 0)
    (h1 : outer l r = ⟨1,0,0,0⟩)
    (h2 : outer l s = ⟨0,0,0,1⟩) : False := by
  have h11 := congrArg M2.a h1
  have h21 := congrArg M2.c h1
  have h12 := congrArg M2.b h2
  have h22 := congrArg M2.d h2
  simp [outer] at h11 h21 h12 h22
  have hzero : (1:R) = 0 := by grind
  exact hne hzero

#print axioms norm_mul
#print axioms norm_scale
#print axioms norm_cube
#print axioms scaled_factor_norm
#print axioms geometric_sum_three
#print axioms counterexample_norm
#print axioms null_cubic_rank_one
#print axioms adj_outer
#print axioms outer_product
#print axioms middle_factor
#print axioms mixed_factor_coeffs
#print axioms other_mixed_factor_coeffs
#print axioms cone_four_witnesses
#print axioms left_factor_no_common_line
end QuaternionWord141
