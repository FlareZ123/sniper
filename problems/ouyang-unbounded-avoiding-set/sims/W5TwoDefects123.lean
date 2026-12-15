import Lean

/- Integer consequences only. All geometric and local combinatorial premises
   are proved in the accompanying manuscript, not asserted as Lean theorems. -/
namespace W5TwoDefects123

def geometricCase (r l : Nat) : Prop :=
  (r = 0 ∧ l = 9) ∨ (r = 4 ∧ l = 4) ∨ (r = 6 ∧ l = 3) ∨
  (r = 7 ∧ l = 2) ∨ (r = 8 ∧ l = 1) ∨ (r = 9 ∧ l = 0)

theorem charge (r l d2 d3 Q g : Nat)
    (h1 : 2*r + 3*g ≤ d2)
    (h2 : 2*l + 2*r ≤ d2 + g + d3)
    (h3 : 12*l + 8*r ≤ 6*Q + 4*(d2+g)) :
    2*r ≤ d2 ∧ 8*r+6*l ≤ 4*d2+3*d3 ∧
      32*r+36*l ≤ 16*d2+18*Q := by omega

set_option maxHeartbeats 0 in
theorem fullDegreeBound (r l W X Y Z d2 d3 d4 ell Q t : Nat)
    (hc : geometricCase r l)
    (hW : W = 3*X+2*Y+Z)
    (hdef : W+X = 180+d2+d3+d4+ell)
    (hQ : Q+7*X+2*Y+d4 = W+d2)
    (_ht : 3*t ≤ Q)
    (_hHelly : 12 ≤ 4*t+d2)
    (hTree : 4*X+9+d3 ≤ 2*Y+3*d2)
    (hRound : 8*X+2*t ≤ 108+4*d2+ell)
    (hGap : 9 ≤ d2+d3)
    (hR : 2*r ≤ d2)
    (hGeom : 8*r+6*l ≤ 4*d2+3*d3)
    (hNonpriv : 32*r+36*l ≤ 16*d2+18*Q) :
    175 ≤ W := by
  unfold geometricCase at hc
  rcases hc with h|h|h|h|h|h <;> obtain ⟨rfl,rfl⟩ := h <;> omega

set_option maxHeartbeats 0 in
theorem privatePointBound (r l d2 d3 d4 ell Q t D p e5 : Nat)
    (hc : geometricCase r l)
    (hD : D = 3*ell+Q+2*d2+3*d3+4*d4)
    (hp : 2*p = 1212+D+2*e5)
    (_ht : 3*t ≤ Q)
    (_hHelly : 12 ≤ 4*t+d2)
    (_hGap : 9 ≤ d2+d3)
    (hR : 2*r ≤ d2)
    (hGeom : 8*r+6*l ≤ 4*d2+3*d3)
    (hNonpriv : 32*r+36*l ≤ 16*d2+18*Q) :
    622 ≤ p := by
  unfold geometricCase at hc
  rcases hc with h|h|h|h|h|h <;> obtain ⟨rfl,rfl⟩ := h <;> omega

theorem zeroGapBound (h r3 qT sSum qSum Q Y Z p n e6 e5 : Nat)
    (hh : 3 ≤ h)
    (hr3 : 12 ≤ r3)
    (hqT : 6 ≤ qT)
    (hs : 18*h ≤ sSum+14)
    (hq : 18*qT ≤ qSum)
    (hQ : Q+27 = qSum+3*sSum)
    (hY : 18*r3+18 ≤ Y+36)
    (hZ : Q ≤ Z)
    (hp : p = 336+3*Y+2*Z+e5)
    (he : e6+p = 203+n+2*Y+Z) :
    1332 ≤ p ∧ 800+n ≤ e6+p := by omega

#print axioms charge
#print axioms fullDegreeBound
#print axioms privatePointBound
#print axioms zeroGapBound
end W5TwoDefects123
