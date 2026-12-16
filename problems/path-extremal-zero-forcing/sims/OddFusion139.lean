import Std

namespace OddFusion139

/-- Boolean count for the two endpoint roles of a possible rotated pair. -/
def bit : Bool → Nat
  | true => 1
  | false => 0

def sumBits : List Bool → Nat
  | [] => 0
  | x :: xs => bit x + sumBits xs

def pairCount : List Bool → List Bool → Nat
  | a :: as, b :: bs => bit (a && b) + pairCount as bs
  | _, _ => 0

theorem bit_union_bound (a b : Bool) :
    bit a + bit b ≤ bit (a && b) + 1 := by
  cases a <;> cases b <;> decide

theorem zip_union_bound (as bs : List Bool) (h : as.length = bs.length) :
    sumBits as + sumBits bs ≤ pairCount as bs + as.length := by
  induction as generalizing bs with
  | nil => cases bs <;> simp_all [sumBits, pairCount]
  | cons a as ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      have hlen : as.length = bs.length := by simpa using h
      have hrest := ih bs hlen
      have hhead := bit_union_bound a b
      simp only [sumBits, pairCount, List.length_cons]
      omega

theorem sumBits_append (as bs : List Bool) :
    sumBits (as ++ bs) = sumBits as + sumBits bs := by
  induction as with
  | nil => simp [sumBits]
  | cons a as ih => simp only [List.cons_append, sumBits, ih]; omega

def rot : List Bool → List Bool
  | [] => []
  | x :: xs => xs ++ [x]

theorem rot_length (as : List Bool) : (rot as).length = as.length := by
  cases as <;> simp [rot]

theorem rot_sum (as : List Bool) : sumBits (rot as) = sumBits as := by
  cases as with
  | nil => rfl
  | cons a as => simp only [rot, sumBits_append, sumBits]; omega

/-- An internal designated chord has at least one valid role. An external
    target is either white (both roles valid) or blue (neither valid). -/
inductive Role where
  | internalLeft | internalRight | internalBoth | externalWhite | externalBlue
  deriving DecidableEq

def Role.left : Role → Bool
  | .internalLeft | .internalBoth | .externalWhite => true
  | _ => false

def Role.right : Role → Bool
  | .internalRight | .internalBoth | .externalWhite => true
  | _ => false

def whiteCount : List Role → Nat
  | [] => 0
  | r :: rs => (if r = .externalWhite then 1 else 0) + whiteCount rs

def blueCount : List Role → Nat
  | [] => 0
  | r :: rs => (if r = .externalBlue then 1 else 0) + blueCount rs

def cyclicValid (rs : List Role) : Nat :=
  pairCount (rs.map Role.left) (rot (rs.map Role.right))

theorem role_budget (rs : List Role) :
    rs.length + whiteCount rs ≤
      sumBits (rs.map Role.left) + sumBits (rs.map Role.right) + blueCount rs := by
  induction rs with
  | nil => decide
  | cons r rs ih =>
    cases r <;> simp [whiteCount, blueCount, sumBits, Role.left, Role.right, bit] at * <;> omega

/-- The actual cyclic majority count, for an arbitrary number of roles. -/
theorem cyclic_majority_bound (rs : List Role) :
    whiteCount rs ≤ cyclicValid rs + blueCount rs := by
  have hlen : (rs.map Role.left).length = (rot (rs.map Role.right)).length := by
    rw [rot_length]; simp
  have h := zip_union_bound (rs.map Role.left) (rot (rs.map Role.right)) hlen
  rw [rot_sum] at h
  simp only [List.length_map] at h
  have hb := role_budget rs
  unfold cyclicValid
  omega

theorem majority_has_valid_rotation (rs : List Role) (h : blueCount rs < whiteCount rs) :
    0 < cyclicValid rs := by
  have hb := cyclic_majority_bound rs
  omega

/-- Complementary selections have disjoint target incidence counts. -/
theorem odd_complement_majority (s x y : Nat) (hs : s % 2 = 1) (h : x+y ≤ s) :
    2*x < s ∨ 2*y < s := by omega

/-- With one matching edge to another odd cycle, the number of core targets
    is even. Either one state has a strict white majority or both tie. -/
theorem even_core_strong_or_tie (c x y : Nat) (hc : c % 2 = 0) (h : x+y ≤ c) :
    2*x < c ∨ 2*y < c ∨ (2*x = c ∧ 2*y = c) := by omega

theorem strong_core_tolerates_blue_partner (c x p : Nat)
    (hc : c % 2 = 0) (h : 2*x < c) (hp : p ≤ 1) :
    2*(x+p) < c+1 := by omega

theorem tied_core_white_partner (c x : Nat) (h : 2*x = c) :
    2*x < c+1 := by omega

/-- In an odd cycle of length b, independent choices of size k leave at
    least (b+1)/2 vertices white, so the one-target avoidance fraction is
    at least (b+1)/(2b). The denominators are cleared here. -/
theorem odd_avoidance_numerator (b k : Nat) (hb : b % 2 = 1) (hk : 2*k ≤ b) :
    b+1 ≤ 2*(b-k) := by omega

theorem weighted_triangle_margin (b : Nat) (hb : 3 ≤ b) : 4 ≤ b+1 := by omega

end OddFusion139

#print axioms OddFusion139.cyclic_majority_bound
#print axioms OddFusion139.majority_has_valid_rotation
#print axioms OddFusion139.odd_complement_majority
#print axioms OddFusion139.even_core_strong_or_tie
#print axioms OddFusion139.strong_core_tolerates_blue_partner
#print axioms OddFusion139.tied_core_white_partner
#print axioms OddFusion139.odd_avoidance_numerator
#print axioms OddFusion139.weighted_triangle_margin
