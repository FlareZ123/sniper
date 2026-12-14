import Std
namespace LaurentTrinomial46

/-- The arithmetic progression of minimum-length solutions has the same
    total length and total frequency after a step. -/
theorem length_step (i j h A B : Int) :
    (i-A)+(j+B)+(h+(A-B)) = i+j+h := by omega

theorem weight_step (p q r i j h A B : Int)
    (hab : (p+r)*A=(q+r)*B) :
    p*(i-A)+q*(j+B)-r*(h+(A-B)) = p*i+q*j-r*h := by
  grind

/-- Denominator-cleared, strictly positive slope of the square-frequency
    moment along the line of shortest returning multisets. -/
theorem moment_slope (p q r : Int) :
    -(q+r)*p*p+(p+r)*q*q+(q-p)*r*r =
      (q-p)*(p+r)*(q+r) := by grind

theorem positive_moment_slope (p q r : Int) (hp : 0 < p) (hpq : p < q)
    (hr : 0 < r) : 0 < (q-p)*(p+r)*(q+r) := by
  exact Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)

/-- Consecutive positive zero-sum lengths are impossible if all such
    lengths are multiples of a common integer bigger than one. -/
theorem no_adjacent_multiples (g L : Nat) (hg : 1 < g)
    (hL : g ∣ L) : ¬ g ∣ L+1 := by
  intro hn
  have ht : g ∣ (L+1)-L := Nat.dvd_sub hn hL
  have he : (L+1)-L=1 := by omega
  rw [he] at ht
  have hle : g ≤ 1 := Nat.le_of_dvd (by decide) ht
  omega

/-- The marked-pair derivative weight uses the square of the sum
    minus the sum of squares. This identity allows repeated frequencies. -/
def sqsum : List Int → Int
  | [] => 0
  | a::w => a*a+sqsum w

def unorderedPairs : List Int → Int
  | [] => 0
  | a::w => a*w.sum+unorderedPairs w

theorem pair_square (w : List Int) :
    w.sum*w.sum = sqsum w+2*unorderedPairs w := by
  induction w with
  | nil => decide
  | cons a w ih =>
    simp only [List.sum_cons,sqsum,unorderedPairs]
    grind

theorem zero_sum_pairs (w : List Int) (h : w.sum=0) :
    2*unorderedPairs w = -sqsum w := by
  have h' := pair_square w
  rw [h] at h'
  omega

/-- Exact Pochhammer algebra behind the positive Euler multiplier limit. -/
def rising (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rising a n*(a+(n:Rat))

theorem rising_succ_base (a : Rat) (n : Nat) :
    rising a (n+1)=a*rising (a+1) n := by
  induction n with
  | zero => simp [rising] <;> grind
  | succ n ih =>
    simp only [rising] at ih ⊢
    grind

theorem euler_shift (a : Rat) (n : Nat) :
    a*rising (a+1) n = (a+(n:Rat))*rising a n := by
  rw [← rising_succ_base]
  simp only [rising]
  grind

theorem rising_concat (a : Rat) (m n : Nat) :
    rising a (m+n)=rising a m*rising (a+(m:Rat)) n := by
  induction n with
  | zero => simp [rising]
  | succ n ih =>
    simp only [rising]
    grind

/-- Cleared finite-product identity used in the coefficient multiplier limit. -/
theorem rising_rectangle (a : Rat) (m n : Nat) :
    rising (a+(n:Rat)) m*rising a n =
      rising (a+(m:Rat)) n*rising a m := by
  have h1 := rising_concat a m n
  have h2 := rising_concat a n m
  rw [Nat.add_comm n m] at h2
  grind

#print axioms length_step
#print axioms weight_step
#print axioms moment_slope
#print axioms positive_moment_slope
#print axioms no_adjacent_multiples
#print axioms zero_sum_pairs
#print axioms euler_shift
#print axioms rising_rectangle
end LaurentTrinomial46
