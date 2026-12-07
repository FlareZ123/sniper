import Std

namespace Coin50

def shifted (a b N i : Int) : Int := (b-a)*(N-2*i)^2 + N*(a*N-b)
def bern (a b n j : Int) : Int :=
  b*j*(n-1)*(n-2) - 4*(b-a)*j*(j-1)*(n-2) + 4*(b-a)*j*(j-1)*(j-2)

theorem factorization (a b n j : Int) :
    bern a b n j = j * shifted a b (n-1) (j-1) := by
  unfold bern shifted
  grind

theorem odd_factorization (a b N : Int) :
    (b-a)+N*(a*N-b) = (N-1)*(a*(N+1)-b) := by grind

theorem even_lower (a b N i : Int) (hab : a ≤ b) :
    N*(a*N-b) ≤ shifted a b N i := by
  unfold shifted
  have h : 0 ≤ (b-a)*(N-2*i)^2 := Int.mul_nonneg (by omega) (by
    rw [Int.pow_succ, Int.pow_one]
    by_cases hz : 0 ≤ N-2*i
    · exact Int.mul_nonneg hz hz
    · exact Int.le_of_lt (Int.mul_pos_of_neg_of_neg (by omega) (by omega)))
  omega

theorem odd_square (k i : Int) : 1 ≤ (2*k+1-2*i)^2 := by
  have hn : 2*k+1-2*i ≠ 0 := by omega
  have h : 0 < (2*k+1-2*i)^2 := by
    rw [Int.pow_succ, Int.pow_one]
    by_cases hz : 0 < 2*k+1-2*i
    · exact Int.mul_pos hz hz
    · exact Int.mul_pos_of_neg_of_neg (by omega) (by omega)
  omega

theorem odd_lower (a b k i : Int) (hab : a ≤ b) :
    (2*k)*(a*(2*k+2)-b) ≤ shifted a b (2*k+1) i := by
  have hs := odd_square k i
  have h : (b-a)*1 ≤ (b-a)*(2*k+1-2*i)^2 := Int.mul_le_mul_of_nonneg_left hs (by omega)
  have hf := odd_factorization a b (2*k+1)
  unfold shifted
  rw [Int.mul_one] at h
  have h' : (b-a)+(2*k+1)*(a*(2*k+1)-b) ≤
      (b-a)*(2*k+1-2*i)^2+(2*k+1)*(a*(2*k+1)-b) := by omega
  rw [hf] at h'
  have he : (2*k+1-1)*(a*(2*k+1+1)-b) = (2*k)*(a*(2*k+2)-b) := by grind
  rw [he] at h'
  exact h'

theorem even_attains (a b k : Int) : shifted a b (2*k) k = (2*k)*(a*(2*k)-b) := by
  unfold shifted
  grind

theorem odd_attains (a b k : Int) : shifted a b (2*k+1) k = (2*k)*(a*(2*k+2)-b) := by
  unfold shifted
  grind

theorem even_exact (a b k : Int) (hab : a ≤ b) (hk : 1 ≤ k) :
    (∀ i : Int, 0 ≤ i → i ≤ 2*k → 0 ≤ shifted a b (2*k) i) ↔ b ≤ a*(2*k) := by
  constructor
  · intro h
    have h' := h k (by omega) (by omega)
    rw [even_attains] at h'
    by_cases hn : b ≤ a*(2*k)
    · exact hn
    · have hh : a*(2*k)-b < 0 := by omega
      have : (2*k)*(a*(2*k)-b) < 0 := Int.mul_neg_of_pos_of_neg (by omega) hh
      omega
  · intro h i _ _
    have he := even_lower a b (2*k) i hab
    have h' : 0 ≤ (2*k)*(a*(2*k)-b) := Int.mul_nonneg (by omega) (by omega)
    omega

theorem odd_exact (a b k : Int) (hab : a ≤ b) (hk : 1 ≤ k) :
    (∀ i : Int, 0 ≤ i → i ≤ 2*k+1 → 0 ≤ shifted a b (2*k+1) i) ↔ b ≤ a*(2*k+2) := by
  constructor
  · intro h
    have h' := h k (by omega) (by omega)
    rw [odd_attains] at h'
    by_cases hn : b ≤ a*(2*k+2)
    · exact hn
    · have hh : a*(2*k+2)-b < 0 := by omega
      have : (2*k)*(a*(2*k+2)-b) < 0 := Int.mul_neg_of_pos_of_neg (by omega) hh
      omega
  · intro h i _ _
    have he := odd_lower a b k i hab
    have h' : 0 ≤ (2*k)*(a*(2*k+2)-b) := Int.mul_nonneg (by omega) (by omega)
    omega

#print axioms factorization
#print axioms odd_factorization
#print axioms even_lower
#print axioms odd_square
#print axioms odd_lower
#print axioms even_exact
#print axioms odd_exact
end Coin50
