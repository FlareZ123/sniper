import Std

/-! All-degree rational binomial-coefficient positivity for the log-periodic
pgf in the frozen Agent67 Q5 proof. Complex coefficients are represented as
pairs of rationals; the real analytic asymptotic is proved in the manuscript. -/
namespace MinimaxOscillation58
set_option maxHeartbeats 1000000

def jval (n : Nat) : Rat := ((n+1 : Nat) : Rat)
def den (n : Nat) : Rat := jval n+1
def num (n : Nat) : Rat := jval n-1/2
def a (n : Nat) : Rat := num n / den n
def c (n : Nat) : Rat := 1 / den n

def b : Nat → Rat
  | 0 => 1/2
  | n+1 => a n*b n

def h : Nat → Rat × Rat
  | 0 => (-1/2,-1)
  | n+1 => (a n*(h n).1+c n*(h n).2, a n*(h n).2-c n*(h n).1)

def normSq (n : Nat) : Rat := (h n).1^2+(h n).2^2

theorem jval_ge_one (n : Nat) : 1 ≤ jval n := Rat.natCast_le_natCast.mpr (show 1≤n+1 from by omega)

theorem den_pos (n : Nat) : 0 < den n := by
  have hh := jval_ge_one n
  unfold den
  grind

theorem num_pos (n : Nat) : 0 < num n := by
  have hh := jval_ge_one n
  unfold num
  grind

theorem a_pos (n : Nat) : 0 < a n := by
  unfold a
  exact (Rat.lt_div_iff (den_pos n)).2 (by have hh:=num_pos n; grind)

theorem b_pos (n : Nat) : 0 < b n := by
  induction n with
  | zero => unfold b; grind
  | succ n ih => exact Rat.mul_pos (a_pos n) ih

theorem norm_step (n : Nat) : normSq (n+1) = ((a n)^2+(c n)^2)*normSq n := by
  unfold normSq
  simp only [h]
  grind

theorem norm_cross (n : Nat) : (den n)^2*normSq (n+1) = ((num n)^2+1)*normSq n := by
  have ha : a n*den n=num n := Rat.div_mul_cancel (Rat.ne_of_gt (den_pos n))
  have hc : c n*den n=1 := Rat.div_mul_cancel (Rat.ne_of_gt (den_pos n))
  rw [norm_step]
  grind

theorem b_cross (n : Nat) : (den n)^2*(b (n+1))^2 = (num n)^2*(b n)^2 := by
  have ha : a n*den n=num n := Rat.div_mul_cancel (Rat.ne_of_gt (den_pos n))
  simp only [b]
  grind

theorem jval_succ (n : Nat) : jval (n+1)=jval n+1 := by
  unfold jval
  rw [Rat.natCast_add]
  grind

theorem square_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have hh : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hh hh
    grind

theorem telescope_step (j : Rat) (hj : 2 ≤ j) :
    (j-1)^2*(j+1)^2*((j-1/2)^2+1) ≤ j^4*(j-1/2)^2 := by
  let t:=j-2
  have ht : 0 ≤ t := by dsimp [t]; grind
  have ht2 : 0 ≤ t^2 := Rat.pow_nonneg ht
  have ht3 : 0 ≤ t^3 := Rat.pow_nonneg ht
  have ht4 : 0 ≤ t^4 := Rat.pow_nonneg ht
  have heq : j^4*(j-1/2)^2-(j-1)^2*(j+1)^2*((j-1/2)^2+1) =
      t^4+6*t^3+(27/2)*t^2+15*t+27/4 := by dsimp [t]; grind
  grind

theorem telescope_bound (n : Nat) (hn : 1≤n) :
    (jval n)^2*normSq n ≤ 100*(jval n-1)^2*(b n)^2 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hn0 : n=0
    · rw [hn0]
      simp [jval, normSq, h, b, a, c, den, num] <;> grind
    · have h1 : 1≤n := by omega
      have hj : (2 : Rat) ≤ jval n := Rat.natCast_le_natCast.mpr (show 2≤n+1 from by omega)
      have hden := den_pos n
      have hden2 : 0 < (den n)^2 := Rat.pow_pos hden
      have hn2 : 0 ≤ (num n)^2+1 := by have hh:=square_nonneg (num n); grind
      have hfactor : 0 ≤ (den n)^2*((num n)^2+1) := Rat.mul_nonneg (Rat.le_of_lt hden2) hn2
      have hold := Rat.mul_le_mul_of_nonneg_right (ih h1) hfactor
      have htel := telescope_step (jval n) hj
      change (jval n-1)^2*(den n)^2*((num n)^2+1) ≤ (jval n)^4*(num n)^2 at htel
      have hbs : 0 ≤ 100*(b n)^2 := Rat.mul_nonneg (by decide) (square_nonneg (b n))
      have hnew := Rat.mul_le_mul_of_nonneg_right htel hbs
      have hchain : (jval n)^2*normSq n*((den n)^2*((num n)^2+1)) ≤
          ((jval n)^4*(num n)^2)*(100*(b n)^2) := by
        have heq : 100*(jval n-1)^2*(b n)^2*((den n)^2*((num n)^2+1)) =
            (jval n-1)^2*(den n)^2*((num n)^2+1)*(100*(b n)^2) := by grind
        rw [heq] at hold
        exact Rat.le_trans hold hnew
      have hnc := norm_cross n
      have hbc := b_cross n
      have hleft : ((den n)^2*normSq (n+1))*((jval n)^2*(den n)^2) =
          (jval n)^2*normSq n*((den n)^2*((num n)^2+1)) := by rw [hnc]; grind
      have hright : (100*(jval n)^2*(b (n+1))^2)*((jval n)^2*(den n)^2) =
          ((jval n)^4*(num n)^2)*(100*(b n)^2) := by
        calc
          _ = 100*(jval n)^4*((den n)^2*(b (n+1))^2) := by grind
          _ = _ := by rw [hbc]; grind
      rw [← hleft,← hright] at hchain
      have hjp : 0 < jval n := by grind
      have hpos := Rat.mul_pos (Rat.pow_pos (n := 2) hjp) hden2
      have hh := Rat.le_of_mul_le_mul_right hchain hpos
      rw [jval_succ]
      change (den n)^2*normSq (n+1) ≤ 100*(jval n+1-1)^2*(b (n+1))^2
      grind

