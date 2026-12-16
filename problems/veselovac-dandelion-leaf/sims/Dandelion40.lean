import Std

namespace Dandelion40

-- All interval endpoints are integers to avoid truncated subtraction.
theorem first_step (a x e : Int) (ha : 3 ≤ a) (hx : a ≤ x)
    (he : e = 0 ∨ e = 1) :
    let r := 2*x+4+e
    let f := x+a+1+e
    -- the root of the incoming length-a block lies in that block
    x+2+e ≤ x+a ∧ x+a ≤ x+a+1+e ∧
    -- after the first leaf, the prefix is full and the root is unused
    f < r ∧ r-f-1 = x-a+2 ∧
    -- left and right remaining intervals supply exactly the deficit
    (x+4+e) + (r-f-1) + (a-1) = r+1 := by
  dsimp
  omega

theorem next_step (a j r e : Int) (hj : 1 ≤ j) (ha : j+3 ≤ a)
    (hr : 2*a+4 ≤ r) (he : e = 0 ∨ e = 1) :
    let B := a+r-j
    let f := B+1+e
    let R := 2*r+4+e
    -- the shifted right block has unchanged length and usable root B
    r+2+e ≤ B ∧
    r+1+(1+e) ≤ B ∧
    B+1+e-(r+1+(1+e))+1 = a-j ∧
    -- all holes are filled by the return and optional unit donor
    f < R ∧ R-f-1 = r-a+j+2 ∧
    -- the new root and interval block lengths supply exact final mass
    (r+4+e) + (R-f-1) + (a-j-1) = R+1 := by
  dsimp
  omega

theorem final_support (a k r : Int) :
    (a+r-k)-a+1+k = r+1 := by omega

theorem binary_recurrence (x : Nat) (bits : List Bool) :
    (bits.foldl (fun r b => 2*r+4+(if b then 1 else 0)) x) + 4 =
      bits.foldl (fun r b => 2*r+(if b then 1 else 0)) (x+4) := by
  induction bits generalizing x with
  | nil => simp
  | cons b bs ih =>
    simp only [List.foldl_cons]
    rw [ih]
    congr 1
    omega

-- Each quotient/remainder pair selects a base root and a binary residue.
theorem quotient_remainder (N p : Nat) (hp : 0 < p) :
    N = p*(N/p) + N%p ∧ N%p < p := by
  exact ⟨(Nat.mod_add_div N p).symm.trans (Nat.add_comm _ _), Nat.mod_lt _ hp⟩

#print axioms first_step
#print axioms next_step
#print axioms final_support
#print axioms binary_recurrence
#print axioms quotient_remainder
end Dandelion40
