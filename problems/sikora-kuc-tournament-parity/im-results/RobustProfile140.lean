import Std

namespace RobustProfile140

-- Number of unordered pairs in a list of the indicated length.
def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n

theorem tri_add (n r : Nat) : tri (n+r) = tri n + tri r + n*r := by
  induction r with
  | zero => simp [tri]
  | succ r ih =>
    rw [Nat.add_succ, tri, ih, tri, Nat.mul_succ]
    omega

-- The total target parity and all exterior tests imply the core handshake.
-- `ext` is the number of cross losses into the exterior, and n*r-ext
-- is the number into the core (addition is equivalent modulo two).
theorem core_compatibility (n r c ext : Nat)
    (hTotal : (c*(n+r)) % 2 = tri (n+r) % 2)
    (hExternal : ext % 2 = (c*r+tri r) % 2) :
    (c*n+n*r+ext) % 2 = tri n % 2 := by
  rw [Nat.mul_add, tri_add] at hTotal
  omega

-- Fourier expansion of the conjunction of any finite number of sign tests.
def characterSum : List Bool → Int
  | [] => 1
  | b::bs => characterSum bs + (if b then -1 else 1) * characterSum bs

def allPass : List Bool → Bool
  | [] => true
  | b::bs => !b && allPass bs

theorem characterSum_eq (bs : List Bool) :
    characterSum bs = if allPass bs then (2 : Int)^bs.length else 0 := by
  induction bs with
  | nil => simp [characterSum, allPass]
  | cons b bs ih =>
    cases b <;> simp [characterSum, allPass, ih, Int.pow_succ, Int.mul_comm] <;>
      split <;> omega

-- A sign character with the majority sign reversed is unchanged at
-- equal-parity subset sizes, justifying the even/odd comparison.
theorem same_parity_sign (n k : Nat) (h : n % 2 = k % 2) :
    (if n % 2 = 0 then (1 : Int) else -1) =
    (if k % 2 = 0 then (1 : Int) else -1) := by
  rw [h]

-- If two supports have the same size parity, their symmetric difference
-- has even size. Here l is their intersection cardinality.
theorem symm_diff_even (u v l : Nat) (h : u % 2 = v % 2)
    (hl : l ≤ u ∧ l ≤ v) : ((u-l)+(v-l)) % 2 = 0 := by
  omega

-- The low-degree exceptional-profile argument uses this pointwise sign
-- inequality, including diagonal zeros.
theorem sign_product_lower (a b : Int) (ha : -1 ≤ a ∧ a ≤ 1)
    (hb : -1 ≤ b ∧ b ≤ 1) : a*b ≥ a+b-1 := by
  have ha' : a = -1 ∨ a = 0 ∨ a = 1 := by omega
  have hb' : b = -1 ∨ b = 0 ∨ b = 1 := by omega
  rcases ha' with ha'|ha'|ha' <;> rcases hb' with hb'|hb'|hb' <;>
    subst a <;> subst b <;> decide

#print axioms tri_add
#print axioms core_compatibility
#print axioms characterSum_eq
#print axioms symm_diff_even
#print axioms sign_product_lower
end RobustProfile140
