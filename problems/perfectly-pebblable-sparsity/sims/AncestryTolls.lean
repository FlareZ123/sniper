import Std

namespace AncestryTolls

structure State (V : Type) where
  active : List V
  inactive : List V

def potential (w : V → Nat) (s : State V) : Nat := (s.active.map w).sum

def goodInactive (adj : V → V → Prop) (w : V → Nat) (s : State V) : Prop :=
  ∀ v ∈ s.inactive, ∀ u, adj v u → w u ≤ w v

inductive Move (adj : V → V → Prop) : State V → State V → Prop where
  | pair (A I : List V) (v u : V) (edge : adj v u) :
      Move adj ⟨v :: v :: A, I⟩ ⟨u :: A, I⟩
  | mixed (A I : List V) (v u : V) (edge : adj v u) :
      Move adj ⟨v :: A, v :: I⟩ ⟨u :: A, I⟩
  | permute (A A' I I' : List V) (pa : A.Perm A') (pi : I.Perm I') :
      Move adj ⟨A, I⟩ ⟨A', I'⟩

-- Local list semantics: two active inputs, or one active and one original singleton.
theorem Move.good {adj : V → V → Prop} {w : V → Nat} {s t : State V}
    (h : Move adj s t) (g : goodInactive adj w s) : goodInactive adj w t := by
  cases h with
  | pair => exact g
  | mixed A I v u edge =>
    intro x hx y hy
    exact g x (List.mem_cons_of_mem v hx) y hy
  | permute A A' I I' pa pi =>
    intro x hx y hy
    exact g x (pi.mem_iff.mpr hx) y hy

theorem Move.nonempty {adj : V → V → Prop} {s t : State V}
    (h : Move adj s t) (ha : s.active ≠ []) : t.active ≠ [] := by
  cases h with
  | pair => simp
  | mixed => simp
  | permute A A' I I' pa pi =>
    intro hnil
    have hl := pa.length_eq
    simp at hnil
    have hh : A' = [] := hnil
    rw [hh] at hl
    have : A = [] := List.length_eq_zero_iff.mp hl
    exact ha this

theorem perm_sum {A B : List Nat} (h : A.Perm B) : A.sum = B.sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp; omega
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem Move.nonincrease {adj : V → V → Prop} {w : V → Nat} {s t : State V}
    (h : Move adj s t) (g : goodInactive adj w s)
    (ratio : ∀ v u, adj v u → w u ≤ 2 * w v) : potential w t ≤ potential w s := by
  cases h with
  | pair A I v u edge =>
    have he := ratio v u edge
    simp [potential]
    omega
  | mixed A I v u edge =>
    have he := g v (by simp) u edge
    simp [potential]
    omega
  | permute A A' I I' pa pi =>
    exact Nat.le_of_eq (perm_sum (pa.map w)).symm

-- Exact loss on the two charged graph events.
theorem pair_component_loss (w : V → Nat) (A I : List V) (v u : V) (a : Nat)
    (hv : w v = 2*a) (hu : w u = a) :
    potential w ⟨u :: A,I⟩ + a ≤ potential w ⟨v :: v :: A,I⟩ := by
  simp [potential, hv, hu]
  omega

theorem mixed_component_loss (w : V → Nat) (A I : List V) (v u : V) (a : Nat)
    (hv : w v = 2*a) (hu : w u = a) :
    potential w ⟨u :: A,I⟩ + a = potential w ⟨v :: A,v :: I⟩ := by
  simp [potential, hv, hu]
  omega

theorem root_return_loss (w : V → Nat) (A I : List V) (v r : V)
    (hv : w v = 2) (hr : w r = 1) :
    potential w ⟨r :: A,I⟩ + 3 = potential w ⟨v :: v :: A,I⟩ := by
  simp [potential, hv, hr]
  omega

-- Ledger for a trace with distinct charges. The graph argument assigns one
-- component-exit charge per eliminated component and one root-return charge;
-- these may not be assigned to the same move. Uncharged moves merely decrease W.
inductive Ledger (a : Nat) : Nat → Nat → Nat → Nat → Prop where
  | nil (W : Nat) : Ledger a W W 0 0
  | free {W X Y c r : Nat} (h : Ledger a W X c r) (step : Y ≤ X) :
      Ledger a W Y c r
  | component {W X Y c r : Nat} (h : Ledger a W X c r) (step : Y+a ≤ X) :
      Ledger a W Y (c+1) r
  | root {W X Y c r : Nat} (h : Ledger a W X c r) (step : Y+3 ≤ X) :
      Ledger a W Y c (r+1)

theorem Ledger.budget {a W X c r : Nat} (h : Ledger a W X c r) :
    X + a*c + 3*r ≤ W := by
  induction h with
  | nil => simp
  | free h step ih => omega
  | component h step ih => rw [Nat.mul_add]; omega
  | root h step ih => rw [Nat.mul_add]; omega

-- Final state outside S: all k components and a return to the root charged.
theorem outside_impossible {a k X c r : Nat}
    (h : Ledger a (a*k+3) X c r) (hc : k ≤ c) (hr : 1 ≤ r) (pos : 1 ≤ X) : False := by
  have hb := h.budget
  have hm := Nat.mul_le_mul_left a hc
  omega

-- Final state inside S: all but the surviving component charged; active
-- pebble there has weight at least 2a.
theorem inside_impossible {a k X c r : Nat}
    (ha : 1 ≤ a) (h : Ledger a (a*(k+1)+3) X c r)
    (hc : k ≤ c) (hr : 1 ≤ r) (pos : 2*a ≤ X) : False := by
  have hb := h.budget
  have hm := Nat.mul_le_mul_left a hc
  rw [Nat.mul_add] at hb
  omega

-- Exact odd-root parity: a positive odd pile cannot be emptied by subtracting
-- pairs alone. Any complete emptying therefore requires an incoming move.
theorem odd_root_not_empty (M out : Nat) (hodd : M % 2 = 1) (hempty : M = 2*out) : False := by omega

theorem shell_mass_odd (a k : Nat) (ha : a % 2 = 0) : (a*k+3) % 2 = 1 := by
  simp [Nat.add_mod, Nat.mul_mod, ha]

#print axioms perm_sum
#print axioms Move.good
#print axioms Move.nonempty
#print axioms Move.nonincrease
#print axioms pair_component_loss
#print axioms mixed_component_loss
#print axioms root_return_loss
#print axioms Ledger.budget
#print axioms outside_impossible
#print axioms inside_impossible
#print axioms odd_root_not_empty
#print axioms shell_mass_odd

end AncestryTolls
