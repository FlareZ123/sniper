import Std

set_option autoImplicit false
namespace CoronaMixed50

/-- The three possible long-gap states in an odd equality-size configuration.
    `first`/`last` mean a decorated block is unready; both are not allowed. -/
inductive GapState (V : Type) where
  | ready : V → GapState V
  | first : V → GapState V
  | last : V → GapState V
  deriving DecidableEq

/-- A decorated private b-vertex is occupied only at an unready block. -/
def Marks {V : Type} (next : V → V) (s : GapState V) (d : V) : Prop :=
  match s with
  | .ready _ => False
  | .first x => x = d
  | .last x => next x = d

/-- Necessary transition conditions for a private-b attack, derived from core
    flux conservation and donor/relay readiness.  This is an overapproximation:
    no conditions on transfers out of an all-ready gap are imposed. -/
def AttackStep {V : Type} (next : V → V) (low : V → V → Prop)
    (s : GapState V) (d : V) (z : GapState V) : Prop :=
  Marks next z d ∧
  match s with
  | .ready _ => True
  | .last x => d = x ∨ d = next x
  | .first x => d = x ∨
      (low x d ∧ z = .first d) ∨
      (¬ low x d ∧ ∃ y, z = .last y)

def AttackClosed {V : Type} (next : V → V) (low : V → V → Prop)
    (S : V → Prop) (W : GapState V → Prop) : Prop :=
  ∀ s, W s → ∀ d, S d → ∃ z, W z ∧ AttackStep next low s d z

/-- A winning state with the last position unready forces every decorated
    root to lie in the same adjacent pair. -/
theorem last_confines {V : Type} (next : V → V) (low : V → V → Prop)
    (S : V → Prop) (W : GapState V → Prop)
    (closed : AttackClosed next low S W) (x : V)
    (hx : W (.last x)) : ∀ d, S d → d = x ∨ d = next x := by
  intro d hd
  obtain ⟨z, _, hstep⟩ := closed (.last x) hx d hd
  exact hstep.2

/-- In a first-unready state, a decorated root outside the pair forces a
    last-unready state in at most two private attacks. -/
theorem first_escape_to_last {V : Type} (next : V → V)
    (low : V → V → Prop) (asym : ∀ x d, low x d → ¬ low d x)
    (S : V → Prop) (W : GapState V → Prop)
    (closed : AttackClosed next low S W) (x : V)
    (hx : W (.first x)) (sx : S x) (d : V) (sd : S d)
    (hne : d ≠ x) : ∃ y, W (.last y) := by
  obtain ⟨z, hz, hs⟩ := closed (.first x) hx d sd
  rcases hs.2 with heq | ⟨hl, rfl⟩ | ⟨_, y, rfl⟩
  · exact False.elim (hne heq)
  · obtain ⟨z', hz', hs'⟩ := closed (.first d) hz x sx
    rcases hs'.2 with heq | ⟨hl', _⟩ | ⟨_, y, rfl⟩
    · exact False.elim (hne heq.symm)
    · exact False.elim (asym x d hl hl')
    · exact ⟨y, hz'⟩
  · exact ⟨y, hz⟩

/-- The exact obstruction needed for the odd mixed-corona equality case:
    under the necessary transition rules, any nonempty attack-closed family
    with at least one decorated root confines every decoration to one pair. -/
theorem odd_equality_necessity {V : Type} (next : V → V)
    (low : V → V → Prop) (asym : ∀ x d, low x d → ¬ low d x)
    (S : V → Prop) (W : GapState V → Prop)
    (closed : AttackClosed next low S W)
    (hw : ∃ s, W s) (hs : ∃ d, S d) :
    ∃ x, ∀ d, S d → d = x ∨ d = next x := by
  classical
  obtain ⟨s, hsW⟩ := hw
  obtain ⟨d, hd⟩ := hs
  obtain ⟨z, hz, hstep⟩ := closed s hsW d hd
  cases z with
  | ready x => exact False.elim hstep.1
  | last x => exact ⟨x, last_confines next low S W closed x hz⟩
  | first x =>
    have heq : x = d := hstep.1
    have sx : S x := heq ▸ hd
    by_cases confined : ∀ e, S e → e = x ∨ e = next x
    · exact ⟨x, confined⟩
    · have ex : ∃ e, S e ∧ e ≠ x := by
        by_cases ex' : ∃ e, S e ∧ e ≠ x
        · exact ex'
        · exact False.elim (confined (fun e he => Or.inl (Classical.byContradiction (fun hne => ex' ⟨e, he, hne⟩))))
      obtain ⟨e, he, hne⟩ := ex
      obtain ⟨y, hy⟩ := first_escape_to_last next low asym S W closed x hz sx e he hne
      exact ⟨y, last_confines next low S W closed y hy⟩

/-- Forward distance in the cyclically ordered set of length n. -/
def forward (n x d : Nat) : Nat := if x ≤ d then d - x else n - x + d

/-- At odd equality the low blocks are exactly the positive even offsets
    after the first member of the unique long gap. -/
def Low (h : Nat) (x d : Fin (2*h+1)) : Prop :=
  0 < forward (2*h+1) x.val d.val ∧ forward (2*h+1) x.val d.val % 2 = 0

theorem low_asymmetric (h : Nat) (x d : Fin (2*h+1)) :
    Low h x d → ¬ Low h d x := by
  intro a b
  unfold Low forward at a b
  split at a <;> split at b <;> omega

def next (h : Nat) (x : Fin (2*h+1)) : Fin (2*h+1) :=
  ⟨(x.val+1) % (2*h+1), Nat.mod_lt _ (by omega)⟩

/-- Actual odd-cycle specialization, with literal finite cyclic vertices
    and positive-even-offset low positions. -/
theorem cycle_odd_equality_necessity (h : Nat)
    (S : Fin (2*h+1) → Prop) (W : GapState (Fin (2*h+1)) → Prop)
    (closed : AttackClosed (next h) (Low h) S W)
    (hw : ∃ s, W s) (hs : ∃ d, S d) :
    ∃ x, ∀ d, S d → d = x ∨ d = next h x :=
  odd_equality_necessity (next h) (Low h) (low_asymmetric h) S W closed hw hs

#print axioms last_confines
#print axioms first_escape_to_last
#print axioms odd_equality_necessity
#print axioms low_asymmetric
#print axioms cycle_odd_equality_necessity
end CoronaMixed50
