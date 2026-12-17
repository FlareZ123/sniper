import Lean

namespace WedgeAlternating16

def area (x y c d : Int) : Int := 2*x*y-c*c-d*d

def gap (x y c d : Int) : Int :=
  2*y-max (2*c-x) 0-max (2*d-x) 0

def remSq (x c : Int) : Int :=
  if 2*c <= x then c*c else (x-c)*(x-c)

theorem area_gap_identity (x y c d : Int) :
    x * gap x y c d = area x y c d + remSq x c + remSq x d := by
  have clip (u v : Int) : u*max (2*v-u) 0 + remSq u v = v*v := by
    by_cases h : 2*v <= u
    · have hmax : max (2*v-u) 0 = 0 := by omega
      simp [remSq, h, hmax]
    · have hmax : max (2*v-u) 0 = 2*v-u := by omega
      simp [remSq, h, hmax]
      grind
  have hc := clip x c
  have hd := clip x d
  unfold area gap
  grind

theorem square_nonneg (x : Int) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem remSq_nonneg (x c : Int) : 0 <= remSq x c := by
  unfold remSq
  split <;> exact square_nonneg _

theorem area_le_width_gap (x y c d : Int) :
    area x y c d <= x * gap x y c d := by
  have h := area_gap_identity x y c d
  have hc := remSq_nonneg x c
  have hd := remSq_nonneg x d
  omega

theorem positive_part_subadd (a b : Int) :
    max (a+b) 0 <= max a 0 + max b 0 := by omega

theorem gap_superadd (x y c d x' y' c' d' : Int) :
    gap x y c d + gap x' y' c' d' <=
      gap (x+x') (y+y') (c+c') (d+d') := by
  have hc := positive_part_subadd (2*c-x) (2*c'-x')
  have hd := positive_part_subadd (2*d-x) (2*d'-x')
  unfold gap
  omega

theorem max_row_term (x c m u : Int) (_hm : 0 <= m)
    (hu1 : -m <= u) (hu2 : u <= m) :
    -2 * max (2*c-x) 0 * m <= (x-2*c)*(m-u) := by
  by_cases h : 2*c <= x
  · have hh : max (2*c-x) 0 = 0 := by omega
    rw [hh]
    simp
    exact Int.mul_nonneg (by omega) (by omega)
  · have hh : max (2*c-x) 0 = 2*c-x := by omega
    rw [hh]
    have hp : 0 <= (2*c-x)*(m+u) := Int.mul_nonneg (by omega) (by omega)
    grind

theorem row_coercivity (x y c d m u v : Int) (hm : 0 <= m)
    (hu1 : -m <= u) (hu2 : u <= m) (hv1 : -m <= v) (hv2 : v <= m) :
    2 * gap x y c d * m <=
      4*y*m+(x-2*c)*(m-v)+(x-2*d)*(m-u) := by
  have hc := max_row_term x c m v hm hv1 hv2
  have hd := max_row_term x d m u hm hu1 hu2
  unfold gap
  grind

theorem polarized_area (x y c d x' y' c' d' : Int) :
    area x y c d-area x' y' c' d' =
      (x+x')*(y-y')+(y+y')*(x-x')-(c+c')*(c-c')-(d+d')*(d-d') := by
  unfold area
  grind

theorem alternating_row_identity (x y c d t u v eL eR : Int)
    (hL : t-u = -4*eL) (hR : v-t = -4*eR) :
    4*(y*t+(x-2*c)*eR-(x-2*d)*eL) =
      4*y*t+(x-2*c)*(t-v)+(x-2*d)*(t-u) := by
  have hL' := congrArg (fun z : Int => (x-2*d)*z) hL
  have hR' := congrArg (fun z : Int => (x-2*c)*z) hR
  grind

theorem averaged_integer_zero (a b : Int) (h1 : -1 < a+b) (h2 : a+b < 1) : a+b=0 := by omega

#print axioms area_gap_identity
#print axioms area_le_width_gap
#print axioms gap_superadd
#print axioms row_coercivity
#print axioms polarized_area
#print axioms alternating_row_identity
#print axioms averaged_integer_zero

end WedgeAlternating16
