import Std

set_option maxHeartbeats 0
namespace ParityRhombi11

/-- The missing undirected direction at a sector between rays d and d+k.
The six rays have directions mod 3; k=1 or 2. -/
def missing (d k : Nat) : Nat := 3 - (d%3 + (d+k)%3)

/-- At the contraction of one even interior edge, four alternating acute and
obtuse sectors all have the same pair of undirected side directions. -/
theorem alternating_orientation : ∀ d : Fin 6,
    missing d.val 1 = missing (d.val+1) 2 ∧
    missing d.val 1 = missing (d.val+3) 1 ∧
    missing d.val 1 = missing (d.val+4) 2 := by decide

/-- An uncontracted all-obtuse triple has three distinct orientations. -/
theorem triple_orientation : ∀ d : Fin 6,
    missing d.val 2 ≠ missing (d.val+2) 2 ∧
    missing d.val 2 ≠ missing (d.val+4) 2 ∧
    missing (d.val+2) 2 ≠ missing (d.val+4) 2 := by decide

/-- A centrally symmetric axial hexagon has rhombus-area ab+bc+ca.
Inward unit shaving gives the exact difference in rhombus units. -/
theorem shave_area (a b c : Int) :
    a*b+b*c+c*a-((a-1)*(b-1)+(b-1)*(c-1)+(c-1)*(a-1))
      = 2*(a+b+c)-3 := by
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one]
  omega

/-- The single-orientation core cannot fit when all three counts are at least 3. -/
theorem large_min_excluded (a b c : Int) (ha : c≤a) (hb : c≤b) (hc : 3≤c)
    (capacity : (a-1)*(b-1)+(b-1)*(c-1)+(c-1)*(a-1)≤a*b) : False := by
  have h : 0≤a+b := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hc h
  have hform : c*(a+b)≤2*(a+b+c)-3 := by
    have hs := shave_area a b c
    simp only [Int.mul_add] at *
    rw [Int.mul_comm b c] at hs
    omega
  omega

/-- With minimum count 2 the shaved core is ab-1 rhombi. -/
theorem core_two (a b : Int) :
    (a-1)*(b-1)+(b-1)*(2-1)+(2-1)*(a-1)=a*b-1 := by
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one]
  omega

/-- If b>2 the core in the c=2 case cannot have either minority orientation. -/
theorem two_core_major (a b : Int) (ha : b≤a) (hb : 3≤b) :
    2*a<a*b-1 ∧ 2*b<a*b-1 := by
  have h : 0≤a := by omega
  have hm := Int.mul_le_mul_of_nonneg_left hb h
  rw [Int.mul_comm a 3] at hm
  omega

/-- For odd counts a,b>=3 and c=1, the core cannot have a minority orientation. -/
theorem one_core_major (a b : Int) (ha : b≤a) (hb : 3≤b) :
    a<(a-1)*(b-1) ∧ b<(a-1)*(b-1) := by
  have h1 : 2≤b-1 := by omega
  have h2 : 0≤a-1 := by omega
  have hm := Int.mul_le_mul_of_nonneg_left h1 h2
  have h3 : 2*(a-1)≤(a-1)*(b-1) := by
    rw [Int.mul_comm 2 (a-1)]
    exact hm
  omega

/-- The rectangle plus four forced one-cell bands exceeds the global ab capacity. -/
theorem forced_bands (a b : Int) (ha : 3≤a) (hb : 3≤b) :
    a*b < (a-1)*(b-1)+2*(a-1)+2*(b-1) := by
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one]
  omega

/-- The two horizontal interfaces in a thin parity hexagon each have length <=1. -/
theorem thin_odd (a k : Nat) (ha : a%2=1) (hk : k≤a) (left : k≤1) (right : a-k≤1) : a=1 := by omega

/-- Parity parent area when its two minor counts are one. -/
theorem three_rhombi (a b c : Nat) (ha:a=1) (hb:b=1) (hc:c=1) : a*b+b*c+c*a=3 := by simp [ha,hb,hc]

#print axioms alternating_orientation
#print axioms triple_orientation
#print axioms shave_area
#print axioms large_min_excluded
#print axioms core_two
#print axioms two_core_major
#print axioms one_core_major
#print axioms forced_bands
#print axioms thin_odd
#print axioms three_rhombi
end ParityRhombi11
