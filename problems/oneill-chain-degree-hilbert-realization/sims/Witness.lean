import Std

namespace WitnessModules

theorem min_translate (a b c : Nat) : min (a+c) (b+c) = min a b+c := by omega
theorem residual_translate (a b c : Nat) : a+c-min (a+c) (b+c) = a-min a b := by omega
theorem length_gap_translate (a b c : Nat) : a ≤ b ↔ a+c ≤ b+c := by omega
theorem cap_translate (a b w c : Nat) : w ≤ max a b ↔ w+c ≤ max (a+c) (b+c) := by omega

inductive Chain {V : Type} (P : V → Prop) (A : V → V → Prop)
    (dist : V → V → Nat) (N : Nat) : V → V → Prop where
  | refl (a : V) : P a → Chain P A dist N a a
  | step {a b c : V} : P a → A a b → dist a b ≤ N → Chain P A dist N b c → Chain P A dist N a c

theorem chain_trans {V : Type} {P : V → Prop} {A : V → V → Prop}
    {d : V → V → Nat} {N : Nat} {a b c : V}
    (p : Chain P A d N a b) (q : Chain P A d N b c) : Chain P A d N a c := by
  induction p with
  | refl _ _ => exact q
  | step hp ha hd _ ih => exact .step hp ha hd (ih q)

theorem chain_end {V : Type} {P : V → Prop} {A : V → V → Prop}
    {d : V → V → Nat} {N : Nat} {a b : V} (p : Chain P A d N a b) : P b := by
  induction p with
  | refl _ hp => exact hp
  | step _ _ _ _ ih => exact ih

theorem refine_all {V : Type} {P : V → Prop} {A : V → V → Prop}
    {d : V → V → Nat} (J : Nat)
    (href : ∀ a b, P a → P b → A a b → J < d a b → Chain P A d (d a b-1) a b) :
    ∀ N a b, Chain P A d N a b → Chain P A d J a b := by
  intro N
  induction N using Nat.strongRecOn with
  | ind N ih =>
    intro a b p
    induction p with
    | refl a hp => exact .refl a hp
    | step hp ha hd tail htail =>
      rename_i a b c
      have hb : P b := by
        cases tail with
        | refl _ hx => exact hx
        | step hx _ _ _ => exact hx
      by_cases h : d a b ≤ J
      · exact .step hp ha h htail
      · have ht : d a b - 1 < N := by omega
        have pp := href a b hp hb ha (by omega)
        exact chain_trans (ih _ ht a b pp) htail

#print axioms min_translate
#print axioms residual_translate
#print axioms length_gap_translate
#print axioms cap_translate
#print axioms refine_all
end WitnessModules
