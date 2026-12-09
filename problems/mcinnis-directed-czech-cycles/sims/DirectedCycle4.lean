import Std

namespace DirectedCycle4

inductive Reach {V : Type} (E : V → V → Prop) : V → V → Prop where
  | refl (v : V) : Reach E v v
  | tail {u v w : V} : Reach E u v → E v w → Reach E u w

theorem label_criterion {V S : Type} (E : V → V → Prop)
    (start : S → V) (close : V → S → Prop) :
    (∀ v s, close v s → ¬ Reach E (start s) v) ↔
    ∃ L : V → S → Prop,
      (∀ s, L (start s) s) ∧
      (∀ u v s, E u v → L u s → L v s) ∧
      (∀ v s, close v s → ¬ L v s) := by
  constructor
  · intro h
    exact ⟨fun v s => Reach E (start s) v, fun s => .refl _,
      fun _ _ _ e r => .tail r e, h⟩
  · rintro ⟨L, hstart, hmono, hclose⟩ v s hc hr
    apply hclose v s hc
    have hl : ∀ w, Reach E (start s) w → L w s := by
      intro w hw
      induction hw with
      | refl => exact hstart s
      | tail _ e ih => exact hmono _ _ s e ih
    exact hl v hr

theorem singleton_excludes_tight (m d h inc sing : Nat)
    (hcover : (2*m+1)*d ≤ inc) (hcap : inc + sing ≤ 2*h)
    (hs : d ≤ sing) : (m+1)*d ≤ h := by
  simp [Nat.add_mul, Nat.mul_assoc] at hcover ⊢
  omega

theorem tight_previous_matching (m d h e s : Nat)
    (hd : 0 < d) (hcover : 2*m+1 ≤ 2*e+s)
    (hstock : (2*e+s)*d ≤ 2*h)
    (htight : h < (m+1)*d) : 2*e+s = 2*m+1 := by
  by_cases he : 2*e+s = 2*m+1
  · exact he
  · have hge : 2*m+2 ≤ 2*e+s := by omega
    have hh := Nat.mul_le_mul_right d hge
    simp [Nat.add_mul, Nat.mul_assoc] at hh hstock htight
    omega

theorem triangle_stock (d : Nat) :
    d ≤ (d+1)/2+(d+1)/2 ∧
    d ≤ (d+1)/2+d/2 ∧
    (d+1)/2+(d+1)/2+d/2 = (3*d+1)/2 := by
  have hsum : (d+1)/2+d/2=d := by omega
  omega

theorem one_isolated_excludes_tight (m d h e : Nat)
    (he : e=m) (hstock : e*d+d ≤ h) : (m+1)*d ≤ h := by
  subst e
  simpa [Nat.add_mul] using hstock

theorem before_tight_stock (m e s d h : Nat)
    (hmatch : 2*e+s=2*m+1) (hs : 3≤s)
    (hstock : (e+s)*d≤h) : (m+2)*d≤h := by
  exact Nat.le_trans (Nat.mul_le_mul_right d (by omega)) hstock

#print axioms label_criterion
#print axioms singleton_excludes_tight
#print axioms tight_previous_matching
#print axioms triangle_stock
#print axioms one_isolated_excludes_tight
#print axioms before_tight_stock

end DirectedCycle4
