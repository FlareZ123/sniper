import Std

/-! Core arithmetic and block checks for height-labelled alternating supports.
The mixed-height module and Lie-ring arguments are analytic in the companion note. -/
namespace GradedTorsion40

theorem scale_kernel (p b ell z : Nat) (hp : 0 < p) (h : b ≤ ell) :
    p^ell ∣ p^(ell-b)*z ↔ p^b ∣ z := by
  have he := Nat.pow_sub_mul_pow p h
  rw [← he]
  exact ⟨Nat.dvd_of_mul_dvd_mul_left (Nat.pow_pos hp), Nat.mul_dvd_mul_left _⟩

theorem scale_kernel_all (p b ell z : Nat) (hp : 0 < p) :
    p^ell ∣ p^(ell-b)*z ↔ p^(min ell b) ∣ z := by
  by_cases h : b ≤ ell
  · rw [Nat.min_eq_right h]
    exact scale_kernel p b ell z hp h
  · have hh : ell ≤ b := by omega
    simp [Nat.min_eq_left hh, Nat.sub_eq_zero_of_le hh]

/-- The nonzero pair scale depends on the smaller height, not the global cap. -/
theorem pair_scale (p h k b z : Nat) (hp : 0 < p) :
    p^(min h k) ∣ p^(min h k-b)*z ↔ p^(min (min h k) b) ∣ z :=
  scale_kernel_all p b (min h k) z hp

/-- Independent coordinate conditions combine without introducing cross terms. -/
theorem block_constraint {X Y : Type} (P : X → Prop) (Q : Y → Prop) :
    (∃ z : X × Y, P z.1 ∧ Q z.2) ↔ (∃ x, P x) ∧ (∃ y, Q y) := by
  constructor
  · rintro ⟨⟨x,y⟩,hx,hy⟩
    exact ⟨⟨x,hx⟩,⟨y,hy⟩⟩
  · rintro ⟨⟨x,hx⟩,⟨y,hy⟩⟩
    exact ⟨(x,y),hx,hy⟩

theorem product_fiber {X₁ X₂ Y₁ Y₂ : Type} (f : X₁ → Y₁) (g : X₂ → Y₂)
    (u : Y₁) (v : Y₂) :
    ∃ (F : {z : X₁ × X₂ // (f z.1,g z.2) = (u,v)} →
        ({x : X₁ // f x = u} × {y : X₂ // g y = v}))
      (G : ({x : X₁ // f x = u} × {y : X₂ // g y = v}) →
        {z : X₁ × X₂ // (f z.1,g z.2) = (u,v)}),
      (∀ z, G (F z) = z) ∧ (∀ z, F (G z) = z) := by
  refine ⟨fun z => (⟨z.val.1, congrArg Prod.fst z.property⟩,
                    ⟨z.val.2, congrArg Prod.snd z.property⟩),
          fun z => ⟨(z.1.val,z.2.val), by
            rw [z.1.property, z.2.property]⟩, ?_, ?_⟩
  · intro z; rfl
  · intro z; rfl

#print axioms scale_kernel
#print axioms scale_kernel_all
#print axioms pair_scale
#print axioms block_constraint
#print axioms product_fiber
end GradedTorsion40
