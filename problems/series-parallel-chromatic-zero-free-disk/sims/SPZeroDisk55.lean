import Std

set_option warningAsError true
set_option linter.unusedVariables false

namespace SPZeroDisk55

-- Q=|q|, k=3|q-1|/5; denominators are cleared.
theorem center_factor (Q k : Rat) :
    9 * (Q + 4*k*k) * ((Q+1)*(Q+1)) -
      25*k*k*(Q+4*k*k) - 9*Q*(Q+1+3*k*k)*(Q+1+3*k*k) =
    k*k*(36-18*Q*Q-81*Q*k*k-7*Q-100*k*k) := by
  grind

theorem endpoint_constant :
    (18 : Rat)*(32/27)*(32/27) + 81*(32/27)*(1/9)*(1/9) +
      7*(32/27) + 100*(1/9)*(1/9) = 36 := by grind

theorem scaled_product_identity (k : Rat) : (3*k)*(3*k) = k*(9*k) := by grind

def S (q A B C D : Rat) : Rat × Rat := (A*C+(q-1)*B*D, A*D+B*C+(q-2)*B*D)

theorem series_numerator (q A B C D : Rat) :
    (S q A B C D).1 + (q-1)*(S q A B C D).2 =
    (A+(q-1)*B)*(C+(q-1)*D) := by
  unfold S; grind

theorem series_denominator (q A B C D : Rat) :
    (S q A B C D).1 - (S q A B C D).2 = (A-B)*(C-D) := by
  unfold S; grind

theorem involution_num (q A B : Rat) :
    (A+(q-1)*B)+(q-1)*(A-B) = q*A := by grind

theorem involution_den (q A B : Rat) :
    (A+(q-1)*B)-(A-B) = q*B := by grind

inductive SP where
  | edge : SP
  | parallel : SP → SP → SP
  | series : SP → SP → SP

def eval {K : Type} (z : K) (m : K → K → K) (f : K → K) : SP → K
  | .edge => z
  | .parallel G H => m (eval z m f G) (eval z m f H)
  | .series G H => f (m (f (eval z m f G)) (f (eval z m f H)))

theorem invariant_induction {K : Type} (z a : K) (m : K → K → K)
    (f : K → K) (V : K → Prop)
    (zeroV : V z) (neza : z ≠ a) (fz : f z = a)
    (invol : ∀ x, f (f x) = x)
    (fV : ∀ x, V x → V (f x))
    (prodV : ∀ x y, V x → V y → V (m x y))
    (avoid : ∀ x y, V x → V y → m x y ≠ a)
    (nozero : ∀ x y, m x y = z → x = z ∨ y = z)
    (G : SP) : V (eval z m f G) ∧ eval z m f G ≠ a := by
  induction G with
  | edge => exact ⟨zeroV, neza⟩
  | parallel G H ihG ihH =>
    exact ⟨prodV _ _ ihG.1 ihH.1, avoid _ _ ihG.1 ihH.1⟩
  | series G H ihG ihH =>
    constructor
    · exact fV _ (prodV _ _ (fV _ ihG.1) (fV _ ihH.1))
    · intro he
      change f (m (f (eval z m f G)) (f (eval z m f H))) = a at he
      rw [←fz] at he
      have hm := congrArg f he
      rw [invol, invol] at hm
      rcases nozero _ _ hm with h | h
      · have hh := congrArg f h
        rw [invol, fz] at hh
        exact ihG.2 hh
      · have hh := congrArg f h
        rw [invol, fz] at hh
        exact ihH.2 hh

#print axioms center_factor
#print axioms endpoint_constant
#print axioms scaled_product_identity
#print axioms series_numerator
#print axioms series_denominator
#print axioms involution_num
#print axioms involution_den
#print axioms invariant_induction

end SPZeroDisk55
