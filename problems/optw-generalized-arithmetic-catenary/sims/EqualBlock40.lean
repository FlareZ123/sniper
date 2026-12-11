import Std

namespace EqualBlock40

def ceilD (x k : Int) : Int := -((-x)/k)

theorem ceil_le_iff (x k m : Int) (hk : 0<k) : ceilD x k<=m ↔ x<=m*k := by
  unfold ceilD
  have H := Int.le_ediv_iff_mul_le (a := -m) (b := -x) hk
  rw [Int.neg_mul] at H
  omega

theorem ceil_mono (x y k : Int) (hk : 0<k) (hxy : x<=y) : ceilD x k<=ceilD y k := by
  apply (ceil_le_iff x k (ceilD y k) hk).2
  exact Int.le_trans hxy ((ceil_le_iff y k (ceilD y k) hk).1 (Int.le_refl _))

def minCount (K t m : Int) : Int := max t (max (ceilD m K) (t+ceilD (-m) K))
def lo (m : Int) : Int := max 0 m
def hi (K t m y : Int) : Int := min (K*y) (m+K*(y-t))

/-- The actual feasible residual index sums for a primitive same-length trade. -/
def trade (K t m y W : Int) : Prop := t<=y ∧ 0<=W ∧ W<=K*y ∧ 0<=W-m ∧ W-m<=K*(y-t)

theorem trade_iff_interval (K t m y W : Int) :
    trade K t m y W ↔ t<=y ∧ lo m<=W ∧ W<=hi K t m y := by
  unfold trade lo hi
  omega

/-- Exact minimum left block count, not a relaxation of the word constraints. -/
theorem exists_trade_iff (K t m y : Int) (hK : 0<K) (ht : 0<=t) :
    (∃ W, trade K t m y W) ↔ minCount K t m<=y := by
  have H1 := ceil_le_iff m K y hK
  have H2 := ceil_le_iff (-m) K (y-t) hK
  have hk0 (a : Int) (ha : 0<=a) : 0<=K*a := Int.mul_nonneg (by omega) ha
  constructor
  · rintro ⟨W,hy,h0,h1,h2,h3⟩
    have hb1 : m<=y*K := by rw [Int.mul_comm];omega
    have hb2 : -m<=(y-t)*K := by rw [Int.mul_comm];omega
    have hc1 := H1.2 hb1
    have hc2 := H2.2 hb2
    unfold minCount
    omega
  · intro H
    unfold minCount at H
    have hyt : t<=y := by omega
    have h0 := hk0 y (by omega)
    have h1 := hk0 (y-t) (by omega)
    have hc1 := H1.1 (by omega)
    have hc2 := H2.1 (by omega)
    rw [Int.mul_comm y K] at hc1
    rw [Int.mul_comm (y-t) K] at hc2
    refine ⟨max 0 m, hyt,by omega,by omega,by omega,?_⟩
    omega

/-- The minimal trade always has an actual residual index sum. -/
theorem seed_nonempty (K t m : Int) (hK : 0<K) (ht : 0<=t) :
    lo m<=hi K t m (minCount K t m) := by
  obtain ⟨W,hW⟩ := (exists_trade_iff K t m (minCount K t m) hK ht).2 (Int.le_refl _)
  have hh := (trade_iff_interval K t m (minCount K t m) W).1 hW
  omega

/-- At the minimum count the admissible W interval contains at most K integers. -/
theorem seed_width (K t m : Int) (hK : 0<K) (ht : 0<=t) :
    hi K t m (minCount K t m)-lo m<K := by
  let y := minCount K t m
  have hy : t<=y := by dsimp [y,minCount];omega
  by_cases he : y=t
  · change hi K t m y-lo m<K
    rw [he]
    unfold hi lo
    simp
    omega
  · change hi K t m y-lo m<K
    by_cases hn : hi K t m y-lo m<K
    · exact hn
    · exfalso
      have hhi : hi K t m (y-1)=hi K t m y-K := by
        unfold hi
        simp only [Int.mul_sub,Int.mul_one]
        omega
      have hh : lo m<=hi K t m (y-1) := by omega
      have H := (trade_iff_interval K t m (y-1) (lo m)).2 ⟨by omega,Int.le_refl _,hh⟩
      have hy' := (exists_trade_iff K t m (y-1) hK ht).1 ⟨lo m,H⟩
      change y<=y-1 at hy'
      omega

