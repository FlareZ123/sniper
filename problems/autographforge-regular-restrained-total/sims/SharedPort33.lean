import Std

namespace SharedPort33

-- All numbers are masks on the literal eight vertices, not abstract claims.
def bit (m i : Nat) : Bool := ((m / 2^i) % 2 == 1)
def count (n m : Nat) : Nat := ((List.range n).filter (bit m)).length

def neighborhoods : List Nat := [29,170,101,75,209,166,92,178]
def cover (s : Nat) : Nat :=
  ((List.range 8).filter (bit s)).foldl (fun c i => c ||| neighborhoods[i]!) 0

def demand (f : Nat) : Nat :=
  (if bit f 0 then 13 else 0) ||| (if bit f 1 then 208 else 0) |||
  (if bit f 2 then 2 else 0) ||| (if bit f 3 then 32 else 0)
def cost (f : Nat) : Nat :=
  (if bit f 0 then 1 else 0) + (if bit f 1 then 1 else 0) +
  (if bit f 2 || bit f 3 then 1 else 0)
def covered (s f : Nat) : Prop := (cover s &&& demand f) = demand f
instance (s f : Nat) : Decidable (covered s f) := inferInstanceAs (Decidable ((cover s &&& demand f) = demand f))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem local_cover : forall (s : Fin 256) (f : Fin 16), covered s.val f.val -> cost f.val <= count 8 s.val := by decide

def touched (p : Nat) : Nat := ((List.range 4).filter (fun j => bit p j || bit p ((j+1)%4))).length
def proper (p : Nat) : Nat := if p != 0 && p != 15 then 1 else 0

theorem cycle_bound : forall p : Fin 16, count 4 p.val + proper p.val <= touched p.val := by decide

theorem row_budget (selectedHub omittedWhole omittedPort body chosenCenter : Nat)
    (hubCount : selectedHub + omittedWhole + omittedPort = 12)
    (localBound : omittedWhole + omittedPort <= body) : 12 <= selectedHub + body + chosenCenter := by omega

theorem restrained_row_budget (selectedHub omittedWhole omittedPort body chosenCenter : Nat)
    (hubCount : selectedHub + omittedWhole + omittedPort = 12)
    (localBound : omittedWhole + omittedPort <= body)
    (extra : chosenCenter = 0 -> omittedWhole + omittedPort + 1 <= body) :
    13 <= selectedHub + body + chosenCenter := by
  by_cases h : chosenCenter = 0
  · have := extra h
    omega
  · omega

theorem row_sum (m : Nat) (rows : List Nat)
    (h : forall x, x ∈ rows -> m <= x) : m * rows.length <= rows.sum := by
  induction rows with
  | nil => simp
  | cons x xs ih =>
    have hx : m <= x := h x (by simp)
    have ht : forall y, y ∈ xs -> m <= y := by intro y hy; exact h y (by simp [hy])
    have hi := ih ht
    simp [Nat.mul_succ]
    omega

#print axioms local_cover
#print axioms cycle_bound
#print axioms row_budget
#print axioms restrained_row_budget
#print axioms row_sum

end SharedPort33
