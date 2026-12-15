import Std

namespace OrdinarizationAperySeven138

/-- A low set contains its multiplicity a and is closed under adding a
    throughout the interval [1,g]. -/
def AddStepClosed (g a : Nat) (A : Nat → Prop) : Prop :=
  A a ∧ (∀ x, A x → x + a ≤ g → A (x + a))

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
      have hstep := hclosed.2 (w + k * a) hmem hnext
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


/-- Upper offsets closed under subtraction by the multiplicity eventually
    contain an offset in the minimal interval [1,a]. -/
def SubtractStepClosed (a : Nat) (B : Nat → Prop) : Prop :=
  ∀ z, a < z → B z → B (z - a)

theorem exists_minimal_offset
    {a z : Nat} {B : Nat → Prop}
    (ha : 0 < a) (hclosed : SubtractStepClosed a B)
    (hzpos : 1 ≤ z) (hz : B z) :
    ∃ t, 1 ≤ t ∧ t ≤ a ∧ B t := by
  have hAll : ∀ n t, 1 ≤ t → t ≤ n → B t →
      ∃ u, 1 ≤ u ∧ u ≤ a ∧ B u := by
    intro n
    induction n with
    | zero =>
        intro t htpos htle _
        omega
    | succ n ih =>
        intro t htpos htle hmem
        by_cases hsmall : t ≤ a
        · exact ⟨t, htpos, hsmall, hmem⟩
        · have hlarge : a < t := by omega
          have hnext : B (t - a) := hclosed t hlarge hmem
          have hnextpos : 1 ≤ t - a := by omega
          have hnextle : t - a ≤ n := by omega
          exact ih (t - a) hnextpos hnextle hnext
  exact hAll z z hzpos (Nat.le_refl z) hz


/-- Two naturals in the same residue class, ordered by size, differ by a
    nonnegative multiple of the modulus. -/
theorem same_residue_decomposition
    {a w x : Nat} (hwx : w ≤ x)
    (hmod : x % a = w % a) :
    ∃ k : Nat, x = w + k * a := by
  let k := x / a - w / a
  have hquot : w / a ≤ x / a := Nat.div_le_div_right hwx
  have hsplit : x / a = w / a + k := by
    dsimp [k]
    calc
      x / a = x / a - w / a + w / a := (Nat.sub_add_cancel hquot).symm
      _ = w / a + (x / a - w / a) := by omega
  have hx : x % a + a * (x / a) = x := Nat.mod_add_div x a
  have hw : w % a + a * (w / a) = w := Nat.mod_add_div w a
  refine ⟨k, ?_⟩
  calc
    x = x % a + a * (x / a) := hx.symm
    _ = w % a + a * (w / a + k) := by rw [hmod, hsplit]
    _ = (w % a + a * (w / a)) + a * k := by rw [Nat.mul_add, Nat.add_assoc]
    _ = w + a * k := by rw [hw]
    _ = w + k * a := by rw [Nat.mul_comm]

/-- If w is the least low-set element in a residue class, every other
    element x of that class is exactly w+k*a, and the whole intervening
    chain belongs to the low set. -/
theorem residue_class_is_chain
    {g a w x : Nat} {A : Nat → Prop}
    (hclosed : AddStepClosed g a A) (hw : A w)
    (hwx : w ≤ x) (hmod : x % a = w % a) (hx : A x) (hxg : x ≤ g) :
    ∃ k : Nat, x = w + k * a ∧ A x ∧
      (∀ j : Nat, j ≤ k → A (w + j * a)) := by
  obtain ⟨k, hk⟩ := same_residue_decomposition hwx hmod
  refine ⟨k, hk, hx, ?_⟩
  exact endpoint_chain_reconstruction hclosed hw k hk hxg


/-- A maximal member of a low-set residue chain lies in the final a-wide
    interval, because otherwise closure would force its successor. -/
theorem maximal_chain_endpoint
    {g a z : Nat} {A : Nat → Prop}
    (hclosed : AddStepClosed g a A) (ha : a ≤ g)
    (hz : A z) (hmax : ¬ A (z + a)) :
    g - a < z := by
  have hterminal : z + a > g := by
    by_cases hbound : z + a ≤ g
    · exact False.elim (hmax (hclosed.2 z hz hbound))
    · omega
  exact terminal_endpoint_lower_bound ha hterminal


/-- Inside the genus interval, membership in a fixed residue class above its
    least member is equivalent to belonging to the consecutive a-chain. -/
theorem residue_class_iff_chain
    {g a w x : Nat} {A : Nat → Prop}
    (hclosed : AddStepClosed g a A) (hw : A w)
    (hwx : w ≤ x) (hmod : x % a = w % a) (hxg : x ≤ g) :
    A x ↔ ∃ k : Nat, x = w + k * a := by
  constructor
  · intro _
    exact same_residue_decomposition hwx hmod
  · rintro ⟨k, hk⟩
    have hbound : w + k * a ≤ g := by simpa [hk] using hxg
    have hmem := chain_mem hclosed hw k hbound
    simpa [hk] using hmem

end OrdinarizationAperySeven138
