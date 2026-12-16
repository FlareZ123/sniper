import Std

namespace HalfFiber67

/-- A t-free subset of an affine coset has at most half the coset's cardinality.
    Abstract formulation: translation is injective, preserves the ambient coset,
    and its translate of the chosen set is disjoint from the chosen set. -/
theorem half_of_disjoint_translate {α : Type} (tau : α → α)
    (inj : ∀ a b, tau a = tau b → a = b) (A U : List α)
    (nodup : A.Nodup) (sub : A ⊆ U)
    (tsub : ∀ a, a ∈ A → tau a ∈ U)
    (disj : ∀ a b, a ∈ A → b ∈ A → a ≠ tau b) :
    A.length ≤ U.length / 2 := by
  have mapped : (A.map tau).Nodup := by
    change List.Pairwise (· ≠ ·) (A.map tau)
    rw [List.pairwise_map]
    exact nodup.imp (fun h eq => h (inj _ _ eq))
  have both : (A ++ A.map tau).Nodup := by
    rw [List.nodup_append]
    refine ⟨nodup, mapped, ?_⟩
    intro a ha b hb
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hb
    exact disj a x ha hx
  have contained : A ++ A.map tau ⊆ U := by
    intro a ha
    rcases List.mem_append.mp ha with h | h
    · exact sub h
    · obtain ⟨x, hx, rfl⟩ := List.mem_map.mp h
      exact tsub x hx
  have H := both.length_le_of_subset contained
  simp only [List.length_append, List.length_map] at H
  omega

/-- The nonorigin subbins use one more term than their individual excesses.
    The number of subbins is at most total excess. -/
theorem subbin_cost (e bins r budget : Nat)
    (hb : bins ≤ e) (h : r + 2 * e ≤ budget) :
    r + e + bins ≤ budget := by omega

/-- Once pigeonhole and aperiodic Kneser give upper/lower cardinalities,
    the first excess beyond the half-fibre cap is impossible. -/
theorem excess_impossible (h f e sz : Nat)
    (upper : sz ≤ h / 2) (lower : f + e ≤ sz)
    (excess : h / 2 < f + e) : False := by omega

/-- Odd-lift paired fibres: each side has at least f points; if there is
    a full side then the extra payment is at least min(2*f,h) per full side. -/
theorem odd_pair_payment (h f x y : Nat)
    (hx : f ≤ x) (hy : f ≤ y) (sat : h ≤ x + y)
    :
    2 * h + (if x = h then min (2 * f) h else 0) +
      (if y = h then min (2 * f) h else 0) ≤ 2 * (x + y) := by
  by_cases a : x = h <;> by_cases b : y = h <;> simp [a, b]
  all_goals omega

#print axioms half_of_disjoint_translate
#print axioms subbin_cost
#print axioms excess_impossible
#print axioms odd_pair_payment
end HalfFiber67
