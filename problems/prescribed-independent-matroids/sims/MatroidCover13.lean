import Std
namespace MatroidCover13

def mask (a b : BitVec 6) : BitVec 64 := (1#64) <<< ((a ^^^ b).toNat)
def addPoint (a : BitVec 6) (xs : List (BitVec 6)) : BitVec 64 :=
  xs.foldl (fun m b => m ||| mask a b) 0#64
def pairMask : List (BitVec 6) → BitVec 64
  | [] => 0#64
  | a :: xs => addPoint a xs ||| pairMask xs

def count (x : BitVec 64) : Nat := (x &&& 18446744073709551614#64).cpop.toNat

theorem diff1 : pairMask [0,1] = 2#64 := by decide
theorem diff2 : pairMask [0,1,2] = 14#64 := by decide
theorem diff3 : pairMask [0,1,2,4,7] = 254#64 := by decide
theorem diff4 : pairMask [0,1,2,4,8,15] = 65534#64 := by decide
theorem diff5 : pairMask [0,1,2,4,8,16,3,5,6,31] = 4294967294#64 := by decide
theorem diff6 : pairMask [0,1,2,4,8,16,32,3,5,6,24,40,48,63] = 18446744073709551614#64 := by decide

theorem sharp9 : count (pairMask [0,1,2,4,8,16,3,5,30]) = 28 := by decide
theorem sharp12 : count (pairMask [0,1,2,4,8,16,32,3,28,45,54,59]) = 57 := by decide
theorem sharp13 : count (pairMask [0,1,2,4,8,16,32,3,5,30,46,54,57]) = 62 := by decide

-- The forbidden exterior vertex adjacent to both exceptional endpoints and
-- one middle vertex would produce this independent four-cycle.
theorem crossedNoTriple {n : Nat} (x y z w p q : BitVec n)
    (hz : x ^^^ y = z) (hpq : p ^^^ q = z ^^^ w)
    (hw : w ≠ 0#n) (hp : z ≠ p) (hq : z ≠ q)
    (hwx : w ≠ x) (hwy : w ≠ y) :
    (x ^^^ y ^^^ p ^^^ q ≠ 0#n) ∧
    (x ^^^ y ^^^ p ≠ 0#n) ∧ (x ^^^ y ^^^ q ≠ 0#n) ∧
    (x ^^^ p ^^^ q ≠ 0#n) ∧ (y ^^^ p ^^^ q ≠ 0#n) := by
  have hzx : x ^^^ z = y := by rw [← hz, ← BitVec.xor_assoc]; simp
  have hzy : y ^^^ z = x := by rw [← hz, BitVec.xor_comm x y, ← BitVec.xor_assoc]; simp
  constructor
  · rw [hz, BitVec.xor_assoc, hpq, ← BitVec.xor_assoc]
    simpa
  constructor
  · rw [hz]
    intro h
    exact hp (BitVec.xor_eq_zero_iff.mp h)
  constructor
  · rw [hz]
    intro h
    exact hq (BitVec.xor_eq_zero_iff.mp h)
  constructor
  · rw [BitVec.xor_assoc, hpq, ← BitVec.xor_assoc, hzx]
    intro h
    exact hwy (BitVec.xor_eq_zero_iff.mp h).symm
  · rw [BitVec.xor_assoc, hpq, ← BitVec.xor_assoc, hzy]
    intro h
    exact hwx (BitVec.xor_eq_zero_iff.mp h).symm

#print axioms diff1
#print axioms diff2
#print axioms diff3
#print axioms diff4
#print axioms diff5
#print axioms diff6
#print axioms sharp9
#print axioms sharp12
#print axioms sharp13
#print axioms crossedNoTriple
end MatroidCover13
