import Lean

/-! Supporting ring identities for the quadratic norm-map factorization and
primitive quintic tangent-field orbit classification. Multivariate UFD,
linear syzygy, rank-cone divisibility and orbit separation are proved in prose. -/
namespace QuinticTangent141
open Lean.Grind
variable {R : Type} [CommRing R]

structure V3 (R : Type) where
  x : R
  y : R
  z : R
  deriving DecidableEq

def dot (a b : V3 R) : R := a.x*b.x+a.y*b.y+a.z*b.z
def sq (a : V3 R) : R := dot a a
def add (a b : V3 R) : V3 R := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
def sub (a b : V3 R) : V3 R := ⟨a.x-b.x,a.y-b.y,a.z-b.z⟩
def scale (s : R) (a : V3 R) : V3 R := ⟨s*a.x,s*a.y,s*a.z⟩
def cross (a b : V3 R) : V3 R :=
  ⟨a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x⟩

-- Coefficient matching of the squared norm of t²+2t W + (S+C).
theorem quadratic_norm_expand (t S : R) (W C : V3 R) :
    (t*t+S)^2 + sq (add (scale (2*t) W) C) =
      t^4 + 2*t*t*(S+2*sq W) + 4*t*dot W C + S^2+sq C := by
  cases W; cases C; simp [sq,dot,add,scale]; grind

theorem cross_norm (a b : V3 R) : sq (cross a b) = sq a * sq b - dot a b ^ 2 := by
  cases a; cases b; simp [sq,dot,cross]; grind

theorem cross_perp (a b : V3 R) : dot a (cross a b) = 0 := by
  cases a; cases b; simp [dot,cross]; grind

theorem cross_change_scalar (a b : V3 R) (s : R) :
    cross a (sub b (scale s a)) = cross a b := by
  cases a; cases b; simp [cross,sub,scale]; congr <;> grind

-- The scalar part and vector part of the normalized two-factor quaternion product.
theorem factor_scalar (t : R) (W K : V3 R) :
    t*t-dot (add W K) (sub W K) = t*t+sq K-sq W := by
  cases W; cases K; simp [dot,add,sub,sq]; grind

theorem factor_vector (t : R) (W K : V3 R) :
    add (scale t (add (add W K) (sub W K))) (cross (add W K) (sub W K)) =
      sub (scale (2*t) W) (scale 2 (cross W K)) := by
  cases W; cases K; simp [add,sub,scale,cross]; congr <;> grind

theorem factor_isometries (W K : V3 R) (r : R)
    (horth : dot W K = 0) (hnorm : sq W + sq K = r) :
    sq (add W K) = r ∧ sq (sub W K) = r := by
  cases W; cases K; simp [dot,sq,add,sub] at *; constructor <;> grind

-- Rank two: use twice K to keep these identities division-free.
def planeK2 (a b L c : R) : V3 R := ⟨c*b,-c*a,-L⟩
def planeC (a b L c : R) : V3 R := ⟨b*L,-a*L,c*(a*a+b*b)⟩
theorem plane_factor (a b L c : R) :
    dot (⟨a,b,0⟩ : V3 R) (planeK2 a b L c) = 0 ∧
    scale (-1) (cross ⟨a,b,0⟩ (planeK2 a b L c)) = planeC a b L c ∧
    sq (planeK2 a b L c) = L*L+c*c*(a*a+b*b) := by
  simp [dot,scale,cross,planeK2,planeC,sq]
  constructor
  · grind
  · constructor
    · congr <;> grind
    · grind

-- Rank one after the common scalar coordinate is extracted.
theorem line_factor (a L M : R) :
    dot (⟨a,0,0⟩ : V3 R) ⟨0,-M,L⟩ = 0 ∧
    scale (-1) (cross ⟨a,0,0⟩ ⟨0,-M,L⟩) = (⟨0,a*L,a*M⟩ : V3 R) ∧
    sq (⟨0,-M,L⟩ : V3 R) = L*L+M*M := by
  simp [dot,scale,cross,sq]; grind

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
def sm (s : R) (A : M2 R) : M2 R := ⟨s*A.a,s*A.b,s*A.c,s*A.d⟩
def adj (A : M2 R) : M2 R := ⟨A.d,-A.b,-A.c,A.a⟩
def mm (A B : M2 R) : M2 R :=
  ⟨A.a*B.a+A.b*B.c,A.a*B.b+A.b*B.d,A.c*B.a+A.d*B.c,A.c*B.b+A.d*B.d⟩
def mv (A : M2 R) (v : V2 R) : V2 R := ⟨A.a*v.a+A.b*v.b,A.c*v.a+A.d*v.b⟩

theorem adj_outer (u v : V2 R) (s : R) :
    adj (sm s (outer u v)) = sm s (outer (perp v) (perp u)) := by
  cases u; cases v; simp [adj,sm,outer,perp]; congr <;> grind

theorem outer_product (u v w z : V2 R) :
    mm (outer u v) (outer w z) = sm (dot2 v w) (outer u z) := by
  cases u; cases v; cases w; cases z
  simp [mm,outer,sm,dot2]; congr <;> grind

-- On the determinant cone U=s L r^T, Q=U I adj(U) has image L.
theorem rank_one_hopf (s : R) (L r : V2 R) (I : M2 R) :
    mm (mm (sm s (outer L r)) I) (adj (sm s (outer L r))) =
      sm (s*s*dot2 r (mv I (perp r))) (outer L (perp L)) := by
  cases L; cases r; cases I; simp [mm,sm,outer,adj,dot2,mv,perp]
  congr <;> grind

-- Exact factor of adj(X) Q X; the two determinants differ only by a sign.
theorem cone_chirality (s : R) (L u v : V2 R) :
    mm (mm (adj (outer u v)) (sm s (outer L (perp L)))) (outer u v) =
      sm (s*dot2 (perp u) L*dot2 (perp L) u) (outer (perp v) v) := by
  cases L; cases u; cases v; simp [mm,sm,adj,outer,dot2,perp]
  congr <;> grind

theorem opposite_determinants (u L : V2 R) :
    dot2 (perp u) L = -dot2 (perp L) u := by
  cases u; cases L; simp [dot2,perp]; grind

-- The quadratic determining whether a fixed linear map preserves every line.
theorem line_preservation_coeffs (a b c d u v : R) :
    dot2 (perp (⟨u,v⟩ : V2 R)) (mv ⟨a,b,c,d⟩ ⟨u,v⟩) =
      c*u*u+(d-a)*u*v-b*v*v := by
  simp [dot2,perp,mv]; grind

#print axioms quadratic_norm_expand
#print axioms cross_norm
#print axioms cross_perp
#print axioms cross_change_scalar
#print axioms factor_scalar
#print axioms factor_vector
#print axioms factor_isometries
#print axioms plane_factor
#print axioms line_factor
#print axioms adj_outer
#print axioms outer_product
#print axioms rank_one_hopf
#print axioms cone_chirality
#print axioms opposite_determinants
#print axioms line_preservation_coeffs
end QuinticTangent141
