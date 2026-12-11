import Std

namespace SparseMargin20

def nextHeight (h p : Int) : Int := max 0 (h-p)
def walkWeight (h p : Int) : Int := h + nextHeight h p

theorem step_classification (h p : Int) (hh : 0 ≤ h) (hp : p = -1 ∨ p = 1) :
    let h' := nextHeight h p
    let w := h + h'
    let f := p - (h-h')
    (0 ≤ h' ∧ 0 ≤ w ∧ (f = 0 ∨ f = 1)) ∧
      (w = 0 ↔ h = 0 ∧ p = 1) ∧ (f = 1 ↔ w = 0) := by
  rcases hp with rfl | rfl <;> simp [nextHeight] <;> omega

-- Positive imbalance after replacement of one beaten old vertex.
theorem replace_reduces (m d : Int) (hd : d = m-4 ∨ d = m-2) (hm : 9 ≤ m) :
    3 ≤ d-2 ∧ d-2 < d := by omega

def bits (u : Nat) : List Bool := (List.range 4).map (fun i => u.testBit i)
def pop4 (u : Nat) : Nat := ((bits u).filter id).length
def sign (b : Bool) : Int := if b then 1 else -1
def pay (u : Nat) : Int := sign (u.testBit 0) + 3*sign (u.testBit 1) +
  3*sign (u.testBit 2) + sign (u.testBit 3)

-- The six possible invading rows, including the two orientations for mask 6.
theorem adjacent_invader_table : ∀ u : Fin 16, ∀ b : Bool,
    pop4 u.val ≤ 2 → pay u.val + sign b > 0 →
    (u.val = 3 ∧ b = true) ∨ (u.val = 5 ∧ b = true) ∨
    u.val = 6 ∨ (u.val = 10 ∧ b = true) ∨ (u.val = 12 ∧ b = true) := by decide

-- The one-minority case is precisely the two one-bit possibilities, orientation +.
def pay2 (u : Nat) : Int := sign (u.testBit 0) + sign (u.testBit 1)
theorem single_pair_invader : ∀ u : Fin 4, ∀ b : Bool,
    (if u.val.testBit 0 then 1 else 0 : Nat) + (if u.val.testBit 1 then 1 else 0) ≤ 1 →
    pay2 u.val + sign b > 0 → (u.val = 1 ∨ u.val = 2) ∧ b = true := by decide

-- Separated pairs, each old weight one. Two positives, b=+1.
def pay4 (u : Nat) : Int := sign (u.testBit 0) + sign (u.testBit 1) +
  sign (u.testBit 2) + sign (u.testBit 3)
theorem separated_invader : ∀ u : Fin 16, ∀ b : Bool,
    pop4 u.val ≤ 2 → pay4 u.val + sign b > 0 → pop4 u.val = 2 ∧ b = true := by decide

-- h is the finite prefix path for p+q, v_i=h_i+h_(i+1).
-- For the five masks of the adjacent negative pair p=(-1,-1,1,1),
-- list v and the value t = p·v.  After an inactive pair is removed,
-- x=y=D and the old coordinates are D*v_i + b - t.
def v (u : Nat) : Int × Int × Int × Int :=
  if u = 3 then (0,0,0,0) else if u = 5 then (0,2,2,0) else
  if u = 6 then (2,4,2,0) else if u = 10 then (2,4,4,2) else (2,6,6,2)
def t (u : Nat) : Int := let (a,b,c,d) := v u; -a-b+c+d

def prefixRec (u : Nat) : Bool :=
  let (a,b,c,d) := v u
  let r0 := -1 + sign (u.testBit 0)
  let r1 := -1 + sign (u.testBit 1)
  let r2 := 1 + sign (u.testBit 2)
  let r3 := 1 + sign (u.testBit 3)
  decide (a = -r0 ∧ a-b = r0+r1 ∧ b-c = r1+r2 ∧ c-d = r2+r3 ∧ d = r3 ∧ r0+r1+r2+r3=0)

theorem adjacent_prefix_recurrence : ∀ u : Fin 16,
  (u.val = 3 ∨ u.val = 5 ∨ u.val = 6 ∨ u.val = 10 ∨ u.val = 12) → prefixRec u.val = true := by decide

theorem adjacent_witness_positive (D b : Int) (hD : 3 ≤ D) (hb : b = -1 ∨ b = 1)
    (u : Nat) (hu : (u = 3 ∧ b = 1) ∨ (u = 5 ∧ b = 1) ∨ u = 6 ∨ (u = 10 ∧ b = 1) ∨ (u = 12 ∧ b = 1)) :
    let (a,c,e,f) := v u
    let C := b-t u
    0 < C ∧ 0 < D*a+C ∧ 0 < D*c+C ∧ 0 < D*e+C ∧ 0 < D*f+C := by
  rcases hu with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | rfl | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    simp [v,t] <;> omega

-- For an individual switched pair (-,+) and q=(-,+), the cumulative
-- correction is (2,2) and its p-payoff vanishes; for the complementary pair
-- the correction is (0,0).  Both have nonnegative old weights.
theorem swapped_pair (D : Int) (hD : 3 ≤ D) :
  0 < 2*D+1 ∧ (-1 : Int)*(2*D) + 2*D = 0 ∧ 0 < D ∧ D ≠ 1 := by omega

#print axioms step_classification
#print axioms replace_reduces
#print axioms adjacent_invader_table
#print axioms single_pair_invader
#print axioms separated_invader
#print axioms adjacent_prefix_recurrence
#print axioms adjacent_witness_positive
#print axioms swapped_pair
end SparseMargin20
