import Std

namespace MedialCollapseDirector

/-- Integer histogram overlap for four labels, no arithmetic normalization. -/
def ov4 (a b c d e f g h : Nat) : Nat :=
  min a e + min b f + min c g + min d h

/-- The non-majority chamber with the same two largest labels has overlap at
    least half the common mass. Ties are allowed. -/
theorem topTwo (a b c d e f g h n : Nat)
    (hx : a+b+c+d=n) (hy : e+f+g+h=n)
    (ha : 2*a≤n) (hb : 2*b≤n) (he : 2*e≤n) (hf : 2*f≤n)
    (hac : c≤a) (had : d≤a) (hbc : c≤b) (hbd : d≤b)
    (heg : g≤e) (heh : h≤e) (hfg : g≤f) (hfh : h≤f) :
    n ≤ 2*ov4 a b c d e f g h := by
  unfold ov4
  simp only [Nat.min_def]
  split <;> split <;> split <;> split <;> omega

/-- Matching a common strict-majority label is also forbidden below half. -/
theorem majority (a b n : Nat) (ha : n ≤ 2*a) (hb : n ≤ 2*b) :
    n ≤ 2*min a b := by omega

/-- A common heavy coordinate is forbidden if the mixed overlap cap is t. -/
theorem uniqueHeavy (a b t : Nat) (ha : t<a) (hb : t<b) : t<min a b := by omega

/-- Layer-pair cost used in the heavy-color excess bound; doubled to avoid division. -/
theorem layerCost (k : Nat) : 4*k ≤ k*(k+1)+2 := by
  cases k with
  | zero => decide
  | succ k =>
    cases k with
    | zero => decide
    | succ k =>
      have h : (k+2)*(k+3) = k*k + 5*k + 6 := by
        simp [Nat.add_mul, Nat.mul_add]; omega
      rw [show (k+1+1)*(k+1+1+1)=(k+2)*(k+3) by rfl, h]
      omega

/-- Superadditivity of histogram overlap under concatenation. -/
theorem minAdd (a b c d : Nat) : min a b + min c d ≤ min (a+c) (b+d) := by omega

/-- If the sum of mixed overlaps and internal overlaps is bounded, so is the
    additional internal overlap above the distinct-heavy baseline. -/
theorem mixedBudget (m t pairs a e ia im : Nat)
    (hcap : ia+im ≤ (m+t)*pairs)
    (hbase : m*pairs ≤ im+(a-1)*e) :
    ia ≤ t*pairs+(a-1)*e := by
  rw [Nat.add_mul] at hcap
  omega

/-- Summed doubled layer-cost inequality implies the excess budget. -/
theorem excessBudget (e m t p : Nat)
    (h : 2*e ≤ t*p+t*m) : 2*e ≤ t*(p+m) := by rw [Nat.mul_add]; exact h

/-- Exact cheapest-grid weight via successive complete diagonals. -/
def gridAux (fuel T s : Nat) : Nat :=
  match fuel with
  | 0 => 0
  | fuel+1 => if T ≤ s then s*T else s*(s+1)+gridAux fuel (T-(s+1)) (s+1)

def gridWeight (T : Nat) : Nat := gridAux (T+1) T 0

def lower (a m : Nat) : Nat :=
  let q := a*a/m
  let r := a*a%m
  ((m-r)*gridWeight q+r*gridWeight (q+1)+1)/2

def pairs (a : Nat) : Nat := a*(a-1)/2

def mixedUpper (a m t : Nat) : Nat := t*pairs a+(a-1)*(t*m*(m+1)/4)

/-- Small orders for the maximal eligible image size. -/
theorem gridExclusions :
    lower 7 2 > 3*pairs 7 ∧ lower 8 2 > 3*pairs 8 ∧
    lower 9 3 > 4*pairs 9 ∧ lower 10 3 > 4*pairs 10 := by decide

/-- Residual heavy-row arithmetic and the uniform exceptional case. -/
theorem heavyExclusions :
    lower 8 5 > mixedUpper 8 5 1 ∧
    lower 9 5 > mixedUpper 9 5 1 ∧
    lower 10 6 > mixedUpper 10 6 1 ∧
    lower 10 5 > 2*pairs 10+9*8 := by decide

/-- The order-15 six-label search requires nine or more exceptions. -/
theorem fifteenBudget : lower 9 6 = 102 ∧ mixedUpper 9 6 1 = 116 ∧
    102 > pairs 9 + 8*8 := by decide

#print axioms topTwo
#print axioms majority
#print axioms uniqueHeavy
#print axioms layerCost
#print axioms minAdd
#print axioms mixedBudget
#print axioms excessBudget
#print axioms gridExclusions
#print axioms heavyExclusions
#print axioms fifteenBudget
end MedialCollapseDirector
