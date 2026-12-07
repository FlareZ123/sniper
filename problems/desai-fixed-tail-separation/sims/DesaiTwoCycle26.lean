import Lean

/- Scalar arithmetic for the disjoint pure-vs-two rational grid. -/
namespace DesaiTwoCycle26

theorem gridNumeratorOdd (b e s : Int) (hb : b % 2 = 1) :
    ((2*e+1-s)*b+s) % 2 = 1 := by
  rw [Int.add_emod, Int.mul_emod, hb, Int.mul_one]
  rw [Int.sub_emod, Int.add_emod]
  omega

theorem gridNoInteger (b e s k : Int) (hb : b % 2 = 1) :
    (2*e+1-s)*b+s ≠ b*(b-1)*k := by
  intro h
  have hn := gridNumeratorOdd b e s hb
  have hd : (b*(b-1)*k) % 2 = 0 := by
    rw [Int.mul_emod, Int.mul_emod b, hb, Int.sub_emod, hb]
    simp
  omega

theorem quadraticAtZero (b : Int) (hb : 3 <= b) : 0 < 2*b-3 := by omega

theorem quadraticAtOne (b : Int) (hb : 3 <= b) : -2*b*b+4*b-8 < 0 := by
  have hm := Int.mul_nonneg (by omega : 0 <= b) (by omega : 0 <= b-2)
  grind

theorem quadraticUpperBracket (b : Int) (hb : 7 <= b) : 0 < 2*b*b-8*b-15 := by
  have hm := Int.mul_nonneg (by omega : 0 <= b-7) (by omega : 0 <= b-4)
  grind

theorem e2baseMargin : (1024 : Nat) < 2401 := by decide

theorem finiteScalarMargins :
    (14 : Nat)*2^6*2 < 3*3^6 ∧
    (6 : Nat)*2^2*2 < 3*5^2 ∧
    (2 : Nat)*32^2*3^32 < 4^32 ∧
    (3 : Nat)^29 > 32*32^4 ∧
    (101 : Nat)^3 > 32*6^4 ∧
    (101 : Nat)^2 > 32*4^4 ∧
    (11 : Nat)^3*4 < 9^4 := by decide

#print axioms gridNumeratorOdd
#print axioms gridNoInteger
#print axioms quadraticAtZero
#print axioms quadraticAtOne
#print axioms quadraticUpperBracket
#print axioms e2baseMargin
#print axioms finiteScalarMargins
end DesaiTwoCycle26
