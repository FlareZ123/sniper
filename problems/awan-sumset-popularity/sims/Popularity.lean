import Std

namespace Popularity

-- Denominator-cleared central-box numerator bounds for the weight-s family.
theorem central_bounds (q s j a b c : Int)
    (hq : 0 < q) (hs : 2 <= s) (hj : 1 <= j) (hjs : j < s)
    (ha1 : 3*q <= 8*a) (ha2 : 8*a <= 5*q)
    (hb1 : 3*q <= 8*b) (hb2 : 8*b <= 5*q)
    (hc1 : 3*q <= 8*c) (hc2 : 8*c <= 5*q) :
    (s-1)*q <= 8*(j*b+(s-j)*c-a) ∧
      8*(j*b+(s-j)*c-a) <= 7*(s-1)*q := by
  have h1 := Int.mul_nonneg (by omega : 0 <= j) (by omega : 0 <= 8*b-3*q)
  have h2 := Int.mul_nonneg (by omega : 0 <= s-j) (by omega : 0 <= 8*c-3*q)
  have h3 := Int.mul_nonneg (by omega : 0 <= j) (by omega : 0 <= 5*q-8*b)
  have h4 := Int.mul_nonneg (by omega : 0 <= s-j) (by omega : 0 <= 5*q-8*c)
  have h5 := Int.mul_nonneg (by omega : 0 <= 2*s-4) (by omega : 0 <= q)
  have hl : (3*s-5)*q <= 8*(j*b+(s-j)*c-a) := by grind
  have hu : 8*(j*b+(s-j)*c-a) <= (5*s-3)*q := by grind
  constructor <;> grind

theorem central_quotient (q s N x : Int)
    (hq : 8 <= q) (hs : 2 <= s)
    (he : N = (s-1)*x)
    (hl : (s-1)*q <= 8*N) (hu : 8*N <= 7*(s-1)*q) :
    1 <= x ∧ x <= q := by
  constructor
  · by_cases h : 1 <= x
    · exact h
    · have hpos := Int.mul_pos (by omega : 0 < s-1) (by omega : 0 < q-8*x)
      grind
  · by_cases h : x <= q
    · exact h
    · have hpos := Int.mul_pos (by omega : 0 < s-1) (by omega : 0 < 8*x-7*q)
      grind

-- A second coordinate equal to one forces proportionality factor one.
theorem family_nonparallel (i j c : Int)
    (h : 1 = c*1) (h' : -i = c*(-j)) : i = j := by
  have hc : c = 1 := by omega
  subst c
  omega

-- Difference normalization: sum-zero relation in the difference coordinates.
theorem normalized_relation4 (a b c d u v w : Int) :
    (-u-v-w)*a+u*b+v*c+w*d = u*(b-a)+v*(c-a)+w*(d-a) := by grind

-- Lagrange's identity in dimension three, the saturated-plane minor formula.
theorem minor_identity3 (a b c x y z : Int) :
    (a*a+b*b+c*c)*(x*x+y*y+z*z)-(a*x+b*y+c*z)^2 =
      (a*y-b*x)^2+(a*z-c*x)^2+(b*z-c*y)^2 := by grind

-- Reduction inequality: if two shortest-basis tests hold, twice the dot product
-- is bounded by the square of the shorter vector.
theorem reduced_dot (u v p : Int)
    (ha : v <= v+u-2*p) (hb : v <= v+u+2*p) :
    -u <= 2*p ∧ 2*p <= u := by omega

def signedSum : List (Int × Int) -> Int
  | [] => 0
  | (d,a)::xs => d*a + signedSum xs

def posWeight : List (Int × Int) -> Int
  | [] => 0
  | (d,_)::xs => max d 0 + posWeight xs

def negWeight : List (Int × Int) -> Int
  | [] => 0
  | (d,_)::xs => max (-d) 0 + negWeight xs

def reflectedBoxSum (q : Int) : List (Int × Int) -> Int
  | [] => 0
  | (d,a)::xs => (if d < 0 then (-d)*(q-a) else d*(a-1)) + reflectedBoxSum q xs

theorem reflected_box_identity (q : Int) (xs : List (Int × Int)) :
    reflectedBoxSum q xs = signedSum xs + q*negWeight xs - posWeight xs := by
  induction xs with
  | nil => simp [reflectedBoxSum,signedSum,negWeight,posWeight]
  | cons p xs ih =>
    rcases p with ⟨d,a⟩
    by_cases hd : d < 0
    · have hp : max d 0 = 0 := by omega
      have hn : max (-d) 0 = -d := by omega
      simp [reflectedBoxSum,signedSum,negWeight,posWeight,hd,hp,hn,ih]
      grind
    · have hp : max d 0 = d := by omega
      have hn : max (-d) 0 = 0 := by omega
      simp [reflectedBoxSum,signedSum,negWeight,posWeight,hd,hp,hn,ih]
      grind

theorem zero_sum_shift (q : Int) (xs : List (Int × Int)) (h : posWeight xs = negWeight xs) :
    reflectedBoxSum q xs = signedSum xs + (q-1)*posWeight xs := by
  rw [reflected_box_identity, ←h]
  grind

#print axioms central_bounds
#print axioms central_quotient
#print axioms family_nonparallel
#print axioms normalized_relation4
#print axioms minor_identity3
#print axioms reduced_dot
#print axioms reflected_box_identity
#print axioms zero_sum_shift

end Popularity
