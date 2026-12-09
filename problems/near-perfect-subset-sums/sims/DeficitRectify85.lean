import Std
namespace Agent85Rectify

theorem factor_windows (p j d s a h : Int)
    (hp : j+2*d < p) (hj : 0 < j) (hd : 1 < d)
    (hjs : j < s) (hsp : s < p) (ha : 0 ≤ a ∧ a ≤ j+d)
    (hh : 1 ≤ h ∧ h ≤ d-1)
    (hz : s+h-a=0 ∨ s+h-a=p) :
    (s+1 ≤ a ∧ s ≤ j+d-1) ∨ (a ≤ s+d-1-p ∧ p-d+1 ≤ s) := by
  rcases hz with h0 | h1
  · left; omega
  · right; omega

theorem complementary_windows (p j d s a : Int)
    (hp : j+2*d < p) (hj : 0 < j) (hd : 1 < d)
    (hjs : j < s) (hsp : s < p)
    (h₁ : (s+1 ≤ a ∧ s ≤ j+d-1) ∨ (a ≤ s+d-1-p ∧ p-d+1 ≤ s))
    (h₂ : (s+1 ≤ j+d-a ∧ s ≤ j+d-1) ∨
      (j+d-a ≤ s+d-1-p ∧ p-d+1 ≤ s)) :
    ((2*(s+1) ≤ j+d) ∨ (j+d ≤ 2*(s+d-1-p))) ∧ j+4 ≤ d := by
  rcases h₁ with h₁ | h₁ <;> rcases h₂ with h₂ | h₂ <;> omega

theorem small_multiple (p j d s a h : Int)
    (hp : j+2*d < p) (hj : 0 < j) (hd : 1 < d)
    (hjs : j < s) (hsp : s < p) (ha : 0 ≤ a ∧ a ≤ j+d)
    (hh : 1 ≤ h ∧ h ≤ d-1) (hdiv : p ∣ s+h-a) :
    s+h-a=0 ∨ s+h-a=p := by
  have hlo : -p < s+h-a := by omega
  have hhi : s+h-a < 2*p := by omega
  have hm := Int.emod_eq_zero_of_dvd hdiv
  by_cases hn : s+h-a < 0
  · have hs : 0 ≤ s+h-a+p ∧ s+h-a+p < p := by omega
    have hm' : p ∣ s+h-a+p := Int.dvd_add hdiv (Int.dvd_refl p)
    have he := Int.emod_eq_zero_of_dvd hm'
    rw [Int.emod_eq_of_lt hs.1 hs.2] at he
    omega
  · by_cases hh' : s+h-a < p
    · left
      rw [Int.emod_eq_of_lt (by omega) hh'] at hm
      omega
    · right
      have hs : 0 ≤ s+h-a-p ∧ s+h-a-p < p := by omega
      have hm' : p ∣ s+h-a-p := Int.dvd_sub hdiv (Int.dvd_refl p)
      have he := Int.emod_eq_zero_of_dvd hm'
      rw [Int.emod_eq_of_lt hs.1 hs.2] at he
      omega

#print axioms factor_windows
#print axioms complementary_windows
#print axioms small_multiple
end Agent85Rectify
