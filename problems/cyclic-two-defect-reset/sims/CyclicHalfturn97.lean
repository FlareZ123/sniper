import Std

namespace CyclicHalfturn97

-- Rare step e, source [0,a-1]; flip sources [-k+a,e-1].
abbrev Letter := Int × Int

def admissible (k e a : Int) (x : Letter) : Prop :=
  (x.2=2*k-e ∧ 0≤x.1 ∧ x.1<a) ∨ (x.2=k ∧ -k+a≤x.1 ∧ x.1<e)

def compatible (k e : Int) (x : Letter) : List Letter → Prop
  | [] => True
  | y::ys => (x.2=2*k-e ∨ y.2=2*k-e) ∧ compatible k e y ys

def weights : List Letter → Int
  | [] => 0
  | y::ys => y.2+weights ys

def cost (k : Int) (x y : Letter) : Int := (y.2+x.1-y.1)%(2*k)

def last (x : Letter) : List Letter → Letter
  | [] => x
  | y::ys => last y ys

def tailCost (k : Int) (x : Letter) : List Letter → Int
  | [] => 0
  | y::ys => cost k x y + tailCost k y ys

theorem pair_exact (k e a : Int) (x y : Letter) (_hk : 4≤k)
    (he : 1≤e ∧ e<k) (ha : 1≤a ∧ a≤e)
    (hx : admissible k e a x) (hy : admissible k e a y)
    (h : x.2=2*k-e ∨ y.2=2*k-e) :
    cost k x y=y.2+x.1-y.1 := by
  unfold cost admissible at *
  rcases hx with hx|hx <;> rcases hy with hy|hy
  all_goals rcases h with h|h
  all_goals first | omega | exact Int.emod_eq_of_lt (by omega) (by omega)

theorem tail_exact (k e a : Int) (x : Letter) (ys : List Letter)
    (hk : 4≤k) (he : 1≤e ∧ e<k) (ha : 1≤a ∧ a≤e)
    (hx : admissible k e a x) (hs : ∀ y∈ys, admissible k e a y)
    (hc : compatible k e x ys) :
    tailCost k x ys=weights ys+x.1-(last x ys).1 := by
  induction ys generalizing x with
  | nil => simp [tailCost,weights,last]
  | cons y ys ih =>
    have hy := hs y (by simp)
    have ht : ∀ z∈ys, admissible k e a z := by
      intro z hz; exact hs z (by simp [hz])
    have h₁ := pair_exact k e a x y hk he ha hx hy hc.1
    have h₂ := ih y hy ht hc.2
    simp only [tailCost,weights,last]
    omega

theorem last_admissible (k e a : Int) (x : Letter) (ys : List Letter)
    (hx : admissible k e a x) (hs : ∀ y∈ys, admissible k e a y) :
    admissible k e a (last x ys) := by
  induction ys generalizing x with
  | nil => exact hx
  | cons y ys ih => exact ih y (hs y (by simp)) (by intro z hz; exact hs z (by simp [hz]))

theorem general_barrier (k e a : Int) (x : Letter) (ys : List Letter)
    (hk : 4≤k) (he : 1≤e ∧ e<k) (ha : 1≤a ∧ a≤e)
    (hx : admissible k e a x) (hs : ∀ y∈ys, admissible k e a y)
    (hc : compatible k e x ys) : weights (x::ys) ≤ 2*k+e-a-1+tailCost k x ys := by
  have h₁ := tail_exact k e a x ys hk he ha hx hs hc
  have h₂ := last_admissible k e a x ys hx hs
  simp only [weights]
  unfold admissible at hx h₂
  rcases hx with hx|hx <;> rcases h₂ with h₂|h₂ <;> omega

theorem endpoint_barrier (k e a : Int) (x : Letter) (ys : List Letter)
    (hk : 4≤k) (he : 1≤e ∧ e<k) (ha : 1≤a ∧ a≤e)
    (hx : admissible k e a x) (hs : ∀ y∈ys, admissible k e a y)
    (hc : compatible k e x ys)
    (hr : x.2=2*k-e ∨ (last x ys).2=2*k-e) :
    weights (x::ys) ≤ 2*k-1+tailCost k x ys := by
  have h₁ := tail_exact k e a x ys hk he ha hx hs hc
  have h₂ := last_admissible k e a x ys hx hs
  simp only [weights]
  unfold admissible at hx h₂
  rcases hx with hx|hx <;> rcases h₂ with h₂|h₂ <;> rcases hr with hr|hr <;> omega

-- If the hard residue's rare count exceeds k-1 by at least k, or
-- its flip count is >=3, the extra weight dominates the endpoint loss.
theorem excess_weight (k e r t : Int) (hk : 4≤k) (he : 1≤e ∧ e<k)
    (hr : k-1≤r) (ht : 0≤t) (h : 2*k-1≤r ∨ 1≤t ∧ 3≤t) :
    (k-1)*(2*k-e)+k+2*k ≤ r*(2*k-e)+t*k := by
  rcases h with h|h
  · have h₁ := Int.mul_le_mul_of_nonneg_right h (by omega : 0≤2*k-e)
    have h₂ := Int.mul_nonneg ht (by omega : 0≤k)
    have h₃ := Int.mul_le_mul_of_nonneg_left (by omega : 3≤2*k-e) (by omega : 0≤k)
    have h₄ : (2*k-1)*(2*k-e)=(k-1)*(2*k-e)+k*(2*k-e) := by
      rw [← Int.add_mul]
      congr 1
      omega
    rw [h₄] at h₁
    have h₅ : k*3=3*k := Int.mul_comm _ _
    rw [h₅] at h₃
    omega
  · have h₁ := Int.mul_le_mul_of_nonneg_right hr (by omega : 0≤2*k-e)
    have h₂ := Int.mul_le_mul_of_nonneg_right h.2 (by omega : 0≤k)
    omega

-- The extremal source geometry has exactly k+e letters. For the
-- constructive path its telescoping last rare-source gain cancels a.
theorem capacity (k e a : Int) : a+(k+e-a)=k+e := by omega

theorem append_budget (k e a j : Int) :
    (j-1)*(2*k-e)-(a-1)+(k+a-e)=(j-1)*(2*k-e)+k-e+1 := by omega

theorem good_insert (k e h : Int) (hk : 4≤k) (he : 1≤e ∧ e<k) (hh : e≤h ∧ h≤k) :
    (k-h)%(2*k)+(h-e)%(2*k)=k-e := by
  rw [Int.emod_eq_of_lt (by omega : 0≤k-h) (by omega : k-h<2*k),
      Int.emod_eq_of_lt (by omega : 0≤h-e) (by omega : h-e<2*k)]
  omega

theorem alternating_strict (k e : Int) (hk : 4≤k) (he : 1≤e ∧ e<k) :
    (k-2)*(k-e)+(2*k-1)<(k-2)*(2*k-e)+k-e+1 := by
  have h := Int.mul_le_mul_of_nonneg_right (by omega : 2≤k-2) (by omega : 0≤k)
  have h₁ : (k-2)*(2*k-e)=(k-2)*(k-e)+(k-2)*k := by
    rw [← Int.mul_add]
    congr 1
    omega
  rw [h₁]
  omega

#print axioms pair_exact
#print axioms tail_exact
#print axioms general_barrier
#print axioms endpoint_barrier
#print axioms excess_weight
#print axioms capacity
#print axioms append_budget
#print axioms good_insert
#print axioms alternating_strict

end CyclicHalfturn97
