import Std

namespace FourthBandPrimitive131

theorem large_pure_coeff (h : Int) (hh : 25 ≤ h) :
    16*(h*h-9*h+26) ≤ (h-7)*(h*h-7*h+22) := by
  have hx : 0 ≤ h-25 := by omega
  have hx2 : 0 ≤ (h-25)*(h-25) := Int.mul_nonneg hx hx
  have hx3 : 0 ≤ (h-25)*(h-25)*(h-25) := Int.mul_nonneg hx2 hx
  have he : (h-7)*(h*h-7*h+22)-16*(h*h-9*h+26) =
      (h-25)*(h-25)*(h-25)+45*(h-25)*(h-25)+590*(h-25)+1680 := by grind
  grind

theorem large_mixed_coeff (h : Int) (hh : 21 ≤ h) :
    16*(h*h-9*h+24)+24 ≤ (h-7)*(h*h-7*h+22)+16 := by
  have hx : 0 ≤ h-21 := by omega
  have hx2 : 0 ≤ (h-21)*(h-21) := Int.mul_nonneg hx hx
  have hx3 : 0 ≤ (h-21)*(h-21)*(h-21) := Int.mul_nonneg hx2 hx
  have he : (h-7)*(h*h-7*h+22)+16-(16*(h*h-9*h+24)+24) =
      (h-21)*(h-21)*(h-21)+33*(h-21)*(h-21)+278*(h-21) := by grind
  grind

theorem large_midpoint_margin (p : Int) (hp : 5 ≤ p) :
    100*p+120 < 379*p-588 := by omega

theorem diagonal_margin (p : Int) (hp : 17 ≤ p) :
    50*p+340 < 85*p-136 := by omega

theorem extraneous_large_modulus (a : Int) (ha : 2 ≤ a) :
    7*a+5 < 11*a := by omega

theorem extraneous_odd_rows (a : Int) (ha : 1 ≤ a) :
    7*a+5 < 11*(a+1) := by omega

def err (x : Nat) : Int := (5*((x+2)/5) : Nat) - (x : Int)
def errSum (e a : Nat) : Int := ((List.range a).map fun j => err (e*(j+1))).foldl (· + ·) 0

theorem rounding_partial : ∀ e : Fin 4, ∀ a : Fin 5,
    -3 ≤ errSum (e.val+1) a.val ∧ errSum (e.val+1) a.val ≤ 3 := by decide

theorem rounding_full : ∀ e : Fin 4, errSum (e.val+1) 5 = 0 := by decide

theorem rounding_even_large (a s E : Int) (ha : 4 ≤ a) (hs : 2 ≤ s)
    (hE : -3 ≤ E) : 0 < a*s+2*E := by
  have h : 2*a ≤ s*a := Int.mul_le_mul_of_nonneg_right hs (by omega)
  rw [Int.mul_comm s a] at h
  omega

theorem rounding_odd_large (a s E : Int) (ha : 3 ≤ a) (hs : 2 ≤ s)
    (hE : E ≤ 3) : -((a+1)*s)+2*E < 0 := by
  have h : 2*(a+1) ≤ s*(a+1) := Int.mul_le_mul_of_nonneg_right hs (by omega)
  rw [Int.mul_comm s (a+1)] at h
  omega

theorem floor_pair (e r a b ra rb : Int) (he : 0 < e) (_hr : 0 ≤ r)
    (hr2 : 2*r < e) (ha : 0 ≤ ra) (hb : 0 ≤ rb)
    (h : (a+b)*e+ra+rb = 2*r) : a+b ≤ 0 := by
  by_cases hn : a+b ≤ 0
  · exact hn
  · have hp : 1 ≤ a+b := by omega
    have hh : e ≤ (a+b)*e := by simpa using Int.mul_le_mul_of_nonneg_right hp (by omega : 0 ≤ e)
    omega

#print axioms large_pure_coeff
#print axioms large_mixed_coeff
#print axioms large_midpoint_margin
#print axioms diagonal_margin
#print axioms extraneous_large_modulus
#print axioms extraneous_odd_rows
#print axioms rounding_partial
#print axioms rounding_full
#print axioms rounding_even_large
#print axioms rounding_odd_large
#print axioms floor_pair
end FourthBandPrimitive131
