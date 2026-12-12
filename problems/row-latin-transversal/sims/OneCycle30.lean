import Std

namespace OneCycle30

-- All quantities are ordinary integer counts; the modular coordinate
-- representatives are explicitly bounded before applying these lemmas.
def good (L k z t : Int) : Prop :=
  if z ≤ k then k-z ≤ t ∧ t ≤ L-z-1
  else L-z ≤ t ∧ t ≤ L-z+k-1

def forward (L t r : Int) : Prop := 1 ≤ r ∧ r ≤ L-t-1

theorem oneHoleInterval (L k z t : Int)
    (hk : 1 ≤ k ∧ k ≤ L-1) (hz : 1 ≤ z ∧ z ≤ L)
    (ht : 0 ≤ t ∧ t ≤ L-2) :
    let r := if k ≤ z then z-k else z-k+L
    let d := L-z
    good L k z t ↔ (forward L t r ∧ d ≤ t) ∨ (¬forward L t r ∧ t < d) := by
  dsimp [good, forward]
  split <;> split <;> omega

theorem switchRigidity (L d r : Int) (hd : 1 ≤ d ∧ d ≤ L-2)
    (hbefore : forward L (d-1) r) (hafter : ¬ forward L d r) :
    r = L-d := by
  simp [forward] at hbefore hafter
  omega

theorem atZeroRigidity (L r : Int) (hr : 0 ≤ r ∧ r ≤ L-1)
    (h : ¬forward L 0 r) : r = 0 := by
  simp [forward] at h
  omega

theorem quotaWidth (L f a b : Int) (h : a+b = L+f-2)
    (hL : 4 ≤ L) (hf : 2 ≤ f) (ha : 2 ≤ a) (hb : 2 ≤ b) :
    max 0 (b-f)+2 ≤ min b (L-2) := by omega

theorem enteringEdgeCoversIntermediate (L f b d : Int)
    (h : max 0 (b-f) < d ∧ d ≤ min b (L-2)) :
    b-f+1 ≤ d ∧ d ≤ b := by omega

theorem oneSingletonWidth (L a b : Int) (h : a+b=L-1)
    (ha : 1 ≤ a) (hb : 1 ≤ b) :
    max 0 (b-1) = b-1 ∧ min b (L-2) = b := by omega

theorem narrowCycleThree (f a b : Int) (h : a+b=f+1)
    (hf : 2 ≤ f) (ha : 2 ≤ a) (hb : 2 ≤ b) :
    max 0 (b-f)=0 ∧ min b 1=1 ∧ b-f+1 ≤ 0 := by omega

theorem narrowCycleTwo (f a b : Int) (h : a+b=f)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (d : Int) (hd : 0 ≤ d ∧ d ≤ 1) :
    b-f+1 ≤ d ∧ d ≤ b := by omega

theorem lowBandQuota (L f b d : Int)
    (hL : 3 ≤ L) (hf : 1 ≤ f) (hb : 1 ≤ b ∧ b ≤ d-1)
    (hd : 3 ≤ d ∧ d ≤ L-1) :
    let t := min b (d-2)
    1 ≤ t ∧ t ≤ L-3 ∧ 0 ≤ b-t ∧ b-t ≤ f ∧ t+2 ≤ d := by omega

theorem middleBand (L f b d : Int)
    (h : d ≤ b ∧ b ≤ d+f-2) (hd : 0 ≤ d ∧ d ≤ L-1)
    (hL : 2 ≤ L) (hb : b ≤ L+f-3) :
    (0 ≤ b ∧ b ≤ (d-1)+(f-1)) ∧ (d ≤ b ∧ b ≤ (L-2)+(f-1)) := by omega

theorem upperToLower (L f a b d : Int) (h : a+b=L+f-3)
    (hb : d+f-1 ≤ b) : a ≤ (L-1-d)-1 := by omega

theorem largeReservoir (L f a b : Int) (h : a+b=L+f-3)
    (hf : L+1 ≤ f) (ha : a < L) (hb : b < L) :
    f=L+1 ∧ a=L-1 ∧ b=L-1 := by omega

theorem balancedReservoir (L d : Int) (hd : 0 ≤ d ∧ d ≤ L-1) :
    d ≤ L-1 ∧ L-1 ≤ d+(L-1) := by omega

theorem halfCountLarge (L f : Int) (hL : 2 ≤ L) (hf : L+1 ≤ f) :
    L+f-2 ≥ (L+f+1)/2 := by omega

theorem halfCountSmall (L f : Int) (hL : 4 ≤ L) (hf : 1 ≤ f ∧ f ≤ 2) :
    L-1 ≥ (L+f+1)/2 := by omega

#print axioms oneHoleInterval
#print axioms switchRigidity
#print axioms atZeroRigidity
#print axioms quotaWidth
#print axioms enteringEdgeCoversIntermediate
#print axioms oneSingletonWidth
#print axioms narrowCycleThree
#print axioms narrowCycleTwo
#print axioms lowBandQuota
#print axioms middleBand
#print axioms upperToLower
#print axioms largeReservoir
#print axioms balancedReservoir
#print axioms halfCountLarge
#print axioms halfCountSmall

end OneCycle30
