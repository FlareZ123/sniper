import Std

namespace DenseBlock18

-- A maximum-weight vertex and the heaviest permitted mate.  At most b
-- ports are forbidden, and there are b+t permitted ports.
theorem pairCoverage (b t M Y D : Nat) (hy : Y <= M)
    (hD : D <= b*M + (b+t)*Y) : 2*D <= (2*b+t)*(M+Y) := by
  have h := Nat.mul_le_mul_left t hy
  calc
    2*D <= 2*(b*M+(b+t)*Y) := Nat.mul_le_mul_left 2 hD
    _ = 2*b*M + 2*b*Y + 2*t*Y := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
      omega
    _ <= 2*b*M + 2*b*Y + t*M + t*Y := by
      rw [show 2*t*Y = t*Y+t*Y by rw [Nat.mul_assoc]; omega]
      omega
    _ = (2*b+t)*(M+Y) := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
      omega

-- The witness's block was last live at L, and the witness appears at t.
theorem delayedWitness (t L C c : Nat) (h : t <= L+C) :
    t-C-c <= L-c := by omega

-- Separate internal and external witness vertices, each external witness
-- responsible for at most c events.
theorem doubleCharge (s p w L c E : Nat) (hs : p+w <= s)
    (hp : L-c <= p) (hE : E <= c*w) : c*(L-c)+E <= c*s := by
  calc
    c*(L-c)+E <= c*p+c*w := Nat.add_le_add (Nat.mul_le_mul_left c hp) hE
    _ = c*(p+w) := (Nat.mul_add c p w).symm
    _ <= c*s := Nat.mul_le_mul_left c hs

-- Every initially live block has at most d surviving vertices after
-- its first witness use; each of those can pay at most c later events.
theorem repeatBudget (c d : Nat) (counts : List Nat)
    (h : forall x, x ∈ counts -> x <= c*d) : counts.sum <= c*d*counts.length := by
  induction counts with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : forall y, y ∈ xs -> y <= c*d := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.sum_cons, List.length_cons, Nat.mul_add, Nat.mul_one]
    omega

-- No selected nonentry event can have time smaller than its increasing
-- enumeration index.  A nondecreasing reward is minimized at the prefix.
def prefixSum (g : Nat -> Nat) : Nat -> Nat
  | 0 => 0
  | n+1 => prefixSum g n + g n

theorem prefixMonotone (g f : Nat -> Nat) (h : forall i, g i <= f i) (n : Nat) :
    prefixSum g n <= prefixSum f n := by
  induction n with
  | zero => simp [prefixSum]
  | succ n ih =>
    simp only [prefixSum]
    exact Nat.add_le_add ih (h n)

theorem earliestRewards (g t : Nat -> Nat)
    (hg : forall i j, i <= j -> g i <= g j)
    (ht : forall i, i <= t i) (n : Nat) :
    prefixSum g n <= prefixSum (fun i => g (t i)) n :=
  prefixMonotone g (fun i => g (t i)) (fun i => hg i (t i) (ht i)) n

-- The incremental clique lower-bound function has nondecreasing increments.
-- Extra witness vertices pay at least the increment at the base lifetime.
theorem convexIncrement (F g : Nat -> Nat)
    (hF : forall n, F (n+1) = F n + g n)
    (hg : forall i j, i <= j -> g i <= g j) (B w : Nat) :
    F B + w*g B <= F (B+w) := by
  induction w with
  | zero => simp
  | succ w ih =>
    have hn : g B <= g (B+w) := hg B (B+w) (by omega)
    have hstep : F (B+(w+1)) = F (B+w) + g (B+w) := by
      rw [← Nat.add_assoc]
      exact hF (B+w)
    rw [hstep, Nat.add_mul, Nat.one_mul]
    omega

-- A weighted global charge from c incidences per witness vertex.
theorem weightedEvents (c w D E S : Nat) (hE : E <= c*w)
    (hS : S <= E*D) : S <= c*(w*D) := by
  calc
    S <= E*D := hS
    _ <= (c*w)*D := Nat.mul_le_mul_right D hE
    _ = c*(w*D) := Nat.mul_assoc c w D

#print axioms pairCoverage
#print axioms delayedWitness
#print axioms doubleCharge
#print axioms repeatBudget
#print axioms prefixMonotone
#print axioms earliestRewards
#print axioms convexIncrement
#print axioms weightedEvents
end DenseBlock18
