import Std
open Lean.Grind
namespace AUCubicQuotient89

variable {F K : Type} [Field F] [Field K]

-- The literal two-vector kernel equations, in the coordinates K + F.
def pairBad (f R Q : K → K) (tr g : K → F) (r : K) (d : F)
    (u z a b : K) : Prop :=
  u ≠ 0 ∧ f u + a*u = 0 ∧ f z + a*z + b = 0 ∧
  g u + tr (a*R u + b*Q u) = 0 ∧
  g z + d + tr (a*(R z+r) + b*Q z) = 0

def slope (f : K → K) (u : K) : K := -(f u)/u
def offset (f : K → K) (a z : K) : K := -(f z+a*z)

theorem pair_parameter_elimination (f R Q : K → K) (tr g : K → F)
    (r : K) (d : F) (u z : K) (hu : u ≠ 0) :
    (∃ a b, pairBad f R Q tr g r d u z a b) ↔
    pairBad f R Q tr g r d u z (slope f u) (offset f (slope f u) z) := by
  constructor
  · rintro ⟨a,b,h⟩
    have ha : a = slope f u := by unfold pairBad at h; unfold slope; grind
    have hb : b = offset f (slope f u) z := by unfold pairBad at h; unfold offset; grind
    simpa [ha,hb] using h
  · intro h; exact ⟨_,_,h⟩

-- A mask contains precisely the values c for which every z satisfying the
-- first row condition fails the second. Its definition does not assume the
-- implementation's bit arithmetic or the norm test for scatteredness.
def allowed (f Q : K → K) (tr ell : K → F) (u a : K) (c : F) : Prop :=
  ∀ z, ell u + tr (offset f a z * Q u) = 0 →
       ell z + tr (offset f a z * Q z) + c ≠ 0

theorem mask_equivalence (f R Q : K → K) (tr g : K → F)
    (tradd : ∀ x y, tr (x+y)=tr x+tr y)
    (r : K) (d : F) (u : K) (hu : u ≠ 0) :
    (¬ ∃ z a b, pairBad f R Q tr g r d u z a b) ↔
    allowed f Q tr (fun x => g x + tr (slope f u * R x)) u
      (slope f u) (d + tr (slope f u * r)) := by
  let a := slope f u
  have hfirst : f u+a*u=0 := by unfold a slope; grind
  constructor
  · intro hn z hz he
    apply hn
    let b := offset f a z
    refine ⟨z,a,b,hu,hfirst,?_,?_,?_⟩
    · unfold b offset; grind
    · rw [tradd]; dsimp [a,b] at *; grind
    · have hh : a*(R z+r)+b*Q z=a*R z+a*r+b*Q z := by grind
      rw [hh,tradd,tradd]; dsimp [a,b] at *; grind
  · intro hm h
    rcases h with ⟨z,b,c,h⟩
    have hh := (pair_parameter_elimination f R Q tr g r d u z hu).mp ⟨b,c,h⟩
    unfold pairBad at hh
    rcases hh with ⟨_,_,_,h1,h2⟩
    have hh1 : (g u+tr (a*R u))+tr (offset f a z*Q u)=0 := by
      rw [tradd] at h1; dsimp [a] at *; grind
    have hh2 : (g z+tr (a*R z))+tr (offset f a z*Q z)+(d+tr (a*r))=0 := by
      have hh : slope f u*(R z+r)+offset f (slope f u) z*Q z=
          slope f u*R z+slope f u*r+offset f (slope f u) z*Q z := by grind
      rw [hh,tradd,tradd] at h2; dsimp [a] at *; grind
    exact hm z hh1 hh2

-- Shear u -> u+c*v; b -> b+a*c; subtract trace(Q(c)*first output).
-- These are identities in K before applying the trace.
theorem shear_lower_row (a b c u v ru rc qu qc r : K) :
    a*(ru+v*rc+r*v)+(b-a*c)*(qu+v*qc)-qc*(a*u+b*v) =
    a*((ru-c*qu-qc*u)+(r+rc-c*qc)*v)+b*qu := by grind

theorem shear_avoids_same_eigenvalues (R Q : K → K)
    (r c z : K) (hr : R (z+c)=R z+R c) (hq : Q (z+c)=Q z+Q c) :
    (r+R c-c*Q c)+(R z-c*Q z-Q c*z)-z*Q z =
    r+R (z+c)-(z+c)*Q (z+c) := by rw [hr,hq]; grind

theorem nonzero_shear_kernel_forces_scalar (Q : K → K) (c : K)
    (hc : c ≠ 0) (h : ∀ x, c*Q x+Q c*x=0) :
    ∀ x, Q x = (-(Q c)/c)*x := by
  intro x; have hh := h x; grind

theorem rescale_local_condition (R Q : K → K) (r z lam mu : K)
    (hl : lam ≠ 0) (hm : mu ≠ 0) :
    r/(mu*lam)+R (lam*z)/(mu*lam)-z*(Q (lam*z)/mu) =
      (r+R (lam*z)-(lam*z)*Q (lam*z))/(mu*lam) := by grind

-- Logical bit-mask intersection specification: filtering on a nonempty mask
-- is a necessary condition, and the final intersections recover exactly the
-- candidates satisfying all per-line constraints.
theorem nonempty_mask_filter {U E R D : Type} (ok : U → E → R → D → Prop)
    (e : E) (r : R) (d : D) (h : ∀ u, ok u e r d) :
    ∀ u, ∃ r' d', ok u e r' d' := fun u => ⟨r,d,h u⟩

theorem intersect_exact {U E R D : Type} (ok : U → E → R → D → Prop)
    (good : R → Prop) :
    (∃ e r d, good r ∧ ∀ u, ok u e r d) ↔
    ∃ e, (∀ u, ∃ r' d', ok u e r' d') ∧
      ∃ d r, good r ∧ ∀ u, ok u e r d := by
  constructor
  · rintro ⟨e,r,d,hg,h⟩
    exact ⟨e,nonempty_mask_filter ok e r d h,d,r,hg,h⟩
  · rintro ⟨e,_,d,r,hg,h⟩; exact ⟨e,r,d,hg,h⟩

#print axioms pair_parameter_elimination
#print axioms mask_equivalence
#print axioms shear_lower_row
#print axioms shear_avoids_same_eigenvalues
#print axioms nonzero_shear_kernel_forces_scalar
#print axioms rescale_local_condition
#print axioms intersect_exact
end AUCubicQuotient89
