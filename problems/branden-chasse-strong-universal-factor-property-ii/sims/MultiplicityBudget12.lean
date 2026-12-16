import Std

namespace MultiplicityBudget12

/-- The nonreal root counts on the two small phase perturbations total
    2(m-1) at a real zero of positive multiplicity m. The numbers of real
    perturbed roots are (1,1) for odd m and (0,2) or (2,0) for even m. -/
theorem local_split (m u v : Nat) (hm : 1 ≤ m)
    (hu : u ≤ m) (hv : v ≤ m) (hs : u + v = 2) :
    (m-u)+(m-v) = 2*(m-1) := by omega

def excess (ms : List Nat) : Nat := (ms.map (· - 1)).sum

/-- Summation of local split counts. -/
theorem sum_split (ms : List (Nat × Nat × Nat))
    (h : ∀ a ∈ ms, 1 ≤ a.1 ∧ a.2.1 ≤ a.1 ∧ a.2.2 ≤ a.1 ∧ a.2.1+a.2.2=2) :
    (ms.map (fun a => (a.1-a.2.1)+(a.1-a.2.2))).sum =
      2 * excess (ms.map Prod.fst) := by
  induction ms with
  | nil => simp [excess]
  | cons a ms ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    have hs := local_split a.1 a.2.1 a.2.2 ha.1 ha.2.1 ha.2.2.1 ha.2.2.2
    simp [excess, List.sum_cons] at ht ⊢
    omega

/-- Combining the two phase perturbations and restoring at most r real
    factors, with K the integer budget on the roots of q near the real axis. -/
theorem restore_budget (K r N E : Nat) (hr : r ≤ K)
    (h : 2*N+2*E ≤ 4*(K-r)) : N+E+r ≤ 2*K-r := by omega

/-- Adding a real factor of degree s increases the excess multiplicity by
    at most s, also when the old function does not vanish at that point. -/
theorem restore_local (m s : Nat) : (m+s-1) ≤ (m-1)+s := by omega

/-- The lower-semicontinuous height bound with a positive slack strictly
    smaller than the next integer gap prohibits any larger count. -/
theorem integer_gap (delta S eta : Rat) (k n : Nat)
    (hd : 0 < delta) (he : S+eta < (k+1 : Nat)*delta)
    (hn : (n : Rat)*delta ≤ S+eta) : n ≤ k := by
  by_cases h : n ≤ k
  · exact h
  · have hnk : k+1 ≤ n := by omega
    have hc : ((k+1 : Nat) : Rat) ≤ (n : Rat) := by exact_mod_cast hnk
    have hh := Rat.mul_le_mul_of_nonneg_right hc (Rat.le_of_lt hd)
    grind

#print axioms local_split
#print axioms sum_split
#print axioms restore_budget
#print axioms restore_local
#print axioms integer_gap
end MultiplicityBudget12
