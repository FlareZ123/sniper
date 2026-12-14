import Std

namespace Barrycade107

def diff (W x y : Int) : Int := (x-y) % W

theorem diff_eq_zero_iff (W x y : Int) (hx : 0 ≤ x ∧ x < W)
    (hy : 0 ≤ y ∧ y < W) : diff W x y = 0 ↔ x = y := by
  have he := Int.emod_eq_emod_iff_emod_sub_eq_zero (m := x) (k := y) (n := W)
  unfold diff
  rw [← he, Int.emod_eq_of_lt hx.1 hx.2, Int.emod_eq_of_lt hy.1 hy.2]

theorem diff_cross (W x y a b : Int) (h : diff W x y = diff W a b) :
    diff W x a = diff W y b := by
  unfold diff at *
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  have h' := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h
  have he : x-a-(y-b) = x-y-(a-b) := by omega
  rwa [he]

theorem unique_diff_from_starts
    (W : Int) (J A : Int → Prop)
    (bounds : ∀ x, J x → 0 ≤ x ∧ x < W)
    (subsets : ∀ x, A x → J x)
    (unique : ∀ x y a b, J x → J y → A a → A b →
       diff W x a = diff W y b → diff W x a ≠ 0 → x = y ∧ a = b)
    (x y a b : Int) (hx : J x) (hy : J y) (ha : A a) (hb : A b)
    (hab : a ≠ b) (h : diff W x y = diff W a b) : x = a ∧ y = b := by
  have hc := diff_cross W x y a b h
  by_cases hz : diff W x a = 0
  · exact ⟨(diff_eq_zero_iff W x a (bounds x hx) (bounds a (subsets a ha))).mp hz,
      (diff_eq_zero_iff W y b (bounds y hy) (bounds b (subsets b hb))).mp (hc ▸ hz)⟩
  · exact False.elim (hab (unique x y a b hx hy ha hb hc hz).2)

theorem starts_if_unique
    (W : Int) (J A : Int → Prop)
    (bounds : ∀ x, J x → 0 ≤ x ∧ x < W)
    (subsets : ∀ x, A x → J x)
    (cover : ∀ x y, J x → J y → x ≠ y → ∃ z a, J z ∧ A a ∧ diff W z a = diff W x y)
    (x y : Int) (hx : J x) (hy : J y) (hxy : x ≠ y)
    (only : ∀ u v, J u → J v → diff W u v = diff W x y → u = x ∧ v = y) : A x ∧ A y := by
  obtain ⟨z,a,hz,ha,hza⟩ := cover x y hx hy hxy
  have hyA := (only z a hz (subsets a ha) hza).2 ▸ ha
  obtain ⟨w,b,hw,hb,hwb⟩ := cover y x hy hx (Ne.symm hxy)
  have hs : diff W b w = diff W x y := by
    unfold diff at *
    apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
    have H := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hwb
    have H' : b-w-(x-y) = -(w-b-(y-x)) := by omega
    rw [H']
    exact Int.emod_eq_zero_of_dvd (Int.dvd_neg.mpr (Int.dvd_of_emod_eq_zero H))
  have hxA := (only b w (subsets b hb) hw hs).1 ▸ hb
  exact ⟨hxA,hyA⟩

#print axioms diff_eq_zero_iff
#print axioms diff_cross
#print axioms unique_diff_from_starts
#print axioms starts_if_unique

end Barrycade107
