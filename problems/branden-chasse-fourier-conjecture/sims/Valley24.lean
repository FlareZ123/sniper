import Std

namespace Valley24

-- Algebra of the staggered-valley lower bound.
theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have hn : 0 <= -x := by grind
    have hnn := Rat.mul_nonneg hn hn
    grind

theorem sq_gap (x y : Rat) : (x-y)*(x-y) <= 2*(x*x+y*y) := by
  have h := sq_nonneg (x+y)
  grind

theorem valley (f g b c t C D : Rat)
    (hf : C*C*D*D*(t-b)*(t-b) <= f*f)
    (hg : C*C*D*D*(t-c)*(t-c) <= g*g) :
    C*C*D*D*(c-b)*(c-b) <= 2*(f*f+g*g) := by
  have h := sq_gap (C*D*(t-b)) (C*D*(t-c))
  grind

-- Uniform geometric tail for the dense reference product at midpoint circles.
def geom : Nat -> Rat
  | 0 => 1/2
  | n+1 => geom n / 4

def tailSum : Nat -> Rat
  | 0 => 0
  | n+1 => tailSum n + geom n

def tailProd : Nat -> Rat
  | 0 => 1
  | n+1 => tailProd n * (1-geom n)

theorem geom_bounds (n : Nat) : 0 <= geom n ∧ geom n <= 1/2 := by
  induction n with
  | zero => simp only [geom]; grind
  | succ n ih => simp only [geom]; grind

theorem tailSum_nonneg (n : Nat) : 0 <= tailSum n := by
  induction n with
  | zero => simp only [tailSum]; grind
  | succ n ih => simp only [tailSum]; have h := (geom_bounds n).1; grind

theorem tailSum_exact (n : Nat) : tailSum n + (4/3 : Rat)*geom n = 2/3 := by
  induction n with
  | zero => simp only [tailSum, geom]; grind
  | succ n ih => simp only [tailSum, geom]; grind

theorem tailProd_lower (n : Nat) : 1 - tailSum n <= tailProd n := by
  induction n with
  | zero => simp only [tailSum, tailProd]; grind
  | succ n ih =>
    have hb := geom_bounds n
    have hn := tailSum_nonneg n
    have hfactor : 0 <= 1-geom n := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right ih hfactor
    have hs := Rat.mul_nonneg hn hb.1
    simp only [tailProd, tailSum]
    grind

theorem tailProd_uniform (n : Nat) : (1/3 : Rat) <= tailProd n := by
  have h := tailProd_lower n
  have he := tailSum_exact n
  have hg := (geom_bounds n).1
  grind

-- The head at radius 2^(n+1/2): factors are 2*4^j-1, j=0,...,n-1.
def headProd : Nat -> Nat
  | 0 => 1
  | n+1 => headProd n * (2*4^n-1)

theorem head_factor (n : Nat) : 4^n <= 2*4^n-1 := by
  have h : 0 < 4^n := Nat.pow_pos (by decide)
  omega

theorem exponent_step (n : Nat) : n*(n-1) + 2*n = (n+1)*n := by
  cases n with
  | zero => decide
  | succ n => simp only [Nat.succ_sub_one, Nat.add_mul, Nat.mul_add]; omega

theorem headProd_lower (n : Nat) : 2^(n*(n-1)) <= headProd n := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h := Nat.mul_le_mul ih (head_factor n)
    have hpow : 4^n = 2^(2*n) := by rw [Nat.pow_mul]
    have hp : 2^(n*(n-1))*4^n = 2^((n+1)*n) := by
      rw [hpow, ← Nat.pow_add, exponent_step]
    rw [hp] at h
    simpa [headProd, Nat.succ_eq_add_one] using h

#print axioms sq_nonneg
#print axioms sq_gap
#print axioms valley
#print axioms geom_bounds
#print axioms tailSum_nonneg
#print axioms tailSum_exact
#print axioms tailProd_lower
#print axioms tailProd_uniform
#print axioms head_factor
#print axioms exponent_step
#print axioms headProd_lower
end Valley24
