import Std
namespace SupportSecond73

-- A fibre over one common coordinate has at most its two residual
-- capacities minus the original capacity. This is the product bound.
theorem common_fibre (r a b c : Int) (hr : 0 ≤ r)
    (_ha : 0 ≤ a) (_hb : 0 ≤ b) (_hc : 0 ≤ c)
    (har : a ≤ r) (hbr : b ≤ r) (h : c ≤ a+b-r) : r*c ≤ a*b := by
  have p := Int.mul_nonneg (show 0 ≤ r-a by omega) (show 0 ≤ r-b by omega)
  have q := Int.mul_nonneg hr (show 0 ≤ a+b-r-c by omega)
  grind

-- Pair weights are u*v - delta*(delta+1)/2. The deficit triangle
-- alpha+beta <= u+gamma implies the normalized pair-weight triangle.
theorem deficit_base (u a b g : Int) (hu : 1 ≤ u)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hg : 0 ≤ g)
    (hau : a ≤ u) (hbu : b ≤ u) (htri : a+b ≤ u+g) :
    0 ≤ a*b*(2*u-a-b-2)+u*g*(g+1) := by
  by_cases hh : a+b ≤ 2*u-2
  · have p := Int.mul_nonneg (Int.mul_nonneg ha hb) (show 0 ≤ 2*u-a-b-2 by omega)
    have q := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ u by omega) hg) (show 0 ≤ g+1 by omega)
    omega
  · by_cases he : a+b=2*u
    · have h1 : a=u := by omega
      have h2 : b=u := by omega
      subst a; subst b
      have hhg : u≤g := by omega
      have p := Int.mul_nonneg (show 0 ≤ u by omega) (show 0 ≤ g-u by omega)
      have q := Int.mul_nonneg (show 0 ≤ g+1 by omega) (show 0 ≤ u*(g-u) by exact p)
      have z := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ u by omega) (show 0 ≤ u by omega)) (show 0 ≤ u-1 by omega)
      have t := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ u by omega) (show 0 ≤ u by omega)) (show 0 ≤ g-u by omega)
      grind
    · have hsum : a+b=2*u-1 := by omega
      have hab : (a=u ∧ b=u-1) ∨ (a=u-1 ∧ b=u) := by omega
      rcases hab with hab|hab
      all_goals
        obtain ⟨hA,hB⟩ := hab
        rw [hA,hB]
        have hg' : u-1≤g := by omega
        have p := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ u by omega) (show 0 ≤ g-u+1 by omega)) (show 0 ≤ g+1 by omega)
        have q := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ u by omega) (show 0 ≤ u-1 by omega)) (show 0 ≤ g by omega)
        grind

theorem pair_metric (u v w a b g : Int) (hu : 1 ≤ u)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hg : 0 ≤ g)
    (hau : a ≤ u) (hbu : b ≤ u) (hav : a ≤ v) (hbw : b ≤ w)
    (htri : a+b ≤ u+g) :
    w*a*(a+1)+v*b*(b+1) ≤ 2*u*v*w+u*g*(g+1) := by
  have base := deficit_base u a b g hu ha hb hg hau hbu htri
  have p := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ v-a by omega) hb) (show 0 ≤ 2*u-b-1 by omega)
  have q := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ w-b by omega) ha) (show 0 ≤ 2*u-a-1 by omega)
  have z := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ 2*u by omega) (show 0 ≤ v-a by omega)) (show 0 ≤ w-b by omega)
  grind

-- Four distances are cross-edges between the two shortest disjoint edges.
theorem metric_opposite (a b c d e f L : Int)
    (ha : 0 ≤ a) (haf : a ≤ f) (hfb : f ≤ b) (hfc : f ≤ c)
    (hfd : f ≤ d) (hfe : f ≤ e)
    (hL : 2*L ≤ (a+f)*(b+c+d+e)) :
    3*L ≤ 4*(a*f+b*e+c*d) := by
  have p := Int.mul_nonneg (show 0 ≤ f by omega) (show 0 ≤ f-a by omega)
  have q := Int.mul_nonneg (show 0 ≤ 5*f-3*a by omega) (show 0 ≤ b+c+d+e-4*f by omega)
  have r := Int.mul_nonneg (show 0 ≤ b-f by omega) (show 0 ≤ e-f by omega)
  have s := Int.mul_nonneg (show 0 ≤ c-f by omega) (show 0 ≤ d-f by omega)
  grind

