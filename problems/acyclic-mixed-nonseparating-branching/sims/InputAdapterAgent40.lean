import Std

/- Contracted cyclic input adapter; physical multiplicities handled in the
   manuscript. Number terminals cyclically from the chosen entry terminal. -/
namespace InputAdapter

inductive V (k : Nat) where
  | t : Fin k → V k
  | b : Fin k → V k
  | d : Fin k → V k
  deriving DecidableEq

open V

def next (i : Fin k) : Fin k :=
  if h : i.val + 1 < k then ⟨i.val + 1, h⟩ else ⟨0, by omega⟩

inductive Full (k : Nat) : V k → V k → Prop where
  | tb (i : Fin k) : Full k (.t i) (.b i)
  | bt (i : Fin k) (h : i.val + 1 < k) : Full k (.b i) (.t ⟨i.val + 1,h⟩)
  | last (i : Fin k) (h : ¬ i.val + 1 < k) : Full k (.t (next i)) (.b i)
  | td (i : Fin k) : Full k (.t i) (.d i)
  | nd (i : Fin k) : Full k (.t (next i)) (.d i)

inductive Chosen (k : Nat) : V k → V k → Prop where
  | tb (i : Fin k) : Chosen k (.t i) (.b i)
  | bt (i : Fin k) (h : i.val + 1 < k) : Chosen k (.b i) (.t ⟨i.val + 1,h⟩)
  | td (i : Fin k) : Chosen k (.t i) (.d i)

inductive Resid (k : Nat) : V k → V k → Prop where
  | tb (i : Fin k) : Resid k (.t i) (.b i)
  | bt (i : Fin k) : Resid k (.b i) (.t i)
  | td (i : Fin k) : Resid k (.t i) (.d i)
  | dt (i : Fin k) : Resid k (.d i) (.t i)
  | nd (i : Fin k) : Resid k (.t (next i)) (.d i)
  | dn (i : Fin k) : Resid k (.d i) (.t (next i))

inductive Reach {α : Type} (R : α → α → Prop) (s : α) : α → Prop where
  | refl : Reach R s s
  | step {x y : α} : Reach R s x → R x y → Reach R s y

def rank : V k → Nat
  | .t i => 2 * i.val
  | .b i => 2 * i.val + 1
  | .d i => 2 * k

theorem full_increases {x y : V k} (h : Full k x y) : rank x < rank y := by
  cases h with
  | tb i => simp [rank]
  | bt i h => simp [rank] at * <;> omega
  | last i h => simp [rank, next, h] <;> omega
  | td i => simp [rank] <;> omega
  | nd i => have hh := (next i).isLt; simp [rank] <;> omega

theorem chosen_in_full {x y : V k} (h : Chosen k x y) : Full k x y := by
  cases h with
  | tb i => exact .tb i
  | bt i h => exact .bt i h
  | td i => exact .td i

theorem root_reaches_term (hk : 0 < k) (i : Fin k) :
    Reach (Chosen k) (.t ⟨0,hk⟩) (.t i) := by
  have step : ∀ n : Nat, ∀ h : n < k,
      Reach (Chosen k) (.t ⟨0,hk⟩) (.t ⟨n,h⟩) := by
    intro n
    induction n with
    | zero => intro h; exact .refl
    | succ n ih =>
      intro h
      have hn : n < k := by omega
      exact .step (.step (ih hn) (.tb ⟨n,hn⟩)) (.bt ⟨n,hn⟩ h)
  exact step i.val i.isLt

theorem chosen_spans (hk : 0 < k) (x : V k) :
    Reach (Chosen k) (.t ⟨0,hk⟩) x := by
  cases x with
  | t i => exact root_reaches_term hk i
  | b i => exact .step (root_reaches_term hk i) (.tb i)
  | d i => exact .step (root_reaches_term hk i) (.td i)

theorem chosen_no_parent_root (hk : 0 < k) (x : V k) :
    ¬ Chosen k x (.t ⟨0,hk⟩) := by
  intro h
  have hh := full_increases (chosen_in_full h)
  simp [rank] at hh

def parent : V k → V k
  | .t i => .b ⟨i.val - 1, by have := i.isLt; omega⟩
  | .b i => .t i
  | .d i => .t i

theorem chosen_parent {x z : V k} (h : Chosen k x z) : x = parent z := by
  cases h with
  | tb i => rfl
  | td i => rfl
  | bt i h => simp [parent]

theorem chosen_unique_parent {x y z : V k}
    (hx : Chosen k x z) (hy : Chosen k y z) : x = y :=
  (chosen_parent hx).trans (chosen_parent hy).symm

theorem resid_reaches_term (hk : 0 < k) (i : Fin k) :
    Reach (Resid k) (.t ⟨0,hk⟩) (.t i) := by
  have step : ∀ n : Nat, ∀ h : n < k,
      Reach (Resid k) (.t ⟨0,hk⟩) (.t ⟨n,h⟩) := by
    intro n
    induction n with
    | zero => intro h; exact .refl
    | succ n ih =>
      intro h
      have hn : n < k := by omega
      have e : next (⟨n,hn⟩ : Fin k) = ⟨n+1,h⟩ := by simp [next,h]
      have p := Reach.step (Reach.step (ih hn) (Resid.td ⟨n,hn⟩)) (Resid.dn ⟨n,hn⟩)
      rw [e] at p
      exact p
  exact step i.val i.isLt

theorem residual_spans (hk : 0 < k) (x : V k) :
    Reach (Resid k) (.t ⟨0,hk⟩) x := by
  cases x with
  | t i => exact resid_reaches_term hk i
  | b i => exact .step (resid_reaches_term hk i) (.tb i)
  | d i => exact .step (resid_reaches_term hk i) (.td i)

#print axioms full_increases
#print axioms chosen_spans
#print axioms chosen_no_parent_root
#print axioms chosen_unique_parent
#print axioms residual_spans
end InputAdapter
