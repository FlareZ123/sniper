import Std

set_option warningAsError true
set_option linter.unusedVariables false
namespace IntervalParity85

-- A proper interval event model with distinct integral event positions.
-- true = open, false = close; close/open have opposite parity (even degree).
variable {V : Type}
structure Model (V : Type) where
  ev : Nat → Bool
  op : V → Nat
  cl : V → Nat
  openEvent : ∀ v, ev (op v) = true
  closeEvent : ∀ v, ev (cl v) = false
  opposite : ∀ v, op v % 2 ≠ cl v % 2
  ordered : ∀ v, op v < cl v

def Model.Active (M : Model V) (v : V) (i : Nat) : Prop :=
  M.op v ≤ i ∧ i < M.cl v

def Model.Overlap (M : Model V) (v w : V) : Prop :=
  M.op v < M.cl w ∧ M.op w < M.cl v

-- For an alternating event segment, the persistent open parity is phase.
def Model.phase (M : Model V) (i : Nat) : Nat :=
  if M.ev i then 1 - i % 2 else i % 2

def Model.charge (M : Model V) (i : Nat) : Nat :=
  if M.ev i = false ∧ M.ev (i+1) = false then 1 else 0

def Model.charges (M : Model V) (s : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => M.charges s n + M.charge (s+n)

inductive Walk (M : Model V) : V → V → Nat → Prop
  | refl (v : V) : Walk M v v 0
  | step {u v w : V} {n : Nat} : Walk M u v n → M.Overlap v w → Walk M u w (n+1)

theorem overlap_of_active (M : Model V) {v w : V} {i : Nat}
    (hv : M.Active v i) (hw : M.Active w i) : M.Overlap v w := by
  unfold Model.Active at hv hw
  unfold Model.Overlap
  omega

theorem phase_lt_two (M : Model V) (i : Nat) : M.phase i < 2 := by
  unfold Model.phase
  split <;> omega

theorem alternate_phase (M : Model V) (i : Nat)
    (h : M.ev i ≠ M.ev (i+1)) : M.phase i = M.phase (i+1) := by
  cases h₀ : M.ev i <;> cases h₁ : M.ev (i+1) <;>
    simp [Model.phase, h₀, h₁] at * <;> omega

-- No close of the persistent parity can remove its interval, and an
-- open event cannot simultaneously be its close.
theorem persist (M : Model V) {v : V} {i : Nat}
    (ha : M.Active v i) (hp : M.op v % 2 = M.phase (i+1)) :
    M.Active v (i+1) := by
  unfold Model.Active at *
  refine ⟨by omega, ?_⟩
  by_cases hc : i+1 < M.cl v
  · exact hc
  exfalso
  have he : M.cl v = i+1 := by omega
  have hclose : M.ev (i+1) = false := by rw [←he]; exact M.closeEvent v
  have hpar : M.op v % 2 = M.cl v % 2 := by
    simpa [Model.phase, hclose, he] using hp
  exact M.opposite v hpar

-- A new bridge chosen after a close already existed just before that
-- close, so it overlaps the old bridge.
theorem active_before_close (M : Model V) {v : V} {i : Nat}
    (hclose : M.ev (i+1) = false) (ha : M.Active v (i+1)) :
    M.Active v i := by
  unfold Model.Active at *
  have hne : M.op v ≠ i+1 := by
    intro h
    have hh := M.openEvent v
    rw [h, hclose] at hh
    contradiction
  omega

-- The exact charge is one per adjacent CC. In an event window with no
-- OO, given both opening parities active after every CC, construct a
-- walk to a persistent interval at the final event.
theorem bridge_walk (M : Model V) (s n : Nat) (v : V)
    (ha : M.Active v s) (hp : M.op v % 2 = M.phase s)
    (hOO : ∀ i, s ≤ i → i < s+n → ¬(M.ev i = true ∧ M.ev (i+1) = true))
    (hCC : ∀ i, s ≤ i → i < s+n → M.ev i = false → M.ev (i+1) = false →
      ∃ w, M.Active w (i+1) ∧ M.op w % 2 = M.phase (i+1)) :
    ∃ w, M.Active w (s+n) ∧ M.op w % 2 = M.phase (s+n) ∧
      Walk M v w (M.charges s n) := by
  induction n with
  | zero => exact ⟨v, by simpa using ha, by simpa using hp, Walk.refl v⟩
  | succ n ih =>
    obtain ⟨w, hw, hwp, hwalk⟩ := ih
      (fun i h1 h2 => hOO i h1 (by omega))
      (fun i h1 h2 => hCC i h1 (by omega))
    have he : s+(n+1) = s+n+1 := by omega
    by_cases h : M.ev (s+n) = M.ev (s+n+1)
    · have h0 : M.ev (s+n) = false := by
        cases hh : M.ev (s+n)
        · rfl
        · exfalso
          exact hOO (s+n) (by omega) (by omega) ⟨hh,h.symm.trans hh⟩
      have h1 : M.ev (s+n+1) = false := h.symm.trans h0
      obtain ⟨x, hx, hxp⟩ := hCC (s+n) (by omega) (by omega) h0 h1
      refine ⟨x, by simpa [he] using hx, by simpa [he] using hxp, ?_⟩
      have hov := overlap_of_active M hw (active_before_close M h1 hx)
      simpa [Model.charges, Model.charge, h0, h1] using Walk.step hwalk hov
    · have hphase := alternate_phase M (s+n) h
      have hp' : M.op w % 2 = M.phase (s+n+1) := hwp.trans hphase
      have hw' := persist M hw hp'
      refine ⟨w, by simpa [he] using hw', by simpa [he] using hp', ?_⟩
      have hnot : ¬(M.ev (s+n) = false ∧ M.ev (s+n+1) = false) := by
        intro hh; exact h (hh.1.trans hh.2.symm)
      simpa [Model.charges, Model.charge, hnot] using hwalk

-- Both colors exist whenever the active counts differ by at most one
-- and at least two intervals are active. This follows for FIFO even
-- degree event words from cancellation of complete opposite-parity
-- open/close pairs in the prefix.
theorem both_colors (a b : Nat) (h1 : a ≤ b+1) (h2 : b ≤ a+1)
    (h3 : 2 ≤ a+b) : 0 < a ∧ 0 < b := by omega

theorem terminal_charge_bound (z used tail : Nat) (h : used + tail ≤ z)
    (ht : 2 ≤ tail) : z + used ≤ 2*z - 2 := by omega

#print axioms overlap_of_active
#print axioms phase_lt_two
#print axioms alternate_phase
#print axioms persist
#print axioms active_before_close
#print axioms bridge_walk
#print axioms both_colors
#print axioms terminal_charge_bound
end IntervalParity85
