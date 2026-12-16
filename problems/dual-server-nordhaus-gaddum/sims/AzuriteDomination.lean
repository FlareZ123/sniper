import Std
namespace AzuriteDomination

-- Multiplying expectations by 3 gives integral linear inequalities.
theorem fourTraceBounds (x0 x1 x2 x3 M g c : Nat)
    (hs : x0 + x1 + x2 + x3 = M)
    (he : x1 + 2*x2 + 3*x3 ≥ 4*c)
    (hr : x2 + 3*x3 ≥ 3*g) :
    6*x0 + 3*x1 + x2 + 8*c ≤ 6*M ∧
    6*x0 + 3*x1 + x2 + 6*g ≤ 6*M := by omega

theorem threeTraceBounds (x0 x1 x2 M g c : Nat)
    (hs : x0 + x1 + x2 = M)
    (he : x1 + 2*x2 ≥ 3*c)
    (hr : x1 + 3*x2 ≥ 3*g) :
    2*(6*x0 + 3*x1 + x2) + 15*c ≤ 12*M ∧
    6*x0 + 3*x1 + x2 + 5*g ≤ 6*M := by omega

theorem onlyOneColorDeficient {V T : Type} (N : V → T → Prop) (red blue : T → Prop)
    (hcover : ∀ t, red t ∨ blue t)
    (hne : ∀ v, ∃ t, N v t)
    (hpair : ∀ x y, x ≠ y → ∃ t, N x t ∧ N y t) :
    ¬ ((∃ x, ∀ t, N x t → ¬red t) ∧ (∃ y, ∀ t, N y t → ¬blue t)) := by
  intro h
  obtain ⟨⟨x,hx⟩,⟨y,hy⟩⟩ := h
  by_cases e : x = y
  · subst y
    obtain ⟨t,ht⟩ := hne x
    exact (hcover t).elim (hx t ht) (hy t ht)
  · obtain ⟨t,htx,hty⟩ := hpair x y e
    exact (hcover t).elim (hx t htx) (hy t hty)

#print axioms fourTraceBounds
#print axioms threeTraceBounds
#print axioms onlyOneColorDeficient
end AzuriteDomination
