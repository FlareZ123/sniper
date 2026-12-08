import Std

/-! Ternary coefficient-space bridge for the full-degree rank sieve.
The two-dimensional common annihilator equations and exterior-product
surjectivity are proved by finite kernel reduction, not by native_decide.
This file does not claim that Lean checks the billion-triple C++ sieve. -/
namespace FullDegreeCore53
abbrev F := Fin 3
abbrev V := F × F × F

def zeroV : V := (0,0,0)
def wedge (u v : V) : V :=
  (u.1*v.2.1-u.2.1*v.1,
   u.1*v.2.2-u.2.2*v.1,
   u.2.1*v.2.2-u.2.2*v.2.1)
def incidence (u A : V) : F :=
  u.1*A.2.2 - u.2.1*A.2.1 + u.2.2*A.1

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem common_incidence (a0 a1 a2 b0 b1 b2 : F) :
    ∃ (u0 u1 u2 : F), (u0,u1,u2) ≠ zeroV ∧
      incidence (u0,u1,u2) (a0,a1,a2) = 0 ∧
      incidence (u0,u1,u2) (b0,b1,b2) = 0 := by
  decide +revert

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem incidence_wedge (u0 u1 u2 a0 a1 a2 : F) :
    (u0,u1,u2) ≠ zeroV → incidence (u0,u1,u2) (a0,a1,a2) = 0 →
    ∃ (v0 v1 v2 : F), wedge (u0,u1,u2) (v0,v1,v2) = (a0,a1,a2) := by
  decide +revert

theorem common_wedge (A B : V) :
    ∃ u v w : V, u ≠ zeroV ∧ wedge u v = A ∧ wedge u w = B := by
  obtain ⟨a0,a1,a2⟩ := A
  obtain ⟨b0,b1,b2⟩ := B
  obtain ⟨u0,u1,u2,hu,hA,hB⟩ := common_incidence a0 a1 a2 b0 b1 b2
  obtain ⟨v0,v1,v2,hv⟩ := incidence_wedge u0 u1 u2 a0 a1 a2 hu hA
  obtain ⟨w0,w1,w2,hw⟩ := incidence_wedge u0 u1 u2 b0 b1 b2 hu hB
  exact ⟨(u0,u1,u2),(v0,v1,v2),(w0,w1,w2),hu,hv,hw⟩

-- Let bad A B mean L(A)+r*L(B)=0 for the determinant map L.
-- The full rank-six filter on the two triples of determinant coefficients
-- is equivalent to the local wedge condition on all nonzero directions.
theorem rank_six_iff (bad : V → V → Prop) :
    (∀ u v w : V, u ≠ zeroV →
      (wedge u v ≠ zeroV ∨ wedge u w ≠ zeroV) →
      ¬ bad (wedge u v) (wedge u w)) ↔
    (∀ A B : V, (A ≠ zeroV ∨ B ≠ zeroV) → ¬ bad A B) := by
  constructor
  · intro h A B hNZ hBad
    obtain ⟨u,v,w,hu,hv,hw⟩ := common_wedge A B
    apply h u v w hu
    · simpa [hv,hw] using hNZ
    · simpa [hv,hw] using hBad
  · intro h u v w _ hNZ
    exact h _ _ hNZ

-- A nonzero ternary direction has a normalization by the sign ±1.
-- Explicit five coordinates, no external finite-vector-space library.
def firstOne (a b c d e : F) : Prop :=
  a=1 ∨ (a=0 ∧ b=1) ∨ (a=0 ∧ b=0 ∧ c=1) ∨
  (a=0 ∧ b=0 ∧ c=0 ∧ d=1) ∨ (a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=1)

instance (a b c d e : F) : Decidable (firstOne a b c d e) := by
  unfold firstOne
  infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem projective_normalization (a b c d e : F) :
    (a≠0 ∨ b≠0 ∨ c≠0 ∨ d≠0 ∨ e≠0) →
    ∃ t : F, t≠0 ∧ firstOne (t*a) (t*b) (t*c) (t*d) (t*e) := by
  decide +revert

#print axioms common_incidence
#print axioms incidence_wedge
#print axioms common_wedge
#print axioms rank_six_iff
#print axioms projective_normalization
end FullDegreeCore53
