import Std

/-! Exact scalar analogues of the geometric and rational coincidence
steps in the Borel singularity-isolation proof. No analytic claims here. -/
namespace RationalBorel81

def normSq (x y : Rat) : Rat := x*x + y*y

def dot (x y a b : Rat) : Rat := x*a + y*b

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total : (0 : Rat) ≤ x ∨ x ≤ 0) with h | h
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg h' h'
    grind

theorem square_eq_zero {x : Rat} (h : x*x = 0) : x = 0 := by
  rcases Rat.mul_eq_zero.mp h with h | h <;> exact h

theorem normSq_nonneg (x y : Rat) : 0 ≤ normSq x y := by
  have hx := square_nonneg x
  have hy := square_nonneg y
  unfold normSq
  grind

theorem normSq_eq_zero {x y : Rat} (h : normSq x y = 0) : x = 0 ∧ y = 0 := by
  have hx := square_nonneg x
  have hy := square_nonneg y
  unfold normSq at h
  have xx : x*x = 0 := by grind
  have yy : y*y = 0 := by grind
  exact ⟨square_eq_zero xx, square_eq_zero yy⟩

-- If the candidate vector has minimal Euclidean length then it lies
-- in every competing closed half-plane; equality pins the vector.
theorem supporting_disk (x y a b : Rat) (h : normSq x y ≤ normSq a b) :
    dot x y a b ≤ normSq a b := by
  have hn := normSq_nonneg (a-x) (b-y)
  have ident : 2*(normSq a b - dot x y a b) =
      normSq a b - normSq x y + normSq (a-x) (b-y) := by
    unfold normSq dot
    grind
  grind

theorem supporting_disk_eq (x y a b : Rat) (h : normSq x y ≤ normSq a b)
    (he : dot x y a b = normSq a b) : x = a ∧ y = b := by
  have hn := normSq_nonneg (a-x) (b-y)
  have ident : 2*(normSq a b - dot x y a b) =
      normSq a b - normSq x y + normSq (a-x) (b-y) := by
    unfold normSq dot
    grind
  have hz : normSq (a-x) (b-y) = 0 := by grind
  have ⟨hx,hy⟩ := normSq_eq_zero hz
  exact ⟨by grind, by grind⟩

-- Coinciding pole directions and the minimum-gap tie rule:
-- rho is a real zeta zero or the pole, so 0 < rho ≤ 1;
-- k is the positive integer enforced by the coprime-prime denominator test.
theorem tie_forces_pole (g0 g rho k : Rat)
    (h0 : 0 < g0) (hg : g0 ≤ g)
    (_hr : 0 < rho) (hr1 : rho ≤ 1) (hk : 1 ≤ k)
    (hm : g*k = g0*rho) : g = g0 ∧ rho = 1 ∧ k = 1 := by
  have gp : 0 < g := by grind
  have ng : 0 ≤ g := by grind
  have ng0 : 0 ≤ g0 := by grind
  have left : g ≤ g*k := by
    have h := Rat.mul_le_mul_of_nonneg_left hk ng
    grind
  have right : g0*rho ≤ g0 := by
    have h := Rat.mul_le_mul_of_nonneg_left hr1 ng0
    grind
  have he : g = g0 := by grind
  have hmk : g0*k = g0*rho := by grind
  have hle : g0*k ≤ g0*rho := by grind
  have klr := Rat.le_of_mul_le_mul_left hle h0
  exact ⟨he, by grind, by grind⟩

-- A reduced fraction with denominator coprime to ell cannot become
-- integral after multiplication by ell, unless its denominator is 1.
theorem denominator_test (num den ell m : Nat)
    (_hden : 0 < den) (hred : den.Coprime num)
    (hell : den.Coprime ell) (heq : num*ell = m*den) : den = 1 := by
  have hd : den ∣ num*ell := ⟨m, by simpa [Nat.mul_comm] using heq⟩
  have hdell : den ∣ ell := hred.dvd_of_dvd_mul_left hd
  have hd1 : den ∣ 1 := by
    have h := Nat.dvd_gcd (Nat.dvd_refl den) hdell
    change den.gcd ell = 1 at hell
    rw [hell] at h
    exact h
  exact Nat.dvd_one.mp hd1

end RationalBorel81

#print axioms RationalBorel81.square_nonneg
#print axioms RationalBorel81.square_eq_zero
#print axioms RationalBorel81.normSq_nonneg
#print axioms RationalBorel81.normSq_eq_zero
#print axioms RationalBorel81.supporting_disk
#print axioms RationalBorel81.supporting_disk_eq
#print axioms RationalBorel81.tie_forces_pole
#print axioms RationalBorel81.denominator_test
