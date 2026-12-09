import Lean

/- Arithmetic only: four-position carry obstruction for the quartic trace
   companion.  No finite-field algebra is formalized here. -/
namespace TraceQuarticArithmetic
set_option maxHeartbeats 10000000
set_option linter.unusedVariables false

def rise (a b : Int) : Int := max (b-a) 0
def v4 (a b c d : Int) : Int := rise d a + rise a b + rise b c + rise c d
def digit (m x : Int) : Int := if x < 2*m+1 then x else x-(2*m+1)
def carry (m x : Int) : Int := if x < 2*m+1 then 0 else 1

def admissible (m a b c d : Int) : Prop :=
  v4 a b c d ≤ 2*m ∧
  ¬ (a=m ∧ b=2*m ∧ c=m ∧ d=0) ∧
  ¬ (a=2*m ∧ b=m ∧ c=0 ∧ d=m) ∧
  ¬ (a=m ∧ b=0 ∧ c=m ∧ d=2*m) ∧
  ¬ (a=0 ∧ b=m ∧ c=2*m ∧ d=m)

def next (m a b c d : Int) : Int := carry m a + 2*carry m b + 4*carry m c + 8*carry m d

theorem step_0 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+0)) (digit m (2*m+r+0)) (digit m (m-1+r+0)) (digit m (r+0))) :
    (next m (m+1+r+0) (2*m+r+0) (m-1+r+0) (r+0) = 0 ∧ r=0) ∨ (next m (m+1+r+0) (2*m+r+0) (m-1+r+0) (r+0) = 3) := by
  unfold admissible v4 rise digit at ha
  unfold next carry
  omega

theorem step_2 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+0)) (digit m (2*m+r+1)) (digit m (m-1+r+0)) (digit m (r+0))) :
    (next m (m+1+r+0) (2*m+r+1) (m-1+r+0) (r+0) = 2) ∨ (next m (m+1+r+0) (2*m+r+1) (m-1+r+0) (r+0) = 3) := by
  unfold admissible v4 rise digit at ha
  unfold next carry
  omega

theorem step_4 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+0)) (digit m (2*m+r+0)) (digit m (m-1+r+1)) (digit m (r+0))) :
    (next m (m+1+r+0) (2*m+r+0) (m-1+r+1) (r+0) = 0) ∨ (next m (m+1+r+0) (2*m+r+0) (m-1+r+1) (r+0) = 3) ∨ (next m (m+1+r+0) (2*m+r+0) (m-1+r+1) (r+0) = 7) := by
  unfold admissible v4 rise digit at ha
  unfold next carry
  omega

theorem step_6 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+0)) (digit m (2*m+r+1)) (digit m (m-1+r+1)) (digit m (r+0))) :
    False := by
  unfold admissible v4 rise digit at ha
  omega

theorem step_8 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+0)) (digit m (2*m+r+0)) (digit m (m-1+r+0)) (digit m (r+1))) :
    (next m (m+1+r+0) (2*m+r+0) (m-1+r+0) (r+1) = 0) ∨ (next m (m+1+r+0) (2*m+r+0) (m-1+r+0) (r+1) = 2) ∨ (next m (m+1+r+0) (2*m+r+0) (m-1+r+0) (r+1) = 3) ∨ (next m (m+1+r+0) (2*m+r+0) (m-1+r+0) (r+1) = 11) ∨ (next m (m+1+r+0) (2*m+r+0) (m-1+r+0) (r+1) = 15) := by
  unfold admissible v4 rise digit at ha
  unfold next carry
  omega

theorem step_10 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+0)) (digit m (2*m+r+1)) (digit m (m-1+r+0)) (digit m (r+1))) :
    (next m (m+1+r+0) (2*m+r+1) (m-1+r+0) (r+1) = 2) ∨ (next m (m+1+r+0) (2*m+r+1) (m-1+r+0) (r+1) = 3) ∨ (next m (m+1+r+0) (2*m+r+1) (m-1+r+0) (r+1) = 11) ∨ (next m (m+1+r+0) (2*m+r+1) (m-1+r+0) (r+1) = 15) := by
  unfold admissible v4 rise digit at ha
  unfold next carry
  omega

theorem step_12 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+0)) (digit m (2*m+r+0)) (digit m (m-1+r+1)) (digit m (r+1))) :
    (next m (m+1+r+0) (2*m+r+0) (m-1+r+1) (r+1) = 0) ∨ (next m (m+1+r+0) (2*m+r+0) (m-1+r+1) (r+1) = 3) ∨ (next m (m+1+r+0) (2*m+r+0) (m-1+r+1) (r+1) = 15) := by
  unfold admissible v4 rise digit at ha
  unfold next carry
  omega

theorem step_14 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+0)) (digit m (2*m+r+1)) (digit m (m-1+r+1)) (digit m (r+1))) :
    (next m (m+1+r+0) (2*m+r+1) (m-1+r+1) (r+1) = 2) ∨ (next m (m+1+r+0) (2*m+r+1) (m-1+r+1) (r+1) = 3) ∨ (next m (m+1+r+0) (2*m+r+1) (m-1+r+1) (r+1) = 15) := by
  unfold admissible v4 rise digit at ha
  unfold next carry
  omega

theorem step_3 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+1)) (digit m (2*m+r+1)) (digit m (m-1+r+0)) (digit m (r+0))) :
    (next m (m+1+r+1) (2*m+r+1) (m-1+r+0) (r+0) = 3) := by
  unfold admissible v4 rise digit at ha
  unfold next carry
  omega

theorem step_7 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+1)) (digit m (2*m+r+1)) (digit m (m-1+r+1)) (digit m (r+0))) :
    (next m (m+1+r+1) (2*m+r+1) (m-1+r+1) (r+0) = 3) ∨ (next m (m+1+r+1) (2*m+r+1) (m-1+r+1) (r+0) = 7) := by
  unfold admissible v4 rise digit at ha
  unfold next carry
  omega

theorem step_11 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+1)) (digit m (2*m+r+1)) (digit m (m-1+r+0)) (digit m (r+1))) :
    (next m (m+1+r+1) (2*m+r+1) (m-1+r+0) (r+1) = 2) ∨ (next m (m+1+r+1) (2*m+r+1) (m-1+r+0) (r+1) = 3) ∨ (next m (m+1+r+1) (2*m+r+1) (m-1+r+0) (r+1) = 11) ∨ (next m (m+1+r+1) (2*m+r+1) (m-1+r+0) (r+1) = 15) := by
  unfold admissible v4 rise digit at ha
  unfold next carry
  omega

theorem step_15 (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr2 : r ≤ 2*m)
    (ha : admissible m (digit m (m+1+r+1)) (digit m (2*m+r+1)) (digit m (m-1+r+1)) (digit m (r+1))) :
    (next m (m+1+r+1) (2*m+r+1) (m-1+r+1) (r+1) = 3) ∨ (next m (m+1+r+1) (2*m+r+1) (m-1+r+1) (r+1) = 15) := by
  unfold admissible v4 rise digit at ha
  unfold next carry
  omega

end TraceQuarticArithmetic
