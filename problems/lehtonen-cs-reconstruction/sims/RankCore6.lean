import Std

namespace RankCore

-- A nonempty finite rank set cannot equal its own translate.
theorem no_shift_fixed (Q : Nat → Prop) (h : Nat)
    (bounded : ∀ i, Q i → i ≤ h)
    (nonempty : ∃ i, Q i)
    (shift : ∀ i, Q (i+1) ↔ Q i) : False := by
  obtain ⟨i, hi⟩ := nonempty
  have run : ∀ d : Nat, Q (i+d) := by
    intro d
    induction d with
    | zero => simpa using hi
    | succ d ih => exact (shift (i+d)).2 ih
  have bad := bounded (i+h+1) (run (h+1))
  omega

-- The two late-star comparisons would force a finite set to be a translate of itself.
theorem late_star_rank_obstruction (Q : Nat → Prop) (h : Nat)
    (bounded : ∀ i, Q i → 1 ≤ i ∧ i ≤ h)
    (nonempty : ∃ i, Q i)
    (reflect : ∀ i, i ≤ h → (Q i ↔ Q (h-i)))
    (second : ∀ i, i < h → (Q (i+1) ↔ Q (h-i))) : False := by
  apply no_shift_fixed Q h (fun i hi => (bounded i hi).2) nonempty
  intro i
  by_cases hi : i < h
  · exact (second i hi).trans (reflect i (Nat.le_of_lt hi)).symm
  · constructor
    · intro qi
      have := (bounded (i+1) qi).2
      omega
    · intro qi
      have qi_le := (bounded i qi).2
      have eq : i = h := by omega
      subst i
      have q0 := (reflect h (Nat.le_refl h)).1 qi
      have q0' : Q 0 := by simpa using q0
      have := (bounded 0 q0').1
      omega

-- The deficit arithmetic supplies the spare labels and long common intervals.
theorem deficit_bounds (k t m h n B0 : Nat)
    (ht : 2 ≤ t) (hh : 1 ≤ h) (hm : m ≤ k)
    (hn : t*(k+1)+1 ≤ n) (hb : B0 = n+t*h)
    (hu : B0 ≤ t*k+m) :
    t*(h+1) < m ∧ 2*h+3 ≤ m ∧ h+3 ≤ m-h := by
  have he : t*(k+1) = t*k+t := by simp [Nat.mul_add]
  have he2 : t*(h+1) = t*h+t := by simp [Nat.mul_add]
  have hx : 2*(h+1) ≤ t*(h+1) := Nat.mul_le_mul_right _ ht
  omega

-- The common interval following an early special slot has enough positions
-- for the uniform two-deletion orientation lemma, up through m-1 labels.
theorem early_common_capacity (k t m h n : Nat)
    (ht : 2 ≤ t) (hh : 1 ≤ h) (hm : m ≤ k)
    (hd : 2*h+3 ≤ m) (hn : t*(k+1)+1 ≤ n) :
    m+1 ≤ n-2*t-1-h := by
  have hk : t*(k+1) = t*k+t := by simp [Nat.mul_add]
  have htk : 2*(k-1) ≤ t*(k-1) := Nat.mul_le_mul_right _ ht
  have hk2 : t*k = t*(k-1)+t := by
    have e : k = (k-1)+1 := by omega
    calc
      t*k = t*((k-1)+1) := congrArg (fun x => t*x) e
      _ = t*(k-1)+t := by simp [Nat.mul_add]
  omega

-- The number of positions left in the common late-star order, excluding
-- three blocks, the mark, and all early positions, is at least h+2.
theorem late_star_capacity (k t m h n : Nat)
    (ht : 2 ≤ t) (hh : 2 ≤ h) (hm : m ≤ k)
    (hd : t*(h+1) < m) (hn : t*(k+1)+1 ≤ n) :
    h+2 ≤ n-3*(t+1)-h := by
  have hk : t*(k+1) = t*k+t := by simp [Nat.mul_add]
  have hth : 2*(h+1) ≤ t*(h+1) := Nat.mul_le_mul_right _ ht
  have htk : t*(2*h+3) ≤ t*k := Nat.mul_le_mul_left _ (by omega)
  have he : t*(2*h+3) = t*2*h+t*3 := by
    simp [Nat.mul_add, Nat.mul_assoc]
  have h2 : 2*2*h ≤ t*2*h := Nat.mul_le_mul_right h (Nat.mul_le_mul_right 2 ht)
  omega

#print axioms no_shift_fixed
#print axioms late_star_rank_obstruction
#print axioms deficit_bounds
#print axioms early_common_capacity
#print axioms late_star_capacity
end RankCore
