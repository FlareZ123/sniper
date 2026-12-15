import Mathlib

set_option warningAsError true

namespace RichProduct143

theorem phase_width (a b x : ℚ) (h₁ : a + 1 ≤ x) (h₂ : x ≤ b - 1) :
    2 ≤ b - a := by linarith

theorem phase_width_h (a b x h : ℚ) (h₁ : a + h ≤ x) (h₂ : x ≤ b - h) :
    2*h ≤ b-a := by linarith

theorem overlap_bound (d : ℚ) (h : 2 ≤ d) : -2-d ≤ -4 := by linarith

theorem integral_coordinates (n : ℕ) (hn : 0 < n) :
    (n : ℚ) * (1/(n : ℚ)) = 1 := by
  field_simp [Nat.ne_of_gt hn]

theorem invariant_orbit (k l : ℕ) (hk : k % 2 = 0) (hl : l % 2 = 0) :
    k*l % 4 = 0 := by
  obtain ⟨a, ha⟩ : ∃ a : ℕ, k = 2*a := ⟨k/2, by omega⟩
  obtain ⟨b, hb⟩ : ∃ b : ℕ, l = 2*b := ⟨l/2, by omega⟩
  rw [ha,hb]
  have h : 2*a*(2*b)=4*(a*b) := by ring
  rw [h]
  simp

theorem paired_orbit (k l : ℕ) (hk : k % 2 = 0) : (2*k*l) % 4 = 0 := by
  obtain ⟨a, ha⟩ : ∃ a : ℕ, k = 2*a := ⟨k/2, by omega⟩
  rw [ha]
  have h : 2*(2*a)*l=4*(a*l) := by ring
  rw [h]
  simp

theorem odd_rank_not_four (r : ℕ) (hr : r % 2 = 1) : (2*r)%4 ≠ 0 := by omega

theorem clifford_polarization (a b c d e f : ℚ) :
    (a*d+b*f)+(d*a+e*c) = 2*a*d+b*f+e*c := by ring

#print axioms phase_width
#print axioms phase_width_h
#print axioms overlap_bound
#print axioms integral_coordinates
#print axioms invariant_orbit
#print axioms paired_orbit
#print axioms odd_rank_not_four
#print axioms clifford_polarization
end RichProduct143
