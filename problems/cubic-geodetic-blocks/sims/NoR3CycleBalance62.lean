import Std

namespace NoR3CycleBalance62

-- A mixed R2 source 10 has a full forward extension. Its R2 target
-- has prefix bit 0 and positive backward degree, so is type 01.
theorem mixed_shift_target (a b : Nat)
    (ha : a=0) (hb : b≤1) (hback : 0 < 2-2+b) : b=1 := by omega

-- c marks the r-window of a Q, k marks a long R2 (r+1)-window.
-- L=2s-1 and cyclic indexing is encoded as L-periodicity on Nat.
def balance (c k : Nat → Nat) (s i : Nat) : Nat :=
  k i+c i+c (i+1)+c (i+s)

theorem balance_shift (c k : Nat → Nat) (s L : Nat)
    (hL : 2*s=L+1)
    (hc : ∀ i, c (i+L)=c i)
    (hk : ∀ i, k (i+L)=k i)
    (hstatus : ∀ i, c i+k i=c (i+s+1)+k (i+s))
    (i : Nat) : balance c k s (i+s)=balance c k s i := by
  have h := hstatus i
  have h2 : c (i+s+s)=c (i+1) := by
    rw [show i+s+s=(i+1)+L by omega, hc]
  unfold balance
  rw [h2]
  omega

theorem balance_adjacent (c k : Nat → Nat) (s L : Nat)
    (hL : 2*s=L+1)
    (hc : ∀ i, c (i+L)=c i)
    (hk : ∀ i, k (i+L)=k i)
    (hstatus : ∀ i, c i+k i=c (i+s+1)+k (i+s))
    (i : Nat) : balance c k s (i+1)=balance c k s i := by
  have h1 := balance_shift c k s L hL hc hk hstatus i
  have h2 := balance_shift c k s L hL hc hk hstatus (i+s)
  have h3 : balance c k s (i+s+s)=balance c k s (i+1) := by
    unfold balance
    rw [show i+s+s=(i+1)+L by omega, hk, hc]
    rw [show i+1+L+1=i+1+1+L by omega, hc]
    rw [show i+1+L+s=i+1+s+L by omega, hc]
  omega

theorem balance_constant (c k : Nat → Nat) (s L : Nat)
    (hL : 2*s=L+1)
    (hc : ∀ i, c (i+L)=c i)
    (hk : ∀ i, k (i+L)=k i)
    (hstatus : ∀ i, c i+k i=c (i+s+1)+k (i+s))
    (i : Nat) : balance c k s i=balance c k s 0 := by
  induction i with
  | zero => rfl
  | succ i ih => exact (balance_adjacent c k s L hL hc hk hstatus i).trans ih

theorem balance_one (c k : Nat → Nat) (s L : Nat)
    (hL : 2*s=L+1)
    (hc : ∀ i, c (i+L)=c i)
    (hk : ∀ i, k (i+L)=k i)
    (hstatus : ∀ i, c i+k i=c (i+s+1)+k (i+s))
    (hcbit : ∀ i, c i≤1)
    (hdbit : ∀ i, k i+c i+c (i+1)≤1)
    (hpositive : ∃ i, 0<balance c k s i)
    (hzero : ∃ i, c (i+s)=0)
    (i : Nat) : balance c k s i=1 := by
  obtain ⟨j,hj⟩ := hpositive
  obtain ⟨l,hl⟩ := hzero
  have hj' := balance_constant c k s L hL hc hk hstatus j
  have hl' := balance_constant c k s L hL hc hk hstatus l
  have hi := balance_constant c k s L hL hc hk hstatus i
  have hpos0 : 0 < balance c k s 0 := by rw [←hj']; exact hj
  have hle0 : balance c k s 0 ≤ 1 := by
    rw [←hl']
    unfold balance
    rw [hl, Nat.add_zero]
    exact hdbit l
  omega

-- If the R1 count equals the total type00 count, no long R2 remains.
theorem no_long (ones longs marked : Nat)
    (htotal : ones+longs=marked) (hbalance : ones=marked) : longs=0 := by omega

end NoR3CycleBalance62
