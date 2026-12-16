import Std

/-!
Literal common-denominator transfer for arbitrary integer combinations of
rational entries.  L is any clearing integer; it need not be the least one.
No matrix, determinant, or recurrence is assumed to carry an uncancelled
factor: the relation is required of the actual rational entry combination.
-/

namespace ActualDenominator44

def Cleared (L : Int) (x : Rat) : Prop :=
  ∃ a : Int, (L : Rat) * x = (a : Rat)

def linearCombination : List (Int × Rat) → Rat
  | [] => 0
  | (a, x) :: xs => (a : Rat) * x + linearCombination xs

theorem cleared_integer_linear_combination (L : Int) (xs : List (Int × Rat)) :
    (∀ t : Int × Rat, t ∈ xs → Cleared L t.2) →
      Cleared L (linearCombination xs) := by
  induction xs with
  | nil =>
      intro _
      refine ⟨0, ?_⟩
      simp [linearCombination]
  | cons t xs ih =>
      rcases t with ⟨a, x⟩
      intro hall
      obtain ⟨p, hp⟩ := hall (a, x) (by simp)
      have htail : ∀ t : Int × Rat, t ∈ xs → Cleared L t.2 := by
        intro t ht
        exact hall t (by simp [ht])
      obtain ⟨q, hq⟩ := ih htail
      refine ⟨a * p + q, ?_⟩
      have hm : (L : Rat) * ((a : Rat) * x) = (a : Rat) * (p : Rat) := by
        rw [← Rat.mul_assoc, Rat.mul_comm (L : Rat) (a : Rat), Rat.mul_assoc, hp]
      simp only [linearCombination, Rat.mul_add, Rat.intCast_add, Rat.intCast_mul]
      rw [hm, hq]

theorem cleared_relation_divides (D N L : Int) (x : Rat)
    (hclear : Cleared L x) (hrel : (D : Rat) * x = (N : Rat)) : D ∣ N * L := by
  obtain ⟨a, ha⟩ := hclear
  have he : ((D * a : Int) : Rat) = ((N * L : Int) : Rat) := by
    rw [Rat.intCast_mul, Rat.intCast_mul, ← ha, ← Rat.mul_assoc,
      Rat.mul_comm (D : Rat) (L : Rat), Rat.mul_assoc, hrel,
      Rat.mul_comm (L : Rat) (N : Rat)]
  exact ⟨a, (Rat.intCast_inj.mp he).symm⟩

theorem integer_linear_denominator (D N L : Int) (xs : List (Int × Rat))
    (hall : ∀ t : Int × Rat, t ∈ xs → Cleared L t.2)
    (hrel : (D : Rat) * linearCombination xs = (N : Rat)) : D ∣ N * L :=
  cleared_relation_divides D N L (linearCombination xs)
    (cleared_integer_linear_combination L xs hall) hrel

theorem integer_linear_signed_denominator (D N L : Int) (xs : List (Int × Rat))
    (hall : ∀ t : Int × Rat, t ∈ xs → Cleared L t.2)
    (hrel : (D : Rat) * linearCombination xs = (N : Rat) ∨
      (D : Rat) * linearCombination xs = -(N : Rat)) : D ∣ N * L := by
  cases hrel with
  | inl h => exact integer_linear_denominator D N L xs hall h
  | inr h =>
      have hneg : (D : Rat) * linearCombination xs = ((-N : Int) : Rat) := by
        simpa only [Rat.intCast_neg] using h
      obtain ⟨a, ha⟩ := integer_linear_denominator D (-N) L xs hall hneg
      refine ⟨-a, ?_⟩
      grind

-- The two concrete transverse modes of the three-copy construction.
-- u,v are endpoint entries for the full chain; p,q,r are endpoint entries
-- for the shorter mode.  The shared reserve-anchor potential cancels in
-- v-u and p+q-2*r before this theorem is applied.
theorem actual_two_mode_divisibility
    (L P Q a b c d e : Int) (u v p q r : Rat)
    (hu : (L : Rat) * u = (a : Rat))
    (hv : (L : Rat) * v = (b : Rat))
    (hp : (L : Rat) * p = (c : Rat))
    (hq : (L : Rat) * q = (d : Rat))
    (hr : (L : Rat) * r = (e : Rat))
    (hfull : (P : Rat) * (v - u) = 2 ∨ (P : Rat) * (v - u) = -2)
    (hprefix : (Q : Rat) * (p + q - 2 * r) = 1 ∨
      (Q : Rat) * (p + q - 2 * r) = -1) : P ∣ 2 * L ∧ Q ∣ L := by
  have hfirst : ∀ t : Int × Rat, t ∈ [(1, v), (-1, u)] → Cleared L t.2 := by
    intro t ht
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
    rcases ht with rfl | rfl
    · exact ⟨b, hv⟩
    · exact ⟨a, hu⟩
  have hsecond : ∀ t : Int × Rat, t ∈ [(1, p), (1, q), (-2, r)] → Cleared L t.2 := by
    intro t ht
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
    rcases ht with rfl | rfl | rfl
    · exact ⟨c, hp⟩
    · exact ⟨d, hq⟩
    · exact ⟨e, hr⟩
  have hfirstValue : linearCombination [(1, v), (-1, u)] = v - u := by
    simp [linearCombination, Rat.sub_eq_add_neg, Rat.neg_mul, Rat.add_zero]
  have hsecondValue : linearCombination [(1, p), (1, q), (-2, r)] = p + q - 2 * r := by
    simp [linearCombination, Rat.sub_eq_add_neg, Rat.neg_mul, Rat.add_assoc, Rat.add_zero]
  have hP := integer_linear_signed_denominator P 2 L [(1, v), (-1, u)] hfirst
    (by simpa only [hfirstValue, Rat.intCast_ofNat] using hfull)
  have hQ := integer_linear_signed_denominator Q 1 L [(1, p), (1, q), (-2, r)] hsecond
    (by simpa only [hsecondValue, Rat.intCast_ofNat] using hprefix)
  exact ⟨hP, by simpa only [Int.one_mul] using hQ⟩

#print axioms cleared_integer_linear_combination
#print axioms integer_linear_signed_denominator
#print axioms actual_two_mode_divisibility

end ActualDenominator44
