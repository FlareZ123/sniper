import Std

namespace CliqueBlockLifetimeAgent6

-- Entry events consume external capacity; nonentries consume distinct
-- lost adjacent blocks.
theorem eventPartition (entry nonentry steps cap degree : Nat)
    (h : entry + nonentry = steps) (he : entry <= cap)
    (hn : nonentry <= degree) : steps <= cap + degree := by
  omega

theorem lifetimeSize (steps size internal external cap : Nat)
    (hdeg : steps + 1 <= internal + external)
    (hi : internal + 1 <= size) (he : external <= cap) :
    steps + 2 <= size + cap := by
  omega

theorem lifetimeThreshold (steps size cap time : Nat)
    (h : steps + 2 <= size + cap) (ht : time <= steps)
    (hc : cap <= time) : time - cap + 1 <= size := by
  omega

theorem lossFromCoverage (q qchild covered : Nat)
    (h : qchild + covered + 1 <= q) : q - qchild >= covered + 1 := by
  omega

theorem entryStepBound (bad q cap charge : Nat)
    (hcharge : bad * charge <= cap * q) (hlarge : q <= 36 * charge)
    (hpos : 0 < charge) : bad <= 36 * cap := by
  apply Nat.le_of_mul_le_mul_right (c := charge) ?_ hpos
  calc
    bad * charge <= cap * q := hcharge
    _ <= cap * (36 * charge) := Nat.mul_le_mul_left cap hlarge
    _ = 36 * cap * charge := by ac_rfl

def tri : Nat -> Nat
  | 0 => 0
  | n+1 => tri n + (n+1)

theorem twiceTri (n : Nat) : 2 * tri n = n * (n+1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change 2 * (tri n + (n+1)) = (n+1)*(n+1+1)
    rw [Nat.mul_add, ih]
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

theorem triangularLoss (q : Nat -> Nat) (base slack : Nat)
    (h : forall t, q (base+t) + (base+t+1) <= q (base+t+1) + slack)
    (n : Nat) : q base + n*base + tri n <= q (base+n) + n*slack := by
  induction n with
  | zero => simp [tri]
  | succ n ih =>
    have step := h n
    simp only [Nat.add_mul, Nat.one_mul, tri, ← Nat.add_assoc]
    omega

end CliqueBlockLifetimeAgent6
