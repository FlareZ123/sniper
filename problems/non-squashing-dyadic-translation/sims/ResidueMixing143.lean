import Std

namespace ResidueMixing143

-- The coefficients of the 2^j-th affine iterate, represented recursively
-- by repeated squaring of (slope, intercept).
def jump (a b : Int) : Nat → Int × Int
  | 0 => (a,b)
  | j+1 => let (c,d) := jump a b j; (c*c, (c+1)*d)

theorem square_slope (H s : Int) :
    (1+4*H*s)*(1+4*H*s) = 1+4*(2*H)*(s+2*H*s*s) := by
  grind

theorem square_intercept (H s t : Int) :
    (1+4*H*s+1)*(H*(2*t+1)) = (2*H)*(2*(t+H*s*(2*t+1))+1) := by
  grind

theorem jump_shape (s t : Int) (j : Nat) :
    ∃ c d : Int,
      jump (1+4*s) (2*t+1) j =
        (1+4*(2:Int)^j*c, (2:Int)^j*(2*d+1)) := by
  induction j with
  | zero => exact ⟨s,t,by simp [jump]⟩
  | succ j ih =>
    obtain ⟨c,d,h⟩ := ih
    refine ⟨c+2*(2:Int)^j*c*c,d+(2:Int)^j*c*(2*d+1),?_⟩
    simp only [jump,h]
    rw [square_slope, square_intercept, Int.pow_succ]
    grind

theorem jump_increment (s t x : Int) (j : Nat) :
    ∃ k : Int,
      (jump (1+4*s) (2*t+1) j).1*x +
      (jump (1+4*s) (2*t+1) j).2-x = (2:Int)^j*(2*k+1) := by
  obtain ⟨c,d,h⟩ := jump_shape s t j
  refine ⟨2*c*x+d,?_⟩
  rw [h]
  grind

-- Swapping the stable alternating offsets by shifting one further place.
theorem swap_offset (x y : Int) :
    x+2-y-1 = -(y-x-1) := by omega

-- F1's mod-four output for an alternating input.  One entry is odd,
-- the other is 2 mod 4; after a one-bit, the even coordinate is odd
-- and the odd coordinate is exactly 2 mod 4.
theorem append_one_mod_four (E O : Int)
    (h : (E % 2 = 1 ∧ O % 4 = 2) ∨ (E % 4 = 2 ∧ O % 2 = 1)) :
    (O-E)%2 = 1 ∧ (2*E-2*O)%4 = 2 := by
  rcases h with h | h <;> omega

-- The post-reset affine slope is 1 mod four.
theorem reset_slope (E O : Int) (hE : E % 4 = 1) (hO : O % 4 = 2) :
    (O-E)%4=1 := by omega

-- Integer padding by consecutive denominations, used for a common-length
-- Doeblin word.  The quotient/remainder lower bound is the only premise.
theorem consecutive_padding (a q r : Nat) (h : r ≤ q) :
    a*q+r = a*(q-r)+(a+1)*r := by
  have hqr : q-r+r=q := Nat.sub_add_cancel h
  calc
    a*q+r = a*(q-r+r)+r := by rw [hqr]
    _ = a*(q-r)+(a+1)*r := by simp [Nat.mul_add, Nat.add_mul, Nat.add_assoc]

#print axioms square_slope
#print axioms square_intercept
#print axioms jump_shape
#print axioms jump_increment
#print axioms swap_offset
#print axioms append_one_mod_four
#print axioms reset_slope
#print axioms consecutive_padding

end ResidueMixing143
