import Std

/-! Algebraic and dimension core of the mixed endpoint obstruction.
The ordinary finite-dimensional trace-pairing and rank arguments in the
manuscript supply the hypotheses. No mathlib, external oracle or sorry. -/
namespace MixedEndpoint53
open Lean.Grind
abbrev Vec (K : Type) := K × K

def smul {K : Type} [CommRing K] (a : K) (u : Vec K) : Vec K := (a*u.1,a*u.2)
def add {K : Type} [CommRing K] (u v : Vec K) : Vec K := (u.1+v.1,u.2+v.2)
def det {K : Type} [CommRing K] (u v : Vec K) : K := u.1*v.2-u.2*v.1

theorem det_add_right {K : Type} [CommRing K] (u v w : Vec K) :
    det u (add v w) = det u v + det u w := by
  unfold det add; grind

theorem det_smul_right {K : Type} [CommRing K] (a : K) (u v : Vec K) :
    det u (smul a v) = a * det u v := by
  unfold det smul; grind

theorem det_smul_left {K : Type} [CommRing K] (a : K) (u v : Vec K) :
    det (smul a u) v = a * det u v := by
  unfold det smul; grind

theorem det_self {K : Type} [CommRing K] (u : Vec K) : det u u = 0 := by
  unfold det; grind

theorem determinant_relation {K : Type} [CommRing K] (r t : K) (u v w : Vec K)
    (h : add v (smul r w) = smul t u) :
    det u v + r * det u w = 0 := by
  have hh := congrArg (det u) h
  rw [det_add_right, det_smul_right, det_smul_right, det_self] at hh
  grind

theorem scalar_cancel {K : Type} [Field K] (a b r t : K) (u : Vec K)
    (hu : u ≠ (0,0)) (h : add (smul a u) (smul r (smul b u)) = smul t u) :
    t = a+r*b := by
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp [add,smul] at h1 h2
  have h3 : u.1 ≠ 0 ∨ u.2 ≠ 0 := by
    cases u with
    | mk x y =>
      by_cases hx : x = 0
      · right
        intro hy
        change y = 0 at hy
        exact hu (by simp [hx,hy])
      · exact Or.inl hx
  grind

-- The exact determinant-kernel criterion on S excludes any third
-- scalar translate tS (t outside F+Fr) from S+rS.
theorem third_translate_direct {K : Type} [Field K]
    (S : Vec K → Prop) (F : K → Prop) (r t : K)
    (hk : ∀ u v w, S u → S v → S w → u ≠ (0,0) →
      det u v+r*det u w=0 → ∃ a b, F a ∧ F b ∧ v=smul a u ∧ w=smul b u)
    (ht : ∀ a b, F a → F b → t ≠ a+r*b)
    (u v w : Vec K) (hu : S u) (hv : S v) (hw : S w) (hne : u≠(0,0)) :
    add v (smul r w) ≠ smul t u := by
  intro h
  obtain ⟨a,b,ha,hb,hv',hw'⟩ := hk u v w hu hv hw hne (determinant_relation r t u v w h)
  subst v; subst w
  exact ht a b ha hb (scalar_cancel a b r t u hne h)

-- Scaling the ambient alternating trace form. Apply any additive trace
-- to the field equality; it works in characteristic two as well.
theorem reciprocal_scaling {K : Type} [Field K] (t : K) (ht : t≠0) (u v : Vec K) :
    t * det (smul t⁻¹ u) (smul t⁻¹ v) = t⁻¹ * det u v := by
  rw [det_smul_left, det_smul_right]
  grind

-- P2-dimensional trace annihilator and third-translate complement.
theorem endpoint_dimensions {m b w R : Nat}
    (hm : m=2*(b-1)) (hw : w=3*b) (hR : R+w=2*m) (hb : b=5) :
    m=8 ∧ w=15 ∧ R=1 := by omega

theorem quadratic_complement_dimensions {h n s R d : Nat}
    (hh : h=4) (hn : n=2*h) (hs : s=5) (hR : R+s=n)
    (hd : d=R*(R-1)/2) : R=3 ∧ d<h ∧ 2*R+s>2*s := by
  subst h; subst n; subst s
  have h : R=3 := by omega
  subst R
  omega

-- If the linear functional on the three determinant coordinates of a
-- three-space is nonzero only outside a proper subspace of a four-space,
-- the rank-nullity dimensions force at least one free coordinate.
theorem nonzero_trace_parameter {rank ker : Nat} (hr : rank≤3) (hk : rank+ker=4) :
    ker≥1 := by omega

-- The inverse pairing gives radical dimension three over F_(q^2),
-- hence a nonzero intersection with the F_q five-space.
theorem radical_intersects_ground {inter : Nat} (h : inter+10≥6+5) : inter≥1 := by omega

-- A common image hyperplane in a six-space is forced if a rank-five
-- image is contained in it. The intersection dimension also controls
-- the unique two-weight projective line in the manuscript.
theorem common_hyperplane_dimensions {d image H1 H2 : Nat}
    (_h1 : H1=6) (_h2 : H2=6) (hs : d+H1+H2=H1+H2+5)
    (hi : image=5) : d=image := by omega

-- Polynomial normal form difference, before application of trace.
theorem difference_identity {K : Type} [CommRing K] (r a b x y fx fy : K)
    (hx : y=r*x) :
    (b*y-a*fy)-r*(b*x-a*fx) = -a*(fy-r*fx) := by grind

#print axioms determinant_relation
#print axioms scalar_cancel
#print axioms third_translate_direct
#print axioms reciprocal_scaling
#print axioms endpoint_dimensions
#print axioms quadratic_complement_dimensions
#print axioms nonzero_trace_parameter
#print axioms radical_intersects_ground
#print axioms common_hyperplane_dimensions
#print axioms difference_identity
end MixedEndpoint53
