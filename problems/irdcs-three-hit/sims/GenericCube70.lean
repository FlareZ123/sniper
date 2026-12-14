import Lean
set_option warningAsError true
set_option maxHeartbeats 0
namespace GenericCube70

/-- The selected row and the increments determine the base modulus and target.
The two shifts are already evaluated subset sums. -/
theorem row_preimage (x x' d d' s t j : Int)
    (hd : d + s = d' + s)
    (ha : x - j*d - t = x' - j*d' - t) : d = d' ∧ x = x' := by
  have h : d = d' := by omega
  subst d'
  exact ⟨rfl, by omega⟩

/-- A fixed unmatched point and shift determine the target. -/
theorem unmatched_preimage (x x' z : Int) (h : x-z = x'-z) : x=x' := by omega

/-- Fullness and endpoint reflection for literal congruence rows. -/
theorem reflected_full (n a d k : Int)
    (_hk : k ≥ 1) (_hd : d ≥ 1) (ha : 1 ≤ a ∧ a ≤ d)
    (hlast : a+(k-1)*d ≤ n) (hnext : n < a+k*d) :
    let b := n+1-(a+(k-1)*d)
    1 ≤ b ∧ b ≤ d ∧ b+(k-1)*d ≤ n ∧ n < b+k*d := by
  dsimp
  have hmul : k*d = (k-1)*d+d := by
    rw [Int.sub_mul]
    omega
  omega

/-- A small positive shift pushes the extra hit of a right-endpoint trade past n. -/
theorem extra_outside (n x h s : Int) (hx : n-h < x) (hs : h ≤ s) : n < x+s := by omega

/-- Backward propagation reaches an earlier slab. -/
theorem earlier_slab (l r x z c : Int)
    (_hl : l ≤ x) (hr : x ≤ r) (hw : r-l < c) (hz : z ≤ x-c) : z < l := by omega

/-- Cross-multiplied rational anchor bound. -/
theorem anchor_strict :
    (13428447799682874155808954875471092020773613016146825634022408454825838570361275281648589904914482376370172523525172233 : Nat) * 1000000 <
      942754 * 14243862285419932017522330830934851414062208050068295221261011868540267042185445873697284185062040621565684000000000000 := by decide

end GenericCube70
#print axioms GenericCube70.row_preimage
#print axioms GenericCube70.unmatched_preimage
#print axioms GenericCube70.reflected_full
#print axioms GenericCube70.extra_outside
#print axioms GenericCube70.earlier_slab
#print axioms GenericCube70.anchor_strict
