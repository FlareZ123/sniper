import Std
set_option maxHeartbeats 1500000
set_option exponentiation.threshold 1000
namespace NineSquare80

def poly (x h : Int) := 1+3*x-2*x*x+x*(x-1)*(x-2)*h

theorem pos_growth (x h : Int) (hx : x ≥ 4) : poly x h > x ∨ poly x h < -x := by
  have h1 : 0 ≤ x*(x-1) := Int.mul_nonneg (by omega) (by omega)
  have hq : 0 ≤ x*(x-1)*(x-2) := Int.mul_nonneg h1 (by omega)
  have hp : 1+3*x-2*x*x < -x := by
    have ht := Int.mul_nonneg (show 0 ≤ x by omega) (show 0 ≤ x-4 by omega)
    grind
  have hsum : 1+3*x-2*x*x+x*(x-1)*(x-2) > x := by
    have ht := Int.mul_nonneg h1 (show 0 ≤ x-4 by omega)
    grind
  by_cases hh : h ≥ 1
  · left
    have ht := Int.mul_nonneg hq (show 0 ≤ h-1 by omega)
    unfold poly
    grind
  · right
    have ht := Int.mul_nonneg hq (show 0 ≤ -h by omega)
    unfold poly
    grind

theorem neg_growth (n h : Int) (hn : n ≥ 4) : poly (-n) h > n ∨ poly (-n) h < -n := by
  have h1 : 0 ≤ n*(n+1) := Int.mul_nonneg (by omega) (by omega)
  have hq : 0 ≤ n*(n+1)*(n+2) := Int.mul_nonneg h1 (by omega)
  have hp : 1-3*n-2*n*n < -n := by
    have ht := Int.mul_nonneg (show 0≤n by omega) (show 0≤n by omega)
    grind
  have hsum : 1-3*n-2*n*n+n*(n+1)*(n+2) > n := by
    have ht := Int.mul_nonneg h1 (show 0 ≤ n-2 by omega)
    have ht2 := Int.mul_nonneg (show 0 ≤ n by omega) (show 0 ≤ n-4 by omega)
    grind
  by_cases hh : h ≤ -1
  · left
    have ht := Int.mul_nonneg hq (show 0 ≤ -h-1 by omega)
    unfold poly
    grind
  · right
    have ht := Int.mul_nonneg hq (show 0 ≤ h by omega)
    unfold poly
    grind

theorem b_min (B : Int) (hB : B>0) (hne : B≠2) (h6 : B%6=2) (h8 : B%8=2) : B≥26 := by omega

theorem coeff_bound (B x h h0 k : Int) (hB : B≥26) (h0B : 6*h0= -B-4)
    (hx : x≥B ∨ x≤-B) (hh : h≤0) (hcon : h-h0=k*(x+1)) : h≤h0 := by
  by_cases hh0 : h ≤ h0
  · exact hh0
  · exfalso
    have hp : h-h0>0 := by omega
    have hb : h-h0<B-1 := by omega
    rcases hx with hx | hx
    · have hk : k≥1 := by
        by_cases hk0 : k≥1
        · exact hk0
        · have ht := Int.mul_nonneg (show 0≤ -k by omega) (show 0≤ x+1 by omega)
          grind
      have ht := Int.mul_nonneg (show 0≤k-1 by omega) (show 0≤x+1 by omega)
      grind
    · have hk : k≤-1 := by
        by_cases hk0 : k≤-1
        · exact hk0
        · have ht := Int.mul_nonneg (show 0≤k by omega) (show 0≤ -x-1 by omega)
          grind
      have ht := Int.mul_nonneg (show 0≤ -k-1 by omega) (show 0≤ -x-1 by omega)
      grind

theorem cubic_positive (x h : Int) (hx : x≥26) (hh : h≤-5) : -poly x h ≥ 4*x^3 := by
  have h1 : 0≤x*(x-1) := Int.mul_nonneg (by omega) (by omega)
  have hq : 0≤x*(x-1)*(x-2) := Int.mul_nonneg h1 (by omega)
  have ht := Int.mul_nonneg hq (show 0≤-h-5 by omega)
  have ht2 := Int.mul_nonneg (show 0≤x by omega) (show 0≤x-15 by omega)
  have hp : 0≤x*x-15*x+10 := by grind
  have hp2 := Int.mul_nonneg (show 0≤x by omega) hp
  have hp3 : 1+3*x-2*x*x≤0 := by grind
  unfold poly
  grind

theorem cubic_negative (n h : Int) (hn : n≥26) (hh : h≤-5) : poly (-n) h ≥ 4*n^3 := by
  have h1 : 0≤n*(n+1) := Int.mul_nonneg (by omega) (by omega)
  have hq : 0≤n*(n+1)*(n+2) := Int.mul_nonneg h1 (by omega)
  have ht := Int.mul_nonneg hq (show 0≤-h-5 by omega)
  have hn2 := Int.mul_nonneg (show 0≤n by omega) (show 0≤n by omega)
  have ht2 := Int.mul_nonneg (show 0≤n by omega) hn2
  unfold poly
  grind

def grow (x : Nat) : Nat := 4*x^3

theorem bound_digits : grow (grow (grow (grow (grow 26)))) = 4^121*26^243 ∧ 4^121*26^243 ≥ 10^416 := by decide

#print axioms pos_growth
#print axioms neg_growth
#print axioms b_min
#print axioms coeff_bound
#print axioms cubic_positive
#print axioms cubic_negative
#print axioms bound_digits
end NineSquare80