/-- A longer integral multiple of the primitive displacement is not cheaper. -/
theorem multiple_not_cheaper (K t m s : Int) (hK : 0<K) (ht : 0<=t) (hs : 1<=s) :
    minCount K t m<=minCount K (s*t) (s*m) := by
  have hst : t<=s*t := by
    have H := Int.mul_le_mul_of_nonneg_right hs ht
    simpa using H
  have c0 := (ceil_le_iff 0 K 0 hK).2 (by simp)
  by_cases hm : 0<=m
  · have hm1 : m<=s*m := by
      have H := Int.mul_le_mul_of_nonneg_right hs hm
      simpa using H
    have hc1 := ceil_mono m (s*m) K hK hm1
    have hn0 := (ceil_le_iff (-m) K 0 hK).2 (by simp;omega)
    unfold minCount
    omega
  · have hnm : 0<= -m := by omega
    have hm1 : -m<= -(s*m) := by
      have H := Int.mul_le_mul_of_nonneg_right hs hnm
      rw [Int.one_mul,Int.mul_neg] at H
      exact H
    have hc1 := ceil_mono (-m) (-(s*m)) K hK hm1
    have hn0 := (ceil_le_iff m K 0 hK).2 (by simp;omega)
    unfold minCount
    omega

/-- Affine nonnegativity on an integer interval follows from its two endpoints. -/
theorem affine_between (a b s T : Int) (hs : 0<=s) (hT : s<=T) (h0 : 0<=a) (h1 : 0<=a+b*T) :
    0<=a+b*s := by
  by_cases hb : 0<=b
  · have H := Int.mul_nonneg hb hs
    omega
  · have H := Int.mul_le_mul_of_nonpos_left (by omega : b<=0) hT
    omega

/-- Every intervening integer state on the same-length primitive line is feasible. -/
def feasible (K z y W : Int) : Prop := 0<=z ∧ 0<=y ∧ 0<=W ∧ W<=K*y

theorem intermediate_state (K z y W t m T s : Int) (hs : 0<=s) (hT : s<=T)
    (left : feasible K z y W) (right : feasible K (z+t*T) (y-t*T) (W-m*T)) :
    feasible K (z+t*s) (y-t*s) (W-m*s) := by
  have hz := affine_between z t s T hs hT left.1 right.1
  have hy := affine_between y (-t) s T hs hT left.2.1 (by rw [Int.neg_mul];have := right.2.1;omega)
  have hw := affine_between W (-m) s T hs hT left.2.2.1 (by rw [Int.neg_mul];have := right.2.2.1;omega)
  have hcap := affine_between (K*y-W) (m-K*t) s T hs hT (by have := left.2.2.2;omega) (by
    have H := right.2.2.2
    simp only [Int.mul_sub,← Int.mul_assoc] at H ⊢
    simp only [Int.sub_mul]
    omega)
  refine ⟨hz,?_,?_,?_⟩
  · rw [Int.neg_mul] at hy;omega
  · rw [Int.neg_mul] at hw;omega
  · simp only [Int.mul_sub,←Int.mul_assoc,Int.sub_mul] at hcap ⊢
    omega

end EqualBlock40

#print axioms EqualBlock40.trade_iff_interval
#print axioms EqualBlock40.exists_trade_iff
#print axioms EqualBlock40.seed_nonempty
#print axioms EqualBlock40.seed_width
#print axioms EqualBlock40.multiple_not_cheaper
#print axioms EqualBlock40.affine_between
#print axioms EqualBlock40.intermediate_state
