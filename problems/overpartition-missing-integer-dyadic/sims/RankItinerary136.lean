import Std

namespace RankItinerary136

/-- The two cyclotomic signs are determined by these three folded branches. -/
def branch (q x : Int) : Nat :=
  if 3*x < q then 0 else if 3*x < 2*q then 1 else 2

def step (q x : Int) : Int :=
  if 3*x < q then 3*x else if 3*x < 2*q then 2*q-3*x else 3*x-2*q

theorem branch_expands (q x y : Int) (h : branch q x = branch q y) :
    step q x - step q y = 3*(x-y) ∨ step q x - step q y = -3*(x-y) := by
  unfold branch at h
  unfold step
  split <;> split <;> simp_all <;> try omega
  all_goals split at h <;> simp_all <;> omega

theorem branch_range (q x : Int) (_hq : 0 < q) (hx : 0 ≤ x ∧ x ≤ q) :
    0 ≤ step q x ∧ step q x ≤ q := by
  unfold step
  rcases hx with ⟨hl,hu⟩
  by_cases h : 3*x < q
  · simp [h]; constructor <;> omega
  · by_cases h2 : 3*x < 2*q
    · simp [h,h2]; constructor <;> omega
    · simp [h,h2]; constructor <;> omega

def posAbs (x : Int) : Int := if x < 0 then -x else x

theorem sign_from_mod4 (x : Int) (h : x%4 = 1) :
    posAbs x % 4 = if x < 0 then 3 else 1 := by
  unfold posAbs
  split <;> omega

theorem cyclotomic_mod4 (A Q : Int) (ha : A%2=1) (hq : Q%4=0) :
    (A*A-Q)%4=1 ∧ (A*A-3*Q)%4=1 := by
  have h : A%4=1 ∨ A%4=3 := by omega
  have hm : (A*A)%4=1 := by
    rw [Int.mul_emod]
    rcases h with h | h <;> rw [h] <;> decide
  omega

theorem three_exception (A Q : Int) (h : A%3=0) (hq : Q%3=2) :
    (A*A-3*Q)%9=3 := by
  have ha : A%9=0 ∨ A%9=3 ∨ A%9=6 := by omega
  have hm : (A*A)%9=0 := by
    rw [Int.mul_emod]
    rcases ha with ha | ha <;> rw [ha] <;> decide
  omega

def I3 (den num : Nat) : Nat :=
  if den < 3*(num%den) ∧ 3*(num%den) < 2*den then 1 else 0

def window (den num : Nat) : Nat :=
  (I3 den num + I3 den (5*num) + I3 den (9*num) + I3 den (45*num) +
   I3 den (81*num) + I3 den (405*num) + I3 den (729*num) + I3 den (3645*num))%2

theorem window_witness : window 21870 3 = 1 ∧ window 21870 1 = 0 := by decide

/-- Exact parity bridge: adjacent fifth-power cutoffs leave their top rank. -/
theorem top_slice (A B C : Int) (h : B=A+C) : (A+B)%2=C%2 := by omega

#print axioms branch_expands
#print axioms branch_range
#print axioms sign_from_mod4
#print axioms cyclotomic_mod4
#print axioms three_exception
#print axioms window_witness
#print axioms top_slice
end RankItinerary136
