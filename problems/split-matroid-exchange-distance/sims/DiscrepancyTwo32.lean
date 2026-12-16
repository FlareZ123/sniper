import Lean

namespace DiscrepancyTwo32

/-- The selected common label c is outside T, so its agreement adds one. -/
theorem pair_density_excludes_common (k m₁ m₂ s₁ s₂ S : Nat)
    (h₁ : 2*m₁ ≤ k+s₁) (h₂ : 2*m₂ ≤ k+s₂)
    (hd : k+1 ≤ m₁+m₂) (hS : 1+s₁+s₂ ≤ S) : 3 ≤ S := by omega

/-- If T includes the selected common label, use the larger density. -/
theorem pair_density_includes_common (k m₁ m₂ s₁ s₂ S : Nat)
    (h₁ : 2*m₁ ≤ k+s₁) (h₂ : 2*m₂ ≤ k+s₂)
    (hd : k+2 ≤ m₁+m₂) (hS : s₁+s₂ ≤ S) : 4 ≤ S := by omega

/-- For an external joint-donor filler z, T={x,y,z} excludes c. -/
theorem triple_density_excludes_common (k m₁ m₂ m₃ s₁ s₂ s₃ S : Nat)
    (hk : 4 ≤ k) (h₁ : 2*m₁ ≤ k+s₁) (h₂ : 2*m₂ ≤ k+s₂)
    (h₃ : 2*m₃ ≤ k+s₃) (hd : 2*k ≤ m₁+m₂+m₃+1)
    (hS : 1+s₁+s₂+s₃ ≤ S) : 3 ≤ S := by omega

/-- Three selected rows contribute b incidences; each remaining row meets T. -/
theorem separate_pair_density (k b rest m : Nat)
    (hrest : k ≤ rest+3) (hm : b+rest ≤ m) : k+b ≤ m+3 := by omega

def outCount : List (Nat × Nat) → Nat
  | [] => 0
  | (x, _) :: t => x + outCount t

def inCount : List (Nat × Nat) → Nat
  | [] => 0
  | (_, y) :: t => y + inCount t

/-- Each incoming donor is separate and meets the outgoing pair. -/
theorem donor_domination (l : List (Nat × Nat))
    (h : ∀ z ∈ l, z.2 ≤ z.1) : inCount l ≤ outCount l := by
  induction l with
  | nil => simp [outCount, inCount]
  | cons z t ih =>
    have ht : ∀ w ∈ t, w.2 ≤ w.1 := by
      intro w hw
      exact h w (by simp [hw])
    have hz := h z (by simp)
    have htail := ih ht
    rcases z with ⟨x,y⟩
    simp [outCount, inCount] at *
    omega

/-- Row i has exactly two outgoing and zero incoming labels. -/
theorem strict_donor_domination (l : List (Nat × Nat))
    (h : ∀ z ∈ l, z.2 ≤ z.1) :
    inCount ((2,0)::l)+2 ≤ outCount ((2,0)::l) := by
  have hh := donor_domination l h
  simp [outCount, inCount]
  omega

/-- Swapping endpoints would give the incompatible opposite inequality. -/
theorem opposite_orientations_impossible (out inc : Nat)
    (hf : inc+2 ≤ out) (hr : out+2 ≤ inc) : False := by omega

/-- Removing the corrected row and reversing a path if necessary. -/
theorem correction_budget (k correction residual : Nat) (hk : 2 ≤ k)
    (hc : correction ≤ 3) (hr : residual ≤ 3*(k-2)) :
    correction+residual ≤ 3*(k-1) := by omega

#print axioms pair_density_excludes_common
#print axioms pair_density_includes_common
#print axioms triple_density_excludes_common
#print axioms separate_pair_density
#print axioms donor_domination
#print axioms strict_donor_domination
#print axioms opposite_orientations_impossible
#print axioms correction_budget

end DiscrepancyTwo32
