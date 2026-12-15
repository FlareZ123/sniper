import Init
import Std.Tactic

namespace Overlap321Integral46

-- Bits are numbered from the youngest (least significant) end.
def Tail (b : Nat → Bool) (m : Nat) : Prop :=
  ∀ i j, i < j → j < m → b j = true → b i = true

def InverseStep (a b : Nat → Bool) (n : Nat) : Prop :=
  ∃ cut : Nat, ∀ i, i+1 < n → b i = (if i < cut then a (i+1) else false)

theorem tail_step {a b : Nat → Bool} {n m : Nat} (hm : m ≤ n)
    (ha : Tail a m) (hs : InverseStep a b n) : Tail b (m-1) := by
  obtain ⟨cut,hcut⟩ := hs
  intro i j hij hj hb
  have hjn : j+1 < n := by omega
  have hin : i+1 < n := by omega
  have hjc : j < cut := by
    rw [hcut j hjn] at hb
    split at hb
    · assumption
    · contradiction
  have hic : i < cut := by omega
  have haj : a (j+1) = true := by simpa [hcut j hjn,hjc] using hb
  have hai : a (i+1) = true := ha (i+1) (j+1) (by omega) (by omega) haj
  simpa [hcut i hin,hic] using hai

theorem tail_restrict {b : Nat → Bool} {m k : Nat} (h : Tail b m)
    (hk : k ≤ m) : Tail b k := by
  intro i j hij hj hb
  exact h i j hij (by omega) hb

theorem special_tail (n j : Nat) : Tail (fun i => (i < j || i == n-1)) (n-1) := by
  intro i k hik hk hb
  simp only [Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq] at hb ⊢
  omega

theorem path_tail (b : Nat → Nat → Bool) (n m : Nat) (hm : m ≤ n)
    (hstart : Tail (b 0) m)
    (hsteps : ∀ t, InverseStep (b t) (b (t+1)) n) (r : Nat) :
    Tail (b r) (m-r) := by
  induction r with
  | zero => simpa using hstart
  | succ r ih =>
    have h := tail_step (n := n) (m := m-r) (by omega) ih (hsteps r)
    have e : m-(r+1) = m-r-1 := by omega
    rw [e]
    exact h

-- If an inverse path of j steps touches a special mask at any positive
-- step e, then its endpoint is monotone on the last n-j bits.
theorem pole_endpoint_tail (b : Nat → Nat → Bool) (n j e l : Nat)
    (he : 0 < e) (hej : e ≤ j)
    (hs : b e = (fun i => (i < l || i == n-1)))
    (hsteps : ∀ t, InverseStep (b t) (b (t+1)) n) : Tail (b j) (n-j) := by
  have hstart : Tail (b e) (n-1) := by rw [hs]; exact special_tail n l
  have h := path_tail (fun r => b (e+r)) n (n-1) (by omega) (by simpa using hstart)
    (fun t => by simpa [Nat.add_assoc] using hsteps (e+t)) (j-e)
  have heq : e+(j-e) = j := by omega
  rw [heq] at h
  exact tail_restrict h (by omega)

-- Bit propagation and the short-cycle obstruction for a special mask
-- with 1 <= l <= n-2.  The separate single-high and all-high cases use
-- the explicit inverse row formula in the mathematical manuscript.
theorem propagate (b : Nat → Nat → Bool) (n : Nat)
    (hsteps : ∀ t, InverseStep (b t) (b (t+1)) n) (r i : Nat)
    (hi : i+r < n) (hb : b r i = true) : b 0 (i+r) = true := by
  induction r generalizing i with
  | zero => simpa using hb
  | succ r ih =>
    obtain ⟨cut,hcut⟩ := hsteps r
    rw [hcut i (by omega)] at hb
    split at hb
    · have h := ih (i+1) (by omega) hb
      have e : i+1+r = i+(r+1) := by omega
      rwa [e] at h
    · contradiction

theorem no_short_special_cycle (b : Nat → Nat → Bool) (n l r : Nat)
    (hl : 0 < l) (hln : l < n-1) (hr : 0 < r) (hrn : r < n-1)
    (hs : b 0 = (fun i => (i < l || i == n-1)))
    (hsteps : ∀ t, InverseStep (b t) (b (t+1)) n) : b r ≠ b 0 := by
  intro hcycle
  by_cases h : r < l
  · have hb : b r (l-r) = true := by
      rw [hcycle,hs]; simp; omega
    have hp := propagate b n hsteps r (l-r) (by omega) hb
    rw [hs] at hp
    have e : l-r+r = l := by omega
    rw [e] at hp
    simp at hp
    omega
  · have hb : b r 0 = true := by rw [hcycle,hs]; simp; omega
    have hp := propagate b n hsteps r 0 (by omega) hb
    rw [hs] at hp
    simp at hp
    omega

#print axioms tail_step
#print axioms tail_restrict
#print axioms special_tail
#print axioms path_tail
#print axioms pole_endpoint_tail
#print axioms propagate
#print axioms no_short_special_cycle
end Overlap321Integral46
