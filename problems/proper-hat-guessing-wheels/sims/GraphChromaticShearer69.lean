import Std

namespace GraphChromaticShearer69

/-- One pinned neighbour observation: m extensions at the removed vertex,
    exact all-miss count f and independent-hit signed sum j in the smaller game. -/
structure Fiber where
  m : Int
  f : Int
  j : Int

def sumJ (xs : List Fiber) : Int := (xs.map Fiber.j).sum
def sumD (xs : List Fiber) : Int := (xs.map fun x => x.f - x.j).sum
def weightedJ (xs : List Fiber) : Int := (xs.map fun x => x.m * x.j).sum
def weightedD (xs : List Fiber) : Int := (xs.map fun x => x.m * (x.f - x.j)).sum

/-- Positive pinning correction for both the chromatic baseline and its excess. -/
theorem pinning_sum (xs : List Fiber) (k : Int)
    (h : ∀ x ∈ xs, 0 ≤ x.j ∧ x.j ≤ x.f ∧ k ≤ x.m) :
    k * sumJ xs ≤ weightedJ xs ∧ k * sumD xs ≤ weightedD xs := by
  induction xs with
  | nil => simp [sumJ, sumD, weightedJ, weightedD]
  | cons x xs ih =>
    obtain ⟨hj, hf, hm⟩ := h x (by simp)
    obtain ⟨hJ, hD⟩ := ih (fun y hy => h y (by simp [hy]))
    have eJ := Int.mul_le_mul_of_nonneg_right hm hj
    have eD := Int.mul_le_mul_of_nonneg_right hm (Int.sub_nonneg.mpr hf)
    simp only [sumJ, sumD, weightedJ, weightedD, List.map_cons, List.sum_cons,
      Int.mul_add] at *
    exact ⟨Int.add_le_add eJ hJ, Int.add_le_add eD hD⟩

/-- The arithmetic comparison converting pinned smaller games into the two
    parent inequalities. It uses no assumptions about constant fibre sizes. -/
theorem parent_inequalities (xs : List Fiber) (k s fS fU jS jU : Int)
    (hk : 0 < k) (hs : 0 ≤ s)
    (h : ∀ x ∈ xs, 0 ≤ x.j ∧ x.j ≤ x.f ∧ k ≤ x.m)
    (hF : fS - fU ≤ s * (sumJ xs + sumD xs))
    (hJ : jS - jU = s * sumJ xs) :
    k * jS - s * weightedJ xs ≤ k * jU ∧
    k * (fS - jS) - s * weightedD xs ≤ k * (fU - jU) := by
  obtain ⟨h1,h2⟩ := pinning_sum xs k h
  have h3 := Int.mul_le_mul_of_nonneg_left h1 hs
  have h4 := Int.mul_le_mul_of_nonneg_left h2 hs
  have h5 := Int.mul_le_mul_of_nonneg_left hF (Int.le_of_lt hk)
  have e1 : k * (jS - jU) = s * (k * sumJ xs) := by
    rw [hJ]; ac_rfl
  have e2 : k * (s * (sumJ xs + sumD xs)) =
      s * (k * sumJ xs) + s * (k * sumD xs) := by
    rw [Int.mul_add, Int.mul_add]; congr 1 <;> ac_rfl
  rw [e2] at h5
  rw [Int.mul_sub] at e1 h5
  simp only [Int.mul_sub]
  omega

