import Std

namespace GrowthLimit51

/-- Actual reflected carry, monotone in both incoming carry and multiplicity. -/
def carry (c m : Nat) : Nat := c+m-1

theorem carryMono (c d m n : Nat) (hc : c ≤ d) (hm : m ≤ n) :
    carry c m ≤ carry d n := by unfold carry; omega

theorem boundedStep (c m : Nat) (hm : m ≤ 2) :
    carry c m ≤ c+1 ∧ c ≤ carry c m+1 := by unfold carry; omega

theorem selectedLeavesZero : carry 0 2 = 1 := by decide

theorem positiveStep (c : Nat) (hc : 0 < c) :
    carry c 2 = c+1 ∧ carry c 0+1=c := by unfold carry; omega

/-- At most one phase change per position at which some component changes
    zero/positive status. This pointwise statement uses exact zero counts. -/
def zeroCount (cs : List Nat) : Nat := (cs.filter (· == 0)).length

inductive SameStatuses : List Nat → List Nat → Prop where
  | nil : SameStatuses [] []
  | cons {c d : Nat} {cs ds : List Nat} :
      (c=0 ↔ d=0) → SameStatuses cs ds → SameStatuses (c::cs) (d::ds)

theorem sameStatuses (cs ds : List Nat) (h : SameStatuses cs ds) :
    zeroCount cs=zeroCount ds := by
  induction h with
  | nil => rfl
  | @cons c d cs ds h1 h2 ih =>
    by_cases hc : c=0
    · have hd : d=0 := h1.mp hc
      simp [zeroCount,hc,hd] at *
      omega
    · have hd : d≠0 := fun h => hc (h1.mpr h)
      simp [zeroCount,hc,hd] at *
      exact ih

/-- At a same-phase pure step, no zero component may be selected. -/
theorem colorAbovePhase (j i c : Nat) (hc : c=0) (hj : j≤i)
    (hzero : carry c (if j≤i then 2 else 0)=0) : False := by
  simp [carry,hc,hj] at hzero

/-- Number of selected positive carries minus absent positive carries.
    For k zero carries and color j>k the exponent is d+k+2-2j. -/
theorem phaseExponent (d k j up down : Int)
    (hu : up=d-j+1) (hd : down=j-k-1) :
    up-down=d+k+2-2*j := by omega

/-- The probability-times-potential phase row has the recursion
    mu_h = a_(h+1) u^(d-h) + v mu_(h+1), v=1/u.
    The chosen color mass makes the first summand lambda*(1-v). -/
theorem balancedRow (lam v row : Rat) (h : row=lam) :
    lam*(1-v)+v*row=lam := by rw [h]; grind

theorem reciprocalPower (u v : Rat) (huv : u*v=1) (n : Nat) :
    u^n*v^n=1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [Rat.pow_succ]
    grind

theorem balancedMass (lam u v : Rat) (huv : u*v=1) (r : Nat) :
    (lam*(1-v)*v^r)*u^r=lam*(1-v) := by
  have h := reciprocalPower u v huv r
  grind

/-- Sum of unnormalized color masses in the first d blocks. -/
def masses (v : Rat) : Nat → Rat
  | 0 => 0
  | d+1 => masses v d+(1-v)*v^(d+1)

theorem massSum (v : Rat) (d : Nat) : masses v d=v*(1-v^d) := by
  induction d with
  | zero => simp [masses]; grind
  | succ d ih =>
    simp only [masses,ih,Rat.pow_succ]
    grind

/-- Normalization and all-row equality, with the normalization supplied
    as a rational identity to avoid division side conditions. -/
theorem normalizedMass (lam v : Rat) (d : Nat)
    (hn : lam*(1+v*(1-v^d))=1) :
    lam*(1+masses v d)=1 := by rw [massSum]; exact hn

def phaseRows (lam v : Rat) : Nat → Rat
  | 0 => lam
  | d+1 => lam*(1-v)+v*phaseRows lam v d

theorem allRowsBalanced (lam v : Rat) (d : Nat) : phaseRows lam v d=lam := by
  induction d with
  | zero => rfl
  | succ d ih => exact balancedRow lam v _ ih

/-- The pattern comparison uses (2i+q-1)/(2i-1) <= (i+q)/i.
    Written without division, valid for i>=1. -/
theorem patternFactor (i q : Nat) (hi : 1 ≤ i) :
    (2*i+q-1)*i ≤ (2*i-1)*(i+q) := by
  have he : 2*i+q-1=(2*i-1)+q := by omega
  rw [he,Nat.add_mul,Nat.mul_add]
  have h := Nat.mul_le_mul_right q (show i≤2*i-1 by omega)
  rw [Nat.mul_comm i q] at h
  omega

/-- Group charge and phase-switch budget, with long excursions consuming
    at least 2L+2 labels each and exceptional ones charged to crossing labels. -/
theorem badCharge (s : Nat) (hs : 2 ≤ s) : s≤2*(s-1) := by omega

theorem switchBudget (k q ell e sw : Nat)
    (he : e≤k+q+ell) (hs : sw≤2*e+1) : sw≤2*k+2*q+2*ell+1 := by omega

#print axioms carryMono
#print axioms boundedStep
#print axioms selectedLeavesZero
#print axioms positiveStep
#print axioms sameStatuses
#print axioms colorAbovePhase
#print axioms phaseExponent
#print axioms balancedRow
#print axioms reciprocalPower
#print axioms balancedMass
#print axioms massSum
#print axioms normalizedMass
#print axioms allRowsBalanced
#print axioms patternFactor
#print axioms badCharge
#print axioms switchBudget
end GrowthLimit51
