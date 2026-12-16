import Std

namespace ZhaoSharpGap32

/-- Integer-scaled trace sequence: F(n) = 1000^n tr(B^n), B = [[99,99],[67,0]]. -/
def F : Nat → Nat
  | 0 => 2
  | 1 => 99000
  | n+2 => 99000 * F (n+1) + 6633000000 * F n

/-- Comparison steps for a two-term nonnegative recurrence. -/
theorem lowerStep (a b c n x y : Nat)
    (hc : c^2 ≤ a*c+b) (hx : c^n ≤ x) (hy : c^(n+1) ≤ y) :
    c^(n+2) ≤ a*y+b*x := by
  calc
    c^(n+2) = c^n*c^2 := Nat.pow_add _ _ _
    _ ≤ c^n*(a*c+b) := Nat.mul_le_mul_left _ hc
    _ = a*c^(n+1)+b*c^n := by
      rw [Nat.mul_add, Nat.pow_succ]
      ac_rfl
    _ ≤ _ := Nat.add_le_add (Nat.mul_le_mul_left _ hy) (Nat.mul_le_mul_left _ hx)

theorem upperStep (a b c n x y : Nat)
    (hc : a*c+b ≤ c^2) (hx : x ≤ c^n) (hy : y ≤ c^(n+1)) :
    a*y+b*x ≤ c^(n+2) := by
  calc
    _ ≤ a*c^(n+1)+b*c^n :=
      Nat.add_le_add (Nat.mul_le_mul_left _ hy) (Nat.mul_le_mul_left _ hx)
    _ = c^n*(a*c+b) := by
      rw [Nat.mul_add, Nat.pow_succ]
      ac_rfl
    _ ≤ c^n*c^2 := Nat.mul_le_mul_left _ hc
    _ = c^(n+2) := (Nat.pow_add _ _ _).symm

/-- Rational enclosure of the trace growth, uniform over every n >= 16. -/
theorem scaledTraceBounds (k : Nat) :
    144806^(k+16) ≤ F (k+16) ∧ F (k+16) ≤ 144807^(k+16) ∧
    144806^(k+17) ≤ F (k+17) ∧ F (k+17) ≤ 144807^(k+17) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rcases ih with ⟨hl,hu,hl',hu'⟩
    have he : F (k+18) = 99000 * F (k+17) + 6633000000 * F (k+16) := by rfl
    have hlc : 144806^2 ≤ 99000*144806+6633000000 := by decide
    have huc : 99000*144807+6633000000 ≤ 144807^2 := by decide
    have hlow : 144806^(k+18) ≤ F (k+18) := by
      rw [he]
      exact lowerStep 99000 6633000000 144806 (k+16) (F (k+16)) (F (k+17)) hlc hl hl'
    have hhigh : F (k+18) ≤ 144807^(k+18) := by
      rw [he]
      exact upperStep 99000 6633000000 144807 (k+16) (F (k+16)) (F (k+17)) huc hu hu'
    exact ⟨hl',hu',hlow,hhigh⟩

-- M = (sqrt(703) * A_q^(1/q))^(1/19).  The integer comparisons
-- express the rational bounds after positive powers and clearing denominators.
theorem lowerModule : 703 * 144806^2 * 1000000^38 > 1543993^38 * 1000^2 := by decide

theorem upperModule : 703 * 144807^2 * 1000000^38 < 1543995^38 * 1000^2 := by decide

theorem upperK4 : 5 * 1000000^4 < 1495349^4 := by decide

theorem lowerK33 : 15 * 1000000^6 > 1570417^6 := by decide

theorem maxStrictGap :
    1495349 + 24320 < 1519671 ∧ 1519671 + 24320 < 1543993 := by decide

theorem minStrictGap :
    1543995 + 13210 < 1557206 ∧ 1557206 + 13210 < 1570417 := by decide

/-- Five odd gaps for an odd-length module, with a fifth dummy port. -/
theorem fiveGaps (s t : Nat) (ht : t < s) :
    1 < 3 ∧ 3 < 5 ∧ 5 < 2*t+7 ∧ 2*t+7 < 4*s+5-2*t ∧
    1+3+5+(2*t+7)+(4*s+5-2*t) = 4*s+21 ∧
    (4*s+5-2*t) % 2 = 1 := by omega

/-- The state vector (T C)^m g, where C forbids adjacent occupied terminals.
    Starting g=(19,9), the coefficient is (28,19) dot this vector. -/