theorem norm_bound (n : Nat) : normSq n ≤ 100*(b n)^2 := by
  by_cases hn : n=0
  · rw [hn]
    simp [normSq, h, b] <;> grind
  · have h := telescope_bound n (by omega)
    have hj := jval_ge_one n
    have hjp : 0 < jval n := by grind
    have hs : (jval n-1)^2 ≤ (jval n)^2 := by
      have hp : 0 ≤ 2*jval n-1 := by grind
      grind
    have hm := Rat.mul_le_mul_of_nonneg_right hs (show 0 ≤ 100*(b n)^2 from Rat.mul_nonneg (by decide) (square_nonneg (b n)))
    have hh : (jval n)^2*normSq n ≤ (jval n)^2*(100*(b n)^2) := by
      have heq1 : (jval n-1)^2*(100*(b n)^2)=100*(jval n-1)^2*(b n)^2 := by grind
      have heq2 : (jval n)^2*(100*(b n)^2)=(jval n)^2*(100*(b n)^2) := rfl
      rw [heq1] at hm
      exact Rat.le_trans h hm
    exact Rat.le_of_mul_le_mul_left hh (Rat.pow_pos hjp)

theorem real_lower (n : Nat) : -10*b n ≤ (h n).1 := by
  have hnorm := norm_bound n
  have hs : 0 ≤ (h n).2^2 := square_nonneg _
  have hb := b_pos n
  unfold normSq at hnorm
  apply Classical.byContradiction
  intro hn
  have hp : 0 < -(h n).1-10*b n := by grind
  have hq : 0 < -(h n).1+10*b n := by grind
  have hm := Rat.mul_pos hp hq
  grind

theorem a_bound (n : Nat) (r : Rat) (h : r*den n ≤ num n) : r ≤ a n := by
  have ha : a n*den n=num n := Rat.div_mul_cancel (Rat.ne_of_gt (den_pos n))
  rw [← ha] at h
  exact Rat.le_of_mul_le_mul_right h (den_pos n)

theorem ratio0 (n : Nat) : 1/4 ≤ a n := by
  apply a_bound
  have hj := jval_ge_one n
  unfold den num
  grind

theorem ratio1 (n : Nat) : 1/2 ≤ a (n+1) := by
  apply a_bound
  have hj := jval_ge_one n
  unfold den num
  rw [jval_succ]
  grind

theorem ratio2 (n : Nat) : 5/8 ≤ a (n+2) := by
  apply a_bound
  have hj := jval_ge_one n
  unfold den num
  rw [show n+2=(n+1)+1 from by omega,jval_succ,jval_succ]
  grind

theorem three_shift (n : Nat) : (5/64 : Rat)*b n ≤ b (n+3) := by
  have h0 := Rat.mul_le_mul_of_nonneg_right (ratio0 n) (Rat.le_of_lt (b_pos n))
  have h1 := Rat.mul_le_mul_of_nonneg_right (ratio1 n) (Rat.le_of_lt (b_pos (n+1)))
  have h2 := Rat.mul_le_mul_of_nonneg_right (ratio2 n) (Rat.le_of_lt (b_pos (n+2)))
  change (1/4 : Rat)*b n ≤ b (n+1) at h0
  change (1/2 : Rat)*b (n+1) ≤ b (n+2) at h1
  change (5/8 : Rat)*b (n+2) ≤ b (n+3) at h2
  grind

def pgfCoeff : Nat → Rat
  | 0 => 0
  | 1 => 0
  | 2 => 2*b 1
  | 3 => 2*b 2+1/128
  | n+4 => 2*b (n+3)+(h n).1/128

theorem coeff_positive (n : Nat) (hn : 2≤n) : 0 < pgfCoeff n := by
  rcases n with _|_|_|_|n
  · omega
  · omega
  · change 0 < 2*b 1
    exact Rat.mul_pos (by decide) (b_pos 1)
  · change 0 < 2*b 2+1/128
    have hb := b_pos 2
    grind
  · have hl := real_lower n
    have hs := three_shift n
    have hb := b_pos n
    change 0 < 2*b (n+3)+(h n).1/128
    grind

#print axioms telescope_step
#print axioms norm_cross
#print axioms b_cross
#print axioms telescope_bound
#print axioms norm_bound
#print axioms real_lower
#print axioms three_shift
#print axioms coeff_positive
end MinimaxOscillation58
