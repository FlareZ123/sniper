import Std

namespace EGUUniversal8

/-- The order-theoretic obstruction. The sequences are periodically extended.
    `a (i+1)` chooses between mates `b (i+1)` and `b i`;
    `b i` chooses between mates `a i` and `a (i+1)`. -/
theorem cyclic_bad {k : Nat} (hk : 0 < k) (a b : Nat → Rat) (ta tb : Rat)
    (ha : ∀ i, a (i+k) = a i) (hb : ∀ i, b (i+k) = b i)
    (cover : ∀ i, ta < a i ∨ tb < b i) :
    ∃ i, (ta < a (i+1) ∧ b (i+1) ≤ b i) ∨
      (tb < b i ∧ a i ≤ a (i+1)) := by
  apply Classical.byContradiction
  intro hn
  have A : ∀ i, ta < a (i+1) → b i < b (i+1) := by
    intro i hi
    apply Classical.byContradiction
    intro hh
    exact hn ⟨i, Or.inl ⟨hi, by grind⟩⟩
  have B : ∀ i, tb < b i → a (i+1) < a i := by
    intro i hi
    apply Classical.byContradiction
    intro hh
    exact hn ⟨i, Or.inr ⟨hi, by grind⟩⟩
  have propagate : ∀ i, tb < b i → tb < b (i+1) := by
    intro i hi
    apply Classical.byContradiction
    intro hh
    rcases cover (i+1) with h | h
    · have h' := A i h
      grind
    · exact hh h
  by_cases h : ∃ i, tb < b i
  · obtain ⟨i, hi⟩ := h
    have reach : ∀ j, tb < b (i+j) := by
      intro j
      induction j with
      | zero => simpa using hi
      | succ j ih => exact propagate (i+j) ih
    have down : ∀ j, 0 < j → a (i+j) < a i := by
      intro j
      induction j with
      | zero => omega
      | succ j ih =>
        intro _
        have step := B (i+j) (reach j)
        by_cases hj : 0 < j
        · have prev := ih hj
          rw [Nat.add_succ]
          grind
        · have hj0 : j = 0 := by omega
          subst j
          simpa using step
    have bad := down k hk
    rw [ha i] at bad
    grind
  · have allA : ∀ i, ta < a i := by
      intro i
      rcases cover i with hi | hi
      · exact hi
      · exact False.elim (h ⟨i, hi⟩)
    have up : ∀ j, 0 < j → b 0 < b j := by
      intro j
      induction j with
      | zero => omega
      | succ j ih =>
        intro _
        have step := A j (allA (j+1))
        by_cases hj : 0 < j
        · have prev := ih hj
          grind
        · have hj0 : j = 0 := by omega
          subst j
          exact step
    have bad := up k hk
    have eq := hb 0
    simp at eq
    rw [eq] at bad
    grind

/-- Conditional second-choice contribution under a fixed first choice. -/
def directed (x mate denom : Rat) : Rat := x * mate / denom

theorem directed_le_rate (x mate denom : Rat) (hx : 0 ≤ x)
    (hd : 0 < denom) (hm : mate ≤ denom) : directed x mate denom ≤ x := by
  have hne : denom ≠ 0 := by grind
  apply Rat.le_of_mul_le_mul_right (c := denom) _ hd
  unfold directed
  rw [Rat.div_mul_cancel hne]
  exact Rat.mul_le_mul_of_nonneg_left hm hx

theorem bad_directed (x mate cross denom : Rat) (hx : 0 ≤ x)
    (hd : 0 < denom) (hs : mate+cross ≤ denom) (hb : mate ≤ cross) :
    directed x mate denom ≤ x - directed x mate denom := by
  have hne : denom ≠ 0 := by grind
  have hm : mate+mate ≤ denom := by grind
  have hh := Rat.mul_le_mul_of_nonneg_left hm hx
  have hh' : x*mate+x*mate ≤ x*denom := by simpa [Rat.mul_add] using hh
  have hc : directed x mate denom * denom = x*mate := by
    unfold directed
    exact Rat.div_mul_cancel hne
  apply Rat.le_of_mul_le_mul_right (c := denom) _ hd
  rw [Rat.sub_eq_add_neg, Rat.add_mul, Rat.neg_mul, hc]
  grind

/-- The quantitative bound uses disjoint off-matching first-choice budgets on the two sides. -/
theorem directed_cycle_gap_strong {k : Nat} (hk : 0 < k)
    (a b sa sb : Nat → Rat) (delta da db m : Rat)
    (ha : ∀ i, a (i+k) = a i) (hb : ∀ i, b (i+k) = b i)
    (ha0 : ∀ i, 0 ≤ a i) (hb0 : ∀ i, 0 ≤ b i)
    (hsa : ∀ i, 0 < sa i) (hsb : ∀ i, 0 < sb i)
    (hamate : ∀ i, b i ≤ sa i) (hbmate : ∀ i, a i ≤ sb i)
    (hasum : ∀ i, b (i+1)+b i ≤ sa (i+1))
    (hbsum : ∀ i, a i+a (i+1) ≤ sb i)
    (hmatch : ∀ i, m-delta ≤ directed (a i) (b i) (sa i)+directed (b i) (a i) (sb i))
    (haOff : ∀ i, a i-directed (a i) (b i) (sa i) ≤ da)
    (hbOff : ∀ i, b i-directed (b i) (a i) (sb i) ≤ db)
    (htotal : da+db ≤ delta) : m ≤ 3*delta := by
  apply Classical.byContradiction
  intro hn
  have cover : ∀ i, 2*da < a i ∨ 2*db < b i := by
    intro i
    have h1 := directed_le_rate (a i) (b i) (sa i) (ha0 i) (hsa i) (hamate i)
    have h2 := directed_le_rate (b i) (a i) (sb i) (hb0 i) (hsb i) (hbmate i)
    have hm := hmatch i
    grind
  obtain ⟨i,hi⟩ := cyclic_bad hk a b (2*da) (2*db) ha hb cover
  rcases hi with ⟨hh,hbad⟩ | ⟨hh,hbad⟩
  · have h1 := bad_directed (a (i+1)) (b (i+1)) (b i) (sa (i+1)) (ha0 _) (hsa _) (hasum i) hbad
    have h2 := haOff (i+1)
    grind
  · have h1 := bad_directed (b i) (a i) (a (i+1)) (sb i) (hb0 _) (hsb _) (hbsum i) hbad
    have h2 := hbOff i
    grind

/-- A periodic alternating residual on an odd cycle is identically zero. -/
theorem odd_cycle_residual (r : Nat → Rat) (k : Nat)
    (hperiod : ∀ i, r (i+(2*k+1)) = r i)
    (hstep : ∀ i, r (i+1)+r i = 0) : ∀ i, r i = 0 := by
  intro i
  have even : ∀ j, r (i+2*j) = r i := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      have h1 := hstep (i+2*j)
      have h2 := hstep (i+2*j+1)
      have hidx : i+2*(j+1) = i+2*j+1+1 := by omega
      rw [hidx]
      grind
  have h := hstep (i+2*k)
  have he := even k
  have hidx : i+2*k+1 = i+(2*k+1) := by omega
  rw [hidx, hperiod i, he] at h
  grind

#print axioms cyclic_bad
#print axioms directed_le_rate
#print axioms bad_directed
#print axioms directed_cycle_gap_strong
#print axioms odd_cycle_residual

end EGUUniversal8