def payloadVector (a b c d : Nat) : Nat → Nat × Nat
  | 0 => (19,9)
  | n+1 =>
    let (x,y) := payloadVector a b c d n
    (a*x+b*y,c*x+d*y)

def payload (a b c d m : Nat) : Nat :=
  let (x,y) := payloadVector a b c d m
  28*x+19*y

/-- Exact terminal-state counts for the two literal ordinary simple fragments. -/
def stateCount (n : Nat) (edges : List (Nat × Nat)) (x y : Nat)
    (a b : Bool) : Nat :=
  ((List.range (2^n)).filter fun mask =>
    mask.testBit x == a && mask.testBit y == b &&
      edges.all (fun e => !(mask.testBit e.1 && mask.testBit e.2))).length

def diamondEdges : List (Nat × Nat) := [(0,2),(0,3),(1,2),(1,3),(2,3)]
def bipartiteEdges : List (Nat × Nat) :=
  [(0,4),(0,5),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5)]

theorem diamondTable :
    stateCount 4 diamondEdges 0 1 false false = 3 ∧
    stateCount 4 diamondEdges 0 1 false true = 1 ∧
    stateCount 4 diamondEdges 0 1 true false = 1 ∧
    stateCount 4 diamondEdges 0 1 true true = 1 := by decide

theorem bipartiteTable :
    stateCount 6 bipartiteEdges 0 3 false false = 7 ∧
    stateCount 6 bipartiteEdges 0 3 false true = 4 ∧
    stateCount 6 bipartiteEdges 0 3 true false = 4 ∧
    stateCount 6 bipartiteEdges 0 3 true true = 1 := by decide

/-- The state sum over a chain, retaining the leftmost fragment's terminal state.
    Each interfragment edge has allowed pairs 00,01,10. -/
def chainVector (t00 t01 t10 t11 : Nat) : Nat → Nat × Nat
  | 0 => (19,9)
  | n+1 =>
    let (x,y) := chainVector t00 t01 t10 t11 n
    (t00*(x+y)+t01*x,t10*(x+y)+t11*x)

theorem chainVector_eq (t00 t01 t10 t11 m : Nat) :
    chainVector t00 t01 t10 t11 m =
      payloadVector (t00+t01) t00 (t10+t11) t10 m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [chainVector, payloadVector, ih]
    cases payloadVector (t00+t01) t00 (t10+t11) t10 m with
    | mk x y =>
      simp only [Nat.mul_add, Nat.add_mul]
      congr 1 <;> ac_rfl

theorem chainCoefficient (t00 t01 t10 t11 m : Nat) :
    (let (x,y) := chainVector t00 t01 t10 t11 m; 19*(x+y)+9*x) =
      payload (t00+t01) t00 (t10+t11) t10 m := by
  rw [chainVector_eq, payload]
  cases payloadVector (t00+t01) t00 (t10+t11) t10 m with
  | mk x y =>
    simp only
    omega

/-- The two matrices correspond to K4 minus an edge and K3,3 minus an edge. -/
theorem noPayload : payload 4 3 2 1 0 = 703 ∧ payload 11 7 5 4 0 = 703 := by decide

set_option maxRecDepth 50000 in
set_option exponentiation.threshold 10000 in
set_option maxHeartbeats 0 in
theorem highPayload1000 :
    payload 11 7 5 4 1000 * 144806^2 * 1000000^6038 >
      1559200^6038 * 1000^2 := by decide

set_option maxRecDepth 50000 in
set_option exponentiation.threshold 10000 in
set_option maxHeartbeats 0 in
theorem lowPayload2000 :
    payload 4 3 2 1 2000 * 144807^2 * 1000000^8038 <
      1522540^8038 * 1000^2 := by decide

theorem highPayloadGap :
    1495349 + 31900 < 1527275 ∧ 1527275 + 31900 < 1559200 := by decide

theorem lowPayloadGap :
    1522540 + 23900 < 1546478 ∧ 1546478 + 23900 < 1570417 := by decide

#print axioms scaledTraceBounds
#print axioms lowerModule
#print axioms upperModule
#print axioms upperK4
#print axioms lowerK33
#print axioms maxStrictGap
#print axioms minStrictGap
#print axioms fiveGaps
#print axioms diamondTable
#print axioms bipartiteTable
#print axioms chainVector_eq
#print axioms chainCoefficient
#print axioms noPayload
#print axioms highPayload1000
#print axioms lowPayload2000
#print axioms highPayloadGap
#print axioms lowPayloadGap
end ZhaoSharpGap32
