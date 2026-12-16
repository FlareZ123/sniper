import Std

namespace DyadicBicirculant108

-- The rational slope calculation is encoded after clearing denominators.
-- x and y stand for squared magnitudes; x*y = W.
theorem slope_pair_numerator (x y W : Int) (h : x * y = W) :
    (1-x)*(1+y)+(1-y)*(1+x) = 2*(1-W) := by
  grind

-- A difference of a sign pair cannot vanish unless its numerator vanishes.
theorem slope_pair_sign (x y : Int) (hx : 0 < x) (hy : 0 < y) :
    0 < (1+x)*(1+y) := by
  exact Int.mul_pos (by omega) (by omega)

-- The weighted quotient's diagonal identity after multiplying by 2L.
theorem quotient_degree_identity (s L : Int)
    (h : (4*s-2)*(2*L) = (2*s)*(2*s+2)) :
    s*(s+1) = L*(2*s-1) := by
  grind

-- The divisibility obstruction follows from an explicit Bezout-style identity.
theorem quotient_factor (s L : Int)
    (h : s*(s+1) = L*(2*s-1)) :
    (2*s-1)*(4*L-2*s-3) = 3 := by
  grind

-- The factor 2s-1 of 3 must be 1 or 3 for positive integral s.
theorem quotient_small (s L : Int) (hs : 1 <= s)
    (h : s*(s+1) = L*(2*s-1)) :
    (s=1 ∨ s=2) ∧ L=2 := by
  have h1 := quotient_factor s L h
  have ha : 0 < 2*s-1 := by omega
  have hb : 0 < 4*L-2*s-3 := by
    by_cases hn : 0 < 4*L-2*s-3
    · exact hn
    · have hnon : 4*L-2*s-3 <= 0 := by omega
      have hh := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt ha) hnon
      omega
  have hle : 2*s-1 <= 3 := by
    have hh := Int.mul_le_mul_of_nonneg_left (show 1 <= 4*L-2*s-3 by omega) (Int.le_of_lt ha)
    omega
  have hsmall : s=1 ∨ s=2 := by omega
  rcases hsmall with rfl | rfl <;> simp_all <;> omega

-- Quotient spectral separation; M=g^2/2 and quotient eigenvalues are even.
theorem spectral_separation_large (g e h z : Int) (hg : 4 <= g)
    (he : e=0 ∨ e=1) (hh : h=0 ∨ h=2)
    (hz : z= g ∨ z= -g) :
    -(g*g) < h-2*e+z ∧ h-2*e+z < g*g := by
  have hgg : g+2 < g*g := by
    have hp := Int.mul_nonneg (show 0 <= g by omega) (show 0 <= g-2 by omega)
    grind
  have hlow : -(g*g) < -g-2 := by omega
  have he2 : 0 <= e ∧ e <= 1 := by omega
  have hh2 : 0 <= h ∧ h <= 2 := by omega
  have hz2 : -g <= z ∧ z <= g := by omega
  change -(g*g) < h-2*e+z ∧ h-2*e+z < g*g
  omega

theorem spectral_separation_small (e h : Int) (he : e=0 ∨ e=1)
    (hh : h=0 ∨ h=2) (hp : h-2*e+2 ≠ 0) (hm : h-2*e-2 ≠ 0) :
    h=2*e ∧ h-2*e+2=2 ∧ h-2*e-2= -2 := by
  rcases he with rfl | rfl <;> rcases hh with rfl | rfl <;> omega

-- C4 modulo two: applying the adjacency map twice gives even entries.
def c4 (a b c d : Int) : Int × Int × Int × Int := (b+d, a+c, b+d, a+c)

theorem c4_square (a b c d : Int) :
    c4 (c4 a b c d).1 (c4 a b c d).2.1 (c4 a b c d).2.2.1
        (c4 a b c d).2.2.2 = (2*(a+c),2*(b+d),2*(a+c),2*(b+d)) := by
  simp [c4]
  omega

-- A primitive integer eigenvector cannot satisfy an odd eigenvalue equation
-- if every component of the matrix square is even.
theorem even_eigen_component (l x z : Int) (hl : l % 2 = 1)
    (h : l*l*x = 2*z) : x % 2 = 0 := by
  have h1 : (l*l*x)%2 = 0 := by omega
  rw [Int.mul_emod, Int.mul_emod l l, hl] at h1
  simpa using h1

#print axioms slope_pair_numerator
#print axioms quotient_degree_identity
#print axioms quotient_factor
#print axioms quotient_small
#print axioms spectral_separation_large
#print axioms spectral_separation_small
#print axioms c4_square
#print axioms even_eigen_component

end DyadicBicirculant108
