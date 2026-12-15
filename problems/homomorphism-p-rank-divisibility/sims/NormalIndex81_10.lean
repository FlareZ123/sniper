import Std

namespace NormalIndex81_10

def admissible (a b c d : Nat) : Bool :=
  a <= 2 && b <= 2 && c <= 2 && d <= 2 &&
  5 <= a+b+c+d && (a+b+c+d)%2 == 1

def prod (a b c d : Nat) := (a+1)*(b+1)*(c+1)*(d+1)
def goodDirection (a b c d : Nat) : Bool :=
  a == 2 && 16 <= prod a b c d - 2 &&
  10 <= prod (a-1) b c d - 2 && 4 <= prod (a-2) b c d - 2

theorem leading_patterns :
    ∀ a b c d : Fin 3,
      admissible a.val b.val c.val d.val = true →
      (goodDirection a.val b.val c.val d.val ||
       goodDirection b.val a.val c.val d.val ||
       goodDirection c.val a.val b.val d.val ||
       goodDirection d.val a.val b.val c.val) = true := by decide

def admissible6 (a b c d e f : Nat) : Bool :=
  5 <= a+b+c+d+e+f && (a+b+c+d+e+f)%2 == 1

def prod6 (a b c d e f : Nat) := (a+1)*(b+1)*(c+1)*(d+1)*(e+1)*(f+1)
def good6 (a b c d e f : Nat) : Bool :=
  a == 2 && 16 <= prod6 a b c d e f - 2 &&
  10 <= prod6 (a-1) b c d e f - 2 && 4 <= prod6 (a-2) b c d e f - 2

def ones6 (a b c d e f : Nat) : Bool :=
  a <= 1 && b <= 1 && c <= 1 && d <= 1 && e <= 1 && f <= 1 &&
  30 <= prod6 a b c d e f - 2 &&
  (a+b+c+d+e+f == 5)

theorem leading_patterns6 :
    ∀ a b c d e f : Fin 3,
      admissible6 a.val b.val c.val d.val e.val f.val = true →
      (good6 a.val b.val c.val d.val e.val f.val ||
       good6 b.val a.val c.val d.val e.val f.val ||
       good6 c.val a.val b.val d.val e.val f.val ||
       good6 d.val a.val b.val c.val e.val f.val ||
       good6 e.val a.val b.val c.val d.val f.val ||
       good6 f.val a.val b.val c.val d.val e.val ||
       ones6 a.val b.val c.val d.val e.val f.val) = true := by decide

#print axioms leading_patterns6

def e3 (t : Nat) := t*t+6*t+27
def e4 (t : Nat) := t*t+8*t+36
def e5 (t : Nat) := t*t+10*t+46
def e6 (t : Nat) := t*t+12*t+57
def gap (t : Nat) := t*t+14*t+58

theorem lift_saving_three (t : Nat) :
    e3 t + 24 = t*t+6*(t+8)+3 := by
  simp [e3, Nat.mul_add]; omega

theorem lift_saving_four (t : Nat) :
    e4 t + 34 = t*t+8*(t+8)+6 := by
  simp [e4, Nat.mul_add]; omega

theorem three_absorbed (t : Nat) : e3 t + 4 ≤ e4 t := by
  unfold e3 e4; omega

theorem gap_expansion (t : Nat) : gap t = (t+7)*(t+7)+9 := by
  simp [gap, Nat.add_mul, Nat.mul_add]; omega

theorem below_offset (t : Nat) : e4 t < gap t := by
  unfold e4 gap; omega

theorem below_square (t : Nat) : e4 t < (t+8)*(t+8) := by
  simp [e4, Nat.add_mul, Nat.mul_add] <;> omega

theorem hyperplane_count : (3^4-1)/2 = (40 : Nat) := by decide

theorem absorbed_sum (t : Nat) :
    3^(e4 t) + 40*3^(e3 t) < 3^(e4 t+1) := by
  have h : 3^(e3 t+4) ≤ 3^(e4 t) := Nat.pow_le_pow_right (by decide) (three_absorbed t)
  rw [Nat.pow_add] at h
  have h40 : 40*3^(e3 t) ≤ 3^(e4 t) := by
    have hs : 40*3^(e3 t) ≤ 81*3^(e3 t) := Nat.mul_le_mul_right _ (by decide)
    have hp : 3^(e3 t)*3^4 = 81*3^(e3 t) := by simp [Nat.mul_comm]
    rw [hp] at h
    exact Nat.le_trans hs h
  have hpos : 0 < 3^(e4 t) := Nat.pow_pos (by decide)
  rw [Nat.pow_succ]
  omega

theorem five_ones : (2^5-2 : Nat) = 30 ∧ (2^4-2 : Nat) = 14 := by decide

theorem lift_saving_five (t : Nat) : e5 t + 44 = t*t+10*(t+8)+10 := by
  simp [e5, Nat.mul_add]; omega

theorem lift_saving_six (t : Nat) : e6 t + 54 = t*t+12*(t+8)+15 := by
  simp [e6, Nat.mul_add]; omega

theorem all_ones_five (x : Nat) : x*x+10*(x+15)+10 ≤ e5 (x+7)+56 := by
  simp [e5, Nat.add_mul, Nat.mul_add]; omega

theorem all_ones_six (x : Nat) : x*x+12*(x+15)+15 ≤ e6 (x+7)+70 := by
  simp [e6, Nat.add_mul, Nat.mul_add]; omega

theorem below_square_five (t : Nat) : e5 t < (t+8)*(t+8) := by
  simp [e5, Nat.add_mul, Nat.mul_add] <;> omega

theorem below_square_six (t : Nat) : e6 t < (t+8)*(t+8) := by
  simp [e6, Nat.add_mul, Nat.mul_add] <;> omega

theorem gaussian_bounds : (1210 : Nat) ≤ 3^7 ∧ (121 : Nat) ≤ 3^5 ∧
    (33880 : Nat) ≤ 3^10 ∧ (11011 : Nat) ≤ 3^9 ∧ (364 : Nat) ≤ 3^6 := by decide

theorem five_absorbs (t : Nat) : e3 t+7+1 ≤ e5 t ∧ e4 t+5+1 ≤ e5 t := by
  unfold e3 e4 e5; omega

theorem six_absorbs (t : Nat) : e3 t+10+2 ≤ e6 t ∧ e4 t+9+2 ≤ e6 t ∧ e5 t+6+2 ≤ e6 t := by
  unfold e3 e4 e5 e6; omega

theorem sum_three (a b c : Nat) (ha : 0 < a) (hb : 3*b ≤ a) (hc : 3*c ≤ a) :
    a+b+c < 3*a := by omega

theorem sum_four (a b c d : Nat) (ha : 0 < a) (hb : 9*b ≤ a) (hc : 9*c ≤ a) (hd : 9*d ≤ a) :
    a+b+c+d < 3*a := by omega

#print axioms five_ones
#print axioms lift_saving_five
#print axioms lift_saving_six
#print axioms all_ones_five
#print axioms all_ones_six
#print axioms below_square_five
#print axioms below_square_six
#print axioms gaussian_bounds
#print axioms five_absorbs
#print axioms six_absorbs
#print axioms sum_three
#print axioms sum_four
#print axioms leading_patterns
#print axioms lift_saving_three
#print axioms lift_saving_four
#print axioms three_absorbed
#print axioms gap_expansion
#print axioms below_offset
#print axioms below_square
#print axioms hyperplane_count
#print axioms absorbed_sum
end NormalIndex81_10
