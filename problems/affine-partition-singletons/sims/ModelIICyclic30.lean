import Std

/-! Supporting algebra and counting for the cyclic two-zero model-II obstruction.
The manuscript proves the geometry, degree bounds, and field root-count argument. -/
namespace ModelIICyclic30
open Lean.Grind

def obstruction {F : Type} [Field F] (v w : F) : F :=
  (1+v*w)*v^2*(1+w)^2 + (v+w^3)*(1+v)^2*(1+v+v^2)

/-- The two conjugate coefficient equations imply a product identity. -/
theorem eliminate_pair {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (v w : F) : w*obstruction v w+v*obstruction w v = (v+w)^4*(1+v*w) := by
  unfold obstruction
  have h : (1:F)+1=0 := char2 1
  grind

/-- In a field, distinct nonzero conjugates satisfying the two equations
and avoiding the displayed small-order degeneracies cannot exist. -/
theorem coefficient_contradiction {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (v w : F) (hv : v≠0) (hw : w≠0) (hvw : v+w≠0)
    (hv1 : 1+v≠0) (hvc : 1+v+v^2≠0) (hw1 : 1+w≠0)
    (h1 : obstruction v w=0) (h2 : obstruction w v=0) : False := by
  have he := eliminate_pair char2 v w
  rw [h1,h2] at he
  have hp0 : (v+w)^4*(1+v*w)=0 := by grind
  have hp : 1+v*w=0 := by
    have hn : (v+w)^4≠0 := by grind
    grind
  have hp1 : v*w=1 := by
    have hh := char2 (1:F)
    grind
  have hz : (v+w^3)*(1+v)^2*(1+v+v^2)=0 := by
    unfold obstruction at h1
    rw [hp] at h1
    grind
  have hz1 : v+w^3=0 := by
    have hn : (1+v)^2≠0 := by grind
    grind
  have hvw3 : v=w^3 := by
    have hh := char2 (w^3)
    grind
  have hw4 : w^4=1 := by rw [hvw3] at hp1; grind
  have hw4zero : (1+w)^4=0 := by
    have hh := char2 (1:F)
    grind
  have hn : (1+w)^4≠0 := by grind
  exact hn hw4zero

/-- The paired reciprocal rational summands have sum one. -/
theorem reciprocal_pair_cleared {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (x : F) : (1+x)+(1+x)*x=(1+x)^2 := by
  have hh := char2 x
  grind

/-- The linear coefficient ratio after eliminating denominators. -/
theorem coefficient_left_identity {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (v w : F) :
    (v+w)*((1+w)*(1+v+v^2)+(v^2+w)) =
    (v+w)*(1+v)*(1+v*w) := by
  have hh := char2 (1:F)
  grind

/-- Right coefficient numerator factorization. -/
theorem coefficient_right_identity {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (v w : F) : (v+w^2)^2+v*w*(1+w)^2=(v+w)*(v+w^3) := by
  have hh := char2 (1:F)
  grind

/-- The minimum ordinary plane mass yields the exact number of missing normals
if the number with no odd line is at most m. -/
theorem capacity_saturation (N m n miss excess : Nat)
    (hmiss : miss≤m) (hcount : n+miss=N)
    (hmass : n+excess+m=N) : miss=m ∧ excess=0 := by omega

/-- An odd cycle can contribute at most (length-1)/2 selected vertices;
near-half occupancy forces a single orbit. -/
theorem one_orbit (N ell cycles occ : Nat) (hell : ell>0) (hc : cycles>0)
    (hn : N=cycles*ell) (hocc : 2*occ+1=N)
    (hind : 2*occ≤cycles*(ell-1)) : cycles=1 := by
  have he : ell-1+1=ell := by omega
  have hm : cycles*(ell-1)+cycles=cycles*ell := by
    calc
      cycles*(ell-1)+cycles = cycles*(ell-1)+cycles*1 := by simp
      _ = cycles*((ell-1)+1) := by rw [Nat.mul_add]
      _ = cycles*ell := by rw [he]
  omega

#print axioms eliminate_pair
#print axioms coefficient_contradiction
#print axioms reciprocal_pair_cleared
#print axioms coefficient_left_identity
#print axioms coefficient_right_identity
#print axioms capacity_saturation
#print axioms one_orbit
end ModelIICyclic30
