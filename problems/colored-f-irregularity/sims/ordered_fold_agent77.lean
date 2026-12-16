import Std

/-! Core forced-lift lemma for the ordered-fold certificate.
Only the finite hierarchy argument is formalized here; the star seed existence
and the final mathematical interpretation of literal colored embeddings are
analytic (see ordered-fold-agent77.md). -/
namespace OrderedFold

inductive Vertex where
  | center (component id : Nat)
  | leaf (component id : Nat)
  | slot (level block : Nat)
  deriving DecidableEq, Repr

def block (i t : Nat) : Nat := i / 2^(t+1)

/-- The hierarchy's block index at an earlier level determines that at a later level. -/
theorem block_nesting (i s t : Nat) (h : s ≤ t) :
    block i s / 2^(t-s) = block i t := by
  unfold block
  rw [Nat.div_div_eq_div_mul, ← Nat.pow_add]
  congr 2
  omega

/-- A predecessor of a level-t slot is either a seed vertex in a specified
component or an earlier slot with its specified index. This condition is implied
by the host edge rule (with the label conditions omitted, since they only
restrict the permitted edges further). -/
def predecessor (w : Vertex) (t b : Nat) : Prop :=
  match w with
  | .center i _ => b = block i t
  | .leaf i _ => b = block i t
  | .slot s a => s < t ∧ b = a / 2^(t-s)

/-- If all seed images are in component i and every used slot has a permitted
predecessor image, then every used slot is the unique canonical clone. -/
theorem forced_lift {α : Type} (j : α → Vertex) (i : Nat)
    (hc : ∀ x c n, j x = .center c n → c = i)
    (hl : ∀ x c n, j x = .leaf c n → c = i)
    (hp : ∀ x t b, j x = .slot t b → ∃ y, predecessor (j y) t b) :
    ∀ x t b, j x = .slot t b → b = block i t := by
  suffices h : ∀ t, ∀ x b, j x = .slot t b → b = block i t by
    exact fun x t b hx => h t x b hx
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    intro x b hx
    obtain ⟨y, hy⟩ := hp x t b hx
    cases hval : j y with
    | center c n =>
      have hci := hc y c n hval
      simp [hval, predecessor, hci] at hy
      exact hy
    | leaf c n =>
      have hci := hl y c n hval
      simp [hval, predecessor, hci] at hy
      exact hy
    | slot s a =>
      rw [hval] at hy
      change s < t ∧ b = a / 2^(t-s) at hy
      obtain ⟨hst, hb⟩ := hy
      rw [hb, ih s hst y a hval, block_nesting i s t (Nat.le_of_lt hst)]

/-- Injectivity makes each slot role available at most once in a lifted copy. -/
theorem slot_unique {α : Type} (j : α → Vertex) (i : Nat)
    (hinj : Function.Injective j)
    (hc : ∀ x c n, j x = .center c n → c = i)
    (hl : ∀ x c n, j x = .leaf c n → c = i)
    (hp : ∀ x t b, j x = .slot t b → ∃ y, predecessor (j y) t b)
    {x y : α} {t b c : Nat} (hx : j x = .slot t b) (hy : j y = .slot t c) : x = y := by
  apply hinj
  rw [hx, hy, forced_lift j i hc hl hp x t b hx,
    forced_lift j i hc hl hp y t c hy]

/-- Once there is one center and at most one occupant per retained slot,
maximal feasible leaf multiplicity excludes unused slots. -/
theorem occupancy (k m s b used : Nat)
    (hs : 1 + s + b = k) (hm : 1 + m + used = k)
    (hused : used ≤ b) (hmax : m ≤ s) : m = s ∧ used = b := by omega

#print axioms block_nesting
#print axioms forced_lift
#print axioms slot_unique
#print axioms occupancy
end OrderedFold
