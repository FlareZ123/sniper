import Std
namespace CheegerFourDirector

structure Mask where
  a : Bool
  b : Bool
  c : Bool
  d : Bool

def val (b : Bool) : Nat := if b then 1 else 0
def members (m : Mask) : Nat := val m.a + val m.b + val m.c + val m.d
def missed (m : Mask) : Nat :=
  val (!m.a && !m.b) + val (!m.a && !m.c) + val (!m.a && !m.d) +
  val (!m.b && !m.c) + val (!m.b && !m.d) + val (!m.c && !m.d)

-- Every vertex belongs to r of four sets, and misses choose(4-r,2) pairs.
-- The tangent bound is missed + 2r >= 5, including uncovered vertices.
theorem mask_bound (m : Mask) : 5 ≤ missed m + 2*members m := by
  rcases m with ⟨a,b,c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def sumMembers (xs : List Mask) : Nat := (xs.map members).sum
def sumMissed (xs : List Mask) : Nat := (xs.map missed).sum

theorem sum_bound (xs : List Mask) : 5*xs.length ≤ sumMissed xs + 2*sumMembers xs := by
  induction xs with
  | nil => decide
  | cons m xs ih =>
    have hm := mask_bound m
    simp only [sumMissed, sumMembers, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

-- h is a common-denominator scaled lower bound on expansion, M scaled mass.
-- Membership counts have total at most 4M/h, pair complements at most 6M/h.
theorem four_set_repair (xs : List Mask) (h M : Nat)
    (hm : h*sumMembers xs ≤ 4*M)
    (hc : h*sumMissed xs ≤ 6*M) : 5*(h*xs.length) ≤ 14*M := by
  have H := Nat.mul_le_mul_left h (sum_bound xs)
  rw [Nat.mul_add] at H
  have h1 : h*(5*xs.length) = 5*(h*xs.length) := by ac_rfl
  have h2 : h*(2*sumMembers xs) = 2*(h*sumMembers xs) := by ac_rfl
  rw [h1,h2] at H
  omega

theorem ratio_repair (n k h M : Nat) (hn : 2*k ≤ n)
    (hfour : 5*(h*n) ≤ 14*M) : 5*(h*k) ≤ 7*M := by
  have hk := Nat.mul_le_mul_left h hn
  have he : h*(2*k) = 2*(h*k) := by ac_rfl
  rw [he] at hk
  omega

#print axioms mask_bound
#print axioms sum_bound
#print axioms four_set_repair
#print axioms ratio_repair
end CheegerFourDirector
