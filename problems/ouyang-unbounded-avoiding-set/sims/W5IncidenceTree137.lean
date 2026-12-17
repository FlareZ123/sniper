import Lean

/- Arithmetic only. The geometric premises and exact incidence search are in the
   companion manuscript and Python checker. No claim of end-to-end formalization. -/
namespace W5IncidenceTree137

def cases (r L K : Nat) : Prop :=
  (r = 0 ∧ L = 9 ∧ K = 6) ∨ (r = 4 ∧ L = 4 ∧ K = 2) ∨
  (r = 4 ∧ L = 5 ∧ K = 4) ∨ (r = 6 ∧ L = 3 ∧ K = 0) ∨
  (r = 6 ∧ L = 3 ∧ K = 1) ∨ (r = 7 ∧ L = 2 ∧ K = 0) ∨
  (r = 7 ∧ L = 3 ∧ K = 0) ∨ (r = 8 ∧ L = 1 ∧ K = 0) ∨
  (r = 8 ∧ L = 2 ∧ K = 0) ∨ (r = 8 ∧ L = 3 ∧ K = 0) ∨
  (r = 9 ∧ L = 0 ∧ K = 0) ∨ (r = 9 ∧ L = 1 ∧ K = 0) ∨
  (r = 9 ∧ L = 2 ∧ K = 0) ∨ (r = 9 ∧ L = 3 ∧ K = 0)

-- Combine the exact tree loss, empty-triangle penalty and good interior charge.
theorem treeCharge (X Y d2 d3 a r E G H loss : Nat)
    (hLocal : 4*X+9+d3+2*E+2*G ≤ 2*Y+d2+loss)
    (hLoss : loss+2*H ≤ 2*d2+2*a)
    (hTriangle : 18 ≤ E+G+H)
    (hCost : 2*r+3*a ≤ d2) :
    12*X+135+3*d3+4*r ≤ 6*Y+11*d2 := by omega

-- Additive, no empty triangles: count all individual tetrahedral deficits.
-- `g` counts fully unshared same-palette lines, `N` the residual slots.
theorem additiveNonempty (a b g N d2 d3 : Nat)
    (ha : a ≤ 3) (hb : b ≤ 3) (hg : g=a+b)
    (hN : N+6*g=27+a*b) (hCost : 5*g+N ≤ d2+d3) :
    24 ≤ d2+d3 := by
  have h : g ≤ 3+a*b := by
    have ha' : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 := by omega
    rcases ha' with h0|h1|h2|h3 <;> subst a <;> simp_all <;> omega
  omega

-- Private-defect budget: the additive and four-low-cell exclusions are supplied
-- respectively by the analytic incidence argument and the exact Python search.
set_option maxHeartbeats 0 in
theorem privatePointBound (r L K g d2 d3 d4 ell Q t D p e5 : Nat)
    (hc : cases r L K)
    (hD : D = 3*ell+Q+2*d2+3*d3+4*d4)
    (hp : 2*p = 1212+D+2*e5)
    (_ht : 3*t ≤ Q)
    (hR : 2*r+3*g ≤ d2)
    (hMid : r ≠ 0 → 2*r+2 ≤ d2)
    (hFull : r ≠ 0 → g = 0)
    (hAll : 18+2*r+3*t ≤ Q+d2)
    (hGeom : 3*L+2*r ≤ d2+g+d3)
    (hAddD : r=0 → 49 ≤ D)
    (hFourD : r=4 → L=4 → 49 ≤ D) :
    631 ≤ p := by
  unfold cases at hc
  rcases hc with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
    obtain ⟨rfl,rfl,rfl⟩ := h <;> omega

set_option maxHeartbeats 0 in
theorem fullDegreeBound (r L K g W X Y Z d2 d3 d4 ell Q t : Nat)
    (hc : cases r L K)
    (hW : W = 3*X+2*Y+Z)
    (hdef : W+X = 180+d2+d3+d4+ell)
    (hQ : Q+7*X+2*Y+d4 = W+d2)
    (ht : 3*t ≤ Q)
    (hHelly : 12 ≤ 4*t+d2)
    (hTree : 4*X+9+d3 ≤ 2*Y+3*d2)
    (hTreeNew : 12*X+135+3*d3+4*r ≤ 6*Y+11*d2)
    (hRound : 8*X+2*t ≤ 108+4*d2+ell)
    (_hGap : 9 ≤ d2+d3)
    (hR : 2*r+3*g ≤ d2)
    (hMid : r ≠ 0 → 2*r+2 ≤ d2)
    (hg : g ≤ K)
    (hFull : r ≠ 0 → g = 0)
    (hAll : 18+2*r+3*t ≤ Q+d2)
    (hAdd : r=0 → 24 ≤ d2+d3)
    (hFour : r=4 → L=4 → d2=20 → d3=0 → 7 ≤ Q)
    (hGeom : 3*L+2*r ≤ d2+g+d3)
    (hNonpriv : 12*L+8*r ≤ 6*Q+4*(d2+g)) :
    181 ≤ W := by
  unfold cases at hc
  rcases hc with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
    obtain ⟨rfl,rfl,rfl⟩ := h <;> omega

#print axioms treeCharge
#print axioms additiveNonempty
#print axioms privatePointBound
#print axioms fullDegreeBound
end W5IncidenceTree137
