import Std

namespace AxisFreeComponents1

/-- Lower-order Ramanujan l1 bound: one nonzero nonunit plus the primitive row. -/
theorem lowerOrderBound (q a b : Nat) (ha : 3*a ≤ 2*q) (hb : 9*b ≤ 2*q) :
    a+b ≤ q := by omega

/-- Divisibility through two trace gaps. -/
theorem traceSplit (P a b c d : Int)
    (h : P ∣ a+b-c-d) (h2 : P ∣ b-d) : P ∣ a-c := by
  have he : a+b-c-d-(b-d)=a-c := by omega
  have hh := Int.dvd_sub h h2
  rwa [he] at hh

/-- The determinant and trace force the half-exponent root product. -/
theorem rootProduct (P a b c d : Int)
    (hs : P ∣ a+b-c-d) (hp : P ∣ a*b-c*d) : P ∣ (c-a)*(c-b) := by
  have h : P ∣ (a+b-c-d)*c := Int.dvd_mul_of_dvd_left hs
  have hh := Int.dvd_sub hp h
  have he : (a*b-c*d)-(a+b-c-d)*c=(c-a)*(c-b) := by grind
  rwa [he] at hh

/-- Exact trace equalities propagate the same divisibility to all two-step gaps. -/
theorem alternatingDvd (P : Int) (f : Nat → Int) (K : Nat)
    (h0 : P ∣ f 1-f 3)
    (h : ∀ j, 1 ≤ j → j ≤ K → f j+f (j+1)=f (j+2)+f (j+3)) :
    ∀ j, 1 ≤ j → j ≤ K+1 → P ∣ f j-f (j+2) := by
  intro j hj hjK
  induction j with
  | zero => omega
  | succ j ih =>
    cases j with
    | zero => exact h0
    | succ k =>
      have hj' : 1 ≤ k+1 := by omega
      have hk : k+1 ≤ K := by omega
      have hp := ih hj' (by omega)
      have ht := h (k+1) hj' hk
      have he : f (k+1+1)-f (k+1+1+2)=-(f (k+1)-f (k+1+2)) := by
        simp [Nat.add_assoc] at ht ⊢
        omega
      rw [he]
      exact Int.dvd_neg.mpr hp

/-- Exact trace equalities alternate the sign of each two-step gap. -/
theorem alternatingGap (f : Nat → Int) (K : Nat)
    (h : ∀ j, 1 ≤ j → j ≤ K → f j+f (j+1)=f (j+2)+f (j+3)) :
    ∀ j, 1 ≤ j → j ≤ K+1 →
      f j-f (j+2)=f 1-f 3 ∨ f j-f (j+2)=-(f 1-f 3) := by
  intro j hj hjK
  induction j with
  | zero => omega
  | succ j ih =>
    cases j with
    | zero => exact Or.inl rfl
    | succ k =>
      have hj' : 1 ≤ k+1 := by omega
      have hk : k+1 ≤ K := by omega
      have ht := h (k+1) hj' hk
      rcases ih hj' (by omega) with hh | hh
      · right; simp [Nat.add_assoc] at ht hh ⊢; omega
      · left; simp [Nat.add_assoc] at ht hh ⊢; omega

/-- A two-primary retained component beats the doubled zero-reference trace bound. -/
theorem twoPrimeRetained (a b : Nat) (ha : 3 ≤ a) (hb : 5 ≤ b) : 8 < a*b := by
  have h := Nat.mul_le_mul ha hb
  omega

/-- Two consecutive mixed pair matches give both two-step congruences. -/
theorem overlapBoth {α : Type} (a b c d e : α)
    (h1 : (a=c ∧ b=d) ∨ (a=d ∧ b=c))
    (h2 : (b=d ∧ c=e) ∨ (b=e ∧ c=d)) : a=c ∧ b=d := by
  rcases h1 with h | h
  · exact h
  · have hb : b=d := by
      rcases h2 with k | k
      · exact k.1
      · exact h.2.trans k.2
    exact ⟨h.1.trans (hb.symm.trans h.2), hb⟩

#print axioms lowerOrderBound
#print axioms traceSplit
#print axioms rootProduct
#print axioms alternatingDvd
#print axioms alternatingGap
#print axioms twoPrimeRetained
#print axioms overlapBoth

end AxisFreeComponents1
