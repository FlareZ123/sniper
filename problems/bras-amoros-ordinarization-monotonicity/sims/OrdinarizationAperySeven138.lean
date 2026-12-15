import Std

namespace OrdinarizationAperySeven138

/-- Closure under addition by the multiplicity element, restricted to the
    interval where the genus-g low set is defined. -/
def AddStepClosed (g a : Nat) (A : Nat → Prop) : Prop :=
  ∀ x, A x → x + a ≤ g → A (x + a)

/-- Every element of a residue chain above its least element is forced into
    the low set, as long as it remains at most the genus. -/
theorem chain_mem
    {g a w : Nat} {A : Nat → Prop}
    (hclosed : AddStepClosed g a A) (hw : A w) :
    ∀ k : Nat, w + k * a ≤ g → A (w + k * a) := by
  intro k
  induction k with
  | zero =>
      intro _
      simpa using hw
  | succ k ih =>
      intro hbound
      have hbound' : w + (k * a + a) ≤ g := by simpa [Nat.succ_mul] using hbound
      have hprev : w + k * a ≤ g := by omega
      have hmem : A (w + k * a) := ih hprev
      have hnext : (w + k * a) + a ≤ g := by omega
      have hstep := hclosed (w + k * a) hmem hnext
      simpa [Nat.succ_mul, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hstep

/-- A terminal element of an a-chain must lie in the final a-wide interval
    below g; otherwise its successor would still be in the allowed range. -/
theorem terminal_endpoint_lower_bound
    {g a z : Nat} (ha : a ≤ g) (hterminal : z + a > g) :
    g - a < z := by
  omega

/-- An element in the final a-wide interval has no a-successor remaining
    in [1,g]. -/
theorem final_interval_is_terminal
    {g a z : Nat} (ha : a ≤ g) (hfinal : g - a < z) :
    z + a > g := by
  omega

/-- The endpoint/length encoding reconstructs every member of its chain. -/
theorem endpoint_chain_reconstruction
    {g a w z : Nat} {A : Nat → Prop}
    (hclosed : AddStepClosed g a A) (hw : A w)
    (k : Nat) (hendpoint : z = w + k * a) (hz : z ≤ g) :
    ∀ j : Nat, j ≤ k → A (w + j * a) := by
  intro j hj
  apply chain_mem hclosed hw j
  have hjmul : j * a ≤ k * a := Nat.mul_le_mul_right a hj
  have hle : w + j * a ≤ w + k * a := Nat.add_le_add_left hjmul w
  have hbound : w + k * a ≤ g := by simpa [hendpoint] using hz
  exact Nat.le_trans hle hbound

end OrdinarizationAperySeven138
