import Lean

/- Arithmetic consequences of the strict-interior point count.
   Geometric premises are proved analytically in the A137 manuscript. -/
namespace W5ChainRefinement50

def cases (r L K : Nat) : Prop :=
  (r = 0 ∧ L = 9 ∧ K = 6) ∨ (r = 4 ∧ L = 4 ∧ K = 2) ∨
  (r = 4 ∧ L = 5 ∧ K = 4) ∨ (r = 6 ∧ L = 3 ∧ K = 0) ∨
  (r = 6 ∧ L = 3 ∧ K = 1) ∨ (r = 7 ∧ L = 2 ∧ K = 0) ∨
  (r = 7 ∧ L = 3 ∧ K = 0) ∨ (r = 8 ∧ L = 1 ∧ K = 0) ∨
  (r = 8 ∧ L = 2 ∧ K = 0) ∨ (r = 8 ∧ L = 3 ∧ K = 0) ∨
  (r = 9 ∧ L = 0 ∧ K = 0) ∨ (r = 9 ∧ L = 1 ∧ K = 0) ∨
  (r = 9 ∧ L = 2 ∧ K = 0) ∨ (r = 9 ∧ L = 3 ∧ K = 0)

theorem strictInteriorDominatesExcess (s u v w q : Nat)
    (hs : 1 <= s) (hq : 2*q = s*(s+1)) :
    1+u+v+w <= q+s*(u+v+w)+u*v+u*w+v*w := by
  have hprod : 1*2 <= s*(s+1) := Nat.mul_le_mul hs (by omega)
  have hq1 : 1 <= q := by omega
  have hsum : u+v+w <= s*(u+v+w) := by
    calc
      u+v+w = 1*(u+v+w) := by omega
      _ <= s*(u+v+w) := Nat.mul_le_mul_right (u+v+w) hs
  omega

theorem refinedTreeCharge (X Y d2 d3 a r E G H loss S : Nat)
    (hLocal : 4*X+9+d3+2*E+2*G+2*S <= 2*Y+d2+loss)
    (hLoss : loss+2*H <= 2*d2+2*a)
    (hTriangle : 18+S <= E+G+H)
    (hCost : 2*r+3*a <= d2) :
    12*X+135+3*d3+4*r+2*S <= 6*Y+11*d2 := by omega

theorem refinedAllTriangleCharge (r d2 G S t Q : Nat)
    (hGood : 18+2*r <= d2+G)
    (hPoints : G+S+3*t <= Q) :
    18+2*r+S+3*t <= Q+d2 := by omega

set_option maxHeartbeats 0 in
theorem strictWeightBound12 (r L K g W X Y Z d2 d3 d4 ell Q t S : Nat)
    (hc : cases r L K)
    (hW : W = 3*X+2*Y+Z)
    (hdef : W+X = 180+d2+d3+d4+ell)
    (hQ : Q+7*X+2*Y+d4 = W+d2)
    (_ht : 3*t <= Q)
    (hHelly : 12 <= 4*t+d2)
    (hTree : 4*X+9+d3 <= 2*Y+3*d2)
    (hTreeNew : 12*X+135+3*d3+4*r+2*S <= 6*Y+11*d2)
    (hRound : 8*X+2*t <= 108+4*d2+ell)
    (hR : 2*r+3*g <= d2)
    (hMid : r != 0 -> 2*r+2 <= d2)
    (hg : g <= K)
    (hFull : r != 0 -> g = 0)
    (hAll : 18+2*r+3*t+S <= Q+d2)
    (hAdd : r=0 -> 24 <= d2+d3)
    (hFour : r=4 -> L=4 -> d2=20 -> d3=0 -> 7 <= Q)
    (hGeom : 3*L+2*r <= d2+g+d3)
    (hNonpriv : 12*L+8*r <= 6*Q+4*(d2+g))
    (hS : 12 <= S) :
    182 <= W := by
  unfold cases at hc
  rcases hc with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
    obtain ⟨rfl,rfl,rfl⟩ := h <;> omega

