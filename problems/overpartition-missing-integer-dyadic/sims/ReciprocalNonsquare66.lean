import Std
import Lean.Elab.Tactic.Grind
import Lean.Elab.Tactic.Omega

namespace ReciprocalNonsquare66

-- The two positive norm factors have product 2Q^2-p^2.
theorem norm_product (x y z b : Int) :
    (x*x-2*y*y)*(2*z*z-b*b) =
      2*(x*z+y*b)*(x*z+y*b) - (x*b+2*y*z)*(x*b+2*y*z) := by
  grind

-- Complementing the divisor exchanges the two strict cutoff tests.
-- Integer version: multiply the inequalities by the positive factors.
theorem cutoff_exchange (A B X p k : Int)
    (_hA : 0 < A) (hB : 0 < B) (h : A*B = (X-p)*(X+p))
    (hp : 0 < X-p) : A < k*(X-p) ↔ X+p < k*B := by
  constructor <;> intro ha
  · have hm := Int.mul_lt_mul_of_pos_right ha hB
    have hb : (X-p)*(X+p) < (X-p)*(k*B) := by grind
    exact (Int.mul_lt_mul_left hp).mp hb
  · have hm := Int.mul_lt_mul_of_pos_left ha hp
    have hb : A*B < (k*(X-p))*B := by grind
    exact (Int.mul_lt_mul_right hB).mp hb

-- Strictly below both cutoffs is exactly the one-hit smaller member.
theorem smaller_member (A B T : Int) (h : A ≤ B) (hne : A ≠ T) (hne' : B ≠ T) :
    (A < T ∧ T < B) ↔ ((T < A ∧ ¬ T < B) ∨ (¬ T < A ∧ T < B)) := by
  omega

-- For y=2^i*a, x>2y gives the strong norm lower bound.
theorem norm_lower (x y : Int) (hy : 0 < y) (hx : 2*y < x) :
    2*y*y < x*x-2*y*y := by
  have h := Int.mul_pos (show 0 < x-2*y by omega) (show 0 < x+2*y by omega)
  grind

-- S=2^i and H=2^r, q=r+1, k=2^(q-i), Q=HS.
-- At that q, k*A exceeds 4Q, so it exceeds sqrt(2)Q+|p|.
theorem companion_bound (S H k A : Int) (_hS : 0 < S) (_hH : 0 < H)
    (hk : k*S=2*H) (hA : 2*S*S < A) (hkpos : 0 < k) :
    4*(H*S) < k*A := by
  have h := Int.mul_lt_mul_of_pos_left hA hkpos
  have he : k * (2*S*S) = 2*(k*S)*S := by grind
  rw [hk] at he
  rw [he] at h
  grind

-- Even valuation is precisely the 1 mod 8 norm residue (odd x).
theorem even_norm_mod8 (x y : Int) (hx : x % 2 = 1) (hy : y % 2 = 0) :
    (x*x - 2*y*y) % 8 = 1 := by
  have hx8 : x % 8 = 1 ∨ x % 8 = 3 ∨ x % 8 = 5 ∨ x % 8 = 7 := by omega
  have hxSq : (x*x)%8 = 1 := by
    rw [Int.mul_emod]
    rcases hx8 with h|h|h|h <;> rw [h] <;> decide
  have hySq : (2*y*y)%8 = 0 := by
    have hy8 : y % 8 = 0 ∨ y % 8 = 2 ∨ y % 8 = 4 ∨ y % 8 = 6 := by omega
    rw [show 2*y*y=2*(y*y) by grind, Int.mul_emod, Int.mul_emod y y]
    rcases hy8 with h|h|h|h <;> rw [h] <;> decide
  rw [Int.sub_emod, hxSq, hySq]
  decide

-- Pairwise parity identity, independent of which divisor is smaller.
theorem pair_parity (A B L T : Int)
    (hA : A < L ↔ T < B) (hB : B < L ↔ T < A)
    (hneA : A ≠ T) (hneB : B ≠ T) :
    ((if A < L then 1 else 0 : Nat) + (if B < L then 1 else 0 : Nat)) % 2 =
      (if A < L ∧ A < T then 1 else 0) + (if B < L ∧ B < T then 1 else 0) := by
  have ha : A < T ↔ ¬ T < A := by omega
  have hb : B < T ↔ ¬ T < B := by omega
  simp only [hA, hB, ha, hb]
  by_cases a : T < A <;> by_cases b : T < B <;> simp [a, b]

-- A second cutoff on the reciprocal companion implies the uniform
-- entire-window cancellation whenever 2*r+1 <= m.
theorem companion_window (r m tau : Nat)
    (h : 2*r+1 ≤ m) (htau : tau ≤ r+1) (k : Fin 8) : tau ≤ m+k-r := by
  omega

-- The binary digit parity identity for positive odd integers below a
-- noninteger endpoint with floor F and preceding binary prefix G.
theorem odd_count_digit (F G d : Nat) (h : F=2*G+d) (hd : d<2) :
    ((F+1)/2)%2 = (G%2+d)%2 := by
  omega

def sumCounts (N : Nat → Int) : Nat → Int
  | 0 => 0
  | k+1 => sumCounts N k + N k

def sumDepth0 (N : Nat → Int) : Nat → Int
  | 0 => 0
  | k+1 => sumDepth0 N k + N k - 2^k

-- All unit companions and depth-zero companions differ by a geometric
-- sum. This is the exact telescoping identity, before reduction mod 2.
theorem depth_zero_geometric (N : Nat → Int) (l : Nat) :
    sumDepth0 N l + 2^l = sumCounts N l + 1 := by
  induction l with
  | zero => simp [sumDepth0, sumCounts]
  | succ k ih =>
    simp only [sumDepth0, sumCounts, Int.pow_succ]
    omega

theorem depth_zero_cancellation (N : Nat → Int) (l : Nat) (hl : 0 < l) :
    (sumDepth0 N l + sumCounts N l) % 2 = 1 := by
  have h := depth_zero_geometric N l
  obtain ⟨k, rfl⟩ : ∃ k : Nat, l = k+1 := ⟨l-1, by omega⟩
  rw [Int.pow_succ] at h
  omega

#print axioms norm_product
#print axioms cutoff_exchange
#print axioms smaller_member
#print axioms norm_lower
#print axioms companion_bound
#print axioms even_norm_mod8
#print axioms pair_parity
#print axioms companion_window
#print axioms odd_count_digit
#print axioms depth_zero_geometric
#print axioms depth_zero_cancellation
end ReciprocalNonsquare66
