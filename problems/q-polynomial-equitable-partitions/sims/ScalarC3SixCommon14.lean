import Std

namespace ScalarC3SixCommon14

/-- The only two distinct odd integers at least three with product at most 16. -/
theorem small_product (a b : Nat) (ha : 3 <= a) (hb : 3 <= b)
    (oa : a % 2 = 1) (ob : b % 2 = 1) (hne : a ≠ b)
    (h : a * b <= 16) : (a = 3 /\ b = 5) \/ (a = 5 /\ b = 3) := by
  have ha6 : a <= 6 := by
    by_cases hn : a <= 6
    · exact hn
    · have h7 : 7 <= a := by omega
      have h21 : 7 * 3 <= a * b := Nat.mul_le_mul h7 hb
      omega
  have hb6 : b <= 6 := by
    by_cases hn : b <= 6
    · exact hn
    · have h7 : 7 <= b := by omega
      have h21 : 3 * 7 <= a * b := Nat.mul_le_mul ha h7
      omega
  omega

/-- With three distinct odd divisors, at most one foreign pair has small product. -/
theorem at_most_one_small (a b c : Nat)
    (ha : 3 <= a) (hb : 3 <= b) (hc : 3 <= c)
    (oa : a % 2 = 1) (ob : b % 2 = 1) (oc : c % 2 = 1)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (h1 : a * b <= 16) : 16 < a * c /\ 16 < b * c := by
  have hp := small_product a b ha hb oa ob hab h1
  constructor
  · by_cases hn : 16 < a * c
    · exact hn
    · have h2 : a * c <= 16 := by omega
      have hq := small_product a c ha hc oa oc hac h2
      omega
  · by_cases hn : 16 < b * c
    · exact hn
    · have h2 : b * c <= 16 := by omega
      have hq := small_product b c hb hc ob oc hbc h2
      omega

/-- A nonzero ternary digit divisible by 15 in the four-anchor range. -/
theorem digit15 (x t : Int) (h : x = 15 * t)
    (lo : -16 <= x) (hi : x <= 16) (nz : x ≠ 0) :
    x = 15 \/ x = -15 := by omega

/-- The three-anchor foreign multiple bounds, and the extra-anchor averaging gap. -/
theorem extra_anchor_five (x y t : Int) (h : y = 5 * t)
    (lx : -8 <= x) (ux : x <= 8) (ly : -8 <= y) (uy : y <= 8) :
    -13 <= x - y /\ x - y <= 13 := by omega

theorem extra_anchor_three (x y t : Int) (h : y = 3 * t)
    (lx : -8 <= x) (ux : x <= 8) (ly : -8 <= y) (uy : y <= 8) :
    -14 <= x - y /\ x - y <= 14 := by omega

inductive Label where
  | a | b | c
  deriving DecidableEq, Repr

open Label

def val (A B C : Int) : Label -> Int
  | a => A
  | b => B
  | c => C

def count (l u v : Label) : Nat := (if l = u then 1 else 0) + (if l = v then 1 else 0)

/-- No ordering of the numerical eigenvalues is used. -/
theorem constant_trace (A B C : Int) (hab : A ≠ B) (hcb : C ≠ B)
    (u v : Label) (h : val A B C u + val A B C v = 2 * B) :
    (u = b /\ v = b) \/ (u = a /\ v = c) \/ (u = c /\ v = a) := by
  cases u <;> cases v <;> simp [val] at h |- <;> first | trivial | omega

/-- If the C count is fixed, any trace change is a multiple of A-B. -/
theorem fixed_c_difference (A B C : Int) (u v u' v' : Label)
    (h : count c u v = count c u' v') :
    exists t : Int, val A B C u + val A B C v - (val A B C u' + val A B C v') = t * (A - B) := by
  cases u <;> cases v <;> cases u' <;> cases v' <;>
    simp [count, val] at h |- <;>
    first | exact False.elim (by omega) | exact ⟨0, by omega⟩ | exact ⟨1, by omega⟩ | exact ⟨-1, by omega⟩ | exact ⟨2, by omega⟩ | exact ⟨-2, by omega⟩

/-- Fixed C count and equal trace determine the A count. -/
theorem fixed_c_injective (A B C : Int) (hab : A ≠ B) (u v u' v' : Label)
    (h : count c u v = count c u' v')
    (ht : val A B C u + val A B C v = val A B C u' + val A B C v') :
    count a u v = count a u' v' := by
  cases u <;> cases v <;> cases u' <;> cases v' <;>
    simp [count, val] at h ht |- <;> first | trivial | omega

#print axioms small_product
#print axioms at_most_one_small
#print axioms digit15
#print axioms extra_anchor_five
#print axioms extra_anchor_three
#print axioms constant_trace
#print axioms fixed_c_difference
#print axioms fixed_c_injective

end ScalarC3SixCommon14
