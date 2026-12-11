import Init

namespace HeightCap37

/-- The longest-decreasing-subsequence ending length strictly increases
along every decreasing pair. Hence equal-color positions are increasing. -/
theorem color_class_increasing {n : Nat} (p color : Fin n → Nat)
    (inj : Function.Injective p)
    (step : ∀ i j, i.val < j.val → p j < p i → color i < color j)
    {i j : Fin n} (hij : i.val < j.val) (hc : color i = color j) :
    p i < p j := by
  have hne : p i ≠ p j := by
    intro h
    have he := inj h
    have hv := congrArg Fin.val he
    omega
  by_cases hh : p j < p i
  · have hs := step i j hij hh
    omega
  · omega

/-- A permutation increasing in every color class is determined by the
position colors and the value colors. The rank set need not be consecutive. -/
theorem color_reconstruction {n : Nat} (p q color : Fin n → Nat)
    (vc : Nat → Nat)
    (pinj : Function.Injective p) (qinj : Function.Injective q)
    (pq : ∀ i, ∃ j, q j = p i) (qp : ∀ i, ∃ j, p j = q i)
    (pc : ∀ i, vc (p i) = color i) (qc : ∀ i, vc (q i) = color i)
    (pm : ∀ i j, i.val < j.val → color i = color j → p i < p j)
    (qm : ∀ i j, i.val < j.val → color i = color j → q i < q j) :
    p = q := by
  funext i
  have hh : ∀ a : Nat, ∀ j : Fin n, j.val = a → p j = q j := by
    intro a
    induction a using Nat.strongRecOn with
    | ind a ih =>
      intro j hj
      by_cases hlt : p j < q j
      · obtain ⟨l, hl⟩ := pq j
        have hc : color l = color j := by
          rw [← qc l, hl, pc j]
        have hlj : l.val < j.val := by
          by_cases h : j.val < l.val
          · have hm := qm j l h hc.symm
            omega
          · by_cases hv : l.val = j.val
            · have he : l = j := Fin.ext hv
              subst l
              omega
            · omega
        have he := ih l.val (by omega) l rfl
        have same : l = j := pinj (he.trans hl)
        have hv := congrArg Fin.val same
        omega
      · by_cases hgt : q j < p j
        · obtain ⟨l, hl⟩ := qp j
          have hc : color l = color j := by
            rw [← pc l, hl, qc j]
          have hlj : l.val < j.val := by
            by_cases h : j.val < l.val
            · have hm := pm j l h hc.symm
              omega
            · by_cases hv : l.val = j.val
              · have he : l = j := Fin.ext hv
                subst l
                omega
              · omega
          have he := ih l.val (by omega) l rfl
          have same : l = j := qinj (he.symm.trans hl)
          have hv := congrArg Fin.val same
          omega
        · omega
  exact hh i.val i rfl

/-- A strictly rising list of colors from [lo,hi) has at most hi-lo entries. -/
def rising : List Nat → Prop
  | [] => True
  | a :: xs => (∀ b ∈ xs, a < b) ∧ rising xs

theorem rising_length (xs : List Nat) (lo hi : Nat)
    (h : ∀ x ∈ xs, lo ≤ x ∧ x < hi) (hr : rising xs) :
    xs.length ≤ hi - lo := by
  induction xs generalizing lo with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, a + 1 ≤ x ∧ x < hi := by
      intro x hx
      have hs := h x (by simp [hx])
      have hb := hr.1 x hx
      omega
    have hl := ih (a + 1) ht hr.2
    simp only [List.length_cons]
    omega

/-- At a middle-token event, two pending openings in index order cannot
have increasing closing ranks: the earlier middle would already be due. -/
theorem pending_decreasing {n : Nat} (rank : Fin n → Nat)
    (pending : Fin n → Prop) (inj : Function.Injective rank)
    (due : ∀ i j, i.val < j.val → rank i < rank j → pending j → ¬ pending i)
    {i j : Fin n} (hij : i.val < j.val) (hi : pending i) (hj : pending j) :
    rank j < rank i := by
  have hne : rank i ≠ rank j := by
    intro h
    have hv := congrArg Fin.val (inj h)
    omega
  by_cases h : rank i < rank j
  · exact False.elim (due i j hij h hj hi)
  · omega

/-- If all sixteen child masses are balanced, each mass is at most 3n/4.
Here rest is the total of the other fifteen children. -/
theorem balanced_cap (n m rest : Nat) (hs : m + rest = n)
    (hr : 32 * rest ≥ 15 * n) : 4 * m ≤ 3 * n := by omega

theorem cube_gap : 3 * (11 : Nat)^3 < 4 * (10 : Nat)^3 := by decide

#print axioms color_class_increasing
#print axioms color_reconstruction
#print axioms rising_length
#print axioms pending_decreasing
#print axioms balanced_cap
#print axioms cube_gap

end HeightCap37
