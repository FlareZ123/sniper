import Std

namespace HigherSemiprime84

-- The endpoint sum identities reduce the small coefficient cases to these
-- fixed modular numerators. No native_decide or custom axioms are used.

def n03 (s : Int) : Int := -14 + s * (5-s)
def nDm2 (s : Int) : Int := 14 + (s+2)*(7-s)
def n15 (s : Int) : Int := 30 + (1-s)*(s-2)
def n17 (s : Int) : Int := -70 + (1-s)*(s-4)
def nDm3 (s : Int) : Int := 56 + (s+3)*(8-s)

-- If d is an odd prime greater than seven, none of 8, 10, 14, 20
-- can be a multiple of d. The divisor-factor step is analytic.
theorem n03_values (s : Int) (h0 : 0 <= s) (h1 : s < 7) :
    n03 s = -8 ∨ n03 s = -10 ∨ n03 s = -14 ∨ n03 s = -20 := by
  have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 ∨ s = 4 ∨ s = 5 ∨ s = 6 := by omega
  rcases hs with h|h|h|h|h|h|h <;> subst s <;> decide

theorem nDm2_values (s : Int) (h0 : 0 <= s) (h1 : s < 7) :
    nDm2 s = 22 ∨ nDm2 s = 28 ∨ nDm2 s = 32 ∨ nDm2 s = 34 := by
  have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 ∨ s = 4 ∨ s = 5 ∨ s = 6 := by omega
  rcases hs with h|h|h|h|h|h|h <;> subst s <;> decide

theorem nDm2_candidates :
    nDm2 ((3*11-2)%7) % 11 ≠ 0 ∧ nDm2 ((3*17-2)%7) % 17 ≠ 0 := by decide

theorem n15_values (s : Int) (h0 : 0 <= s) (h1 : s < 5) :
    n15 s = 24 ∨ n15 s = 28 ∨ n15 s = 30 := by
  have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 ∨ s = 4 := by omega
  rcases hs with h|h|h|h|h <;> subst s <;> decide

theorem n17_values (s : Int) (h0 : 0 <= s) (h1 : s < 7) :
    n17 s = -68 ∨ n17 s = -70 ∨ n17 s = -74 ∨ n17 s = -80 := by
  have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 ∨ s = 4 ∨ s = 5 ∨ s = 6 := by omega
  rcases hs with h|h|h|h|h|h|h <;> subst s <;> decide

theorem nDm3_values (s : Int) (h0 : 0 <= s) (h1 : s < 7) :
    nDm3 s = 74 ∨ nDm3 s = 80 ∨ nDm3 s = 84 ∨ nDm3 s = 86 := by
  have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 ∨ s = 4 ∨ s = 5 ∨ s = 6 := by omega
  rcases hs with h|h|h|h|h|h|h <;> subst s <;> decide

-- Endpoints of the two only remaining small profiles (reflected target
-- follows by symmetry). Values are independent exact integer floor sums.
def w0 (d e k x : Nat) : Nat :=
  ((List.range (k/d+1)).filter (fun j => x+j*d <= k)).foldl
    (fun z j => z + (k-(x+j*d))/e) 0
def w1 (d e k x : Nat) : Nat :=
  ((List.range (k/d+1)).filter (fun j => x+j*d <= k)).foldl
    (fun z j => z + (x+j*d)/e) 0

theorem e5_endpoints :
    w0 7 5 15 0 = 4 ∧ w1 7 5 15 0 = 3 ∧
    w0 7 5 15 1 = 3 ∧ w1 7 5 15 1 = 4 := by decide

theorem e7_endpoints :
    w0 17 7 52 0 = 14 ∧ w1 17 7 52 0 = 13 ∧
    w0 17 7 52 1 = 13 ∧ w1 17 7 52 1 = 14 := by decide

-- Base of the binomial ratio monotonicity (twice C(e-2,2)).
theorem binomial_base (e : Int) (h : 11 <= e) :
    6*e <= (e-2)*(e-3) := by
  have hh : 0 <= (e-11)*(e-0) := Int.mul_nonneg (by omega) (by omega)
  grind

-- In the large coefficient cases the endpoint jump exceeds any W jump.
theorem jump_margin (d m gap : Int) (hd : 7 <= d) (hm : 2*m <= d-1)
    (hg : 2*gap >= 2*(d-3)) : m < gap := by omega

-- Exact reduced-size bound for near-top residues.
theorem top_quotient (d e j a : Int) (hd : d >= 5) (ha : 1 <= a ∧ a <= 3)
    (he : e % 2 = 1) (hk : 2*(j*d-a) <= d*e-3) : 2*j <= e-1 := by
  by_cases hn : 2*j <= e-1
  · exact hn
  · have h : 1 <= 2*j-e := by omega
    have hh := Int.mul_le_mul_of_nonneg_right h (by omega : 0 <= d)
    grind

#print axioms n03_values
#print axioms nDm2_values
#print axioms nDm2_candidates
#print axioms n15_values
#print axioms n17_values
#print axioms nDm3_values
#print axioms e5_endpoints
#print axioms e7_endpoints
#print axioms binomial_base
#print axioms jump_margin
#print axioms top_quotient

end HigherSemiprime84
