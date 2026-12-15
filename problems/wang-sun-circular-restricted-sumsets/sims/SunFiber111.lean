import Std
import Lean

/- Arithmetic cores of the separating-abelian-quotient proof. Integers avoid
   accidental truncation in the signed original lower bounds. -/
namespace SunFiber111

def evenGapFactor (m s t d r : Int) : Int :=
  m*((s-1)*d+r)-s-t-d-2*r+2

theorem even_large_quotient (m s t d r : Int)
    (hm : 2 ≤ m) (hs : 2 ≤ s) (ht : t ≤ s) (hd : 2 ≤ d) (hr : 0 ≤ r) :
    0 ≤ evenGapFactor m s t d r := by
  have h1 : 0 ≤ (s-1)*d := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (m-2)*((s-1)*d+r) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ 2*(s-2)*(d-1) := Int.mul_nonneg (by omega) (by omega)
  have hid : evenGapFactor m s t d r =
      (m-2)*((s-1)*d+r)+(d-2)+2*(s-2)*(d-1)+(s-t) := by
    unfold evenGapFactor; grind
  omega

theorem even_three_quotient (m s t r : Int)
    (hm : 2 ≤ m) (hs : 2 ≤ s) (ht : t ≤ s) (hr : 0 ≤ r) :
    (m = 2 ∧ s = t ∧ evenGapFactor m s t 1 r = -1) ∨
    0 ≤ evenGapFactor m s t 1 r := by
  have hid : evenGapFactor m s t 1 r = (m-2)*(s-1+r)+s-t-1 := by
    unfold evenGapFactor; grind
  by_cases h : m = 2
  · by_cases ht' : s = t
    · left; simp [h, ht', evenGapFactor]; omega
    · right; rw [hid,h]; simp; omega
  · right
    have hp : 0 ≤ (m-3)*(s-1+r) := Int.mul_nonneg (by omega) (by omega)
    have he : (m-2)*(s-1+r) = (m-3)*(s-1+r)+(s-1+r) := by grind
    omega

theorem even_two_fibers (m k : Int) (hm : 2 ≤ m) (hk : 4 ≤ k) :
    2*m*(k-2)+1 ≤ 3*m*(k-2)+1-k := by
  have hp : 0 ≤ (m-2)*(k-2) := Int.mul_nonneg (by omega) (by omega)
  have he : (3*m*(k-2)+1-k)-(2*m*(k-2)+1) = (m-2)*(k-2)+k-4 := by grind
  omega

theorem odd_two_fibers (m s t : Int) :
    (m*(s+t-2)+s-2)+(m*(s+t-2)+t-2) = (2*m+1)*(s+t-2)-2 := by grind

theorem odd_singleton_fiber (m s : Int) :
    (m*(s-1)+s-2)+(m*(s-1)-1) = (2*m+1)*(s-1)-2 := by grind

def oddGap (m s t w d r : Int) : Int :=
  m*m*(r+d*(s-1))+m*(d*(s-2)-3*s-t-2*w+6)+4-s-t-w

theorem odd_large (m s t w d r : Int)
    (hm : 3 ≤ m) (hs : 2 ≤ s) (ht : t ≤ s) (hw : 1 ≤ w)
    (hd : 2 ≤ d) (hr : w-1 ≤ r) : 0 ≤ oddGap m s t w d r := by
  have hm2 : 0 ≤ m*m := Int.mul_nonneg (by omega) (by omega)
  have ha : 0 ≤ (d-2)*(s-1) := Int.mul_nonneg (by omega) (by omega)
  have hb : 0 ≤ (d-2)*(s-2) := Int.mul_nonneg (by omega) (by omega)
  have hc : 0 ≤ m*m*(r-(w-1)+(d-2)*(s-1)) := Int.mul_nonneg hm2 (by omega)
  have he : 0 ≤ m*((d-2)*(s-2)+(s-t)) := Int.mul_nonneg (by omega) (by omega)
  have hq : 0 ≤ m*(m-3) := Int.mul_nonneg (by omega) (by omega)
  have hqeq : m*(m-3) = m*m-3*m := by grind
  have hqeq2 : 2*m*m = 2*(m*(m-3))+6*m := by grind
  have hf : 0 ≤ (s-2)*(2*m*m-2*m-2) := Int.mul_nonneg (by omega) (by omega)
  have hg : 0 ≤ (w-1)*(m*m-2*m-1) := Int.mul_nonneg (by omega) (by omega)
  have hid : oddGap m s t w d r =
    m*m*(r-(w-1)+(d-2)*(s-1)) + m*((d-2)*(s-2)+(s-t))+(s-t)
      +(s-2)*(2*m*m-2*m-2)+(w-1)*(m*m-2*m-1)+2*m*m-4*m-1 := by
    unfold oddGap; grind
  omega

theorem odd_five_large_quotient (s t w d r : Int)
    (hs : 2 ≤ s) (ht : t ≤ s) (hw : w ≤ s) (hd : 3 ≤ d)
    (hr : w-1 ≤ r) : 0 ≤ oddGap 2 s t w d r := by
  have h : 0 ≤ (s-2)*(6*d-11) := Int.mul_nonneg (by omega) (by omega)
  have hid : oddGap 2 s t w d r =
    4*(r-w+1)+3*(s-t)+(s-w)+(s-2)*(6*d-11)+4*d-10 := by
    unfold oddGap; grind
  omega

theorem odd_five_four_quotient (s t w z : Int)
    (hs : 2 ≤ s) (hst : t ≤ s) (htw : w ≤ t) (hwz : z ≤ w) (hz : 1 ≤ z) :
    0 ≤ oddGap 2 s t w 2 (w+z-2) ∨
    (s=2 ∧ t=2 ∧ w=1 ∧ z=1) ∨
    (s=2 ∧ t=2 ∧ w=2 ∧ z=1) ∨
    (s=3 ∧ t=3 ∧ w=3 ∧ z=1) := by
  have hid : oddGap 2 s t w 2 (w+z-2) = 5*s-3*t-w+4*z-8 := by
    unfold oddGap; grind
  omega

theorem odd_five_exception_repairs :
    0 ≤ oddGap 2 2 2 1 2 0 + 2 ∧
    0 ≤ oddGap 2 2 2 2 2 1 + 2 ∧
    0 ≤ oddGap 2 3 3 3 2 2 + 4 := by decide

-- Twice the minority-anchor excess; the triangular coefficient is integral.
def oddThreeGap2 (m s t w : Int) : Int :=
  2*m*(1+m*(s-1))+m*(m+1)*(t+w-2)-2*((2*m+1)*(s+t+w-2)-2)

theorem odd_three_long (m s t w : Int)
    (hm : 4 ≤ m) (hs : 2 ≤ s) (ht : 1 ≤ t) (hw : 1 ≤ w) :
    0 ≤ oddThreeGap2 m s t w := by
  have hp : 0 ≤ m*(m-4) := Int.mul_nonneg (by omega) (by omega)
  have hpe : m*(m-4) = m*m-4*m := by grind
  have ha : 0 ≤ 2*(s-2)*(m*m-2*m-1) := Int.mul_nonneg (by omega) (by omega)
  have hb : 0 ≤ (t+w-2)*(m*m-3*m-2) := Int.mul_nonneg (by omega) (by omega)
  have hc : 0 ≤ 2*m*(m-3) := Int.mul_nonneg (by omega) (by omega)
  have hid : oddThreeGap2 m s t w =
    2*m*(m-3)+2*(s-2)*(m*m-2*m-1)+(t+w-2)*(m*m-3*m-2) := by
    unfold oddThreeGap2; grind
  omega

theorem odd_three_seven_repair (s t w : Int) (hs : 2 ≤ s) (ht : t ≤ s) (hw : w ≤ s) :
    0 ≤ oddThreeGap2 3 s t w + 2*(4*(s-1)-1) := by
  have he : oddThreeGap2 3 s t w = 2*(2*s-t-w-2) := by
    unfold oddThreeGap2; grind
  omega

theorem odd_three_five_repair (s t w : Int) (hs : 2 ≤ s) (ht : t ≤ s) (hw : 1 ≤ w) :
    0 ≤ oddThreeGap2 2 s t w + 4*(3*s+2*w-6) := by
  have he : oddThreeGap2 2 s t w = 2*(-s-2*t-2*w+4) := by
    unfold oddThreeGap2; grind
  omega

-- Literal six-element group witness for the broader ordered-product path question.
def table : Array (Array (Fin 6)) := #[
  #[0,1,2,3,4,5],
  #[1,0,3,2,5,4],
  #[2,4,0,5,1,3],
  #[3,5,1,4,0,2],
  #[4,2,5,0,3,1],
  #[5,3,4,1,2,0]]
def mul (a b : Fin 6) : Fin 6 := (table[a.val]!).getD b.val 0

theorem group_assoc : ∀ a b c : Fin 6, mul (mul a b) c = mul a (mul b c) := by decide

theorem group_unit : ∀ a : Fin 6, mul 0 a = a ∧ mul a 0 = a := by decide

theorem group_inverse : ∀ a : Fin 6, ∃ b : Fin 6, mul a b = 0 ∧ mul b a = 0 := by decide

def inA (a : Fin 6) : Prop := a=1 ∨ a=2
instance (a : Fin 6) : Decidable (inA a) := inferInstanceAs (Decidable (a=1 ∨ a=2))

theorem min_order_two_witness : (1 : Fin 6) ≠ 0 ∧ mul 1 1 = 0 := by decide

theorem literal_path_image : ∀ g : Fin 6,
    (∃ a b c : Fin 6, inA a ∧ inA b ∧ inA c ∧ a≠b ∧ b≠c ∧ mul (mul a b) c=g)
    ↔ g=5 := by decide

theorem signed_path_bound_fails : (1 : Nat) < min 2 (3*(2-2)+2) := by decide

#print axioms even_large_quotient
#print axioms even_three_quotient
#print axioms even_two_fibers
#print axioms odd_two_fibers
#print axioms odd_singleton_fiber
#print axioms odd_large
#print axioms odd_five_large_quotient
#print axioms odd_five_four_quotient
#print axioms odd_five_exception_repairs
#print axioms odd_three_long
#print axioms odd_three_seven_repair
#print axioms odd_three_five_repair
#print axioms group_assoc
#print axioms group_unit
#print axioms group_inverse
#print axioms min_order_two_witness
#print axioms literal_path_image
#print axioms signed_path_bound_fails
end SunFiber111
