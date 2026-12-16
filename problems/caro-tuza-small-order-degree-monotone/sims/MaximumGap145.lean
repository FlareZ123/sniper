import Std

set_option warningAsError true
set_option maxHeartbeats 0
namespace MaximumGap145

-- A bound for the pair products among losses away from the top label.
def cross : List Nat → Nat
  | [] => 0
  | a :: xs => a * xs.sum + cross xs

theorem cross_le_sum_sq (xs : List Nat) : cross xs ≤ xs.sum * xs.sum := by
  induction xs with
  | nil => simp [cross]
  | cons a xs ih =>
    simp only [cross, List.sum_cons]
    calc
      a * xs.sum + cross xs ≤ a * xs.sum + xs.sum * xs.sum := Nat.add_le_add_left ih _
      _ ≤ (a+xs.sum)*(a+xs.sum) := by
        simp only [Nat.add_mul, Nat.mul_add]
        omega

theorem cross_le_tail_mul_sum (a : Nat) (xs : List Nat) :
    cross (a :: xs) ≤ (a + xs.sum)*xs.sum := by
  simp only [cross, Nat.add_mul]
  exact Nat.add_le_add_left (cross_le_sum_sq xs) _

theorem cross_le_TH (a H : Nat) (xs : List Nat) (hH : xs.sum ≤ H) :
    cross (a :: xs) ≤ (a+xs.sum)*H :=
  Nat.le_trans (cross_le_tail_mul_sum a xs) (Nat.mul_le_mul_left _ hH)

-- I is the top part's required deletion incidences minus all other parts'.
-- T is off-top slack, J is the offset penalty, H = J-T, Q is the cross sum.
theorem penalty_balance (s J T H W Q I P : Int)
    (hH : H = J-T) (hQ : Q ≤ T*H)
    (hI : I = (s-2*T)*W+J-2*Q) (hP : I ≤ P)
    (hJT : T ≤ J) (hW : J ≤ W) (hW1 : 1 ≤ W)
    (hJ : 2*J ≤ s) : s ≤ J+P := by
  have h1 := Int.mul_nonneg (a := 2*H) (b := W-T) (by omega) (by omega)
  have h2 := Int.mul_nonneg (a := s-2*J) (b := W-1) (by omega) (by omega)
  have hh : I ≥ (s-2*J)*W+J+2*H*(W-T) := by
    subst H
    grind
  have h3 : (s-2*J)*W ≥ s-2*J := by grind
  omega

theorem odd_penalty (d T H W Q I P : Int)
    (hH : H = d+1-T) (hT : T ≤ d) (hW : d+2 ≤ W)
    (hQ : Q ≤ T*H)
    (hI : I = (2*d+1-2*T)*W+(d+1)-2*Q) (hP : I ≤ P) : 1 ≤ P := by
  have h1 := Int.mul_nonneg (a := 2*H-1) (b := W-d) (by omega) (by omega)
  have h2 := Int.mul_nonneg (a := d-T) (b := H) (by omega) (by omega)
  have hi : I ≥ (2*H-1)*(W-d)+1 := by
    subst H
    grind
  omega

theorem odd_two_part (d W I P : Int)
    (hW : d+2 ≤ W) (hI : I = d+1-W) (hP : -I ≤ P) : 1 ≤ P := by omega

-- Parity rounds the integer deficiency penalty to the next admissible value.
theorem parity_round (p K sh : Int) (hp : K ≤ p) (hpar : p % 2 = sh % 2) :
    (sh-p)/2 ≤ (sh-K)/2 := by omega

-- Suffix transformation crosses the constrained slack lane only with one tail.
theorem tail_not_cross (r D S L : Int) (hD : D ≤ r-1) (hS : 2*r-1 ≤ S)
    (hL : L ≤ r) : D ≤ S-L := by omega

theorem crossed_full (r D b L : Int) (hb : r ≤ b)
    (hcross : b-L < D) : r-D+1 ≤ L := by omega

theorem crossed_partial (r D b d L : Int) (hb : r ≤ b)
    (hcross : b+d-L < D) : r-D+1 ≤ L+1-d := by omega

-- Exact maximum of the even and odd quadratic residues.
def maxNumer (m j : Int) : Int := 4*m*m+(2*j-3)*m-1

theorem shift_sign (z c : Int) (hc1 : -3 ≤ c) (hc2 : c ≤ 3) : z*(c-4*z) ≤ 0 := by
  by_cases h : 0 ≤ z
  · by_cases hz : z = 0
    · simp [hz]
    · exact Int.mul_nonpos_of_nonneg_of_nonpos h (by omega)
  · exact Int.mul_nonpos_of_nonpos_of_nonneg (by omega) (by omega)

theorem even_max (m j d : Int) (hj : 0 ≤ j) (hj' : j ≤ 3) :
    -4*d*d+(2*(4*m+j)-3)*d-1 ≤ maxNumer m j := by
  have h := shift_sign (d-m) (2*j-3) (by omega) (by omega)
  unfold maxNumer
  grind

theorem odd_max_low (m j d : Int) (hj : 0 ≤ j) (hj' : j ≤ 1) :
    -4*d*d+(2*(4*m+j)-7)*d+(4*m+j)-4 ≤ maxNumer m j := by
  have h := shift_sign (d-(m-1)) (2*j+1) (by omega) (by omega)
  unfold maxNumer
  grind

theorem odd_max_high (m j d : Int) (hj : 2 ≤ j) (hj' : j ≤ 3) :
    -4*d*d+(2*(4*m+j)-7)*d+(4*m+j)-4 ≤ maxNumer m j := by
  have h := shift_sign (d-m) (2*j-7) (by omega) (by omega)
  unfold maxNumer
  grind

theorem shift_quadratic (z c : Int) (hc1 : -2 ≤ c) (hc2 : c ≤ 1) : z*(c-z) ≤ 1 := by
  by_cases h : 0 ≤ z
  · by_cases hz : z = 0
    · simp [hz]
    · have h' := Int.mul_nonpos_of_nonneg_of_nonpos h (show c-z ≤ 0 by omega)
      omega
  · by_cases hz : z = -1
    · subst z
      omega
    · have h' := Int.mul_nonpos_of_nonpos_of_nonneg (show z ≤ 0 by omega) (show 0 ≤ c-z by omega)
      omega

theorem other_residue_cap (m j x : Int) (hm : 1 ≤ m) (hj : 0 ≤ j) (hj' : j ≤ 3) :
    x*(4*m+j-2-x)-1 ≤ maxNumer m j := by
  have h := shift_quadratic (x-2*m) (j-2) (by omega) (by omega)
  unfold maxNumer
  grind

-- At the even maximizing residue s=2m, t=2m+j.
theorem max_attainment (m j : Int) :
    (2*m)*(2*m+j-1)-m-1 = maxNumer m j := by
  unfold maxNumer
  grind

#print axioms cross_le_TH
#print axioms penalty_balance
#print axioms odd_penalty
#print axioms odd_two_part
#print axioms parity_round
#print axioms tail_not_cross
#print axioms crossed_full
#print axioms crossed_partial
#print axioms even_max
#print axioms odd_max_low
#print axioms odd_max_high
#print axioms other_residue_cap
#print axioms max_attainment
end MaximumGap145
