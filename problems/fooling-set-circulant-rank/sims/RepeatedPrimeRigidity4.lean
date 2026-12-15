import Lean

namespace RepeatedPrimeRigidity4

-- The exact equality conditions of the conductor budget.
theorem common_gap (D phi q r : Int) (hp : 1 ≤ phi)
    (hd : D+1 ≤ 2*phi) (hq : 0 < q) (hr : q+2 ≤ r)
    (heq : phi*(q+r-2)+1 = q*D+r-1) :
    And (2*phi = D+1) (Or (phi=1) (r=q+2)) := by
  have h1 := Int.mul_nonneg (show 0 ≤ q by omega) (show 0 ≤ 2*phi-D-1 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ phi-1 by omega) (show 0 ≤ r-q-2 by omega)
  have he : phi*(q+r-2)+1-(q*D+r-1) = q*(2*phi-D-1)+(phi-1)*(r-q-2) := by grind
  have hz : q*(2*phi-D-1)=0 := by omega
  have hz' : (phi-1)*(r-q-2)=0 := by omega
  have hq' : q ≠ 0 := by omega
  constructor
  · rcases Int.mul_eq_zero.mp hz with h | h <;> omega
  · rcases Int.mul_eq_zero.mp hz' with h | h <;> omega

-- A proper middle level always creates strict slack for odd prime powers.
theorem middle_strict (H D phi q r : Int) (hD : 0 < D)
    (hp : 0 ≤ phi) (hH : H ≤ 2*phi) (hr : q+2 ≤ r) :
    H-D < (r-q)*phi := by
  have hm := Int.mul_le_mul_of_nonneg_right (show 2 ≤ r-q by omega) hp
  omega

theorem high_strict (E H D q r : Int) (hD : 0 < D) (hH : 0 < H)
    (hE : 3*H ≤ E) (hr : q+2 ≤ r) : H-D < (r-q)*(E-H) := by
  have hm := Int.mul_le_mul_of_nonneg_right (show 2 ≤ r-q by omega) (show 0 ≤ E-H by omega)
  omega

-- The two cross-slice roots force a shared root sum and the two A values.
theorem two_value_root_sum (a k c b0 b1 : Rat) (hk : k ≠ 0) (hb : b0 ≠ b1)
    (h0 : (a+b0)*(k*a+c-k*b0)=0)
    (h1 : (a+b1)*(k*a+c-k*b1)=0) :
    c=k*(b0+b1) := by
  have hh : (b0-b1)*(c-k*(b0+b1))=0 := by grind
  have hb' : b0-b1 ≠ 0 := by grind
  grind

theorem two_value_roots (a k b0 b1 : Rat) (hk : k ≠ 0)
    (h : (a+b0)*(k*a+k*(b0+b1)-k*b0)=0) : Or (a = -b0) (a = -b1) := by
  have he : k*(a+b0)*(a+b1)=0 := by grind
  grind

-- If the skew slice's two values match the origin value and one opposite
-- value, the other slice cannot have only two values.
theorem skew_origin_obstruction (k u v mu : Rat) (hk : k ≠ 0) (huv : u ≠ v)
    (h0 : (k-1)*u=mu) :
    And (-u+k*v ≠ mu) (-v+k*u ≠ mu) := by
  constructor <;> intro h <;> grind

-- The even-delta orientation has a different obstruction: the exact
-- equal-mean equation after counting the A-root multiplicity k.
theorem delta_congruence (N r k : Int)
    (h : (2*N-r*N+r)*(2-r)*N = 2*(N-r*k)*((r-1)*N-r*k)) : r ∣ 6*N*N := by
  refine ⟨6*N*N-2*N-r*(-2*k*k+2*k*N+N*N-N), ?_⟩
  grind

-- The exceptional multiplier -1 with a non-even two-value slice.
theorem minus_one_obstruction (N r : Rat) (hn : 3 ≤ N) (hr : 5 ≤ r) :
    3/r+1/N ≠ 1 := by
  have hp : 0 < N := by grind
  have hq : 0 < r := by grind
  have hm : 0 ≤ (N-3)*(r-5) := by
    exact Rat.mul_nonneg (by grind) (by grind)
  intro h
  have he : 3*N+r=N*r := by grind
  have hh : (N-1)*(r-3) = N*r-3*N-r+3 := by grind
  have hprod : 4 ≤ (N-1)*(r-3) := by
    have h1 : 2*(r-3) ≤ (N-1)*(r-3) := Rat.mul_le_mul_of_nonneg_right (by grind) (by grind)
    grind
  grind

#print axioms common_gap
#print axioms middle_strict
#print axioms high_strict
#print axioms two_value_root_sum
#print axioms two_value_roots
#print axioms skew_origin_obstruction
#print axioms delta_congruence
#print axioms minus_one_obstruction

end RepeatedPrimeRigidity4
