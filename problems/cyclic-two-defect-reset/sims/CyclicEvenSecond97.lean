import Std

namespace CyclicEvenSecond97

-- Rare step 2 has backward weight 2k-2 and source 0. Half-turn
-- sources are lifted to the interval [-k+1,1].
abbrev Letter := Int × Int

def admissible (k : Int) (a : Letter) : Prop :=
  (a.2 = 2*k-2 ∧ a.1 = 0) ∨ (a.2 = k ∧ -k+1 ≤ a.1 ∧ a.1 ≤ 1)

def compatible (k : Int) (a : Letter) : List Letter → Prop
  | [] => True
  | b :: bs => (a.2 = 2*k-2 ∨ b.2 = 2*k-2) ∧ compatible k b bs

def weights : List Letter → Int
  | [] => 0
  | b :: bs => b.2+weights bs

def cost (k : Int) (a b : Letter) : Int := (b.2+a.1-b.1)%(2*k)

def endLetter (a : Letter) : List Letter → Letter
  | [] => a
  | b :: bs => endLetter b bs

def tailCost (k : Int) (a : Letter) : List Letter → Int
  | [] => 0
  | b :: bs => cost k a b + tailCost k b bs

-- Causal paths may delete two consecutive half-turns (the same moving
-- vertex is revisited). All remaining modular waits are exactly linear.
theorem pair_exact (k : Int) (a b : Letter) (hk : 8 ≤ k)
    (ha : admissible k a) (hb : admissible k b)
    (h : a.2=2*k-2 ∨ b.2=2*k-2) :
    cost k a b = b.2+a.1-b.1 := by
  unfold cost admissible at *
  rcases ha with ha | ha <;> rcases hb with hb | hb
  all_goals rcases h with h | h
  all_goals first | omega | exact Int.emod_eq_of_lt (by omega) (by omega)

theorem tail_exact (k : Int) (a : Letter) (bs : List Letter) (hk : 8 ≤ k)
    (ha : admissible k a) (hs : ∀ b ∈ bs, admissible k b)
    (hc : compatible k a bs) :
    tailCost k a bs = weights bs+a.1-(endLetter a bs).1 := by
  induction bs generalizing a with
  | nil => simp [tailCost,weights,endLetter]
  | cons b bs ih =>
    have hb := hs b (by simp)
    have ht : ∀ x ∈ bs, admissible k x := by
      intro x hx; exact hs x (by simp [hx])
    have h₁ := pair_exact k a b hk ha hb hc.1
    have h₂ := ih b hb ht hc.2
    simp only [tailCost,weights,endLetter]
    omega

theorem end_admissible (k : Int) (a : Letter) (bs : List Letter)
    (ha : admissible k a) (hs : ∀ b ∈ bs, admissible k b) : admissible k (endLetter a bs) := by
  induction bs generalizing a with
  | nil => exact ha
  | cons b bs ih => exact ih b (hs b (by simp)) (by intro x hx; exact hs x (by simp [hx]))

-- Arbitrary separated path, with an improved endpoint bound if at least
-- one endpoint letter is rare (in particular if exactly one flip occurs).
theorem noncut_barrier (k : Int) (a : Letter) (bs : List Letter) (hk : 8 ≤ k)
    (ha : admissible k a) (hs : ∀ b ∈ bs, admissible k b)
    (hc : compatible k a bs) : weights (a::bs) ≤ 2*k+tailCost k a bs := by
  have h₁ := tail_exact k a bs hk ha hs hc
  have h₂ := end_admissible k a bs ha hs
  simp only [weights]
  unfold admissible at ha h₂
  rcases ha with ha|ha <;> rcases h₂ with h₂|h₂ <;> omega

theorem noncut_endpoint_barrier (k : Int) (a : Letter) (bs : List Letter) (hk : 8 ≤ k)
    (ha : admissible k a) (hs : ∀ b ∈ bs, admissible k b)
    (hc : compatible k a bs) (he : a.2=2*k-2 ∨ (endLetter a bs).2=2*k-2) :
    weights (a::bs) ≤ 2*k-1+tailCost k a bs := by
  have h₁ := tail_exact k a bs hk ha hs hc
  have h₂ := end_admissible k a bs ha hs
  simp only [weights]
  unfold admissible at ha h₂
  rcases ha with ha|ha <;> rcases h₂ with h₂|h₂ <;> rcases he with he|he <;> omega

-- Hard forward residue k-2 for odd k: at least k-1 rare occurrences.
theorem hard_rare_count (k r t : Int) (hk : 8 ≤ k) (hodd : k%2=1) (hr : 0 ≤ r)
    (hmod : (2*r+k*t)%(2*k)=k-2) : k-1 ≤ r := by
  have hdvd : k ∣ 2*k := ⟨2, by omega⟩
  have h := Int.emod_emod_of_dvd (2*r+k*t) hdvd
  rw [hmod,Int.add_mul_emod_self_left,Int.emod_eq_of_lt (by omega : 0 ≤ k-2) (by omega : k-2<k)] at h
  by_cases hrbig : k-1 ≤ r
  · exact hrbig
  · by_cases hrsmall : 2*r<k
    · rw [Int.emod_eq_of_lt (by omega : 0 ≤ 2*r) hrsmall] at h
      omega
    · have hshift : (2*r)%k=(2*r-k)%k := by
        calc
          (2*r)%k = ((2*r-k)+k*1)%k := by congr 1; omega
          _ = (2*r-k)%k := Int.add_mul_emod_self_left _ _ _
      rw [hshift,Int.emod_eq_of_lt (by omega : 0 ≤ 2*r-k) (by omega : 2*r-k<k)] at h
      omega

theorem hard_flip_nonzero (k r t : Int) (hk : 8 ≤ k) (hodd : k%2=1)
    (ht : 0 ≤ t) (hmod : (2*r+k*t)%(2*k)=k-2) : 1 ≤ t := by
  by_cases h : 1 ≤ t
  · exact h
  · have hz : t=0 := by omega
    rw [hz,Int.mul_zero,Int.add_zero] at hmod
    have hdvd : (2:Int) ∣ 2*k := ⟨k,rfl⟩
    have hp := Int.emod_emod_of_dvd (2*r) hdvd
    rw [hmod,Int.mul_emod_right] at hp
    omega

theorem hard_weight (k r t : Int) (_hk : 8 ≤ k) (hr : k-1 ≤ r) (ht : 1 ≤ t) :
    (k-1)*(2*k-2)+k ≤ r*(2*k-2)+t*k := by
  have h₁ := Int.mul_le_mul_of_nonneg_right hr (by omega : 0 ≤ 2*k-2)
  have h₂ := Int.mul_le_mul_of_nonneg_right ht (by omega : 0 ≤ k)
  rw [Int.one_mul] at h₂
  omega

theorem noncut_budget (k : Int) : (k-2)*(2*k-2)+k-1=(k-2)*(2*k-1)+1 := by
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_one]
  omega

theorem even_capacity (k : Int) : ((2*k-1)-(k-1)+1)+((2*k-1)-(2*k-2)+1)=k+3 := by omega

#print axioms pair_exact
#print axioms tail_exact
#print axioms noncut_barrier
#print axioms noncut_endpoint_barrier
#print axioms hard_rare_count
#print axioms hard_flip_nonzero
#print axioms hard_weight
#print axioms noncut_budget
#print axioms even_capacity

end CyclicEvenSecond97
