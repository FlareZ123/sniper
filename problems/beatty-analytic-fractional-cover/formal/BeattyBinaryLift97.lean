import Std

namespace BeattyBinaryLift97

/-- Odd entries cannot become zero modulo four when adding an even integer. -/
theorem odd_survives (a b : Int) (ha : a % 2 = 1) :
    (a + 2*b) % 4 ≠ 0 := by omega

/-- At an even entry the parity of the correction can be prescribed to
    obtain residue two. The integer b represents any lift of that parity. -/
theorem even_corrects (a b : Int) (ha : a % 2 = 0)
    (hb : b % 2 = (1 - a/2) % 2) : (a + 2*b) % 4 = 2 := by omega

/-- An independent restriction of each of two blocks gives total deficiency
    at most two, by the rank bound from a projection and its kernel. -/
theorem two_block_deficit (za zb ra rb r : Nat)
    (ha : za ≤ ra+1) (hb : zb ≤ rb+1) (hr : ra+rb ≤ r) :
    za+zb ≤ r+2 := by omega

/-- The order conditions used for the prime-pair corollaries. -/
def orderTest (b p k : Nat) : Bool :=
    b^k % p == 1 && (List.range k).all (fun j => j == 0 || b^j % p != 1)

theorem order_table :
    orderTest 2 13 12 = true ∧ orderTest 3 17 16 = true ∧
    orderTest 3 19 18 = true ∧ orderTest 2 17 8 = true ∧
    orderTest 2 23 11 = true := by decide

#print axioms odd_survives
#print axioms even_corrects
#print axioms two_block_deficit
#print axioms order_table
end BeattyBinaryLift97
