import AUAllField31
open Lean.Grind AUAllField31

namespace AUJordanLength15

-- No separation hypothesis: preserve every power up to the chosen shift.
theorem trace_partial {R F : Type} [CommRing R] [CommRing F]
    (ell : R -> F) (hs : forall x y, ell (x-y) = ell x - ell y)
    (g : Nat -> Nat -> R) (eta : R) (m j : Nat) (hj : j <= m)
    (h : db g = fun a b => eta * da g a b)
    (ht : forall a b, ell (g a b) = 0) (a b : Nat) :
    ell (eta^j * ida g m a b) = 0 := by
  have htj : forall a b, ell (eta^j * ida g j a b) = 0 := by
    intro a b
    have hz := trace_db_zero ell hs g ht j a b
    rw [propagate_balance g eta h j] at hz
    exact hz
  have hz := trace_da_zero ell hs (fun a b => eta^j * ida g j a b) htj (m-j) a b
  rw [ida_scale, ida_add] at hz
  have he : j+(m-j)=m := by omega
  rwa [he] at hz

-- The two original kernel equations both survive partial separation.
theorem two_trace_partial {R F : Type} [CommRing R] [CommRing F]
    (ell : R -> F) (hs : forall x y, ell (x-y) = ell x - ell y)
    (g : Nat -> Nat -> R) (eta theta : R) (m j : Nat) (hj : j <= m)
    (h : db g = fun a b => eta * da g a b)
    (ht : forall a b, ell (g a b) = 0)
    (ht2 : forall a b, ell (theta * g a b) = 0) (a b : Nat) :
    ell (eta^j * ida g m a b) = 0 ∧
    ell (theta * (eta^j * ida g m a b)) = 0 := by
  constructor
  · exact trace_partial ell hs g eta m j hj h ht a b
  · apply trace_partial (fun x => ell (theta*x)) _ g eta m j hj h ht2 a b
    intro x y
    have hm : theta*(x-y)=theta*x-theta*y := by grind
    rw [hm,hs]

-- Multiplying the two sets of trace directions by 1-eta gives the
-- adjacent monomials eta^j and eta^(j+1). The degree rises by one.
theorem span_step {R : Type} [CommRing R] (eta theta : R) (j : Nat)
    (h : (1-eta)*theta = eta) :
    (1-eta)*eta^j + (1-eta)*(theta*eta^j) = eta^j ∧
    (1-eta)*(theta*eta^j) = eta^(j+1) := by
  have h1 : (1-eta)*(theta*eta^j) = ((1-eta)*theta)*eta^j := by grind
  rw [h] at h1
  constructor <;> grind

-- The normalization discrepancy is a multiple of the last nilpotent
-- level, and therefore vanishes against the radical directions.
theorem correction_annihilated {R : Type} [CommRing R]
    (v delta z w : R) (h : z = v + delta) (hw : delta*w=0) : z*w = v*w := by
  grind

theorem radical_product_zero {R : Type} [CommRing R]
    (epsilon a b : R) (m : Nat) (h : epsilon^(m+1)=0) :
    (epsilon^m*a)*(epsilon*b)=0 := by
  have he : (epsilon^m*a)*(epsilon*b)=epsilon^(m+1)*(a*b) := by grind
  rw [he,h]
  grind

-- Rank-nullity arithmetic for the restricted residue map.
theorem three_annihilators (m d k r : Nat)
    (hm : d+1 <= m) (hr : r <= d) (hd : k+r=m+2) : 3 <= k := by omega

#print axioms two_trace_partial
#print axioms span_step
#print axioms correction_annihilated
#print axioms radical_product_zero
#print axioms three_annihilators
end AUJordanLength15
