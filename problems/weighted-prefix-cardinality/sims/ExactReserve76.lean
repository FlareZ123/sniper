import Std

/-! Dyadic extraction used in the protected threshold-refinement proof.
These are universal list theorems, not a finite-profile census. -/
namespace ExactReserve76

theorem perm_sum_nat {xs ys : List Nat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [List.sum_cons, ih]
  | swap x y l => simp [List.sum_cons, Nat.add_comm, Nat.add_left_comm]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

def BoundedDyadic (a : Nat) (xs : List Nat) : Prop :=
  ∀ x ∈ xs, ∃ r ≤ a, x = 2^r

-- A list of dyadic coins at most 2^a with mass at least 2^a contains
-- an exact 2^a group.  The permutation retains token multiplicity.
theorem extract_pow (a : Nat) (xs : List Nat)
    (h : BoundedDyadic a xs) (hs : 2^a <= xs.sum) :
    ∃ U V : List Nat, xs.Perm (U ++ V) ∧ U.sum = 2^a := by
  induction a generalizing xs with
  | zero =>
    cases xs with
    | nil => simp at hs
    | cons x t =>
      obtain ⟨r, hr, hx⟩ := h x (by simp)
      have hr0 : r = 0 := by omega
      subst r
      exact ⟨[x], t, by simp, by simpa using hx⟩
  | succ a ih =>
    by_cases hm : 2^(a+1) ∈ xs
    · obtain ⟨s,t,ht⟩ := List.mem_iff_append.mp hm
      refine ⟨[2^(a+1)], s++t, ?_, by simp⟩
      rw [ht]
      have hp : (s ++ [2^(a+1)]).Perm ([2^(a+1)] ++ s) := List.perm_append_comm
      simpa [List.append_assoc] using hp.append_right t
    · have hsmall : BoundedDyadic a xs := by
        intro x hx
        obtain ⟨r,hr,hxr⟩ := h x hx
        have hrne : r ≠ a+1 := by
          intro he
          apply hm
          simpa [hxr, he] using hx
        exact ⟨r, by omega, hxr⟩
      have hsum : 2^a <= xs.sum := by
        rw [Nat.pow_succ] at hs
        omega
      obtain ⟨U,V,hp,hu⟩ := ih xs hsmall hsum
      have hv : BoundedDyadic a V := by
        intro x hx
        apply hsmall x
        apply hp.mem_iff.mpr
        simp [hx]
      have hmass := perm_sum_nat hp
      rw [List.sum_append,hu] at hmass
      have hsumV : 2^a <= V.sum := by
        rw [Nat.pow_succ] at hs
        omega
      obtain ⟨U2,V2,hp2,hu2⟩ := ih V hv hsumV
      refine ⟨U++U2,V2,?_,?_⟩
      · simpa [List.append_assoc] using hp.trans (hp2.append_left U)
      · rw [List.sum_append,hu,hu2,Nat.pow_succ]
        omega

-- Multiple exact groups can be extracted, as used in the refund of
-- M-m low mass when a protected high token is exchanged for a cheaper one.
theorem extract_multiple (a n : Nat) (xs : List Nat)
    (h : BoundedDyadic a xs) (hs : n*2^a <= xs.sum) :
    ∃ U V : List Nat, xs.Perm (U ++ V) ∧ U.sum = n*2^a := by
  induction n generalizing xs with
  | zero => exact ⟨[],xs,by simp,by simp⟩
  | succ n ih =>
    have hsum : 2^a <= xs.sum := by
      rw [Nat.succ_mul] at hs
      omega
    obtain ⟨U,V,hp,hu⟩ := extract_pow a xs h hsum
    have hv : BoundedDyadic a V := by
      intro x hx
      apply h x
      apply hp.mem_iff.mpr
      simp [hx]
    have hmass := perm_sum_nat hp
    rw [List.sum_append,hu] at hmass
    have hsumV : n*2^a <= V.sum := by
      rw [Nat.succ_mul] at hs
      omega
    obtain ⟨U2,V2,hp2,hu2⟩ := ih V hv hsumV
    refine ⟨U++U2,V2,?_,?_⟩
    · simpa [List.append_assoc] using hp.trans (hp2.append_left U)
    · rw [List.sum_append,hu,hu2,Nat.succ_mul]
      omega

-- If the lower rank threshold is above the ordinary greedy maximum,
-- it cannot become nonbinding at the next depth.
theorem binding_persists (a h h' : Nat) (ha : h < a) (hh : h' <= h+1) : h' < a+1 := by omega

-- A high token in a residual group has exactly enough mass after refund.
theorem refund_mass (M m : Nat) (h : m <= M) : m+(M-m)=M := by omega

#print axioms perm_sum_nat
#print axioms extract_pow
#print axioms extract_multiple
#print axioms binding_persists
#print axioms refund_mass
end ExactReserve76
