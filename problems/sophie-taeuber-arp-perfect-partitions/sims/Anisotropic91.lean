import Lean
namespace Anisotropic91

def area (x y c e : Int) : Int := 2*x*y-c*c-e*e

theorem shared_side_product (x y c e : Int)
    (hx : 0 <= x) (hc : 0 <= c) (he : 0 <= e)
    (hcx : c <= x) (hcy : c <= y) (hex : e <= x) :
    x*(y-e) <= area x y c e := by
  have h1 : c*c <= x*c := Int.mul_le_mul_of_nonneg_right hcx hc
  have h2 : x*c <= x*y := Int.mul_le_mul_of_nonneg_left hcy hx
  have h3 : e*e <= x*e := Int.mul_le_mul_of_nonneg_right hex he
  unfold area
  grind

theorem area_error (x y c e : Int) (hx : 0 <= x)
    (hc : 0 <= c) (he : 0 <= e) (hcx : c <= x) (hex : e <= x) :
    0 <= 2*x*y-area x y c e ∧ 2*x*y-area x y c e <= 2*x*x := by
  have h1 : c*c <= x*c := Int.mul_le_mul_of_nonneg_right hcx hc
  have h2 : x*c <= x*x := Int.mul_le_mul_of_nonneg_left hcx hx
  have h3 : e*e <= x*e := Int.mul_le_mul_of_nonneg_right hex he
  have h4 : x*e <= x*x := Int.mul_le_mul_of_nonneg_left hex hx
  have h5 := Int.mul_nonneg hc hc
  have h6 := Int.mul_nonneg he he
  unfold area
  grind

def X (g : Int → Int → Int) (i j : Int) := g (i+1) j+g (i-1) j-2*g i j
def Y (g : Int → Int → Int) (i j : Int) := g i (j+1)+g i (j-1)-2*g i j
def C (g : Int → Int → Int) (i j : Int) := g (i+1) j+g i (j+1)-g (i+1) (j+1)-g i j
def E (g : Int → Int → Int) (i j : Int) := g (i-1) j+g i (j-1)-g (i-1) (j-1)-g i j

theorem row_difference (g : Int → Int → Int) (i j : Int) :
    X g i (j+1)-X g i j = C g (i-1) j-C g i j := by
  unfold X C
  have h : i-1+1=i := by omega
  rw [h]
  omega

theorem shared_side (g : Int → Int → Int) (i j : Int) :
    Y g (i+1) j-E g (i+1) j = Y g i j-C g i j := by
  unfold Y E C
  have h : i+1-1=i := by omega
  rw [h]
  omega

def rowSum (f : Int → Int → Int) (i j : Int) : Nat → Int
  | 0 => 0
  | n+1 => rowSum f i j n + f (i+Int.ofNat n) j

theorem row_telescope (g : Int → Int → Int) (i j : Int) (n : Nat) :
    rowSum (X g) i (j+1) n-rowSum (X g) i j n =
      C g (i-1) j-C g (i+Int.ofNat n-1) j := by
  induction n with
  | zero => simp [rowSum]
  | succ n ih =>
    simp only [rowSum]
    have hd := row_difference g (i+Int.ofNat n) j
    have h : i+Int.ofNat (n+1)-1=i+Int.ofNat n := by
      rw [Int.ofNat_eq_natCast, Int.ofNat_eq_natCast]
      omega
    rw [h]
    omega

-- Squared form of the anisotropic coercivity inequality.
theorem transverse_square (x y z l m : Int) :
    (m*m*x+l*l*y)^2-(4*l*m*z)^2 =
      (m*m*x-l*l*y)^2+4*l*l*m*m*(x*y-4*z*z) := by grind

-- A long ridge is controlled by its own span rather than the larger span.
theorem ridge_factor (l m : Int) (h : (l+m)^2 <= 4*m*m) :
    l*l*m*m*(l+m)^2 <= 4*l*l*m^4 := by
  have hp : 0 <= l*l*m*m := by
    have h1 : 0 <= l*l := by
      by_cases hl : 0 <= l
      · exact Int.mul_nonneg hl hl
      · have hl2 : l <= 0 := by omega
        exact Int.mul_nonneg_of_nonpos_of_nonpos hl2 hl2
    have h2 : 0 <= m*m := by
      by_cases hm : 0 <= m
      · exact Int.mul_nonneg hm hm
      · have hm2 : m <= 0 := by omega
        exact Int.mul_nonneg_of_nonpos_of_nonpos hm2 hm2
    have h3 := Int.mul_nonneg h1 h2
    grind
  have h1 := Int.mul_le_mul_of_nonneg_left h hp
  grind

#print axioms shared_side_product
#print axioms area_error
#print axioms row_difference
#print axioms shared_side
#print axioms row_telescope
#print axioms transverse_square
#print axioms ridge_factor
end Anisotropic91