set_option maxHeartbeats 0 in
theorem strictPBound12 (r L K g W X Y Z d2 d3 d4 ell Q t S D p e5 : Nat)
    (hc : cases r L K)
    (hW : W = 3*X+2*Y+Z)
    (hdef : W+X = 180+d2+d3+d4+ell)
    (hQ : Q+7*X+2*Y+d4 = W+d2)
    (hD : D = 3*ell+Q+2*d2+3*d3+4*d4)
    (hp : 2*p = 1212+D+2*e5)
    (hHelly : 12 <= 4*t+d2)
    (hTreeNew : 12*X+135+3*d3+4*r+2*S <= 6*Y+11*d2)
    (hR : 2*r+3*g <= d2)
    (hMid : r != 0 -> 2*r+2 <= d2)
    (hg : g <= K)
    (hFull : r != 0 -> g = 0)
    (hAll : 18+2*r+3*t+S <= Q+d2)
    (hAdd : r=0 -> 24 <= d2+d3)
    (hFour : r=4 -> L=4 -> d2=20 -> d3=0 -> 7 <= Q)
    (hGeom : 3*L+2*r <= d2+g+d3)
    (hNonpriv : 12*L+8*r <= 6*Q+4*(d2+g))
    (hS : 12 <= S) :
    632 <= p := by
  unfold cases at hc
  rcases hc with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
    obtain ⟨rfl,rfl,rfl⟩ := h <;> omega

set_option maxHeartbeats 0 in
theorem strictWeightPositiveBonus (r L K g W X Y Z d2 d3 d4 ell Q t S : Nat)
    (hc : cases r L K)
    (hW : W = 3*X+2*Y+Z)
    (hdef : W+X = 180+d2+d3+d4+ell)
    (hQ : Q+7*X+2*Y+d4 = W+d2)
    (_ht : 3*t <= Q)
    (hHelly : 12 <= 4*t+d2)
    (hTree : 4*X+9+d3 <= 2*Y+3*d2)
    (hTreeNew : 12*X+135+3*d3+4*r+2*S <= 6*Y+11*d2)
    (hRound : 8*X+2*t <= 108+4*d2+ell)
    (hR : 2*r+3*g <= d2)
    (hMid : r != 0 -> 2*r+2 <= d2)
    (hg : g <= K)
    (hFull : r != 0 -> g = 0)
    (hAll : 18+2*r+3*t+S <= Q+d2)
    (hAdd : r=0 -> 24 <= d2+d3)
    (hFour : r=4 -> L=4 -> d2=20 -> d3=0 -> 7 <= Q)
    (hGeom : 3*L+2*r <= d2+g+d3)
    (hNonpriv : 12*L+8*r <= 6*Q+4*(d2+g))
    (hWlower : 181 <= W) (hSpos : 1 <= S) :
    182 <= W := by
  by_cases hS12 : 12 <= S
  · exact strictWeightBound12 r L K g W X Y Z d2 d3 d4 ell Q t S hc hW hdef hQ _ht hHelly hTree hTreeNew hRound hR hMid hg hFull hAll hAdd hFour hGeom hNonpriv hS12
  · unfold cases at hc
    rcases hc with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
      obtain ⟨rfl,rfl,rfl⟩ := h <;> omega

set_option maxHeartbeats 0 in
theorem strictPPositiveBonus (r L K g W X Y Z d2 d3 d4 ell Q t S D p e5 : Nat)
    (hc : cases r L K)
    (hW : W = 3*X+2*Y+Z)
    (hdef : W+X = 180+d2+d3+d4+ell)
    (hQ : Q+7*X+2*Y+d4 = W+d2)
    (hD : D = 3*ell+Q+2*d2+3*d3+4*d4)
    (hp : 2*p = 1212+D+2*e5)
    (hHelly : 12 <= 4*t+d2)
    (hTreeNew : 12*X+135+3*d3+4*r+2*S <= 6*Y+11*d2)
    (hR : 2*r+3*g <= d2)
    (hMid : r != 0 -> 2*r+2 <= d2)
    (hg : g <= K)
    (hFull : r != 0 -> g = 0)
    (hAll : 18+2*r+3*t+S <= Q+d2)
    (hAdd : r=0 -> 24 <= d2+d3)
    (hFour : r=4 -> L=4 -> d2=20 -> d3=0 -> 7 <= Q)
    (hGeom : 3*L+2*r <= d2+g+d3)
    (hNonpriv : 12*L+8*r <= 6*Q+4*(d2+g))
    (hplower : 631 <= p) (hSpos : 1 <= S) :
    632 <= p := by
  by_cases hS12 : 12 <= S
  · exact strictPBound12 r L K g W X Y Z d2 d3 d4 ell Q t S D p e5 hc hW hdef hQ hD hp hHelly hTreeNew hR hMid hg hFull hAll hAdd hFour hGeom hNonpriv hS12
  · unfold cases at hc
    rcases hc with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
      obtain ⟨rfl,rfl,rfl⟩ := h <;> omega

#print axioms strictWeightPositiveBonus
#print axioms strictPPositiveBonus

#print axioms strictWeightBound12
#print axioms strictPBound12

#print axioms strictInteriorDominatesExcess
#print axioms refinedTreeCharge
#print axioms refinedAllTriangleCharge
end W5ChainRefinement50
