import Std

namespace DownsetMaxBijection

variable {P : Type} (rel : P → P → Prop)

def MaxSpec (lab : P → Nat) (m : P → Nat) : Prop :=
  (∀ x y, rel y x → lab y ≤ m x) ∧
  (∀ x, ∃ y, rel y x ∧ lab y = m x)

theorem monotone_of_max (lab m : P → Nat)
    (trans : ∀ a b c, rel a b → rel b c → rel a c)
    (h : MaxSpec rel lab m) : ∀ x y, rel x y → m x ≤ m y := by
  intro x y hxy
  obtain ⟨z, hzx, hz⟩ := h.2 x
  rw [← hz]
  exact h.1 y z (trans z x y hzx hxy)

theorem root_of_max (lab m : P → Nat)
    (refl : ∀ x, rel x x)
    (trans : ∀ a b c, rel a b → rel b c → rel a c)
    (inj : ∀ a b, lab a = lab b → a = b)
    (h : MaxSpec rel lab m) :
    ∀ x, ∃ r, m r = m x ∧ lab r = m x ∧ ∀ z, m z = m x → rel r z := by
  intro x
  obtain ⟨r, hrx, hrl⟩ := h.2 x
  have hrup := monotone_of_max rel lab m trans h r x hrx
  have hrlo := h.1 r r (refl r)
  have hre : m r = m x := by omega
  refine ⟨r, hre, hrl, ?_⟩
  intro z hz
  obtain ⟨s, hsz, hsl⟩ := h.2 z
  have hrs : r = s := inj r s (by omega)
  simpa [hrs] using hsz

theorem max_unique (lab m m' : P → Nat)
    (h : MaxSpec rel lab m) (h' : MaxSpec rel lab m') : m = m' := by
  funext x
  obtain ⟨y, hy, he⟩ := h.2 x
  obtain ⟨z, hz, he'⟩ := h'.2 x
  have h1 := h'.1 x y hy
  have h2 := h.1 x z hz
  omega

theorem inverse_max (lab f : P → Nat) (root : Nat → P)
    (fmono : ∀ x y, rel x y → f x ≤ f y)
    (below : ∀ x, rel (root (f x)) x)
    (within : ∀ x, lab x ≤ lab (root (f x)))
    (rootmono : ∀ i j, i ≤ j → lab (root i) ≤ lab (root j)) :
    MaxSpec rel lab (fun x => lab (root (f x))) := by
  constructor
  · intro x y hyx
    exact Nat.le_trans (within y) (rootmono (f y) (f x) (fmono y x hyx))
  · intro x
    exact ⟨root (f x), below x, rfl⟩

#print axioms monotone_of_max
#print axioms root_of_max
#print axioms max_unique
#print axioms inverse_max
end DownsetMaxBijection
