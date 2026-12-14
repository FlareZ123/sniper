import Std

namespace ArchdeaconMedian57

def lo (n i : Int) : Int := max 0 (n - 2*i)
def hi (n i : Int) : Int := max 0 (2*i - n)

def pot (u v i j : Int) : Int :=
  2*v*i + 2*u*j - u*v + lo u i * lo v j - hi u i * hi v j

theorem lo_nonneg (n i : Int) : 0 ≤ lo n i := by
  unfold lo; rw [Int.max_def]; split <;> omega

theorem hi_nonneg (n i : Int) : 0 ≤ hi n i := by
  unfold hi; rw [Int.max_def]; split <;> omega

theorem lo_drop (n i : Int) : lo n i - lo n (i+1) ≤ 2 := by
  unfold lo; simp only [Int.max_def]; split <;> split <;> omega

theorem hi_rise (n i : Int) : hi n (i+1) - hi n i ≤ 2 := by
  unfold hi; simp only [Int.max_def]; split <;> split <;> omega

theorem hinge_sum (n i : Int) : lo n i + hi n i = n - 2 * min i (n-i) := by
  unfold lo hi; simp only [Int.max_def, Int.min_def]
  split <;> split <;> split <;> omega

theorem horizontal (u v i j : Int) :
    4 * min j (v-j) ≤ pot u v (i+1) j - pot u v i j := by
  have h1 := Int.mul_le_mul_of_nonneg_right (lo_drop u i) (lo_nonneg v j)
  have h2 := Int.mul_le_mul_of_nonneg_right (hi_rise u i) (hi_nonneg v j)
  have h3 := hinge_sum v j
  have hd : pot u v (i+1) j - pot u v i j =
      2*v - (lo u i - lo u (i+1))*lo v j - (hi u (i+1)-hi u i)*hi v j := by
    unfold pot
    simp only [Int.mul_add, Int.mul_one, Int.sub_mul]
    omega
  rw [hd]; omega

theorem pot_symm (u v i j : Int) : pot u v i j = pot v u j i := by
  unfold pot
  rw [Int.mul_comm u v, Int.mul_comm (lo u i) (lo v j), Int.mul_comm (hi u i) (hi v j)]
  omega

theorem vertical (u v i j : Int) :
    4 * min i (u-i) ≤ pot u v i (j+1) - pot u v i j := by
  rw [pot_symm u v i (j+1), pot_symm u v i j]
  exact horizontal v u j i

theorem pot_start (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v) : pot u v 0 0 = 0 := by
  have lu : lo u 0 = u := by unfold lo; simp [Int.max_eq_right hu]
  have lv : lo v 0 = v := by unfold lo; simp [Int.max_eq_right hv]
  have hu0 : hi u 0 = 0 := by unfold hi; rw [Int.max_eq_left]; omega
  have hv0 : hi v 0 = 0 := by unfold hi; rw [Int.max_eq_left]; omega
  simp [pot, lu, lv, hu0, hv0]
  omega

theorem pot_finish (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v) : pot u v u v = 2*u*v := by
  have lu : lo u u = 0 := by unfold lo; rw [Int.max_eq_left]; omega
  have lv : lo v v = 0 := by unfold lo; rw [Int.max_eq_left]; omega
  have hu1 : hi u u = u := by unfold hi; rw [Int.max_eq_right] <;> omega
  have hv1 : hi v v = v := by unfold hi; rw [Int.max_eq_right] <;> omega
  simp only [pot, lu, lv, hu1, hv1, Int.zero_mul, Int.add_zero]
  have ha : 2*v*u = 2*(u*v) := by ac_rfl
  have hb : 2*u*v = 2*(u*v) := by ac_rfl
  omega

-- A horizontal step is one U vertex; a vertical step is one Z vertex.
-- The third coordinate accumulates the two median-error sums.
inductive Walk (u v : Int) : Int → Int → Int → Prop where
  | start : Walk u v 0 0 0
  | stepU {i j e : Int} : Walk u v i j e → Walk u v (i+1) j (e + min j (v-j))
  | stepZ {i j e : Int} : Walk u v i j e → Walk u v i (j+1) (e + min i (u-i))

theorem walk_bound (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v)
    {i j e : Int} (w : Walk u v i j e) : 4*e ≤ pot u v i j := by
  induction w with
  | start => rw [pot_start u v hu hv]; omega
  | @stepU i j e w ih => have h := horizontal u v i j; omega
  | @stepZ i j e w ih => have h := vertical u v i j; omega

theorem median_sum (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v)
    {e : Int} (w : Walk u v u v e) : 4*e ≤ 2*u*v := by
  have h := walk_bound u v hu hv w
  rwa [pot_finish u v hu hv] at h

theorem choose_side (o eU eZ m : Int) (h : 2*(eU+eZ) ≤ o) (hm : 2*m ≤ o) :
    m + 2*min eU eZ ≤ o := by
  rw [Int.min_def]; split <;> omega

def nz (a : Int) : Nat := if a = 0 then 0 else 1

theorem agree_odd (a c : Int) (ha : a = 1 ∨ a = -1) (hc : c = 1 ∨ c = -1) :
    nz (a + a + c - c - 2*a) + nz (a+a-c+c-2*a) = 0 := by
  rcases ha with h|h <;> rcases hc with k|k <;> subst a <;> subst c <;> decide

theorem agree_odd_wrong (a c : Int) (ha : a = 1 ∨ a = -1) (hc : c = 1 ∨ c = -1) :
    nz (a+a+c-c+2*a) + nz (a+a-c+c+2*a) = 2 := by
  rcases ha with h|h <;> rcases hc with k|k <;> subst a <;> subst c <;> decide

theorem agree_even_swap (a c : Int) (ha : a = 1 ∨ a = -1) (hc : c = 1 ∨ c = -1) :
    nz (2*a+2*c-4*a) + nz (2*a-2*c-4*a) =
    nz (2*a+2*c) + nz (2*a-2*c) := by
  rcases ha with h|h <;> rcases hc with k|k <;> subst a <;> subst c <;> decide

theorem disagree_odd (a c s : Int) (ha : a = 1 ∨ a = -1)
    (hc : c = 1 ∨ c = -1) (hs : s = 1 ∨ s = -1) :
    nz (a-a+2*c+2*s) + nz (a-a-2*c+2*s) = 1 := by
  rcases ha with h|h <;> rcases hc with k|k <;> rcases hs with l|l <;>
    subst a <;> subst c <;> subst s <;> decide

theorem disagree_even_penalty (a c : Int) (ha : a = 1 ∨ a = -1) (hc : c = 1 ∨ c = -1) :
    nz (a-a+c-c-4*a) + nz (a-a-c+c-4*a) = 2 := by
  rcases ha with h|h <;> rcases hc with k|k <;> subst a <;> subst c <;> decide

theorem all_same_h_toggle (a c : Int) (ha : a = 1 ∨ a = -1) (hc : c = 1 ∨ c = -1) :
    nz (-2*a-2*c+4*a) + nz (-2*a-2*c) = 1 := by
  rcases ha with h|h <;> rcases hc with k|k <;> subst a <;> subst c <;> decide

#print axioms median_sum
#print axioms choose_side
#print axioms agree_odd
#print axioms agree_odd_wrong
#print axioms agree_even_swap
#print axioms disagree_odd
#print axioms disagree_even_penalty
#print axioms all_same_h_toggle
end ArchdeaconMedian57
