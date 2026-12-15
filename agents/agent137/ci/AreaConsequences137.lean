import Std
namespace AreaConsequences137

-- Exact normal-square sum for the eight signed/transposed slope charts.
theorem normal_square_sum (x y s : Int) :
    (x+s*y)^2+(x-s*y)^2+(-x+s*y)^2+(-x-s*y)^2+
    (y+s*x)^2+(y-s*x)^2+(-y+s*x)^2+(-y-s*x)^2 =
    4*(1+s^2)*(x^2+y^2) := by grind

-- In the translation second variation, the crucial positive numerator is
-- 1+t^2-(1/2+q*t)*(1+t), with 0<t<1 and 0<q<=1/4.
-- Write t=a/b, q=c/d, and clear the positive denominator 2*d*b^2.
theorem translation_identity (a b c d : Int) :
    4*(2*d*(b^2+a^2)-(d*b+2*c*a)*(b+a)) =
      d*b^2+3*d*(b-a)^2+3*d*a^2+2*(d-4*c)*a*(b+a) := by grind

theorem translation_numerator (a b c d : Int)
    (ha : 0 < a) (hab : a < b) (hc : 0 < c) (hcd : 4*c <= d) :
    0 < 2*d*(b^2+a^2)-(d*b+2*c*a)*(b+a) := by
  have hb : 0 < b := by omega
  have hd : 0 < d := by omega
  have h1 : 0 < d*b^2 := Int.mul_pos hd (by
    simpa [Int.pow_succ, Int.pow_zero] using Int.mul_pos hb hb)
  have h2 : 0 <= 3*d*(b-a)^2 := by
    have hh : 0 <= b-a := by omega
    exact Int.mul_nonneg (by omega) (by
      simpa [Int.pow_succ, Int.pow_zero] using Int.mul_nonneg hh hh)
  have h3 : 0 <= 3*d*a^2 := by
    exact Int.mul_nonneg (by omega) (by
      simpa [Int.pow_succ, Int.pow_zero] using Int.mul_nonneg (by omega : 0 <= a) (by omega : 0 <= a))
  have h4 : 0 <= 2*(d-4*c)*a*(b+a) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have he := translation_identity a b c d
  omega

-- The actual cube of sign lists, not an assumed binomial coefficient.
def cube : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (cube n).map (false :: ·) ++ (cube n).map (true :: ·)

def pairWeight (a b : Nat) : List Bool → List Bool → Nat
  | [], [] => 1
  | x::xs, y::ys => (if x = y then a else b) * pairWeight a b xs ys
  | _, _ => 0

theorem sum_mul_map (a : Nat) (l : List Nat) : (l.map (a*·)).sum = a*l.sum := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem sum_prepend (a b : Nat) (x y : Bool) (xs : List Bool) (ys : List (List Bool)) :
    ((ys.map (y :: ·)).map (pairWeight a b (x::xs))).sum =
      (if x=y then a else b)* (ys.map (pairWeight a b xs)).sum := by
  induction ys with
  | nil => simp
  | cons z zs ih => simp only [List.map_cons, List.sum_cons, pairWeight, ih, Nat.mul_add]

theorem row_sum (a b : Nat) (xs : List Bool) :
    ((cube xs.length).map (pairWeight a b xs)).sum = (a+b)^xs.length := by
  induction xs with
  | nil => simp [cube, pairWeight]
  | cons x xs ih =>
    simp only [List.length_cons, cube, List.map_append, List.sum_append, sum_prepend, ih, Nat.pow_succ]
    cases x <;> simp <;> grind

theorem cube_length (n : Nat) : (cube n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [cube, ih, Nat.pow_succ, Nat.mul_two]

theorem cube_member_length (n : Nat) (xs : List Bool) (h : xs ∈ cube n) : xs.length = n := by
  induction n generalizing xs with
  | zero => simpa [cube] using h
  | succ n ih =>
    simp [cube] at h
    rcases h with ⟨ys,hy,rfl⟩ | ⟨ys,hy,rfl⟩ <;> simp [ih ys hy]

theorem cube_pair_sum (a b n : Nat) :
    ((cube n).map (fun xs => ((cube n).map (pairWeight a b xs)).sum)).sum =
    2^n*(a+b)^n := by
  have h : (cube n).map (fun xs => ((cube n).map (pairWeight a b xs)).sum) =
      (cube n).map (fun _ => (a+b)^n) := by
    apply List.map_congr_left
    intro xs hx
    have hl := cube_member_length n xs hx
    simpa [hl] using row_sum a b xs
  rw [h]
  have hc : ∀ (l : List (List Bool)), (l.map (fun _ => (a+b)^n)).sum = l.length * (a+b)^n := by
    intro l
    induction l with
    | nil => simp
    | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]
  rw [hc, cube_length]

#print axioms normal_square_sum
#print axioms translation_identity
#print axioms translation_numerator
#print axioms row_sum
#print axioms cube_length
#print axioms cube_member_length
#print axioms cube_pair_sum
end AreaConsequences137
