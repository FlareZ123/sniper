import Std
import ZeroFree112

namespace BitsetBridge112
open ZeroFree112
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- The mask 511 restricts each component to exactly nine bits.
theorem rotate_bit (B x i : Nat) (hx : x < 9) (hi : i < 9) :
  (rotate9 (B &&& 511) x).testBit i = B.testBit ((i+9-x)%9) := by
  simp only [rotate9, Nat.testBit_or, Nat.testBit_and, Nat.testBit_shiftLeft, Nat.testBit_shiftRight]
  change ((decide (i ≥ x) && (B.testBit (i-x) && (2^9-1).testBit (i-x))) && (2^9-1).testBit i || (B.testBit (9-x+i) && (2^9-1).testBit (9-x+i))) = _
  simp only [Nat.testBit_two_pow_sub_one]
  by_cases h : x ≤ i
  · have h1 : i-x<9 := by omega
    have h2 : ¬ 9-x+i<9 := by omega
    have h3 : (i+9-x)%9=i-x := by omega
    simp [h,h1,h2,hi,h3]
  · have h1 : 9-x+i<9 := by omega
    have h2 : (i+9-x)%9=9-x+i := by omega
    simp [h,h1,hi,h2]

theorem rotate_high (B x i : Nat) (_hx : x < 9) (hi : 9 ≤ i) :
  (rotate9 (B &&& 511) x).testBit i = false := by
  simp only [rotate9, Nat.testBit_or, Nat.testBit_and, Nat.testBit_shiftLeft, Nat.testBit_shiftRight]
  change ((decide (i ≥ x) && (B.testBit (i-x) && (2^9-1).testBit (i-x))) && (2^9-1).testBit i || (B.testBit (9-x+i) && (2^9-1).testBit (9-x+i))) = false
  simp only [Nat.testBit_two_pow_sub_one]
  have h : ¬ i<9 := by omega
  have h2 : ¬ 9-x+i<9 := by omega
  simp [h,h2]

theorem row_bit (B x y j q r : Nat) (hx : x < 9) (hr : r < 9) :
  ((rotate9 ((B >>> (9*j)) &&& 511) x) <<< (9*((y+j)%3))).testBit (9*q+r) =
    (decide (q = (y+j)%3) && B.testBit (9*j+(r+9-x)%9)) := by
  rw [Nat.testBit_shiftLeft]
  by_cases he : q = (y+j)%3
  · have hs : 9*q+r-9*((y+j)%3) = r := by omega
    have hb : 9*q+r ≥ 9*((y+j)%3) := by omega
    rw [hs,show decide (9*q+r ≥ 9*((y+j)%3)) = true from decide_eq_true hb,rotate_bit _ _ _ hx hr,Nat.testBit_shiftRight]
    simp [he]
  · by_cases hlt : q < (y+j)%3
    · have hnot : ¬ 9*q+r ≥ 9*((y+j)%3) := by omega
      simp [he,hnot]
    · have hh : 9 ≤ 9*q+r-9*((y+j)%3) := by omega
      simp [he,rotate_high _ _ _ hx hh]

theorem translate_bit (B x y q r : Nat) (hx : x < 9) (hy : y < 3) (hq : q < 3) (hr : r < 9) :
  (translate B (9*y+x)).testBit (9*q+r) = B.testBit (9*((q+3-y)%3)+(r+9-x)%9) := by
  have hm : (9*y+x)%9=x := by omega
  have hd : (9*y+x)/9=y := by omega
  unfold translate
  simp only [hm,hd,Nat.testBit_or]
  have t0 := row_bit B x y 0 q r hx hr
  have t1 := row_bit B x y 1 q r hx hr
  have t2 := row_bit B x y 2 q r hx hr
  simp only [Nat.mul_zero, Nat.shiftRight_zero,Nat.add_zero,Nat.mul_one] at t0 t1 t2
  simp only [Nat.mod_eq_of_lt hy] at t0
  rw [t0,t1,t2]
  have yy : y=0 ∨ y=1 ∨ y=2 := by omega
  have qq : q=0 ∨ q=1 ∨ q=2 := by omega
  rcases yy with rfl|rfl|rfl <;> rcases qq with rfl|rfl|rfl <;> simp

-- Negation is the unique predecessor of zero in the coordinate group.
theorem neg_coordinates (x y : Nat) (hx : x < 9) (_hy : y < 3) :
  negP (9*y+x) = (9-x)%9+9*((3-y)%3) := by
  have hm : (9*y+x)%9=x := by omega
  have hd : (9*y+x)/9=y := by omega
  simp [negP,hm,hd]

theorem extension_rejects (B x y : Nat) (hx : x < 9) (hy : y < 3) :
  extend B (9*y+x) = none ↔ B.testBit ((9-x)%9+9*((3-y)%3)) = true := by
  simp [extend,neg_coordinates x y hx hy]

theorem extension_support (B C x y q r : Nat) (hx : x < 9) (hy : y < 3)
    (hq : q < 3) (hr : r < 9) (he : extend B (9*y+x) = some C) :
    C.testBit (9*q+r) = (B.testBit (9*q+r) || B.testBit (9*((q+3-y)%3)+(r+9-x)%9)) := by
  unfold extend at he
  split at he
  · contradiction
  · have hC : B ||| translate B (9*y+x) = C := Option.some.inj he
    rw [← hC, Nat.testBit_or, translate_bit B x y q r hx hy hq hr]

#print axioms neg_coordinates
#print axioms extension_rejects
#print axioms extension_support
#print axioms row_bit
#print axioms translate_bit
#print axioms rotate_bit
#print axioms rotate_high
end BitsetBridge112
