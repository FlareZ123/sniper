import Std

set_option maxHeartbeats 1500000

namespace SquareLift80

def geom (a : Int) : Nat → Int
  | 0 => 0
  | n+1 => geom a n + a^n

theorem geom_identity (a : Int) (n : Nat) : (a-1)*geom a n = a^n-1 := by
  induction n with
  | zero => simp [geom]
  | succ n ih => simp only [geom, Int.pow_succ]; grind

theorem geom_modular (a p : Int) (n : Nat) (h : p ∣ geom a n) : p ∣ a^n-1 := by
  obtain ⟨k,hk⟩ := h
  exact ⟨(a-1)*k, by have := geom_identity a n; grind⟩

theorem divide_three_roots (x d a b H k : Int)
    (hd : d ≠ 0)
    (h : d*(a-b) = H^2*(x-(x+d))*(x-(x+d+d*a))*(x-(x+d+d*a+d*a*b))*k) :
    ∃ c : Int, a-b=H^2*d^2*(1+a)*(1+a+a*b)*c := by
  refine ⟨-k, ?_⟩
  have he : d*(a-b)=d*(H^2*d^2*(1+a)*(1+a+a*b)*(-k)) := by grind
  exact Int.eq_of_mul_eq_mul_left hd he

theorem plateau_bound (a b : Int) (ha : a ≤ -2 ∨ 2 ≤ a)
    (hb : b ≤ -3 ∨ 3 ≤ b) : b.natAbs ≤ (1+a+a*b).natAbs := by
  -- Four sign quadrants; nonlinear bounds follow from a,b separated from zero.
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · have hh : 1+a+a*b ≥ -b := by
      have hm : 0 ≤ (-a-2)*(-b-1) := Int.mul_nonneg (by omega) (by omega)
      grind
    omega
  · have hh : 1+a+a*b ≤ -b := by
      have hm : 0 ≤ (-a-2)*(b+1) := Int.mul_nonneg (by omega) (by omega)
      grind
    omega
  · have hh : 1+a+a*b ≤ b := by
      have hm : 0 ≤ (a-2)*(-b-1) := Int.mul_nonneg (by omega) (by omega)
      grind
    omega
  · have hh : 1+a+a*b ≥ b := by
      have hm : 0 ≤ (a-2)*(b+1) := Int.mul_nonneg (by omega) (by omega)
      grind
    omega

theorem change_growth (H c : Int) (hH : H ≥ 11) (hc : c ≥ 2) :
    (H-1)*c-H > c := by
  have hm : 0 ≤ (H-2)*(c-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem change_quadratic_growth (H d e c : Int)
    (hH : H ≥ 11) (hd : d ≥ 2*e) (he : e ≥ 1) (hc : c ≤ d) :
    3*(H*(d-e)-c) ≥ H*d := by
  have h1 : 0 ≤ H*(d-2*e) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (H-6)*d := Int.mul_nonneg (by omega) (by omega)
  grind

theorem anchor_far (K C : Int) (hK : K ≥ 44) (hC : 11*C ≤ 2*K^2) :
    K^3 > 24*C+8*K := by
  have hm : 0 ≤ (K-44)*K^2 := Int.mul_nonneg (by omega) (by have hn : 0 ≤ K*K := Int.mul_nonneg (by omega) (by omega); grind)
  have hs : K^2 ≥ 44*K := by
    have hx : 0 ≤ K*(K-44) := Int.mul_nonneg (by omega) (by omega)
    grind
  grind

theorem anchor_near (K C : Int) (hK : K ≥ 44) (hC : 11*C ≤ 2*K^2) :
    (K-1)^2 > 3*C+K := by
  have hm : 0 ≤ K*(K-44) := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms geom_identity
#print axioms geom_modular
#print axioms divide_three_roots
#print axioms plateau_bound
#print axioms change_growth
#print axioms change_quadratic_growth
#print axioms anchor_far
#print axioms anchor_near
end SquareLift80
