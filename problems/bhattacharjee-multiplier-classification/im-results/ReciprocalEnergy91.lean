import Std

namespace ReciprocalEnergy91

theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have hh := Int.mul_nonneg hn hn
    simpa only [Int.neg_mul_neg] using hh

theorem sq_bound19 (x : Int) (h : x*x ≤ 19) : -4 ≤ x ∧ x ≤ 4 := by
  constructor
  · by_cases hb : -4 ≤ x
    · exact hb
    · have h5 : 5 ≤ -x := by omega
      have hh := Int.mul_self_le_mul_self (a := 5) (b := -x) (by decide) h5
      simp only [Int.neg_mul_neg] at hh
      omega
  · by_cases hb : x ≤ 4
    · exact hb
    · have h5 : 5 ≤ x := by omega
      have hh := Int.mul_self_le_mul_self (a := 5) (b := x) (by decide) h5
      omega

-- The arithmetic obstruction at the outermost mismatch in the cubic case.
theorem cubic_outer (x y : Int) (h : 3*x+y=1) (hx : 3 ∣ x)
    (hy : y*y ≤ 19) : x=0 ∧ y=1 := by
  obtain ⟨k,hk⟩ := hx
  have hyb := sq_bound19 y hy
  omega

-- Exactly two off-grade coefficients use the entire interior energy.
theorem cubic_two (x y : Int) (hx : 3 ∣ x) (hy : 3 ∣ y)
    (hen : x*x+y*y≤18) (hs : x+y=6) :
    x=3 ∧ y=3 := by
  have hnx := sq_nonneg x
  have hny := sq_nonneg y
  have hxb := sq_bound19 x (by omega)
  have hyb := sq_bound19 y (by omega)
  obtain ⟨k,hk⟩ := hx
  obtain ⟨l,hl⟩ := hy
  omega

-- Ordinary and residue-class Parseval exclude zero or one off-grade term.
def cubicGrouped (t : Int) (merged : Bool) : Int :=
  if merged then (3+3*t)*(3+3*t)+(8-3*t)*(8-3*t)
  else 9+(8-3*t)*(8-3*t)+9*t*t

theorem cubic_grouped : ∀ t : Fin 3, ∀ b : Bool,
    cubicGrouped (Int.ofNat t.val - 1) b ≠ 31 ∧
    cubicGrouped (Int.ofNat t.val - 1) b ≠ 49 := by decide

-- Scalar core for the general mod-P reversal argument.
theorem square_pair (k l : Int) : (k+l)*(k+l) ≤ 2*(k*k+l*l) := by
  have h : 0 ≤ (k-l)*(k-l) := by
    by_cases h : 0 ≤ k-l
    · exact Int.mul_nonneg h h
    · have h' : 0 ≤ -(k-l) := by omega
      have hh := Int.mul_nonneg h' h'
      simpa only [Int.neg_mul_neg] using hh
  grind

theorem divisible_abs (P s : Int) (h : P ∣ s) :
    P * (s.natAbs : Int) ≤ s*s := by
  obtain ⟨k,hk⟩ := h
  by_cases hs : 0 ≤ s
  · rw [Int.natAbs_of_nonneg hs]
    by_cases hz : s=0
    · simp [hz]
    · have hps : P ≤ s := Int.le_of_dvd (by omega) ⟨k,hk⟩
      exact Int.mul_le_mul_of_nonneg_right hps hs
  · have hn : 0 ≤ -s := by omega
    have ha := Int.natAbs_of_nonneg hn
    rw [Int.natAbs_neg] at ha
    rw [ha]
    have hd : P ∣ -s := ⟨-k, by rw [hk]; grind⟩
    have hps : P ≤ -s := Int.le_of_dvd (by omega) hd
    have hh := Int.mul_le_mul_of_nonneg_right hps hn
    simpa only [Int.neg_mul_neg] using hh

-- Abstract conclusion once the two sums have been bounded.
theorem energy_rigid (P C e a : Int) (hp : 0 < P) (he : 0 ≤ e)
    (ha : 0 ≤ a) (hthreshold : 2*C < P*P)
    (h1 : P*a ≤ 4*e) (h2 : 2*P*e ≤ C*a) : e=0 := by
  by_cases hz : e=0
  · exact hz
  · have hepos : 0 < e := by omega
    by_cases haz : a=0
    · rw [haz,Int.mul_zero] at h2
      have hh := Int.mul_pos (show 0 < 2*P by omega) hepos
      omega
    · have hapos : 0 < a := by omega
      have h3 := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ P by omega)
      have h4 := Int.mul_le_mul_of_nonneg_left h2 (show 0 ≤ (2:Int) by decide)
      have h5 := Int.mul_lt_mul_of_pos_right hthreshold hapos
      have h6 : P*P*a ≤ 2*C*a := calc
        P*P*a = P*(P*a) := by grind
        _ ≤ P*(4*e) := h3
        _ = 2*(2*P*e) := by grind
        _ ≤ 2*(C*a) := h4
        _ = 2*C*a := by grind
      omega

-- Binomial rows of the all-orbit high-lag rigidity criterion.
def lowPair (P c S R : Nat) : Bool := P > c && (P-c)^2+2+(S-c)+P > R

theorem high_lag_small :
    (7^2 > (19:Nat)) ∧ lowPair 7 1 7 19 = true ∧ lowPair 7 3 3 9 = true ∧
    (11^2 > (69:Nat)) ∧ lowPair 11 1 15 69 = true ∧ lowPair 11 4 10 52 = true := by decide

#print axioms cubic_outer
#print axioms cubic_two
#print axioms cubic_grouped
#print axioms square_pair
#print axioms divisible_abs
#print axioms energy_rigid
#print axioms high_lag_small
end ReciprocalEnergy91