-- The two shortest edges share a vertex; only four triangle inequalities needed.
theorem metric_adjacent (a b c d e f L : Int)
    (ha : 0 ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (hbd : b ≤ d)
    (hbe : b ≤ e) (hbf : b ≤ f)
    (h1 : f ≤ b+c) (h2 : f ≤ d+e) (h3 : e ≤ a+c) (h4 : d ≤ a+b)
    (hL : 3*L ≤ 3*a*b+a*c+2*a*e+3*b*c+d*e+2*d*f) :
    3*L ≤ 4*(a*f+b*e+c*d) := by
  have p := Int.mul_nonneg (show 0 ≤ 2*b-a by omega) (show 0 ≤ e-b by omega)
  have q := Int.mul_nonneg (show 0 ≤ b-a by omega) (show 0 ≤ b+c-f by omega)
  have r := Int.mul_nonneg (show 0 ≤ b-a by omega) (show 0 ≤ d+e-f by omega)
  have s := Int.mul_nonneg (show 0 ≤ c-b by omega) (show 0 ≤ d-b by omega)
  have t := Int.mul_nonneg (show 0 ≤ d-b by omega) (show 0 ≤ a+c-e by omega)
  have u := Int.mul_nonneg (show 0 ≤ f-b by omega) (show 0 ≤ a+b-d by omega)
  grind

-- For each triangle one may choose any product of two different sides.
-- This is the exact numerical form needed by the support-count application.
theorem metric_adjacent_full (a b c d e f x y z w : Int)
    (ha : 0 ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (hbd : b ≤ d)
    (hbe : b ≤ e) (hbf : b ≤ f)
    (h1 : f ≤ b+c) (h2 : f ≤ d+e) (h3 : e ≤ a+c) (h4 : d ≤ a+b)
    (hx : x ≤ a*b) (hy1 : y ≤ a*c) (hy2 : y ≤ a*e)
    (hz : z ≤ b*c) (hw1 : w ≤ d*e) (hw2 : w ≤ d*f) :
    3*(x+y+z+w) ≤ 4*(a*f+b*e+c*d) := by
  apply metric_adjacent a b c d e f (x+y+z+w) ha hab hbc hbd hbe hbf h1 h2 h3 h4
  grind

theorem metric_opposite_full (a b c d e f x y z w : Int)
    (ha : 0 ≤ a) (haf : a ≤ f) (hfb : f ≤ b) (hfc : f ≤ c)
    (hfd : f ≤ d) (hfe : f ≤ e)
    (hx1 : x ≤ a*b) (hx2 : x ≤ a*d) (hy1 : y ≤ a*c) (hy2 : y ≤ a*e)
    (hz1 : z ≤ f*b) (hz2 : z ≤ f*c) (hw1 : w ≤ f*d) (hw2 : w ≤ f*e) :
    3*(x+y+z+w) ≤ 4*(a*f+b*e+c*d) := by
  apply metric_opposite a b c d e f (x+y+z+w) ha haf hfb hfc hfd hfe
  grind

-- The final double-count and Cauchy step, with no division.
-- C is c2^2; Q,J,K are diagonal, adjacent and disjoint edge-product sums.
-- D2 is the sum of the squared weighted degrees.
theorem aggregate (n C Q J K D2 P : Int) (hn : 3 ≤ n)
    (hC : C=Q+2*J+2*K) (hD : D2=2*Q+2*J)
    (hQ : 2*C ≤ n*(n-1)*Q) (hCS : 4*C ≤ n*D2)
    (hP : 3*P ≤ 3*J+4*K) :
    3*(n-1)*P ≤ 2*(n-2)*C := by
  have p := Int.mul_nonneg (show 0 ≤ n-1 by omega) (show 0 ≤ 3*J+4*K-3*P by omega)
  have q := Int.mul_nonneg (show 0 ≤ n-1 by omega) (show 0 ≤ n*D2-4*C by omega)
  have hId : 2*n*(2*(n-1)*Q+(n-1)*J-2*C) =
      2*(n*(n-1)*Q-2*C)+(n-1)*(n*D2-4*C) := by
    rw [hD]
    grind
  have h : 0 ≤ 2*n*(2*(n-1)*Q+(n-1)*J-2*C) := by
    rw [hId]
    omega
  have hh : 0 ≤ 2*(n-1)*Q+(n-1)*J-2*C :=
    Int.nonneg_of_mul_nonneg_right h (by omega)
  have hId2 : 2*(n-2)*C-3*(n-1)*P =
      (2*(n-1)*Q+(n-1)*J-2*C)+(n-1)*(3*J+4*K-3*P) := by
    rw [hC]
    grind
  have hh2 : 0 ≤ 2*(n-2)*C-3*(n-1)*P := by
    rw [hId2]
    exact Int.add_nonneg hh p
  omega

-- Any stronger order of ULC implies a weaker one (cross-multiplied form).
theorem ulc_order_monotone (q n k X Y : Int) (hk : 1 ≤ k)
    (hq : k+1 ≤ q) (hn : q ≤ n) (hY : 0 ≤ Y)
    (h : (k+1)*(q-k+1)*Y ≤ k*(q-k)*X) :
    (k+1)*(n-k+1)*Y ≤ k*(n-k)*X := by
  have p := Int.mul_nonneg (show 0 ≤ n-k by omega) (show 0 ≤ k*(q-k)*X-(k+1)*(q-k+1)*Y by omega)
  have r := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ k+1 by omega) (show 0 ≤ n-q by omega)) hY
  have hh : 0 ≤ (q-k)*(k*(n-k)*X-(k+1)*(n-k+1)*Y) := by grind
  have t := Int.nonneg_of_mul_nonneg_right hh (show 0 < q-k by omega)
  omega

#print axioms common_fibre
#print axioms deficit_base
#print axioms pair_metric
#print axioms metric_opposite_full
#print axioms metric_adjacent_full
#print axioms aggregate
#print axioms ulc_order_monotone
end SupportSecond73
