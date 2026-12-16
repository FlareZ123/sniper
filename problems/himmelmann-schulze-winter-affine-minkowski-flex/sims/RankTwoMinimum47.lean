import Std

namespace RankTwoMinimum47

-- In the basis given by the two independent endpoints of a segment,
-- the endpoints are (1,0) and (0,1). Six negative-support tests
-- force any other segment with the same truncated support to coincide.
def support (c1 c2 d1 d2 w1 w2 : Rat) : Rat := max (w1*c1+w2*c2) (w1*d1+w2*d2)

def tests (c1 c2 d1 d2 : Rat) : Prop :=
  support c1 c2 d1 d2 (-2) (-4) = -2 ∧
  support c1 c2 d1 d2 (-1) (-4) = -1 ∧
  support c1 c2 d1 d2 (-3) (-4) = -3 ∧
  support c1 c2 d1 d2 (-4) (-2) = -2 ∧
  support c1 c2 d1 d2 (-4) (-1) = -1 ∧
  support c1 c2 d1 d2 (-4) (-3) = -3

-- Endpoints attaining the two central tests are forced separately.
theorem endpoint_a (x y : Rat)
    (h0 : -2*x-4*y = -2)
    (h1 : -x-4*y ≤ -1) (h2 : -3*x-4*y ≤ -3) : x = 1 ∧ y = 0 := by
  constructor <;> grind

theorem endpoint_b (x y : Rat)
    (h0 : -4*x-2*y = -2)
    (h1 : -4*x-y ≤ -1) (h2 : -4*x-3*y ≤ -3) : x = 0 ∧ y = 1 := by
  constructor <;> grind

theorem max_info (x y z : Rat) (h : max x y = z) : x ≤ z ∧ y ≤ z ∧ (x = z ∨ y = z) := by
  rw [Rat.max_def] at h
  split at h <;> grind

theorem tests_force_endpoints (c1 c2 d1 d2 : Rat) (h : tests c1 c2 d1 d2) :
  (c1=1 ∧ c2=0 ∧ d1=0 ∧ d2=1) ∨ (c1=0 ∧ c2=1 ∧ d1=1 ∧ d2=0) := by
  rcases h with ⟨h0,h1,h2,h3,h4,h5⟩
  unfold support at h0 h1 h2 h3 h4 h5
  obtain ⟨a0,b0,e0⟩ := max_info _ _ _ h0
  obtain ⟨a1,b1,_⟩ := max_info _ _ _ h1
  obtain ⟨a2,b2,_⟩ := max_info _ _ _ h2
  obtain ⟨a3,b3,e3⟩ := max_info _ _ _ h3
  obtain ⟨a4,b4,_⟩ := max_info _ _ _ h4
  obtain ⟨a5,b5,_⟩ := max_info _ _ _ h5
  have ha : c1=1 ∧ c2=0 ∨ d1=1 ∧ d2=0 := by
    rcases e0 with hc|hd
    · left; apply endpoint_a c1 c2 <;> grind
    · right; apply endpoint_a d1 d2 <;> grind
  have hb : c1=0 ∧ c2=1 ∨ d1=0 ∧ d2=1 := by
    rcases e3 with hc|hd
    · left; apply endpoint_b c1 c2 <;> grind
    · right; apply endpoint_b d1 d2 <;> grind
  grind

theorem min_zero_negative (x y : Rat) (hy : y < 0) (h : min 0 x = y) : x = y := by
  rw [Rat.min_def] at h
  split at h <;> grind

theorem truncated_support_force_endpoints (c1 c2 d1 d2 : Rat)
    (h : ∀ w1 w2 : Rat, min 0 (support c1 c2 d1 d2 w1 w2) = min 0 (max w1 w2)) :
  (c1=1 ∧ c2=0 ∧ d1=0 ∧ d2=1) ∨ (c1=0 ∧ c2=1 ∧ d1=1 ∧ d2=0) := by
  apply tests_force_endpoints
  constructor
  · apply min_zero_negative _ _ (by decide +kernel); exact h (-2) (-4)
  constructor
  · apply min_zero_negative _ _ (by decide +kernel); exact h (-1) (-4)
  constructor
  · apply min_zero_negative _ _ (by decide +kernel); exact h (-3) (-4)
  constructor
  · apply min_zero_negative _ _ (by decide +kernel); exact h (-4) (-2)
  constructor
  · apply min_zero_negative _ _ (by decide +kernel); exact h (-4) (-1)
  · apply min_zero_negative _ _ (by decide +kernel); exact h (-4) (-3)

-- Nonnegative additive 2x2 width matrix separates into row/column terms.
theorem additive_width (a b c d : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (h : a+d=b+c) : ∃ r0 r1 s0 s1 : Rat,
    0 ≤ r0 ∧ 0 ≤ r1 ∧ 0 ≤ s0 ∧ 0 ≤ s1 ∧ a=r0+s0 ∧ b=r0+s1 ∧ c=r1+s0 ∧ d=r1+s1 := by
  by_cases hh : a ≤ c
  · refine ⟨0,c-a,a,b,?_⟩; grind
  · refine ⟨a-c,0,c,d,?_⟩; grind

-- With at least two vertices per corner, the only <=10 corner patterns
-- have all segments, one triangle, one quadrilateral or two triangles;
-- any noncorner pair uses the entire remaining budget.
theorem corner_budget (a b c d e : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c) (hd : 2 ≤ d)
    (he : 2 ≤ e) (h : a+b+c+d+e ≤ 10) : a=2 ∧ b=2 ∧ c=2 ∧ d=2 ∧ e=2 := by omega

#print axioms tests_force_endpoints
#print axioms truncated_support_force_endpoints
#print axioms additive_width
#print axioms corner_budget
end RankTwoMinimum47
