import Lean

/- Integer consequences of all-triangle and saturation refinements.
   The geometric premises and the exact modular rank checker are separate. -/
namespace W5AllTriangles123

def cases (r L K : Nat) : Prop :=
  (r = 0 ∧ L = 9 ∧ K = 6) ∨ (r = 4 ∧ L = 4 ∧ K = 2) ∨
  (r = 4 ∧ L = 5 ∧ K = 4) ∨ (r = 6 ∧ L = 3 ∧ K = 0) ∨
  (r = 6 ∧ L = 3 ∧ K = 1) ∨ (r = 7 ∧ L = 2 ∧ K = 0) ∨
  (r = 7 ∧ L = 3 ∧ K = 0) ∨ (r = 8 ∧ L = 1 ∧ K = 0) ∨
  (r = 8 ∧ L = 2 ∧ K = 0) ∨ (r = 8 ∧ L = 3 ∧ K = 0) ∨
  (r = 9 ∧ L = 0 ∧ K = 0) ∨ (r = 9 ∧ L = 1 ∧ K = 0) ∨
  (r = 9 ∧ L = 2 ∧ K = 0) ∨ (r = 9 ∧ L = 3 ∧ K = 0)

-- The extra charge requires a completely low line.
set_option maxHeartbeats 0 in
theorem fullDegreeBound (r L K g W X Y Z d2 d3 d4 ell Q t : Nat)
    (hc : cases r L K)
    (hW : W = 3*X+2*Y+Z)
    (hdef : W+X = 180+d2+d3+d4+ell)
    (hQ : Q+7*X+2*Y+d4 = W+d2)
    (ht : 3*t ≤ Q)
    (hHelly : 12 ≤ 4*t+d2)
    (hTree : 4*X+9+d3 ≤ 2*Y+3*d2)
    (hRound : 8*X+2*t ≤ 108+4*d2+ell)
    (hGap : 9 ≤ d2+d3)
    (hR : 2*r+3*g ≤ d2)
    (hMid : r ≠ 0 → 2*r+2 ≤ d2)
    (hg : g ≤ K)
    (hFull : r ≠ 0 → g = 0)
    (hAll : 18+2*r ≤ Q+d2)
    (hAdd : r=0 → d3=0 → 22 ≤ d2)
    (hFour : r=4 → L=4 → d2=20 → d3=0 → 7 ≤ Q)
    (hGeom : 3*L+2*r ≤ d2+g+d3)
    (hNonpriv : 12*L+8*r ≤ 6*Q+4*(d2+g)) :
    179 ≤ W := by
  unfold cases at hc
  rcases hc with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
    obtain ⟨rfl,rfl,rfl⟩ := h <;> omega

set_option maxHeartbeats 0 in
theorem privatePointBound (r L K g d2 d3 d4 ell Q t D p e5 : Nat)
    (hc : cases r L K)
    (hD : D = 3*ell+Q+2*d2+3*d3+4*d4)
    (hp : 2*p = 1212+D+2*e5)
    (ht : 3*t ≤ Q)
    (hHelly : 12 ≤ 4*t+d2)
    (hGap : 9 ≤ d2+d3)
    (hR : 2*r+3*g ≤ d2)
    (hMid : r ≠ 0 → 2*r+2 ≤ d2)
    (hg : g ≤ K)
    (hFull : r ≠ 0 → g = 0)
    (hAll : 18+2*r ≤ Q+d2)
    (hAdd : r=0 → d3=0 → 22 ≤ d2)
    (hFour : r=4 → L=4 → d2=20 → d3=0 → 7 ≤ Q)
    (hGeom : 3*L+2*r ≤ d2+g+d3)
    (hNonpriv : 12*L+8*r ≤ 6*Q+4*(d2+g)) :
    628 ≤ p := by
  unfold cases at hc
  rcases hc with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
    obtain ⟨rfl,rfl,rfl⟩ := h <;> omega

#print axioms fullDegreeBound
#print axioms privatePointBound
end W5AllTriangles123
