import Std
namespace SophieFour
set_option maxHeartbeats 1000000

def pos (x : Int) : Int := max x 0
def phi (n a b : Int) : Int := 2*a*b - pos (a-n)*pos (a-n) - pos (b-n)*pos (b-n)

theorem pos_cases (x : Int) : pos x = (if x < 0 then 0 else x) := by
  unfold pos
  rw [Int.max_def]
  split <;> split <;> omega

theorem phi_symm (n a b : Int) : phi n a b = phi n b a := by
  unfold phi
  grind

theorem diag_small (n a b : Int) (ha : a < n) (hb : b < n) :
  phi n (a+1) (b+1)-phi n a b = 2*(a+b+1) := by
  have h1 : pos (a-n) = 0 := by unfold pos; omega
  have h2 : pos (b-n) = 0 := by unfold pos; omega
  have h3 : pos (a+1-n) = 0 := by unfold pos; omega
  have h4 : pos (b+1-n) = 0 := by unfold pos; omega
  unfold phi
  rw [h1,h2,h3,h4]
  grind

theorem diag_mixed (n a b : Int) (ha : n ≤ a) (hb : b < n) :
  phi n (a+1) (b+1)-phi n a b = 2*b+2*n+1 := by
  have h1 : pos (a-n) = a-n := by unfold pos; omega
  have h2 : pos (b-n) = 0 := by unfold pos; omega
  have h3 : pos (a+1-n) = a+1-n := by unfold pos; omega
  have h4 : pos (b+1-n) = 0 := by unfold pos; omega
  unfold phi
  rw [h1,h2,h3,h4]
  grind

theorem diag_large (n a b : Int) (ha : n ≤ a) (hb : n ≤ b) :
  phi n (a+1) (b+1)-phi n a b = 4*n := by
  have h1 : pos (a-n) = a-n := by unfold pos; omega
  have h2 : pos (b-n) = b-n := by unfold pos; omega
  have h3 : pos (a+1-n) = a+1-n := by unfold pos; omega
  have h4 : pos (b+1-n) = b+1-n := by unfold pos; omega
  unfold phi
  rw [h1,h2,h3,h4]
  grind

theorem phi_upper (n a b : Int) : phi n a b ≤ 2*a*b := by
  unfold phi
  have h1 := Int.mul_nonneg (a := pos (a-n)) (b := pos (a-n)) (by unfold pos; omega) (by unfold pos; omega)
  have h2 := Int.mul_nonneg (a := pos (b-n)) (b := pos (b-n)) (by unfold pos; omega) (by unfold pos; omega)
  omega

theorem diag_gap (n a b : Int) (hn : 2 ≤ n) (ha : 1 ≤ a) (hb : 1 ≤ b) (harea : n*n < phi n a b) :
    2*n < phi n (a+1) (b+1)-phi n a b := by
  by_cases haa : a < n
  · by_cases hbb : b < n
    · rw [diag_small n a b haa hbb]
      have hp := phi_upper n a b
      by_cases h : 2*n < 2*(a+b+1)
      · exact h
      · have hh := Int.mul_nonneg (a := a) (b := n-a-b) (by omega) (by omega)
        have hy := Int.mul_nonneg (a := b) (b := n-a-b) (by omega) (by omega)
        have hs := Int.mul_nonneg (a := n) (b := n-a-b) (by omega) (by omega)
        have h1 := Int.mul_nonneg (a := a) (b := a) (by omega) (by omega)
        have h2 := Int.mul_nonneg (a := b) (b := b) (by omega) (by omega)
        grind
    · rw [phi_symm n (a+1) (b+1),phi_symm n a b,diag_mixed n b a (by omega) haa]; omega
  · by_cases hbb : b < n
    · rw [diag_mixed n a b (by omega) hbb]; omega
    · rw [diag_large n a b (by omega) (by omega)]; omega

theorem step_a (n a b : Int) (hb : 1 ≤ b) (hstrip : a-b ≤ n-1) :
    0 < phi n (a+1) b - phi n a b := by
  by_cases h : a < n
  · have h1 : pos (a-n) = 0 := by unfold pos; omega
    have h2 : pos (a+1-n) = 0 := by unfold pos; omega
    unfold phi
    rw [h1,h2]
    grind
  · have h1 : pos (a-n) = a-n := by unfold pos; omega
    have h2 : pos (a+1-n) = a+1-n := by unfold pos; omega
    unfold phi
    rw [h1,h2]
    have h3 : 1 ≤ 2*b-2*(a-n)-1 := by omega
    grind

theorem step_b (n a b : Int) (ha : 1 ≤ a) (hstrip : b-a ≤ n-1) :
    0 < phi n a (b+1) - phi n a b := by
  rw [phi_symm n a (b+1),phi_symm n a b]
  exact step_a n b a ha hstrip

