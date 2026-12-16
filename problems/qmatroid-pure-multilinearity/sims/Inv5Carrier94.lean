import Std

namespace Inv5Carrier94

def rankTwoRows (a b : BitVec 3) : Bool := a != 0 && b != 0 && a != b

def polarNormalized (c d : BitVec 3) : Bool :=
  (d.getLsbD 1 != c.getLsbD 0) || d.getLsbD 2 || c.getLsbD 2

theorem nonzero_polar : ∀ c d : BitVec 3,
  rankTwoRows c d = true → rankTwoRows (c ^^^ 1) (d ^^^ 2) = true →
  polarNormalized c d = true := by decide

theorem two_ones_even : ∀ a b c d : Bool,
  a.toNat + b.toNat + c.toNat + d.toNat = 2 →
  (a ^^ b ^^ c ^^ d) = false := by decide

theorem polar_shift (a b c d e f g h i j k l : Bool) :
  (((a && d) ^^ (b && c)) ^^
   (((a ^^ e) && (d ^^ h)) ^^ ((b ^^ f) && (c ^^ g))) ^^
   (((a ^^ i) && (d ^^ l)) ^^ ((b ^^ j) && (c ^^ k))) ^^
   (((a ^^ e ^^ i) && (d ^^ h ^^ l)) ^^ ((b ^^ f ^^ j) && (c ^^ g ^^ k))))
  = ((e && l) ^^ (i && h) ^^ (f && k) ^^ (j && g)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    cases g <;> cases h <;> cases i <;> cases j <;> cases k <;> cases l <;> decide

theorem five_no_three (n : Nat) (h : 3*5+n=15) : n=0 := by omega

theorem no_four_group (n : Nat) (hmin : 45 ≤ n) (hmax : n ≤ 21) : False := by omega

#print axioms nonzero_polar
#print axioms two_ones_even
#print axioms polar_shift
#print axioms five_no_three
#print axioms no_four_group
end Inv5Carrier94
