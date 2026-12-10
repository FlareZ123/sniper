import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DeficitSevenSlack112

def balanced (n g : Nat) : Nat :=
  let a := n / g
  let r := n % g
  (n*n - (g-r)*a*a - r*(a+1)*(a+1)) / 2

def cross3 (a b c : Nat) : Nat := a*b+a*c+b*c
def cross4 (a b c d : Nat) : Nat := a*b+a*c+a*d+b*c+b*d+c*d

theorem threeBudget : ∀ c : Fin 30, 1 ≤ c.val →
    balanced (7+c.val) 3 ≤ 21*c.val := by decide

theorem fourBudget : ∀ c : Fin 30, 1 ≤ c.val →
    balanced (7+c.val) 4 ≤ 24*c.val := by decide

theorem threeNonSingletonGap : ∀ c : Fin 30, 2 ≤ c.val →
    balanced (7+c.val) 3 + 15 ≤ 21*c.val := by decide

theorem fourNonSingletonGap : ∀ c : Fin 30, 2 ≤ c.val →
    balanced (7+c.val) 4 + 18 ≤ 24*c.val := by decide

theorem threePairLoss : ∀ a b c : Fin 9,
    a.val+b.val+c.val=8 →
    let x := cross3 a.val b.val c.val
    let ell := 21-x
    x≤21 ∧ 6≤a.val*b.val+2*ell ∧ 2*a.val*b.val≤18+3*ell := by decide

theorem threeEquality : ∀ a b c : Fin 9,
    a.val+b.val+c.val=8 → cross3 a.val b.val c.val=21 →
    (a.val=2 ∧ b.val=3 ∧ c.val=3) ∨
    (a.val=3 ∧ b.val=2 ∧ c.val=3) ∨
    (a.val=3 ∧ b.val=3 ∧ c.val=2) := by decide

theorem fourCutLoss : ∀ a b c d : Fin 9,
    a.val+b.val+c.val+d.val=8 →
    let x := cross4 a.val b.val c.val d.val
    x≤24 ∧ a.val*(8-a.val)≤12+3*(24-x) := by decide

theorem fourEquality : ∀ a b c d : Fin 9,
    a.val+b.val+c.val+d.val=8 → cross4 a.val b.val c.val d.val=24 →
    a.val=2 ∧ b.val=2 ∧ c.val=2 ∧ d.val=2 := by decide

theorem twelveRank : ∀ m : Fin 14,
    (20-m.val)*(20-m.val)≤24*(18-m.val) := by decide

theorem eightRank : ∀ m : Fin 18,
    (24-m.val)*(24-m.val)<36*(19-m.val) := by decide

theorem nearEqualityPairLower (p delta observed need : Nat)
    (lo : 6*p ≤ observed+2*delta) (hi : observed≤need+delta) :
    6*p≤need+3*delta := by omega

theorem deficitForcesFullBudget (p actual loss cap delta : Nat)
    (hpa : actual≤p) (hp : cap*p≤cap*actual+loss+delta)
    (hl : loss=0) (hd : delta<cap) : actual=p := by
  by_cases h : actual=p
  · exact h
  · have hlt : actual+1≤p := by omega
    have hmul := Nat.mul_le_mul_left cap hlt
    simp [Nat.mul_add] at hmul
    omega

#print axioms threeBudget
#print axioms fourBudget
#print axioms threeNonSingletonGap
#print axioms fourNonSingletonGap
#print axioms threePairLoss
#print axioms threeEquality
#print axioms fourCutLoss
#print axioms fourEquality
#print axioms twelveRank
#print axioms eightRank
#print axioms nearEqualityPairLower
#print axioms deficitForcesFullBudget

end DeficitSevenSlack112
