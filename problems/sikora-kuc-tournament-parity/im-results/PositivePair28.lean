import Std

namespace PositivePair28

-- Integer algebra behind the two-exterior-row kernel formula.
def sumA : List (Int × Int) → Int
  | [] => 0
  | (a,_) :: xs => a + sumA xs

def sumB : List (Int × Int) → Int
  | [] => 0
  | (_,b) :: xs => b + sumB xs

def area : List (Int × Int) → Int → Int → Int
  | [], _, _ => 0
  | (a,b) :: xs, A, B => a*B-b*A + area xs (A+a) (B+b)

def moment : List (Int × Int) → Int → Int → Int → Int → Int
  | [], _, _, _, _ => 0
  | (a,b) :: xs, q, p, A, B =>
      a*(q*A+p*B+q*(A+a)+p*(B+b)) + moment xs q p (A+a) (B+b)

theorem moment_telescopes (xs : List (Int × Int)) (q p A B : Int) :
    moment xs q p A B =
      q*((A+sumA xs)*(A+sumA xs)-A*A) +
      p*((A+sumA xs)*(B+sumB xs)-A*B+area xs A B) := by
  induction xs generalizing A B with
  | nil => simp [moment, sumA, sumB, area]
  | cons x xs ih =>
    obtain ⟨a,b⟩ := x
    simp only [moment,sumA,sumB,area,ih]
    grind

theorem normalized_moment (xs : List (Int × Int)) (p q : Int)
    (hp : sumA xs = p) (hq : sumB xs = -q) :
    moment xs q p 0 0 = p * area xs 0 0 := by
  rw [moment_telescopes, hp, hq]
  grind

theorem adjacent_difference (K H h k : Int) :
    (K - (H+(H+h))) - (K - ((H+h)+(H+h+k))) = h+k := by omega

theorem area_step_even (a b A B : Int)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hab : A % 2 = B % 2) : (a*B-b*A) % 2 = 0 := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> omega

theorem drive_even (a b p q : Int)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hp : p % 2 = 1) (hq : q % 2 = 1) : (q*a+p*b) % 2 = 0 := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> omega

-- The one-unit-margin/constant-opposite-row obstruction.
theorem constant_row_impossible (m a : Int) (hm : m ≥ 3)
    (ha : a = 1 ∨ a = -1) : m*a-1 ≠ 0 := by
  rcases ha with rfl | rfl <;> omega

#print axioms moment_telescopes
#print axioms normalized_moment
#print axioms adjacent_difference
#print axioms area_step_even
#print axioms drive_even
#print axioms constant_row_impossible

end PositivePair28