/-- A single normalised comparison; k and s may vary with the added site. -/
theorem normalized_step {k s ia ib iu da db du : Int}
    (hk : 0 < k) (hs : 0 ≤ s) (ha : 0 < ia)
    (hI : k * iu = k * ia - s * ib)
    (hD : k * da - s * db ≤ k * du)
    (hprev : db * ia ≤ da * ib) : da * iu ≤ du * ia := by
  have h1 := Int.mul_le_mul_of_nonneg_left hprev hs
  have h2 := Int.mul_le_mul_of_nonneg_right hD (Int.le_of_lt ha)
  have h3 : k * (da * iu) = k * da * ia - s * (da * ib) := by
    calc
      k * (da * iu) = da * (k * iu) := by ac_rfl
      _ = da * (k * ia - s * ib) := by rw [hI]
      _ = _ := by rw [Int.mul_sub]; congr 1 <;> ac_rfl
  have h4 : (k * da - s * db) * ia = k * da * ia - s * (db * ia) := by
    rw [Int.sub_mul]; congr 1 <;> ac_rfl
  have h5 : k * du * ia = k * (du * ia) := by ac_rfl
  rw [h4, h5] at h2
  have h6 : k * (da * iu) ≤ k * (du * ia) := by omega
  exact Int.le_of_mul_le_mul_left h6 hk

theorem normalized_trans {ia ib ic da db dc : Int}
    (hb : 0 < ib) (hab : da * ib ≤ db * ia)
    (hbc : db * ic ≤ dc * ib) (ha : 0 ≤ ia) (hc : 0 ≤ ic) :
    da * ic ≤ dc * ia := by
  have h1 := Int.mul_le_mul_of_nonneg_right hab hc
  have h2 := Int.mul_le_mul_of_nonneg_right hbc ha
  have e1 : da * ib * ic = ib * (da * ic) := by ac_rfl
  have e2 : db * ia * ic = db * ic * ia := by ac_rfl
  have e3 : dc * ib * ia = ib * (dc * ia) := by ac_rfl
  rw [e1,e2] at h1
  rw [e3] at h2
  exact Int.le_of_mul_le_mul_left (Int.le_trans h1 h2) hb

/-- Finite-rank subset induction. Unlike the uniform cycle version, each
    parent can have its own denominator k and numerator s. The conclusion
    is stated even at a target with zero normalizer. -/
theorem normalized_excess {A : Type} (rank : A → Nat) (sub : A → A → Prop)
    (I D : A → Int) (hnonneg : ∀ a, 0 ≤ I a)
    (hparent : ∀ a u, sub a u → a ≠ u →
      ∃ v t k s, sub a v ∧ sub t v ∧ rank v < rank u ∧
        0 < k ∧ 0 ≤ s ∧ 0 < I v ∧
        k * I u = k * I v - s * I t ∧
        k * D v - s * D t ≤ k * D u) :
    ∀ a u, sub a u → D a * I u ≤ D u * I a := by
  have h : ∀ n : Nat, ∀ u, rank u = n → ∀ a, sub a u →
      D a * I u ≤ D u * I a := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro u hu a hau
      by_cases he : a = u
      · subst a; exact Int.le_refl _
      · obtain ⟨v,t,k,s,hav,htv,hr,hk,hs,hpv,hi,hd⟩ := hparent a u hau he
        have hv : rank v < n := by omega
        have hav' := ih (rank v) hv v rfl a hav
        have htv' := ih (rank v) hv v rfl t htv
        have hvu := normalized_step hk hs hpv hi hd htv'
        exact normalized_trans hpv hav' hvu (hnonneg a) (hnonneg u)
  exact fun a u ha => h (rank u) u rfl a ha

/-- If the normalizer of the starting set is positive, a zero starting
    excess proves the desired independent-hit bound at the target. -/
theorem nonnegative_excess {i0 iu du : Int} (hi : 0 < i0)
    (h : 0 * iu ≤ du * i0) : 0 ≤ du := by
  have h' : i0 * 0 ≤ i0 * du := by
    simpa [Int.mul_comm] using h
  exact Int.le_of_mul_le_mul_left h' hi

end GraphChromaticShearer69
#print axioms GraphChromaticShearer69.pinning_sum
#print axioms GraphChromaticShearer69.parent_inequalities
#print axioms GraphChromaticShearer69.normalized_step
#print axioms GraphChromaticShearer69.normalized_trans
#print axioms GraphChromaticShearer69.normalized_excess
#print axioms GraphChromaticShearer69.nonnegative_excess
