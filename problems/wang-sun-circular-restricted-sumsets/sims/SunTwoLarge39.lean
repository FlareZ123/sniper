import Std

namespace SunTwoLarge39

structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq

def mul (A B : Mat) : Mat :=
  ⟨A.a*B.a+A.b*B.c, A.a*B.b+A.b*B.d,
   A.c*B.a+A.d*B.c, A.c*B.b+A.d*B.d⟩
def M (x : Int) : Mat := ⟨x,-1,x*(x-1),-x⟩
def tr (A : Mat) : Int := A.a+A.d
def det (A : Mat) : Int := A.a*A.d-A.b*A.c

theorem square_one : mul (M 1) (M 1) = ⟨1,0,0,1⟩ := by decide

theorem even_gap_trace (a b : Int) :
    tr (mul (M a) (M b)) = a+b-(a-b)*(a-b) := by
  simp [tr,mul,M]; grind

theorem even_gap_diagonal (a b : Int) :
    (mul (M a) (M b)).a = b*(a-b+1) := by
  simp [mul,M]; grind

theorem even_gap_conjugate (a b : Int) :
    (mul (mul (M 1) (mul (M a) (M b))) (M 1)).a =
      b*(1+(a-1)*(b-a)) := by
  simp [mul,M]; grind

theorem even_gap_nonzero (a b : Int) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (h : a+b-(a-b)*(a-b)=0) : b*(a-b+1) ≠ 0 := by
  intro z
  have h1 : a-b+1=0 := (Int.mul_eq_zero.mp z).resolve_left (by omega)
  have h2 : (a-b)*(a-b)=1 := by rw [show a-b = -1 by omega]; decide
  omega

theorem even_gap_conjugate_nonzero (a b : Int) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (h : a+b-(a-b)*(a-b)=0) : b*(1+(a-1)*(b-a)) ≠ 0 := by
  intro z
  have h1 : 1+(a-1)*(b-a)=0 := (Int.mul_eq_zero.mp z).resolve_left (by omega)
  have h2 : (a-1)*(a-b)=1 := by grind
  have h3 : 1 ≤ a-b := by
    by_cases hn : 1 ≤ a-b
    · exact hn
    · have hh : a-b ≤ 0 := by omega
      have hh2 : (a-1)*(a-b) ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hh
      omega
  have h4 : 1 ≤ a-1 := by omega
  have hh : a-1 ≤ (a-1)*(a-b) := by
    calc
      a-1 = (a-1)*1 := by simp
      _ ≤ (a-1)*(a-b) := Int.mul_le_mul_of_nonneg_left h3 (by omega)
  have he : a=2 := by omega
  subst a
  simp at h2
  omega

def F (x y : Int) : Int :=
  (x*x-x-1)*y*y-(x*x+x-1)*y-x*x+x+2

theorem odd_gap_trace (x y : Int) :
    tr (mul (mul (mul (M (x+1)) (M 1)) (M (y+1))) (M 1)) = F x y := by
  simp [tr,mul,M,F]; grind

theorem odd_gap_one (y : Int) : F 1 y = -(y-1)*(y+2) := by
  simp [F]; grind

theorem odd_gap_two (y : Int) : F 2 y = y*(y-5) := by
  simp [F]; grind

theorem odd_gap_positive (x y : Int) (hx : 3 ≤ x) (hy : 3 ≤ y) : 0 < F x y := by
  have hA : 0 ≤ x*x-x-1 := by
    have h : 0 ≤ x*(x-3) := Int.mul_nonneg (by omega) (by omega)
    grind
  have hB : 0 ≤ 2*x*x-4*x-2 := by
    have h : 0 ≤ x*(x-3) := Int.mul_nonneg (by omega) (by omega)
    grind
  have p1 : 0 ≤ (x*x-x-1)*y*(y-3) := Int.mul_nonneg (Int.mul_nonneg hA (by omega)) (by omega)
  have p2 : 0 ≤ (2*x*x-4*x-2)*(y-3) := Int.mul_nonneg hB (by omega)
  have p3 : 0 ≤ (x-3)*(5*x+4) := Int.mul_nonneg (by omega) (by omega)
  have eq : F x y = (x*x-x-1)*y*(y-3)+(2*x*x-4*x-2)*(y-3)+(x-3)*(5*x+4)+8 := by
    simp [F]; grind
  omega

theorem odd_gap_classification (x y : Int) (hx : 1 ≤ x) (hxy : x ≤ y)
    (h : F x y=0) : (x=1 ∧ y=1) ∨ (x=2 ∧ y=5) := by
  by_cases h1 : x=1
  · subst x
    rw [odd_gap_one] at h
    rcases Int.mul_eq_zero.mp h with h | h <;> omega
  by_cases h2 : x=2
  · subst x
    rw [odd_gap_two] at h
    rcases Int.mul_eq_zero.mp h with h | h <;> omega
  have hp := odd_gap_positive x y (by omega) (by omega)
  omega

theorem odd_gap_diagonal_cases :
    (mul (mul (mul (M 2) (M 1)) (M 2)) (M 1)).a = 2 ∧
    (mul (mul (mul (M 1) (M 2)) (M 1)) (M 2)).a = -2 ∧
    (mul (mul (mul (M 3) (M 1)) (M 6)) (M 1)).a = -42 ∧
    (mul (mul (mul (M 1) (M 6)) (M 1)) (M 3)).a = 42 ∧
    (mul (mul (mul (M 6) (M 1)) (M 3)) (M 1)).a = -12 ∧
    (mul (mul (mul (M 1) (M 3)) (M 1)) (M 6)).a = 12 := by decide

theorem adjacent_cut_diagonal (d b c : Int) :
    (mul (mul (M d) ⟨0,b,c,0⟩) (M d)).a = d*(b*d*(d-1)-c) := by
  simp [mul,M]; grind

theorem adjacent_cut_nonzero (d b c : Int) (hd : 1 ≤ d) (hbc : b*c < 0) :
    b*d*(d-1)-c ≠ 0 := by
  intro h
  have p : 0 ≤ (b*b)*d*(d-1) := by
    exact Int.mul_nonneg (Int.mul_nonneg (by simpa [Int.pow_succ] using Int.sq_nonneg b) (by omega)) (by omega)
  have hh : b*c = (b*b)*d*(d-1) := by grind
  omega

#print axioms square_one
#print axioms even_gap_trace
#print axioms even_gap_diagonal
#print axioms even_gap_conjugate
#print axioms even_gap_nonzero
#print axioms even_gap_conjugate_nonzero
#print axioms odd_gap_trace
#print axioms odd_gap_one
#print axioms odd_gap_two
#print axioms odd_gap_positive
#print axioms odd_gap_classification
#print axioms odd_gap_diagonal_cases
#print axioms adjacent_cut_diagonal
#print axioms adjacent_cut_nonzero
end SunTwoLarge39
