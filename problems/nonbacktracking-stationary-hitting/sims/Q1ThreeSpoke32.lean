import Std

namespace ThreeSpoke32

-- All boundary degrees in a nonmajority three-spoke branch satisfy this
-- integer inequality (obtained by resistance shorting).
theorem three_spoke_degree_bound (b d : Int) (hb : 3 <= b) (hd : 6 <= d)
    (h : 2*d*(b-2) < 9*(b-1)) :
    d <= 8 /\ b <= 4 /\ (7 <= d -> b = 3) := by
  have hd8 : d <= 8 := by
    by_cases hn : d <= 8
    · exact hn
    · have h1 := Int.mul_le_mul_of_nonneg_right (show 18 <= 2*d by omega) (show 0 <= b-2 by omega)
      grind
  have hb4 : b <= 4 := by
    by_cases hn : b <= 4
    · exact hn
    · have h1 := Int.mul_le_mul_of_nonneg_right (show 12 <= 2*d by omega) (show 0 <= b-2 by omega)
      grind
  refine ⟨hd8,hb4,?_⟩
  intro hd7
  by_cases hn : b=3
  · exact hn
  · have h1 := Int.mul_le_mul_of_nonneg_right (show 14 <= 2*d by omega) (show 0 <= b-2 by omega)
    grind

-- For cubic boundary vertices, a hidden neighbour of degree r contributes
-- at most 2 to the Kron diagonal cap: 3(r-1)/(2r-3) <= 2.
theorem cubic_hidden_cap (r : Int) (hr : 3 <= r) :
    3*(r-1) <= 2*(2*r-3) := by omega

-- Jensen at t=3: 2d/(3(5d-6)) >= 1/d when d>=6.
theorem cubic_three_jensen (d : Int) (hd : 6 <= d) :
    3*(5*d-6) <= 2*d*d := by
  have h := Int.mul_nonneg (show 0 <= d-6 by omega) (show 0 <= 2*d-3 by omega)
  grind

-- Mixed boundary, d=6. Coefficients of the direct-edge resistance gaps.
-- In the (3,3,4) profile a cubic-cubic edge requires 7m=312 or 228.
theorem mixed_edge_m_impossible (m : Int) : 7*m ≠ 312 /\ 7*m ≠ 228 := by omega

-- If all boundary degrees are 4, the Critic minimum-neighbour bound is false.
theorem four_boundary_minimum_impossible (B : Int) (hB : 3 <= B) :
    ¬ (B*3*2 < 2*4*2) := by omega

-- Exact scalar verification of the G(0)^(-1) matrices for the mixed cases,
-- after clearing denominators. Each row lists products with the inverse
-- candidate, including the spoke conductance on its diagonal.
def matMul3 (a b : Fin 3 -> Fin 3 -> Int) (i j : Fin 3) : Int :=
  a i 0 * b 0 j + a i 1 * b 1 j + a i 2 * b 2 j

def mat3 (a b c d e f g h i : Int) : Fin 3 -> Fin 3 -> Int :=
  fun x y => ((#[#[a,b,c],#[d,e,f],#[g,h,i]])[x.val]!)[y.val]!

def G334 := mat3 36 18 21 18 36 21 21 21 35
def I334 := mat3 91 (-21) (-42) (-21) 91 (-42) (-42) (-42) 108
def G344 := mat3 72 42 42 42 70 49 42 49 70
def I344 := mat3 238 (-84) (-84) (-84) 312 (-168) (-84) (-168) 312

theorem exact_inverse334 : ∀ i j : Fin 3, matMul3 G334 I334 i j = if i=j then 2016 else 0 := by decide

theorem exact_inverse344 : ∀ i j : Fin 3, matMul3 G344 I344 i j = if i=j then 10080 else 0 := by decide

end ThreeSpoke32
#print axioms ThreeSpoke32.three_spoke_degree_bound
#print axioms ThreeSpoke32.cubic_hidden_cap
#print axioms ThreeSpoke32.cubic_three_jensen
#print axioms ThreeSpoke32.mixed_edge_m_impossible
#print axioms ThreeSpoke32.four_boundary_minimum_impossible
#print axioms ThreeSpoke32.exact_inverse334
#print axioms ThreeSpoke32.exact_inverse344
