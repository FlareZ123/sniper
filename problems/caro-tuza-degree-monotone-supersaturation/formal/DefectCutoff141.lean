import Lean
namespace DefectCutoff141

-- All declarations below are exact scalar lemmas, not the graph bridge.
theorem oddThirdBound (n t : Int) (hn : 0 < n)
    (h : 4*n*n*(t-6) <= n*n+36*n-121) : t <= 6 := by
  by_cases ht : t <= 6
  · exact ht
  · exfalso
    have ht1 : 1 <= t-6 := by omega
    have hnn : 0 <= 4*n*n := Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) (by omega)
    have hp := Int.mul_le_mul_of_nonneg_left ht1 hnn
    simp at hp
    have hs : 0 <= (n-6)*(n-6) := by
      simpa [Int.pow_succ] using Int.sq_nonneg (n-6)
    have he : 4*n*n - (n*n+36*n-121) = 3*((n-6)*(n-6))+13 := by grind
    have hsp := Int.mul_nonneg (show 0 <= (3:Int) by decide) hs
    omega

theorem evenThirdBound8 (M t : Int) (hM : 5 <= M)
    (h : M*M*(t-7) <= 9*M-4) : t <= 8 := by
  by_cases ht : t <= 8
  · exact ht
  · exfalso
    have hn : 0 <= M := by omega
    have hsq : 0 <= M*M := Int.mul_nonneg hn hn
    have hp := Int.mul_le_mul_of_nonneg_left (show 2 <= t-7 by omega) hsq
    have hq := Int.mul_le_mul_of_nonneg_right hM hn
    have he : M*M*2 = 2*(M*M) := by grind
    rw [he] at hp
    omega

theorem evenThirdBound7 (M t : Int) (hM : 9 <= M)
    (h : M*M*(t-7) <= 9*M-4) : t <= 7 := by
  by_cases ht : t <= 7
  · exact ht
  · exfalso
    have hn : 0 <= M := by omega
    have hsq : 0 <= M*M := Int.mul_nonneg hn hn
    have hp := Int.mul_le_mul_of_nonneg_left (show 1 <= t-7 by omega) hsq
    simp at hp
    have hq := Int.mul_le_mul_of_nonneg_right hM hn
    omega

-- Loss from deletion-touched singletons and bad-edge successor singletons.
theorem improvedSelectionLoss (m t E W : Int)
    (hm : 0 <= m) (ht : 0 <= t) (hE : E <= t) (hW : W <= 2*m) :
    2*m*(t+E)+2*t*W <= 8*m*t := by
  have he := Int.mul_le_mul_of_nonneg_left (show t+E <= 2*t by omega) (show 0 <= 2*m by omega)
  have hw := Int.mul_le_mul_of_nonneg_left hW (show 0 <= 2*t by omega)
  have h1 : 2*m*(2*t) = 4*(m*t) := by grind
  have h2 : 2*t*(2*m) = 4*(m*t) := by grind
  have h3 : 8*m*t = 8*(m*t) := by grind
  rw [h1] at he
  rw [h2] at hw
  rw [h3]
  omega

theorem improvedDefectCharge (r t m L E H W : Int)
    (hr : 0 <= r) (_ht : 0 <= t) (hm : 0 <= m) (hL : 0 <= L) (hE : 0 <= E)
    (hEt : E <= t) (hW : W <= 4*m+2*E+L*t)
    (hHm : 8*t+4*r <= H) (hHL : (r+2)*t <= H) (hHE : 2*r <= H) :
    8*m*t+L*(t+E)+r*W <= H*(m+L+E) := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show t+E <= 2*t by omega) hL
  have h2 := Int.mul_le_mul_of_nonneg_left hW hr
  have h3 := Int.mul_le_mul_of_nonneg_right hHm hm
  have h4 := Int.mul_le_mul_of_nonneg_right hHL hL
  have h5 := Int.mul_le_mul_of_nonneg_right hHE hE
  have he : 8*m*t+L*(2*t)+r*(4*m+2*E+L*t) = (8*t+4*r)*m+(r+2)*t*L+2*r*E := by grind
  have hf : H*(m+L+E) = H*m+H*L+H*E := by grind
  rw [hf]
  omega

theorem uniformChargeConstant (r t T h : Int) (hr : 0 <= r) (_ht : 0 <= t)
    (hT : t <= T) (hrT : 4*r <= T) (hh9 : 9 <= h) (hhr : r+2 <= h) :
    8*t+4*r <= h*T ∧ (r+2)*t <= h*T ∧ 2*r <= h*T := by
  have hT0 : 0 <= T := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hh9 hT0
  have h2 := Int.mul_le_mul_of_nonneg_left hT (show 0 <= r+2 by omega)
  have h3 := Int.mul_le_mul_of_nonneg_right hhr hT0
  constructor
  · omega
  constructor
  · omega
  · omega

#print axioms oddThirdBound
#print axioms evenThirdBound8
#print axioms evenThirdBound7
#print axioms improvedSelectionLoss
#print axioms improvedDefectCharge
#print axioms uniformChargeConstant
end DefectCutoff141
