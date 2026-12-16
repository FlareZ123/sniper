import Std

/-! Literal finite-list and pair bounds for the origin-independent terminal
argument. Excess values are exactly the six integers 0,...,5. The moment
hypotheses are sums over the actual list, not free histogram variables. -/
noncomputable section
namespace TerminalExcess53

@[simp] private theorem value0 : (0 : Fin 6).val = 0 := rfl
@[simp] private theorem value1 : (1 : Fin 6).val = 1 := rfl
@[simp] private theorem value2 : (2 : Fin 6).val = 2 := rfl
@[simp] private theorem value3 : (3 : Fin 6).val = 3 := rfl
@[simp] private theorem value4 : (4 : Fin 6).val = 4 := rfl
@[simp] private theorem value5 : (5 : Fin 6).val = 5 := rfl

def indicator (k : Nat) (x : Fin 6) : Nat := if x.val = k then 1 else 0
def levelCount (xs : List (Fin 6)) (k : Nat) : Nat :=
  (xs.map (indicator k)).sum
def mass (xs : List (Fin 6)) : Nat := (xs.map Fin.val).sum
def energy (xs : List (Fin 6)) : Nat := (xs.map fun x => x.val^2).sum
def oddCount (xs : List (Fin 6)) : Nat := (xs.map fun x => x.val % 2).sum

/-- The indicator sum really is the number of occurrences of level k. -/
theorem levelCount_eq_filter_length (xs : List (Fin 6)) (k : Nat) :
    levelCount xs k = (xs.filter fun x => x.val == k).length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : x.val = k
    · simp [levelCount, indicator, h] at *
      omega
    · simp [levelCount, indicator, h] at *
      exact ih

/-- The three statistics are exactly the ordinary histogram moments. -/
theorem statistics (xs : List (Fin 6)) :
    mass xs = levelCount xs 1 + 2*levelCount xs 2 + 3*levelCount xs 3 +
      4*levelCount xs 4 + 5*levelCount xs 5 ∧
    energy xs = levelCount xs 1 + 4*levelCount xs 2 + 9*levelCount xs 3 +
      16*levelCount xs 4 + 25*levelCount xs 5 ∧
    oddCount xs = levelCount xs 1 + levelCount xs 3 + levelCount xs 5 := by
  induction xs with
  | nil => simp [mass, energy, oddCount, levelCount]
  | cons x xs ih =>
    rcases x with ⟨v, hv⟩
    have hc : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 := by omega
    rcases hc with h | h | h | h | h | h <;> subst v
    all_goals
      simp [mass, energy, oddCount, levelCount, indicator] at *
      omega

/-- No assumption that level two occurs only once is needed. The actual
list moments force at most one level-five point and at most three level-two
points, with the two exact identities used in the analytic proof. -/
theorem moments_force_level_two_bound (xs : List (Fin 6))
    (hm : mass xs = 38) (he : energy xs = 82) (ho : oddCount xs = 22) :
    levelCount xs 2 = 1 + 2*levelCount xs 5 ∧
    levelCount xs 3 + 2*levelCount xs 4 + 4*levelCount xs 5 = 7 ∧
    levelCount xs 5 ≤ 1 ∧ levelCount xs 2 ≤ 3 := by
  obtain ⟨hs1, hs2, hs3⟩ := statistics xs
  omega

def oddValue (e : Fin 6) : Int := (e.val % 2 : Nat)
def twoValue (e : Fin 6) : Int := indicator 2 e
def pairTerm (e d : Fin 6) (b c : Fin 2) : Int :=
  ((e.val : Int) - (d.val : Int))^2 -
    ((b.val : Int) - (c.val : Int))*((e.val : Int) - (d.val : Int))
def pairAdmissible (e d : Fin 6) (b c : Fin 2) : Prop :=
  Int.natAbs ((e.val : Int) - (b.val : Int) - (d.val : Int) + (c.val : Int)) ≤ 1

/-- Exact finite kernel proof for the literal signed integer pair inequality.
The 144 possible e,d,b,c rows include every admissible local configuration. -/
theorem pair_inequality : ∀ (e d : Fin 6) (b c : Fin 2),
    pairAdmissible e d b c →
    pairTerm e d b c ≤ oddValue e + oddValue d +
      2*(twoValue e - twoValue d)^2 := by
  unfold pairAdmissible
  decide

/-- Each level-two occurrence is charged at most once in its pair. -/
theorem two_square_bound : ∀ (e d : Fin 6),
    (twoValue e - twoValue d)^2 ≤ twoValue e + twoValue d := by decide

structure ExcessPair where
  left : Fin 6
  right : Fin 6
  leftBit : Fin 2
  rightBit : Fin 2

def pairValues (ps : List ExcessPair) : List (Fin 6) :=
  ps.flatMap fun p => [p.left, p.right]

def pairSum (ps : List ExcessPair) : Int :=
  (ps.map fun p => pairTerm p.left p.right p.leftBit p.rightBit).sum

/-- Sum over actual disjoint pairs, charging their actual odd and level-two
occurrences. No histogram or global energy surrogate appears in the left side. -/
theorem sum_pair_inequality (ps : List ExcessPair)
    (ha : ∀ p ∈ ps, pairAdmissible p.left p.right p.leftBit p.rightBit) :
    pairSum ps ≤ (oddCount (pairValues ps) : Int) +
      2*(levelCount (pairValues ps) 2 : Int) := by
  induction ps with
  | nil => simp [pairSum, pairValues, oddCount, levelCount]
  | cons p ps ih =>
    have hp := pair_inequality p.left p.right p.leftBit p.rightBit (ha p (by simp))
    have htwo := two_square_bound p.left p.right
    have ht := ih (fun q hq => ha q (by simp [hq]))
    simp [pairSum, pairValues, oddCount, levelCount, oddValue, twoValue] at *
    omega

/-- The literal moment data give the strengthened terminal bound 28, hence
the corresponding weighted Fourier expression is at most 112 after Parseval. -/
theorem terminal_pair_sum_bound (ps : List ExcessPair)
    (ha : ∀ p ∈ ps, pairAdmissible p.left p.right p.leftBit p.rightBit)
    (hm : mass (pairValues ps) = 38) (he : energy (pairValues ps) = 82)
    (ho : oddCount (pairValues ps) = 22) : pairSum ps ≤ 28 ∧ 4*pairSum ps ≤ 112 := by
  have hp := sum_pair_inequality ps ha
  have hc := (moments_force_level_two_bound (pairValues ps) hm he ho).2.2.2
  omega

#print axioms levelCount_eq_filter_length
#print axioms statistics
#print axioms moments_force_level_two_bound
#print axioms pair_inequality
#print axioms two_square_bound
#print axioms sum_pair_inequality
#print axioms terminal_pair_sum_bound
end TerminalExcess53
