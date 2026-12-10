import Std
open Lean.Grind

namespace QuadraticPathAtInfinity19

-- All ring identities are in the abstract field/ring, not one finite test field.
def Q {K : Type} [CommRing K] (b x y : K) : K := x*x + b*x*y + y*y

theorem quadraticExpansion {K : Type} [CommRing K] (b x y dx dy : K) :
    Q b (x+dx) (y+dy) = Q b x y +
      ((2*x+b*y)*dx + (2*y+b*x)*dy) + Q b dx dy := by
  simp [Q]
  grind

theorem homogeneous {K : Type} [CommRing K] (b t x y : K) :
    Q b (t*x) (t*y) = t*t*Q b x y := by
  simp [Q]
  grind

theorem backtrackLinearPart {K : Type} [CommRing K] (b s u v : K) :
    Q b u (s+v) = s*s + (b*s*u + 2*s*v) + Q b u v ∧
    Q b (s+v) u = s*s + (2*s*v + b*s*u) + Q b v u := by
  simp [Q]
  grind

-- The vector-space closure used by the reciprocal spanning hypothesis.
-- F names the base-field scalars; S names the generators in the extension.
inductive Span {K : Type} [Field K] (F S : K → Prop) : K → Prop where
  | zero : Span F S 0
  | gen {x : K} : S x → Span F S x
  | add {x y : K} : Span F S x → Span F S y → Span F S (x+y)
  | smul {a x : K} : F a → Span F S x → Span F S (a*x)

def LinearClosed {K : Type} [Field K] (F U : K → Prop) : Prop :=
    U 0 ∧ (∀ x y, U x → U y → U (x+y)) ∧
      (∀ a x, F a → U x → U (a*x))

theorem mul_span {K : Type} [Field K] (F S U : K → Prop)
    (hU : LinearClosed F U) (w : K)
    (hgen : ∀ x, S x → U (w*x)) {x : K} (hx : Span F S x) : U (w*x) := by
  induction hx with
  | zero =>
    have he : w * 0 = 0 := by grind
    rw [he]
    exact hU.1
  | gen hs => exact hgen _ hs
  | @add a b _ _ h1 h2 =>
    have he : w*(a+b) = w*a + w*b := by grind
    rw [he]
    exact hU.2.1 _ _ h1 h2
  | @smul a x ha _ ih =>
    have he : w*(a*x)=a*(w*x) := by grind
    rw [he]
    exact hU.2.2 _ _ ha ih

-- A proper subspace cannot contain every nonzero scalar multiple of a
-- spanning generator set.  This is the exact span-to-transversality step.
theorem spanning_transversality {K : Type} [Field K] (F S U : K → Prop)
    (hU : LinearClosed F U) (hproper : ∃ z, ¬ U z)
    (hspan : ∀ z, Span F S z) (w : K)
    (hw : ∀ x, S x → U (w*x)) : w = 0 := by
  by_cases hn : w = 0
  · exact hn
  · obtain ⟨z,hz⟩ := hproper
    have h := mul_span F S U hU w hw (hspan (w⁻¹*z))
    have he : w*(w⁻¹*z)=z := by grind
    rw [he] at h
    exact False.elim (hz h)

-- Multiplier recurrence from the linearized edge equations at
-- (0,s_0,0,s_1,...,0,s_(k-1),0).
theorem backtrack_constant {K : Type} [Field K] (k : Nat)
    (b : K) (s u v : Nat → K) (h2 : (2 : K) ≠ 0) (hb : b ≠ 0)
    (hs : ∀ i, i < k → s i ≠ 0)
    (hodd : ∀ i, i < k → 2*s i*(u i+v i)=0)
    (heven : ∀ i, i+1 < k → b*(s i*v i+s (i+1)*u (i+1))=0) :
    ∀ i, i < k → s i*u i = s 0*u 0 := by
  intro i hi
  induction i with
  | zero => rfl
  | succ i ih =>
    have hi0 : i < k := by omega
    have h0 := hodd i hi0
    have h1 := heven i hi
    have hsi := hs i hi0
    have hc := ih hi0
    grind

theorem backtrack_zero {K : Type} [Field K] (F U : K → Prop)
    (hU : LinearClosed F U) (hproper : ∃ z, ¬ U z)
    (k : Nat) (b : K) (s u v : Nat → K)
    (hspan : ∀ z, Span F (fun a => ∃ i, i < k ∧ a=(s i)⁻¹) z)
    (h2 : (2 : K) ≠ 0) (hb : b ≠ 0)
    (hs : ∀ i, i < k → s i ≠ 0)
    (hu : ∀ i, i < k → U (u i))
    (hodd : ∀ i, i < k → 2*s i*(u i+v i)=0)
    (heven : ∀ i, i+1 < k → b*(s i*v i+s (i+1)*u (i+1))=0) :
    ∀ i, i < k → u i = 0 ∧ v i = 0 := by
  let w := s 0*u 0
  have hconstant := backtrack_constant k b s u v h2 hb hs hodd heven
  have hw : w = 0 := by
    apply spanning_transversality F _ U hU hproper hspan w
    intro a ha
    obtain ⟨i,hi,ha⟩ := ha
    have hsi := hs i hi
    have hci : s i*u i = w := hconstant i hi
    have h : w*a = u i := by rw [ha, ← hci]; grind
    rw [h]
    exact hu i hi
  intro i hi
  have hci : s i*u i = w := hconstant i hi
  have hsi := hs i hi
  have hoi := hodd i hi
  grind

-- The dimension calculation for a 2n-edge path and d-dimensional V.
theorem path_dimension (n d : Nat) (hn : 0 < n) (hd : 1 ≤ d) (h : d ≤ n) :
    (2*n-1)*n = 2*n*(n-d) + n*(2*d-1) ∧ 0 < n*(2*d-1) := by
  constructor
  · have h1 : 0 < 2*n := by omega
    have h2 : 0 < 2*d := by omega
    have h3 := Nat.sub_add_cancel h
    have h4 : (2*n-1)+1 = 2*n := by omega
    have h5 : (2*d-1)+1 = 2*d := by omega
    grind
  · exact Nat.mul_pos hn (by omega)

#print axioms quadraticExpansion
#print axioms homogeneous
#print axioms backtrackLinearPart
#print axioms mul_span
#print axioms spanning_transversality
#print axioms backtrack_constant
#print axioms backtrack_zero
#print axioms path_dimension
end QuadraticPathAtInfinity19
