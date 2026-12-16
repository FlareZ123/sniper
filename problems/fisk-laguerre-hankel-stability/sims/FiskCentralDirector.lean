import Std

namespace FiskCentralDirector
set_option maxHeartbeats 0

-- At a fixed x, the bottom two rows after eliminating 1,x,x^2.
theorem order_five_block (x u2 u3 u4 : Int) :
    u3 * (4*u3 + x*u4) - u4 * (3*u2 + x*u3) =
      4*u3^2 - 3*u2*u4 := by grind

theorem order_five_stieltjes (s3 s4 s5 : Int) :
    3*(2*s3)*(24*s5) - 4*(-6*s4)^2 =
      144*(s3*s5-s4^2) := by grind

theorem pair_clear (x a b : Int) :
    a*b*((x+a)^2+(x+b)^2-2*(x+a)*(x+b)) = a*b*(a-b)^2 := by grind

def m0 : List (Int × Int) → Int
  | [] => 0
  | (b,_)::xs => b + m0 xs
def m1 : List (Int × Int) → Int
  | [] => 0
  | (b,z)::xs => b*z + m1 xs
def m2 : List (Int × Int) → Int
  | [] => 0
  | (b,z)::xs => b*z^2 + m2 xs
def cross (b z : Int) : List (Int × Int) → Int
  | [] => 0
  | (c,t)::xs => b*c*(z-t)^2 + cross b z xs
def pairs : List (Int × Int) → Int
  | [] => 0
  | (b,z)::xs => cross b z xs + pairs xs

theorem cross_expansion (b z : Int) (xs : List (Int × Int)) :
    cross b z xs = b*(z^2*m0 xs - 2*z*m1 xs + m2 xs) := by
  induction xs with
  | nil => simp [cross,m0,m1,m2]
  | cons h t ih =>
    rcases h with ⟨c,u⟩
    simp only [cross,m0,m1,m2,ih]
    grind

theorem moment_minor (xs : List (Int × Int)) :
    m0 xs * m2 xs - (m1 xs)^2 = pairs xs := by
  induction xs with
  | nil => simp [m0,m1,m2,pairs]
  | cons h t ih =>
    rcases h with ⟨b,z⟩
    simp only [m0,m1,m2,pairs,cross_expansion]
    grind

def c2factor (N : Int) : Int :=
  53606*N^4 + 536060*N^3 - 2462525*N^2 - 19013375*N - 46782750
def c3factor (N : Int) : Int :=
  10319*N^6 + 154785*N^5 + 2355229*N^4 + 17102915*N^3 +
  21343500*N^2 - 90945500*N - 312312000

theorem c2_shift (k : Int) : c2factor (k+7) =
  53606*k^4 + 2037028*k^3 + 24554899*k^2 + 98859527*k + 12036486 := by
  unfold c2factor; grind
theorem c3_shift (k : Int) : c3factor (k+3) =
  10319*k^6 + 340527*k^5 + 6070069*k^4 + 64868573*k^3 +
  356781636*k^2 + 830991964*k + 304630560 := by
  unfold c3factor; grind

theorem c2_positive (N : Int) (h : 7 ≤ N) : 0 < c2factor N := by
  let k := N-7
  have hk : 0 ≤ k := by omega
  have he : N = k+7 := by omega
  rw [he,c2_shift]
  have h2 : 0 <= k ^ 2 := Int.pow_nonneg hk
  have h3 : 0 <= k ^ 3 := Int.pow_nonneg hk
  have h4 : 0 <= k ^ 4 := Int.pow_nonneg hk
  omega

theorem c3_positive (N : Int) (h : 3 ≤ N) : 0 < c3factor N := by
  let k := N-3
  have hk : 0 ≤ k := by omega
  have he : N = k+3 := by omega
  rw [he,c3_shift]
  have h2 : 0 <= k ^ 2 := Int.pow_nonneg hk
  have h3 : 0 <= k ^ 3 := Int.pow_nonneg hk
  have h4 : 0 <= k ^ 4 := Int.pow_nonneg hk
  have h5 : 0 <= k ^ 5 := Int.pow_nonneg hk
  have h6 : 0 <= k ^ 6 := Int.pow_nonneg hk
  omega

theorem c2_small : c2factor 2 < 0 ∧ c2factor 3 < 0 ∧ c2factor 4 < 0 ∧
  c2factor 5 < 0 ∧ c2factor 6 < 0 := by decide

#print axioms order_five_block
#print axioms order_five_stieltjes
#print axioms pair_clear
#print axioms cross_expansion
#print axioms moment_minor
#print axioms c2_shift
#print axioms c3_shift
#print axioms c2_positive
#print axioms c3_positive
#print axioms c2_small
end FiskCentralDirector
