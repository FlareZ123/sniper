import Std

namespace RainbowApprox93

inductive Color where
  | zero | red | blue
  deriving DecidableEq, Repr

def Has {n : Nat} (adj : Fin n → Fin n → Prop) (f : Fin n → Color) (v : Fin n) (c : Color) : Prop :=
  ∃ w, adj v w ∧ f w = c

def Outer {n : Nat} (adj : Fin n → Fin n → Prop) (f : Fin n → Color) : Prop :=
  ∀ v, f v = .zero → Has adj f v .red ∧ Has adj f v .blue

def Extends {n : Nat} (f g : Fin n → Color) : Prop :=
  ∀ v, f v ≠ .zero → g v = f v

def put {n : Nat} (f : Fin n → Color) (v : Fin n) (c : Color) : Fin n → Color :=
  fun w => if w = v then c else f w

theorem extends_put {n : Nat} {f g : Fin n → Color} {v : Fin n} {c : Color}
    (he : Extends f g) (hc : g v = c) : Extends (put f v c) g := by
  intro w hw
  by_cases h : w = v
  · subst w; simpa [put] using hc
  · simp [put,h] at hw ⊢
    exact he w hw

theorem outer_monotone {n : Nat} {adj : Fin n → Fin n → Prop} {f g : Fin n → Color}
    (hf : Outer adj f) (he : Extends f g) : Outer adj g := by
  intro v hv
  have hz : f v = .zero := by
    by_cases h : f v = .zero
    · exact h
    · exact False.elim (h ((he v h).symm.trans hv))
  obtain ⟨⟨r,hr,hfr⟩,⟨b,hb,hfb⟩⟩ := hf v hz
  exact ⟨⟨r,hr,(he r (by simp [hfr])).trans hfr⟩,
    ⟨b,hb,(he b (by simp [hfb])).trans hfb⟩⟩

theorem branch_complete {n : Nat} {adj : Fin n → Fin n → Prop}
    {f g : Fin n → Color} {v : Fin n} {c : Color}
    (hc : c ≠ .zero) (hmiss : ¬ Has adj f v c)
    (hg : Outer adj g) (he : Extends f g) :
    (∃ d, d ≠ .zero ∧ Extends (put f v d) g) ∨
    (∃ w, adj v w ∧ f w = .zero ∧ Extends (put f w c) g) := by
  by_cases hgv : g v = .zero
  · right
    have hgc : Has adj g v c := by
      cases c with
      | zero => exact False.elim (hc rfl)
      | red => exact (hg v hgv).1
      | blue => exact (hg v hgv).2
    obtain ⟨w,haw,hgw⟩ := hgc
    have hfw : f w = .zero := by
      by_cases h : f w = .zero
      · exact h
      · exact False.elim (hmiss ⟨w,haw,(he w h).symm.trans hgw⟩)
    exact ⟨w,haw,hfw,extends_put he hgw⟩
  · exact Or.inl ⟨g v,hgv,extends_put he rfl⟩

theorem repair_outer {n : Nat} (adj : Fin n → Fin n → Prop) (f : Fin n → Color) :
    ∃ g : Fin n → Color, Extends f g ∧ Outer adj g ∧
      ∀ v, f v = .zero → g v ≠ .zero → ¬ (Has adj f v .red ∧ Has adj f v .blue) := by
  classical
  let g : Fin n → Color := fun v => if f v = .zero ∧ ¬ (Has adj f v .red ∧ Has adj f v .blue) then .red else f v
  have he : Extends f g := by
    intro v hv; simp [g,hv]
  refine ⟨g,he,?_,?_⟩
  · intro v hv
    have hh : ¬ (f v = .zero ∧ ¬ (Has adj f v .red ∧ Has adj f v .blue)) := by
      intro h; simp [g,h] at hv
    have hz : f v = .zero := by
      change (if f v = .zero ∧ ¬ (Has adj f v .red ∧ Has adj f v .blue) then Color.red else f v) = .zero at hv
      rw [ite_eq_right hh] at hv
      exact hv
    have hgood : Has adj f v .red ∧ Has adj f v .blue := by
      apply Classical.byContradiction
      intro hb; exact hh ⟨hz,hb⟩
    obtain ⟨⟨r,hr,hfr⟩,⟨b,hb,hfb⟩⟩ := hgood
    exact ⟨⟨r,hr,(he r (by simp [hfr])).trans hfr⟩,
      ⟨b,hb,(he b (by simp [hfb])).trans hfb⟩⟩
  · intro v hz hv
    intro hgood
    apply hv
    simp [g,hz,hgood]

def NAE (a b c : Bool) : Prop := ¬ (a = b ∧ b = c)

def NAE4 (a b c d : Bool) : Prop := ¬ (a = b ∧ b = c ∧ c = d)

theorem split_nae4 (a b c d : Bool) :
    NAE4 a b c d ↔ ∃ z : Bool, NAE a b z ∧ NAE (!z) c d := by
  simp only [NAE4, NAE, Bool.exists_bool]
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem opposite_gadget (a b : Bool) :
    a ≠ b ↔ ∃ u v w : Bool, NAE a b u ∧ NAE a b v ∧ NAE a b w ∧ NAE u v w := by
  simp only [NAE, Bool.exists_bool]
  cases a <;> cases b <;> simp

theorem pow_two_ge (r : Nat) : r + 1 ≤ 2^r := by
  induction r with
  | zero => decide
  | succ r ih => rw [Nat.pow_succ]; omega

theorem search_budget (r k L : Nat) (hr : 1 ≤ r) (hk : 4*r*k ≤ L) :
    (2^(2*r)+2)^k ≤ 2^L := by
  have hb : 2 ≤ 2^(2*r) := by
    simpa using Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) (show 1 ≤ 2*r by omega)
  have hp : 2^(2*r)+2 ≤ 2^(2*r+1) := by
    rw [Nat.pow_succ]; omega
  calc
    (2^(2*r)+2)^k ≤ (2^(2*r+1))^k := Nat.pow_le_pow_left hp k
    _ = 2^((2*r+1)*k) := by rw [Nat.pow_mul]
    _ ≤ 2^L := Nat.pow_le_pow_right (by decide) (Nat.le_trans (Nat.mul_le_mul_right k (by omega : 2*r+1 ≤ 4*r)) hk)

theorem approximation_scale (r k L : Nat) (h : L < 4*k*(r+1)) :
    L < 4*k*2^r :=
  Nat.lt_of_lt_of_le h (Nat.mul_le_mul_left (4*k) (pow_two_ge r))

#print axioms extends_put
#print axioms outer_monotone
#print axioms branch_complete
#print axioms repair_outer
#print axioms split_nae4
#print axioms opposite_gadget
#print axioms search_budget
#print axioms approximation_scale

end RainbowApprox93
