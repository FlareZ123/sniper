import Std

namespace TwoCycle30

theorem quotaBound (L m a b : Int) (hm : 2 ≤ m ∧ m ≤ L)
    (ha : b ≤ a) (h : a+b=L+m-3) : b ≤ L-2 := by omega

theorem endpointLengths (L m a b : Int) (hm : 2 ≤ m ∧ m ≤ L)
    (ha : b ≤ a) (h : a+b=L+m-3) (hb : b=L-2) :
    m=L-1 ∨ m=L := by omega

theorem twoInteriorAllocations (L m a b : Int) (hm : 2 ≤ m ∧ m ≤ L)
    (ha : b ≤ a) (h : a+b=L+m-3) (hb : m < b) :
    1 ≤ b ∧ b ≤ L-4 ∧ 1 ≤ b-m ∧ b-m ≤ L-4 ∧ b≠b-m := by omega

theorem lowerEvenInterval (L d k h t : Int)
    (hd : t+2 ≤ d ∧ d ≤ L-1) (hk : 0 ≤ k ∧ k ≤ 1) (ht : 1 ≤ t)
    (hh : k < h ∧ h ≤ d) :
    min k (d-h) ≤ t ∧ t ≤ k+d-h+max (h-k-1) (L-1-d)-1 := by omega

theorem lowerOddInterval (L d k h t : Int)
    (hd : t+2 ≤ d) (hk : 0 ≤ k ∧ k ≤ 1) (ht : 1 ≤ t)
    (hh : d < h ∧ h ≤ L-1) : k ≤ t ∧ t ≤ d+L-h-2 := by omega

theorem lowerCrossAllocation (d k t : Int)
    (hd : t+2 ≤ d) (hk : 0 ≤ k ∧ k ≤ 1) (ht : 1 ≤ t) :
    k ≤ t ∧ t ≤ d-1 ∧ k ≤ t+1 ∧ t+1 ≤ d-1 := by omega

theorem reflectedLower (L d t : Int) (hd : d ≤ t) :
    (L-3-t)+2 ≤ L-1-d := by omega

theorem lowOffsetJDeficiency (m b d : Int)
    (hb : b ≤ m-2) (hd : 0 ≤ d ∧ d ≤ b) : 0 ≤ b-d ∧ b-d ≤ m-2 := by omega

theorem lowOffsetCrossB (L m b d k : Int)
    (hb : 0 ≤ b ∧ b ≤ m-1 ∧ b ≤ L-2) (hd : 0 ≤ d ∧ d ≤ b)
    (hk : 0 ≤ k ∧ k < d) :
    max 0 (b-m+1) ≤ k ∧ k ≤ b ∧ k ≤ d-1 := by omega

theorem lowOffsetCrossA (L m b d k : Int)
    (hb : 0 ≤ b ∧ b ≤ m-1 ∧ b ≤ L-2) (hd : 0 ≤ d ∧ d ≤ b)
    (hk : d < k ∧ k ≤ L-1) :
    max 0 (b-m+1) ≤ d ∧ d ≤ b ∧ d ≤ k-1 := by omega

theorem equalBudgetCrossB (b d k : Int) (hb : 1 ≤ b)
    (hd : 0 ≤ d ∧ d ≤ b) (hk : 0 ≤ k ∧ k < d) :
    (d=1 ∧ k=0) ∨ (max 1 k ≤ b ∧ max 1 k ≤ d-1) := by omega

theorem equalBudgetCrossA (b d k : Int) (hb : 1 ≤ b)
    (hd : 0 ≤ d ∧ d ≤ b) (hk : d < k) :
    (d=0 ∧ k=1) ∨ (max 1 d ≤ b ∧ max 1 d ≤ k-1) := by omega

theorem fixedBlockTriangleBudget (m b d k h : Int) (hb : 1 ≤ b ∧ b ≤ m)
    (hd : d=b+1) (hk : 0 ≤ k ∧ k < d) (hh : k < h ∧ h ≤ d) :
    let t := d-(h-k)
    0 ≤ t ∧ t ≤ b ∧ ((0 ≤ b-t ∧ b-t ≤ m-1) ∨ (b=m ∧ t=0)) := by omega

theorem fixedBlockOddBudget (L b d k h : Int) (hd : d=b+1)
    (hk : 0 ≤ k ∧ k < d) (hh : d < h ∧ h ≤ L-1) :
    k ≤ b ∧ b ≤ d+L-h-2 := by omega

theorem fixedBlockHeadBudget (L b d k : Int) (hd : d=b+1)
    (hb : 1 ≤ b) (hk : d < k ∧ k ≤ L-1) : 0 ≤ b ∧ b ≤ k-2 := by omega

theorem compensation (L m b d : Int) (hm : 2 ≤ m ∧ m ≤ L)
    (hb : m-1 ≤ b ∧ b ≤ L-2) (hd : 0 ≤ d ∧ d ≤ m-1) :
    0 ≤ b-d ∧ b-d ≤ L-2 := by omega

theorem balancedRigidity (L m b d : Int) (hm : m ≤ L)
    (hb : b=L-2) (hd : b < d ∧ d ≤ m-1) : m=L ∧ d=L-1 := by omega

theorem countBound (L m : Int) (hm : 2 ≤ m ∧ m ≤ L) :
    L ≥ (L+m+1)/2 ∧ L+m-1 ≥ L := by omega

#print axioms quotaBound
#print axioms endpointLengths
#print axioms twoInteriorAllocations
#print axioms lowerEvenInterval
#print axioms lowerOddInterval
#print axioms lowerCrossAllocation
#print axioms reflectedLower
#print axioms lowOffsetJDeficiency
#print axioms lowOffsetCrossB
#print axioms lowOffsetCrossA
#print axioms equalBudgetCrossB
#print axioms equalBudgetCrossA
#print axioms fixedBlockTriangleBudget
#print axioms fixedBlockOddBudget
#print axioms fixedBlockHeadBudget
#print axioms compensation
#print axioms balancedRigidity
#print axioms countBound

end TwoCycle30
