import Std

namespace GohPacking11

-- A positive count means that the direction belongs to that difference support.
def present (x : Int) : Int := if 0 < x then 1 else 0

def overlap (r e f : Int) : Int := max 0 (present r + present e + present f - 1)

-- Symmetric mixed-incidence inequalities, plus cap at 4g.
theorem weighted_direction (r e f g : Int) (hr : 0 ≤ r) (he : 0 ≤ e)
    (hf : 0 ≤ f) (_hg : 1 ≤ g)
    (h1 : 0 < e → r + f ≤ g) (h2 : 0 < f → r + e ≤ g)
    (h3 : 0 < r → e ≤ g ∧ f ≤ g) :
    min (4*g) r + min (4*g) e + min (4*g) f + g * overlap r e f ≤ 4*g := by
  have mr := Int.min_le_right (4*g) r
  have me := Int.min_le_right (4*g) e
  have mf := Int.min_le_right (4*g) f
  have cr := Int.min_le_left (4*g) r
  have ce := Int.min_le_left (4*g) e
  have cf := Int.min_le_left (4*g) f
  by_cases R : 0 < r <;> by_cases E : 0 < e <;> by_cases F : 0 < f <;>
    (try have zr : r = 0 := by omega; subst r) <;>
    (try have ze : e = 0 := by omega; subst e) <;>
    (try have zf : f = 0 := by omega; subst f) <;>
    simp [overlap, present, *, Int.max_def, Int.min_def] at * <;>
    omega

-- When k=4g, the summed Pollard lower bound gives this inequality.
theorem weighted_support_bound (g delta W : Int) (hg : 0 < g)
    (h : g*W ≤ g*(4*delta+24*g)) : W ≤ 4*delta+24*g := by
  exact Int.le_of_mul_le_mul_left h hg

-- Three supports imply that at least one of the two difference sets has small excess.
theorem small_excess (p g delta ellC ellM W : Int)
    (hd : ellC+2*ellM ≤ delta-6*g+3+W)
    (hW : W ≤ 4*delta+24*g)
    (hband : 7000*(5*delta+18*g+3) ≤ 3*p) :
    7000*min ellC ellM ≤ p := by omega

-- These are exactly the numeric hypotheses of the inverse theorem, for either set.
theorem inverse_sizes (p b c g delta h : Int)
    (hp : 29 ≤ p) (hg : 1 ≤ g) (hd : 0 ≤ delta)
    (hb : 3*p < 70*b) (hc : 6*p < 70*(c-g))
    (hpack : 2*b+4*c ≤ p+6*g)
    (hband : 7000*(5*delta+18*g+3) ≤ 3*p)
    (hsmall : 7000*h ≤ p) :
    4*g ≤ min b c ∧ 9*(h+2) ≤ min b c ∧
    29*(h+2) ≤ p-(2*c-1+h) ∧
    29*(h+2) ≤ p-(b+c-1+h) := by omega

#print axioms weighted_direction
#print axioms weighted_support_bound
#print axioms small_excess
#print axioms inverse_sizes
end GohPacking11
