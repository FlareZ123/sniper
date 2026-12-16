import Lean

namespace CentralStabilizers71

-- Integer exponent identities and the combinatorial root-line reduction.
-- The Gaussian and exterior-form incidence arguments are in the manuscript.

def loss (b a d j c i : Int) : Int :=
  (b-j)*(d-j)+c*(a-d+j)+i*(b-j-2+i)

def singleLoss (b a d j : Int) : Int :=
  (b-j)*(d-j)+(j-1)*(a-d+j)+(b-j)

theorem pairGap0 (b a d j : Int) :
  loss b a d j (2*j) 0-singleLoss b a d j =
    (j+1)*(a-d+j)-(b-j) := by
  unfold loss singleLoss
  grind

theorem pairGap1 (b a d j : Int) :
  loss b a d j (2*j-1) 1-singleLoss b a d j =
    j*(a-d+j)-1 := by
  unfold loss singleLoss
  grind

theorem pairGap2 (b a d j : Int) :
  loss b a d j (2*j-3) 2-singleLoss b a d j =
    (j-2)*(a-d+j)+(b-j) := by
  unfold loss singleLoss
  grind

theorem radicalGap (b a d : Int) :
    loss b a d 0 0 0-singleLoss b a d 1 = d := by
  unfold loss singleLoss
  grind

theorem exceptionalGap0 (b a d j X : Int) (hj : 1 ≤ j)
    (hX : 0 ≤ X) (hb : 0 ≤ b) (h : X ≤ a-d-b) :
    X ≤ loss b a d j (2*j) 0-singleLoss b a d j := by
  rw [pairGap0]
  have hp := Int.mul_nonneg (show 0 ≤ j by omega) (show 0 ≤ a-d+j by omega)
  simp [Int.add_mul] at hp ⊢
  omega

theorem exceptionalGap1 (b a d j X : Int) (hj : 1 ≤ j)
    (hX : 0 ≤ X) (hb : 0 ≤ b) (h : X ≤ a-d-b) :
    X ≤ loss b a d j (2*j-1) 1-singleLoss b a d j := by
  rw [pairGap1]
  have hp := Int.mul_le_mul_of_nonneg_right hj (show 0 ≤ a-d+j by omega)
  simp at hp
  omega

theorem exceptionalGap2 (b a d j X : Int) (hj : 3 ≤ j)
    (hj' : j ≤ b) (hX : 0 ≤ X) (h : X ≤ a-d-b) :
    X ≤ loss b a d j (2*j-3) 2-singleLoss b a d j := by
  rw [pairGap2]
  have hp := Int.mul_le_mul_of_nonneg_right (show 1 ≤ j-2 by omega) (show 0 ≤ a-d+j by omega)
  simp at hp
  omega

theorem planeGap (b a d : Int) :
    loss b a d 2 1 2-singleLoss b a d 2 = b-2 := by
  rw [show (1:Int)=2*2-3 by decide, pairGap2]
  omega

def rankOneLoss (N d r j : Int) : Int := d*r+j*(N-2*d-2*r)+2*j*j

theorem splitGap (N d r j : Int) :
    rankOneLoss N d (r+1) j-rankOneLoss N d r j = d-2*j := by
  unfold rankOneLoss
  grind

theorem lastSplitGap (N d b : Int) (hd : 2*d ≤ N) (hb : 0 ≤ b) :
    d ≤ rankOneLoss N d b b-rankOneLoss N d (b-1) 0 := by
  have hp := Int.mul_nonneg hb (show 0 ≤ N-2*d by omega)
  unfold rankOneLoss
  grind

theorem rankOneGain (N d r j : Int) :
    rankOneLoss N d r 0-rankOneLoss N d r j = j*(2*r-N+2*d)-2*j*j := by
  unfold rankOneLoss
  grind

theorem dualExponentGap (_r c h : Int) :
    (h*c-2*h*h)-(c-2) = (h-1)*(c-2*(h+1)) := by grind

-- A pair of distinct compatible root lines fixes the common coordinate of
-- every root compatible with both. This handles both orientations by swap.
theorem commonCoordinate {U P : Type} (u x : U) (v w y : P) (hvw : v ≠ w)
    (h1 : x=u ∨ y=v) (h2 : x=u ∨ y=w) : x=u := by
  by_cases hx : x=u
  · exact hx
  · have hyv : y=v := h1.resolve_left hx
    have hyw : y=w := h2.resolve_left hx
    exact False.elim (hvw (hyv.symm.trans hyw))

theorem incompatibleCross {U P : Type} (u x z : U) (v w y : P)
    (hux : u ≠ x) (hvw : v ≠ w)
    (h1 : z=u ∨ y=v) (h2 : z=x ∨ y=w) :
    (z=u ∧ y=w) ∨ (z=x ∧ y=v) := by
  rcases h1 with h|h <;> rcases h2 with k|k
  · exact False.elim (hux (h.symm.trans k))
  · exact Or.inl ⟨h,k⟩
  · exact Or.inr ⟨k,h⟩
  · exact False.elim (hvw (h.symm.trans k))

-- Recover probability of a nontrivial group from root and plane moments.
theorem momentIdentity (q p1 p2 : Int) :
    p1+(q+1)*p2-q*p2=p1+p2 := by grind

#print axioms pairGap0
#print axioms pairGap1
#print axioms pairGap2
#print axioms radicalGap
#print axioms exceptionalGap0
#print axioms exceptionalGap1
#print axioms exceptionalGap2
#print axioms planeGap
#print axioms splitGap
#print axioms lastSplitGap
#print axioms rankOneGain
#print axioms dualExponentGap
#print axioms commonCoordinate
#print axioms incompatibleCross
#print axioms momentIdentity
end CentralStabilizers71
