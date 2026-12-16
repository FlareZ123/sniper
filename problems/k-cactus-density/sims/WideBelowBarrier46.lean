import Std

/-! Finite algebraic and degree-moment core of the wider below-barrier
rigidity theorem. Analytic cycle sieves and limiting arguments are separate. -/
namespace WideBelowBarrier46

def sqSum (xs : List Int) : Int := (xs.map (fun x => x*x)).sum

theorem sqSum_le (xs : List Int) (K : Int)
    (hxs : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ K) : sqSum xs ≤ K * xs.sum := by
  induction xs with
  | nil => simp [sqSum]
  | cons x xs ih =>
    have hx := hxs x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y ∧ y ≤ K := by
      intro y hy
      exact hxs y (by simp [hy])
    have hh := ih ht
    have hp : x*x ≤ K*x := by
      exact Int.mul_le_mul_of_nonneg_right hx.2 hx.1
    simp [sqSum] at hh ⊢
    rw [Int.mul_add]
    have := Int.add_le_add hp hh
    grind

theorem sqSum_shift (xs : List Int) (g : Int) :
    sqSum (xs.map (fun x => g+x)) = (xs.length : Int)*g*g + 2*g*xs.sum + sqSum xs := by
  induction xs with
  | nil => simp [sqSum]
  | cons x xs ih =>
    simp [sqSum, List.map_map] at ih ⊢
    grind

-- The exact centered lower bound: retaining the common deficit term avoids
-- an O((2r-n)/sqrt(r)) loss in the second-order rigidity step.
theorem centered_identity (N r g k a b : Int) :
    N*(g+k) - (2*r*(g-1)+2*k*a+2*(k-g)*b) =
      N+(N-2*r)*(g-1)+k*(N-2*a)+2*(g-k)*b := by grind

theorem moment_rewrite (r q g k a b : Int)
    (hr : 2*r = q*g+2*a+2*b) :
    q*g*(g-1)+2*(g+k-1)*a+2*(k-1)*b =
      2*r*(g-1)+2*k*a+2*(k-g)*b := by grind

theorem centered_moment_bound (N r q g k a b M : Int)
    (hr : 2*r=q*g+2*a+2*b)
    (hm : M ≤ q*g*(g-1)+2*(g+k-1)*a+2*(k-1)*b) :
    N*(g+k)-M ≥ N+(N-2*r)*(g-1)+k*(N-2*a)+2*(g-k)*b := by
  have he := moment_rewrite r q g k a b hr
  rw [he] at hm
  rw [← centered_identity]
  omega

-- Large-S branch: upper bound the low-degree contribution by S/2.
theorem large_s_rewrite (r Q g S a b : Int)
    (hr : 2*r=Q+2*a+2*b) :
    4*Q*g+2*(2*g+3*S)*(a+b) =
      2*r*(2*g+3*S)+Q*(2*g-3*S) := by grind

theorem large_s_upper (r Q g S a b : Int)
    (hr : 2*r=Q+2*a+2*b) (hg : 0 ≤ g) (hs : 0 ≤ S) (hb : 0 ≤ b) :
    4*Q*g+2*(2*g+3*S)*a+4*S*b ≤
      2*r*(2*g+3*S)+Q*(2*g-3*S) := by
  rw [← large_s_rewrite r Q g S a b hr]
  have hp := Int.mul_nonneg (show 0 ≤ 4*g+2*S by omega) hb
  grind

-- For 0 < beta <= 1/3 and x=u/v >= 0, the limiting large-S
-- objective beats the clique's negative coefficient by this strict margin.
theorem cubic_sos (u v : Int) :
    4*u*u*u+v*v*(v-2*u) = (u+v)*(2*u-v)*(2*u-v)+u*v*v := by grind

theorem cubic_positive (u v : Int) (hu : 0 ≤ u) (hv : 0 < v) :
    0 < 4*u*u*u+v*v*(v-2*u) := by
  rw [cubic_sos]
  have hsq0 : 0 ≤ (2*u-v)*(2*u-v) := by
    by_cases h : 0 ≤ 2*u-v
    · exact Int.mul_nonneg h h
    · have hneg : 0 ≤ -(2*u-v) := by omega
      have hp := Int.mul_nonneg hneg hneg
      grind
  have hsq := Int.mul_nonneg (show 0 ≤ u+v by omega) hsq0
  by_cases hz : u=0
  · subst u
    have hp := Int.mul_pos (Int.mul_pos hv hv) hv
    grind
  · have hup : 0 < u := by omega
    have hpos := Int.mul_pos (Int.mul_pos hup hv) hv
    grind

theorem cubic_gap (u v p q : Int) (hu : 0 ≤ u) (hv : 0 < v)
    (hp : 0 < p) (hq : 3*p ≤ q) :
    0 < (q+p)*u*u*u + p*v*v*(v-2*u) := by
  have hc := cubic_positive u v hu hv
  have hcp := Int.mul_pos hp hc
  have hn := Int.mul_nonneg (show 0 ≤ q-3*p by omega) (Int.mul_nonneg (Int.mul_nonneg hu hu) hu)
  grind

-- The comparison margin at the integer transition remains strictly between
-- consecutive integers throughout the wider interval 3/4 <= lambda <= 1.
theorem root_interval (u v : Int) (hv : 0 < v) (hlo : 3*v ≤ 4*u) (hhi : u ≤ v) :
    12*v < 14*v+u ∧ 14*v+u < 16*v := by omega

theorem rounded_lower (k u v : Int) (hv : 0 < v) (hlo : 3*v ≤ 4*u) (_hhi : u ≤ v)
    (hk : k ≤ 3) : 4*v*k-(14*v+u) < 0 := by
  have hp := Int.mul_le_mul_of_nonneg_left hk (show 0 ≤ 4*v by omega)
  grind

theorem rounded_upper (k u v : Int) (hv : 0 < v) (_hlo : 3*v ≤ 4*u) (hhi : u ≤ v)
    (hk : 4 ≤ k) : 0 < 4*v*k-(14*v+u) := by
  have hp := Int.mul_le_mul_of_nonneg_left hk (show 0 ≤ 4*v by omega)
  grind

#print axioms sqSum_le
#print axioms sqSum_shift
#print axioms centered_identity
#print axioms moment_rewrite
#print axioms centered_moment_bound
#print axioms large_s_rewrite
#print axioms large_s_upper
#print axioms cubic_sos
#print axioms cubic_positive
#print axioms cubic_gap
#print axioms root_interval
#print axioms rounded_lower
#print axioms rounded_upper
end WideBelowBarrier46
