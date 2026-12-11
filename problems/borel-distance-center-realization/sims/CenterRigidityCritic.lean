import Std

/-! Integer-coordinate algebraic kernels for the real midpoint-defect argument.
The analytic G_delta/Baire and affine-invariant sigma-ideal arguments are separate.
D uses doubled distances, so sum-freeness is unchanged by normalization. -/
namespace CenterRigidityCritic

def SumFree (D : Int → Prop) : Prop :=
  ∀ x y, D x → D y → ¬ D (x + y)

def MidpointClosure (H D : Int → Prop) : Prop :=
  ∀ a b m, H a → H b → a ≤ b → 2 * m = a + b → ¬ D (b - a) → H m

theorem diff_not_mem (D : Int → Prop) (sf : SumFree D)
    (x y : Int) (hx : D x) (hy : D y) : ¬ D (y - x) := by
  intro h
  apply sf x (y - x) hx h
  rw [show x + (y - x) = y by omega]
  exact hy

theorem fan_central (D : Int → Prop) (sf : SumFree D)
    (u v w : Int) (hv : D (v - u)) (hw : D (w - u)) : ¬ D (w - v) := by
  have h := diff_not_mem D sf (v-u) (w-u) hv hw
  intro h'
  apply h
  rw [show w - u - (v - u) = w - v by omega]
  exact h'

theorem fan_midpoint (H D : Int → Prop) (sf : SumFree D)
    (mc : MidpointClosure H D) (u v w m : Int)
    (hv : H v) (hw : H w) (hvw : v ≤ w) (hm : 2*m = v+w)
    (hdv : D (v-u)) (hdw : D (w-u)) : H m := by
  exact mc v w m hv hw hvw hm (fan_central D sf u v w hdv hdw)

theorem gap_sum_central (D : Int → Prop) (sf : SumFree D)
    (a b c : Int) (hp : D (b-a)) (hq : D (c-b)) : ¬ D (c-a) := by
  intro h
  apply sf (b-a) (c-b) hp hq
  rw [show b - a + (c - b) = c - a by omega]
  exact h

theorem three_consecutive_equal (H D : Int → Prop) (sf : SumFree D)
    (mc : MidpointClosure H D) (a b c m : Int)
    (ha : H a) (hc : H c) (hab : a < b) (hbc : b < c)
    (hm : 2*m = a+c) (hp : D (b-a)) (hq : D (c-b))
    (uniqueMiddle : ∀ x, H x → a < x → x < c → x = b) : b-a = c-b := by
  have hH := mc a c m ha hc (by omega) hm (gap_sum_central D sf a b c hp hq)
  have heq := uniqueMiddle m hH (by omega) (by omega)
  omega

theorem interval_excludes_small (D : Int → Prop) (sf : SumFree D)
    (l r d : Int) (hinterval : ∀ x, l < x → x < r → D x)
    (hd : D d) (hpos : 0 < d) (hwidth : d+1 < r-l) : False := by
  have h1 := hinterval (l+1) (by omega) (by omega)
  have h2 := hinterval (l+1+d) (by omega) (by omega)
  exact sf (l+1) d h1 hd h2

/- A strictly stronger hypothesis local to small summands. -/
def NoSmallSummands (D : Int → Prop) (eta : Int) : Prop :=
  ∀ s t, 0 < s → s < eta → D s → D t → ¬ D (s+t)

theorem fan_small_central (D : Int → Prop) (eta : Int) (ns : NoSmallSummands D eta)
    (u v w : Int) (hv : D (v-u)) (hw : D (w-u))
    (hpos : 0 < w-v) (hsmall : w-v < eta) : ¬ D (w-v) := by
  intro h
  apply ns (w-v) (v-u) hpos hsmall h hv
  rw [show w-v+(v-u)=w-u by omega]
  exact hw

theorem short_gap_sum_central (D : Int → Prop) (eta : Int) (ns : NoSmallSummands D eta)
    (a b c : Int) (hp : D (b-a)) (hq : D (c-b))
    (hpos : 0 < b-a) (hsmall : b-a < eta) : ¬ D (c-a) := by
  intro h
  apply ns (b-a) (c-b) hpos hsmall hp hq
  rw [show b-a+(c-b)=c-a by omega]
  exact h

theorem progression_index_midpoint (i j n : Int)
    (hi : 0 ≤ i) (hij : i ≤ j) (hj : j < n) :
    (∃ k : Int, 0 ≤ k ∧ k < n ∧ 2*k = i+j) ↔ (j-i) % 2 = 0 := by
  constructor
  · rintro ⟨k, hk, hkn, heq⟩
    omega
  · intro heven
    refine ⟨(i+j)/2, ?_, ?_, ?_⟩ <;> omega

theorem odd_sum_not_odd (p q : Int) (hp : p % 2 = 1) (hq : q % 2 = 1) :
    (p+q) % 2 ≠ 1 := by omega

#print axioms diff_not_mem
#print axioms fan_central
#print axioms fan_midpoint
#print axioms gap_sum_central
#print axioms three_consecutive_equal
#print axioms interval_excludes_small
#print axioms fan_small_central
#print axioms short_gap_sum_central
#print axioms progression_index_midpoint
#print axioms odd_sum_not_odd
end CenterRigidityCritic
