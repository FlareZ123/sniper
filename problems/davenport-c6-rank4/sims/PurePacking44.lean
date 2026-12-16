import Std.Tactic

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def fanoPoints : List Nat := (List.range 7).map (·+1)
def support (m : Nat) : List Nat := fanoPoints.filter (fun v => m.testBit (v-1))
def xorSum (l : List Nat) : Nat := l.foldl (· ^^^ ·) 0

theorem fano_parities : ∀ m : Fin 128,
    xorSum (support m.val) = 0 ->
    ([0,3,4,7] : List Nat).contains (support m.val).length = true := by decide

def parity (a v : Nat) : Bool :=
  ((a &&& v).testBit 0 != (a &&& v).testBit 1) != (a &&& v).testBit 2

def walshSix (h m a : Nat) : Int :=
  ((fanoPoints.filter (· != h)).map fun v =>
    if m.testBit (v-1) != parity a v then (-1 : Int) else 1).sum

theorem fano_six_signs : ∀ h : Fin 8, h.val ≠ 0 ->
    (List.range 128).any (fun m => (List.range 8).all
      (fun a => walshSix h.val m a <= 2)) = true := by decide

theorem pure_block_penalty (p L K Z d : Int)
    (h : (8*p-2-L)-1+(Z-K)-d <= 8*p-8) : Z+5-d <= L+K := by omega
theorem pure_zero_only (p L K Z : Int)
    (hn : 8*p-2-L = Z-K) (h : 8*p-2-L <= 4*p-3) : Z+4 <= L+K := by omega
theorem exterior_pair_penalty (m k t : Int)
    (h : 2*k+2*t >= (2*m+1)+3) : k+t >= m+2 := by omega

theorem residual_triangle (p : Int) (_hp : 5 <= p) :
    3*p-3-2 >= 3*(p-2) ∧
    (p-1) <= 3*p-3-2-2*(p-2) ∧
    (2*p-3) <= 3*p-3-2-(p-2) ∧
    2*(2*p-2)-(3*p-3) = p-1 := by omega

theorem residual_coloop (p : Int) (_hp : 5 <= p) :
    3*p-4-2 = 3*(p-2) ∧
    (p-2) = 3*p-4-2-2*(p-2) ∧
    (2*p-4) = 3*p-4-2-(p-2) ∧
    2*(2*p-3)-(3*p-4) = p-2 ∧
    2*(p-2) < 2*p-3 := by omega

theorem distinct_pairs (p pairCount oddLines : Int) (hp : 5 <= p)
    (ho : oddLines <= p+1) (h : 3*p-5 = 2*pairCount+oddLines) : 2 <= pairCount := by omega
theorem distinct_residual (p : Int) (hp : 7 <= p) :
    3*p-4-5 = 3*(p-3) ∧ 1 <= p-3 ∧ p <= 2*(p-3) := by omega
theorem high_coloop_budget (p : Int) (hp : 7 <= p) :
    2 <= p-5 ∧ 3*(p-1) < 4*p-9 ∧ p+2 <= 3*p-4 := by omega
theorem slot_triangle_budget (p : Int) (hp : 5 <= p) :
    2*p-4-p = p-4 ∧ 1 <= p-4 ∧
    2*(2*p-4)+1-(p-4) = 3*p-3 := by omega
theorem slot_coloop_budget (p : Int) (hp : 7 <= p) :
    2*(2*p-5)+1-(p-5) = 3*p-4 ∧
    3*p-4 >= p+2 ∧ 2*p-5 >= p := by omega

#print axioms fano_parities
#print axioms fano_six_signs
#print axioms pure_block_penalty
#print axioms pure_zero_only
#print axioms exterior_pair_penalty
#print axioms residual_triangle
#print axioms residual_coloop
#print axioms distinct_pairs
#print axioms distinct_residual
#print axioms high_coloop_budget
#print axioms slot_triangle_budget
#print axioms slot_coloop_budget
