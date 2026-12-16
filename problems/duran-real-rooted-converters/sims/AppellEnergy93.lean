import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1500000
open Lean.Grind Std
namespace AppellEnergy93

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast

-- At least half the indices in the inner block, for N >= 4, gives
-- a fraction at least 1/6 of ordered distinct pairs wholly in that block.
theorem inner_pair_fraction (N m : R) (hN : 4 <= N)
    (hm : N <= 2*m) : N*(N-1) <= 6*m*(m-1) := by
  have h1 : 0 <= m-N/2 := by grind
  have h2 : 0 <= m+N/2-1 := by grind
  have h3 := OrderedRing.mul_nonneg h1 h2
  have h4 := OrderedRing.mul_nonneg (show 0 <= N by grind) (show 0 <= N-4 by grind)
  grind

-- Curvature E is bounded by the better of the Gaussian and tail blocks.
theorem block_energy (N sigma tail W E : R)
    (hE : 0 <= E) (h1 : sigma <= W) (h2 : tail <= 256*W)
    (h3 : W*E <= N) : (sigma+tail)*E <= 257*N := by
  have h := OrderedRing.mul_le_mul_of_nonneg_right (show sigma+tail <= 257*W by grind) hE
  grind

-- The centered-root input energy sufficient bound, using e < 3.
theorem energy_gate (N V E S : R) (hN : 0 < N) (hE : 0 <= E)
    (hNV : V*E <= 257*N) (hS : 10000*S <= N*V) : 36*S*E < N^2 := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hS hE
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hNV (show 0 <= N by grind)
  have h3 := OrderedRing.mul_pos hN hN
  grind

-- Boundary error of the ordered-pair approximation on |z-i|=1/4.
theorem annulus_gate (q err : R) (hq : 1 <= 6*q)
    (herr : err <= q*(128/27)*(1/100)+(16/9)*(1/100)+(32/9)*(1/200)) :
    err < q*(7/25) := by
  grind

-- Explicit constants for the inverse scale and the centered-energy upper bound.
theorem upper_energy_constant (N V R0 L a q C : R)
    (hq : 1 <= 6*q)
    (hR2 : R0^2 <= 4*N*V) (hL2 : L^2 <= C^2*R0^2)
    (ha2 : q*a^2 = L^2) : 2*a^2 <= 48*C^2*N*V := by
  have ha0 : 0 <= a^2 := OrderedRing.sq_nonneg
  have hC0 : 0 <= C^2 := OrderedRing.sq_nonneg
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hq ha0
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hR2 hC0
  grind

-- Bound the finite geometric tail by 1/2 at t <= 1/2.
def geom (t : R) : Nat -> R
  | 0 => 0
  | n+1 => 1 + t*geom t n

theorem geom_le_two (t : R) (ht0 : 0 <= t) (ht1 : 2*t <= 1) (n : Nat) :
    geom t n <= 2 := by
  induction n with
  | zero => simp [geom]; grind
  | succ n ih =>
    have h := OrderedRing.mul_le_mul_of_nonneg_left ih ht0
    simp only [geom]
    grind

theorem geom_tail (t : R) (ht0 : 0 <= t) (ht1 : 2*t <= 1) (n : Nat) :
    t^2*geom t n <= 1/2 := by
  have h := geom_le_two t ht0 ht1 n
  have ht2 : 0 <= t^2 := OrderedRing.sq_nonneg
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left h ht2
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right ht1 ht0
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left ht1 (show 0 <= (1:R) by grind)
  grind

-- An ordered pair is bad only if at least one of its two indices is outside.
-- For integer d >= 0, d*(d-1) >= 0 (d=0 or d>=1).
theorem dense_pair_fraction (N d q : R) (hN : 2 <= N)
    (hd : 0 <= d) (hdInt : d=0 \/ 1 <= d) (hCount : 32*d <= N)
    (hq : q*N*(N-1)=(N-d)*(N-d-1)) : 15 <= 16*q := by
  have hNm : 0 <= N-1 := by grind
  have hNpos : 0 < N := by grind
  have hp := OrderedRing.mul_pos hNpos (show 0<N-1 by grind)
  have hdd : 0 <= d*(d-1) := by
    rcases hdInt with h | h
    · rw [h]; grind
    · exact OrderedRing.mul_nonneg hd (show 0<=d-1 by grind)
  have hb := OrderedRing.mul_le_mul_of_nonneg_right hCount hNm
  by_cases h : 16*q < 15
  · have hh := OrderedRing.mul_pos (show 0<15-16*q by grind) hp
    grind
  · grind

theorem dense_gate (q err : R) (hq : 15 <= 16*q)
    (herr : err <= q*(4/27)+(1-q)*(16/9)) : err < q*(7/25) := by
  grind

theorem weighted_energy_gate (N W E S : R) (hN : 0 <= N) (hE : 0 <= E)
    (hWE : W*E <= N) (hS : 36*S <= N*W) : 36*S*E <= N^2 := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hS hE
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hWE hN
  grind

theorem weighted_tail_gate (N V W S : R) (hN : 0 <= N)
    (hW : V <= 4*W) (hS : 144*S <= N*V) : 36*S <= N*W := by
  have h := OrderedRing.mul_le_mul_of_nonneg_left hW hN
  grind

theorem dense_upper_constant (N V R0 L a q : R) (hq : 15 <= 16*q)
    (hR2 : R0^2 <= 64*N*V) (hL2 : L^2=1024*R0^2)
    (ha2 : q*a^2=L^2) : 30*a^2 <= 2097152*N*V := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hq (OrderedRing.sq_nonneg (a:=a))
  grind

#print axioms inner_pair_fraction
#print axioms block_energy
#print axioms energy_gate
#print axioms annulus_gate
#print axioms upper_energy_constant
#print axioms geom_le_two
#print axioms geom_tail
#print axioms dense_pair_fraction
#print axioms dense_gate
#print axioms weighted_energy_gate
#print axioms weighted_tail_gate
#print axioms dense_upper_constant
end AppellEnergy93
