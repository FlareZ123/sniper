import Lean
namespace EqualDisplacement109
open Int

theorem centered_identity (N K R : Int) :
    (N*K-R^2+5)*(N*K+R^2-5) =
    (N^2-1)*(K^2-1)-(R^2-1)*(R^2-9)+N^2+K^2-17 := by grind

theorem d_lower (N K R : Int) (hr : R=N-K+1) :
    N^2+K^2-17-(N*K+R^2-5) = (N-2)*(K-2)+4*K-17 := by grind

theorem d_upper (N K R : Int) (hr : R=N-K+1) :
    2*(N*K+R^2-5)-(N^2+K^2-17)=(N-K+2)^2+5 := by grind

theorem centered_no_t2 (N K R : Int) (hn : 9 ≤ N) (hk : 5 ≤ K)
    (hr : R=N-K+1) (hR : 5 ≤ R)
    (h : (N^2-1)*(K^2-1)=(R^2-1)*(R^2-9)) : False := by
  let d := N*K-R^2+5
  let w := N*K+R^2-5
  let v := N^2+K^2-17
  have hw : 0 < w := by
    have hnk : 0 ≤ N*K := Int.mul_nonneg (by omega) (by omega)
    have hrr : 0 ≤ R*(R-5) := Int.mul_nonneg (by omega) (by omega)
    dsimp [w]; grind
  have hdw : d*w=v := by
    dsimp [d,w,v]
    rw [centered_identity]
    omega
  have hlo : w < v := by
    have hid := d_lower N K R hr
    have hmul : 0 ≤ (N-2)*(K-2) := Int.mul_nonneg (by omega) (by omega)
    dsimp [w,v]; omega
  have hhi : v < 2*w := by
    have hid := d_upper N K R hr
    have hsq : 0 ≤ (N-K+2)^2 := by
      rw [Int.pow_succ, Int.pow_one]
      by_cases hs : 0 ≤ N-K+2
      · exact Int.mul_nonneg hs hs
      · have hh := Int.mul_nonneg (a := -(N-K+2)) (b := -(N-K+2)) (by omega) (by omega)
        simpa [Int.neg_mul, Int.mul_neg] using hh
    dsimp [w,v]; omega
  by_cases hd : d ≤ 1
  · have hh := Int.mul_le_mul_of_nonneg_right hd (Int.le_of_lt hw)
    omega
  · have hd' : 2 ≤ d := by omega
    have hh := Int.mul_le_mul_of_nonneg_right hd' (Int.le_of_lt hw)
    omega

theorem no_t2 (n k : Int) (hn : 5 ≤ n) (hk : 1 ≤ k)
    (hmax : k ≤ n-4)
    (h : n*(n-1)*(k+1)*(k+2) = (n-k)*(n-k-1)*(n-k-2)*(n-k-3)) : False := by
  apply centered_no_t2 (2*n-1) (2*k+3) (2*(n-k)-3)
  · omega
  · omega
  · omega
  · omega
  · grind
#print axioms centered_identity
#print axioms d_lower
#print axioms d_upper
#print axioms centered_no_t2
#print axioms no_t2
theorem lattice_gap (D t : Int) (hlo : -(5*t*t+1)-1 < 6*D)
    (hhi : 6*D < -(5*t*t+1)) : False := by omega
theorem center_relation (N K R : Int) (h : R=N-K+1) :
    N^2+K^2=(R-1)^2+2*N*K := by grind
theorem C_relation (t : Int) :
    3*(t^2-1)-2*((2*t)^2-1)=-(5*t^2+1) := by grind
#print axioms lattice_gap
#print axioms center_relation
#print axioms C_relation
end EqualDisplacement109