-- A difference-one four-piece partition has doubled deviations ±1.
-- A one-piece side of a chord cannot have either deviation when n is odd.
theorem odd_cap_no_one (n x : Int) (hn : n % 2 = 1) :
    2*x*x-5*n*n ≠ 1 ∧ 2*x*x-5*n*n ≠ -1 := by
  have hn8 : (n*n)%8 = 1 := by
    have h : n%8=1 ∨ n%8=3 ∨ n%8=5 ∨ n%8=7 := by omega
    rcases h with h|h|h|h <;> simp [Int.mul_emod, h]
  have hx8 : (2*x*x)%8=0 ∨ (2*x*x)%8=2 := by
    have h : x%8=0 ∨ x%8=1 ∨ x%8=2 ∨ x%8=3 ∨ x%8=4 ∨ x%8=5 ∨ x%8=6 ∨ x%8=7 := by omega
    rcases h with h|h|h|h|h|h|h|h <;> simp [Int.mul_emod,h]
  have hh : (2*x*x-5*n*n)%8 = 3 ∨ (2*x*x-5*n*n)%8 = 5 := by
    rw [Int.sub_emod]
    have he : (5*n*n)%8 = 5 := by
      rw [Int.mul_assoc,Int.mul_emod,hn8]; decide
    rw [he]
    rcases hx8 with hx|hx <;> rw [hx] <;> decide
  omega

theorem half_triangle_far (n t : Int) (hn : 3 ≤ n) (ht : 0 ≤ t) (htn : t ≤ n) :
    2*n < 3*n*n - 2*t*t := by
  have h1 := Int.mul_nonneg (a := n-t) (b := n+t) (by omega) (by omega)
  have h2 := Int.mul_pos (a := n) (b := n-2) (by omega) (by omega)
  grind

theorem half_para_deviation (n c : Int) : 2*(2*n*(n+c))-3*n*n = n*(n+4*c) := by grind

theorem half_para_odd_gap (n c : Int) (hn : 3 ≤ n) (ho : n%2=1) :
    n*(n+4*c) ≤ -3 ∨ 3 ≤ n*(n+4*c) := by
  have hne : n+4*c ≠ 0 := by omega
  by_cases h : 0 < n+4*c
  · right
    have hh := Int.mul_nonneg (a := n) (b := n+4*c-1) (by omega) (by omega)
    grind
  · left
    have hh := Int.mul_nonneg (a := n) (b := -(n+4*c)-1) (by omega) (by omega)
    grind

theorem mean_lower (n a b c d D : Int) (hn : 3 ≤ n) (hs : a+b+c+d=6*n*n)
    (h1 : b-a ≤ D) (h2 : c-a ≤ D) (h3 : d-a ≤ D) (hD : D < 2*n) :
    n*n < a := by
  have hh := Int.mul_nonneg (a := n) (b := n-3) (by omega) (by omega)
  grind

theorem mean_dev (n a b c d D : Int) (hs : a+b+c+d=6*n*n)
    (h1 : b-a ≤ D) (h2 : c-a ≤ D) (h3 : d-a ≤ D)
    (h4 : a-b ≤ D) (h5 : a-c ≤ D) (h6 : a-d ≤ D) :
    -3*D ≤ 4*a-6*n*n ∧ 4*a-6*n*n ≤ 3*D := by omega

-- Noncentral full chord with two pieces on each side has defect >=4n-1.
theorem noncentral (n h : Int) (hh : 1 ≤ h) (hhn : h ≤ n) :
    4*n-1 ≤ 4*n*h-h*h := by
  have hx := Int.mul_nonneg (a := h-1) (b := 4*n-h-1) (by omega) (by omega)
  grind

-- For two different parallelogram cuts in opposite halves, their areas
-- differ by at least 2n.
theorem para_distinct (n c d : Int) (hn : 1 ≤ n) (hcd : c < d) :
    2*n ≤ 2*n*(n+d)-2*n*(n+c) := by
  have hx := Int.mul_nonneg (a := 2*n) (b := d-c-1) (by omega) (by omega)
  grind

-- Upper-bound construction: c is the closest legal integer to -n/4.
theorem quarter_cut (n : Int) (hn : 2 ≤ n) :
    ∃ c : Int, -n < c ∧ c < 0 ∧ -2 ≤ n+4*c ∧ n+4*c ≤ 2 := by
  refine ⟨-((n+2)/4), ?_,?_,?_,?_⟩ <;> omega

#print axioms diag_gap
#print axioms step_a
#print axioms odd_cap_no_one
#print axioms half_triangle_far
#print axioms half_para_odd_gap
#print axioms mean_lower
#print axioms mean_dev
#print axioms noncentral
#print axioms para_distinct
#print axioms quarter_cut
end SophieFour
