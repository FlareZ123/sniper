import Std
namespace ChainGlobal92

-- A difference between integer-valued affine functions with a positive
-- slope is nonnegative if its error term is strictly greater than -1.
-- We work with scaled integral numerators to avoid rational dependencies.
theorem monotone_scaled (D h1 h2 slope ds err : Int)
    (hD : 0<D) (hsl : 0≤slope*ds) (herr : -D<err)
    (heq : D*(h2-h1)=slope*ds+err) : h1≤h2 := by
  by_cases hh : h1≤h2
  · exact hh
  · have hb := Int.mul_le_mul_of_nonneg_left (show h2-h1≤ -1 by omega) (show 0≤D by omega)
    rw [Int.mul_neg, Int.mul_one] at hb
    omega

-- For two omitted roots separated by two chain links, the combination
-- 2*h_small-h_big lies between 0 and h_terminal in every earlier count.
theorem combine_interval_pos (q x : Int) (hq : 2≤q) (hx : 0≤x) :
    -(q*q*q*x) ≤ 2*x-q*q*x ∧ 2*x-q*q*x≤0 := by
  have hq2 := Int.mul_le_mul_of_nonneg_left hq (show 0≤q by omega)
  have hq3 := Int.mul_le_mul_of_nonneg_left (show 1≤q by omega) (show 0≤q*q by exact Int.mul_nonneg (by omega) (by omega))
  rw [Int.mul_one] at hq3
  have ha := Int.mul_le_mul_of_nonneg_right (show 2≤q*q by omega) hx
  have hb := Int.mul_le_mul_of_nonneg_right (show q*q≤q*q*q by omega) hx
  rw [Int.mul_assoc q q q] at hb ⊢
  omega

theorem combine_interval_neg (q x : Int) (hq : 2≤q) (hx : x≤0) :
    0≤2*x-q*q*x ∧ 2*x-q*q*x≤ -(q*q*q*x) := by
  have h := combine_interval_pos q (-x) hq (by omega)
  simp only [Int.mul_neg] at h
  omega

-- Localizing at a prime that omits only the penultimate coordinate:
-- the degree deficit forces more penultimate-producing generators than
-- the preceding exponent can support.
theorem penultimate_budget (q a : Nat) (hq : 0<q)
    (hfit : q*a≤q*q) (hdeg : q+1≤a) : False := by
  have hh := Nat.mul_le_mul_left q hdeg
  rw [Nat.mul_add,Nat.mul_one] at hh
  omega

-- Squarefree lifting at m=3: replacing one q-variable full row and
-- q-1 full z rows by q single-x rows supplies enough missing z slots
-- to repair every deficit if the prime contains at most q-1 z variables.
theorem repair_omission_budget (q s p deficit : Nat)
    (hdef : deficit=s+1) (hp : p+1≤q) : deficit+p≤s+q := by
  omega

theorem partial_block_boundary (q s p : Nat)
    (hs : s<q) (hp : p≤s+1) (hfail : ¬p+1≤q) : p=q ∧ s+1=q := by
  omega

#print axioms monotone_scaled
#print axioms combine_interval_pos
#print axioms combine_interval_neg
#print axioms penultimate_budget
#print axioms repair_omission_budget
#print axioms partial_block_boundary
end ChainGlobal92
