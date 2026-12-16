import Std

namespace InteriorDigit43

def digitOK (r m n : Int) : Prop :=
  0 ≤ n ∧ n < r ∧ m ≤ n ∧ -m ≤ n ∧
  m ≤ r-1-n ∧ -m ≤ r-1-n

def stepOK (r x a m n c : Int) : Prop :=
  digitOK r m n ∧ c=r*(a+m)+n-x

/-- The selected counts really realize the entire feasible digit diamond,
    including boundary parity. -/
theorem counts_realize (M m n : Int)
    (hM : 0 ≤ M) (h : digitOK (2*M+2) m n) :
    ∃ p q e : Int, 0 ≤ p ∧ p ≤ M ∧ 0 ≤ q ∧ q ≤ M ∧
      0 ≤ e ∧ e ≤ 1 ∧ m=p-q ∧ n=p+q+e := by
  unfold digitOK at h
  let e := (n-m)%2
  let p := (n-e+m)/2
  let q := (n-e-m)/2
  refine ⟨p,q,e,?_⟩
  dsimp [p,q,e]
  omega

/-- Clamping clears a bounded carry by at least one whenever a digit is
    strictly interior. No uniform interior margin is needed. -/
theorem clamp_decrease (r d x a : Int)
    (hd : 0 ≤ d) (hcap : 2*d ≤ r-2)
    (hx : 0 ≤ x ∧ x < r) (ha : a=d ∨ a= -d) :
    ∃ m n c : Int, stepOK r x a m n c ∧
      -d ≤ c ∧ c ≤ d ∧
      (0 < d → 0 < x → x < r-1 → -d+1 ≤ c ∧ c ≤ d-1) := by
  let n := if x < d then d else if r-1-d < x then r-1-d else x
  refine ⟨-a,n,n-x,?_⟩
  unfold stepOK digitOK
  dsimp [n]
  have hz : r*(a + -a) = 0 := by grind
  rw [hz]
  rcases ha with ha | ha <;> subst a <;>
    by_cases h1 : x < d <;> by_cases h2 : r-1-d < x <;>
    simp [h1,h2] <;> omega

/-- Starting at zero, an interior digit can launch either unit carry,
    paying no vertical mass. -/
theorem launch (r x s : Int)
    (hx : 1 ≤ x ∧ x ≤ r-2) (hs : s=1 ∨ s= -1) :
    stepOK r x 0 0 (x+s) s := by
  unfold stepOK digitOK
  rcases hs with hs | hs <;> subst s <;> simp <;> omega

/-- A unit carry can land at zero at any interior digit, paying one unit
    of vertical mass of the opposite sign. -/
theorem land (r x s : Int)
    (hx : 1 ≤ x ∧ x ≤ r-2) (hs : s=1 ∨ s= -1) :
    stepOK r x s (-s) x 0 := by
  unfold stepOK digitOK
  rcases hs with hs | hs <;> subst s <;> simp <;> omega

/-- Across either kind of extreme digit one can retain the same positive
    carry, paying only negative mass or zero. -/
theorem hold_pos (r x : Int) (hr : 4 ≤ r)
    (hx : x=0 ∨ x=r-1) :
    ∃ m n : Int, stepOK r x 1 m n 1 ∧ -1 ≤ m ∧ m ≤ 0 := by
  rcases hx with hx | hx
  · subst x
    refine ⟨-1,1,?_⟩
    simp [stepOK,digitOK]
    omega
  · subst x
    refine ⟨0,0,?_⟩
    simp [stepOK,digitOK]
    omega

/-- Symmetric unit negative carry; only positive mass or zero is paid. -/
theorem hold_neg (r x : Int) (hr : 4 ≤ r)
    (hx : x=0 ∨ x=r-1) :
    ∃ m n : Int, stepOK r x (-1) m n (-1) ∧ 0 ≤ m ∧ m ≤ 1 := by
  rcases hx with hx | hx
  · subst x
    refine ⟨0,r-1,?_⟩
    simp [stepOK,digitOK]
    omega
  · subst x
    refine ⟨1,r-2,?_⟩
    simp [stepOK,digitOK]
    omega

/-- Outside a selected pulse, balanced choices keep the zero carry
    at every digit, even at the endpoints. -/
theorem zero_hold (r x : Int) (hx : 0 ≤ x ∧ x < r) :
    stepOK r x 0 0 x 0 := by
  unfold stepOK digitOK
  simp
  omega

#print axioms counts_realize
#print axioms clamp_decrease
#print axioms launch
#print axioms land
#print axioms hold_pos
#print axioms hold_neg
#print axioms zero_hold

end InteriorDigit43
