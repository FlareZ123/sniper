import Std

/-! Independent exact rational IFS verification of the unequal endpoint germs.
The exact rational finite-cylinder predicates are proved below. Only their
correspondence with real infinite subsums, compactness, rational density,
and the topological conclusions are supplied analytically in the review.
No assumed proposition is declared as an axiom. -/
namespace EndpointGerms83

structure DigitModel where
  mem : Rat → Prop
  bounded : ∀ x, mem x → 0 ≤ x ∧ x ≤ 5/3
  split : ∀ x, mem x ↔ mem (4*x) ∨ mem (4*x-2) ∨ mem (4*x-3) ∨ mem (4*x-5)

variable (M : DigitModel)

def shrink (x : Rat) : Rat := x/4

def mid (x : Rat) : Rat := (2+x)/4

def high (x : Rat) : Rat := (5+x)/4

def twice (x : Rat) : Rat := (5+x)/16

def twoIter : Nat → Rat → Rat
| 0, x => x
| n+1, x => mid (twoIter n x)

def onePairIter : Nat → Rat → Rat
| 0, x => x
| n+1, x => twice (onePairIter n x)

def zeroIter : Nat → Rat → Rat
| 0, x => x
| n+1, x => shrink (zeroIter n x)

theorem shrink_exact (x : Rat) (_h0 : 0 ≤ x) (h1 : x < 1) : M.mem (shrink x) ↔ M.mem x := by
  rw [M.split (shrink x)]
  have he : 4 * shrink x = x := by grind [shrink]
  rw [he]
  constructor
  · intro h
    rcases h with h | h | h | h
    · exact h
    · have h' := M.bounded _ h; grind
    · have h' := M.bounded _ h; grind
    · have h' := M.bounded _ h; grind
  · intro h
    left
    exact h

theorem mid_exact (x : Rat) (h0 : 0 ≤ x) (h1 : x < 1) : M.mem (mid x) ↔ M.mem x := by
  rw [M.split (mid x)]
  have he : 4 * mid x = 2+x := by grind [mid]
  rw [he]
  constructor
  · intro h
    rcases h with h | h | h | h
    · have h' := M.bounded _ h; grind
    · have he : 2+x-2=x := by grind
      rw [he] at h
      exact h
    · have h' := M.bounded _ h; grind
    · have h' := M.bounded _ h; grind
  · intro h
    right; left
    have he : 2+x-2=x := by grind
    rw [he]
    exact h

theorem high_exact (x : Rat) (h0 : 0 ≤ x) (_h1 : x < 1) : M.mem (high x) ↔ M.mem x := by
  rw [M.split (high x)]
  have he : 4 * high x = 5+x := by grind [high]
  rw [he]
  constructor
  · intro h
    rcases h with h | h | h | h
    · have h' := M.bounded _ h; grind
    · have h' := M.bounded _ h; grind
    · have h' := M.bounded _ h; grind
    · have he : 5+x-5=x := by grind
      rw [he] at h
      exact h
  · intro h
    right; right; right
    have he : 5+x-5=x := by grind
    rw [he]
    exact h

theorem twice_exact (x : Rat) (h0 : 0 ≤ x) (h1 : x < 1) : M.mem (twice x) ↔ M.mem x := by
  rw [M.split (twice x)]
  constructor
  · intro h
    rcases h with h | h | h | h
    · have he : 4*twice x = high x := by grind [twice,high]
      rw [he] at h
      exact (high_exact M x h0 h1).1 h
    · have h' := M.bounded _ h; grind [twice]
    · have h' := M.bounded _ h; grind [twice]
    · have h' := M.bounded _ h; grind [twice]
  · intro h
    left
    have he : 4*twice x = high x := by grind [twice,high]
    rw [he]
    exact (high_exact M x h0 h1).2 h


theorem two_range (n : Nat) (x : Rat) (h0 : 0 ≤ x) (h1 : x < 1) :
    0 ≤ twoIter n x ∧ twoIter n x < 1 := by
  induction n with
  | zero => exact ⟨h0,h1⟩
  | succ n ih => simp only [twoIter,mid]; grind

theorem pair_range (n : Nat) (x : Rat) (h0 : 0 ≤ x) (h1 : x < 1) :
    0 ≤ onePairIter n x ∧ onePairIter n x < 1 := by
  induction n with
  | zero => exact ⟨h0,h1⟩
  | succ n ih => simp only [onePairIter,twice]; grind

theorem zero_range (n : Nat) (x : Rat) (h0 : 0 ≤ x) (h1 : x < 1) :
    0 ≤ zeroIter n x ∧ zeroIter n x < 1 := by
  induction n with
  | zero => exact ⟨h0,h1⟩
  | succ n ih => simp only [zeroIter,shrink]; grind

theorem two_mem (n : Nat) (x : Rat) (h0 : 0 ≤ x) (h1 : x < 1) :
    M.mem (twoIter n x) ↔ M.mem x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h := two_range n x h0 h1
    rw [twoIter, mid_exact M _ h.1 h.2, ih]

theorem pair_mem (n : Nat) (x : Rat) (h0 : 0 ≤ x) (h1 : x < 1) :
    M.mem (onePairIter n x) ↔ M.mem x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h := pair_range n x h0 h1
    rw [onePairIter, twice_exact M _ h.1 h.2, ih]

theorem zero_mem (n : Nat) (x : Rat) (h0 : 0 ≤ x) (h1 : x < 1) :
    M.mem (zeroIter n x) ↔ M.mem x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h := zero_range n x h0 h1
    rw [zeroIter, shrink_exact M _ h.1 h.2, ih]

theorem gap (x : Rat) (h0 : 5/12 < x) (h1 : x < 1/2) : ¬ M.mem x := by
  intro h
  rcases (M.split x).1 h with h | h | h | h <;>
    have h' := M.bounded _ h <;> grind

theorem seed_excluded : ¬ M.mem (7/15) ∧ ¬ M.mem (4/9) ∧ ¬ M.mem (1/9) := by
  have h7 : ¬ M.mem (7/15) := gap M _ (by grind) (by grind)
  have h4 : ¬ M.mem (4/9) := gap M _ (by grind) (by grind)
  have h1 : ¬ M.mem (1/9) := by
    have h := shrink_exact M (4/9) (by grind) (by grind)
    have he : shrink (4/9) = 1/9 := by grind [shrink]
    rw [he] at h
    exact fun hm => h4 (h.1 hm)
  exact ⟨h7,h4,h1⟩

-- A recursive exact scaling sequence, equal to 4^(-n) in the reals.
def scale : Nat → Rat
| 0 => 1
| n+1 => scale n / 4

theorem scale_pos (n : Nat) : 0 < scale n := by
  induction n with
  | zero => grind [scale]
  | succ n ih => simp only [scale]; grind

theorem scale_le_one (n : Nat) : scale n ≤ 1 := by
  induction n with
  | zero => grind [scale]
  | succ n ih =>
    simp only [scale]
    have hp := scale_pos n
    grind

theorem scale_two (n : Nat) : scale (n+2) = scale n / 16 := by
  simp only [scale]
  grind

theorem two_formula (n : Nat) (x : Rat) :
    twoIter n x = 2/3 + (x-2/3)*scale n := by
  induction n with
  | zero => simp only [twoIter,scale]; grind
  | succ n ih => simp only [twoIter,mid,scale,ih]; grind

theorem pair_formula (n : Nat) (x : Rat) :
    onePairIter n x = 1/3 + (x-1/3)*scale (2*n) := by
  induction n with
  | zero => simp only [onePairIter,scale]; grind
  | succ n ih =>
    simp only [onePairIter,twice,ih]
    have he : 2*(n+1)=2*n+2 := by omega
    rw [he,scale_two]
    grind

theorem zero_formula (n : Nat) (x : Rat) : zeroIter n x = x*scale n := by
  induction n with
  | zero => simp only [zeroIter,scale]; grind
  | succ n ih => simp only [zeroIter,shrink,scale,ih]; grind

def offset (m : Nat) (z : Rat) := z*scale (2*m+2)
def leftPoint (m : Nat) (z : Rat) := 1/6-offset m z
def rightPoint (m : Nat) (z : Rat) := 17/12-offset m z
def shiftPoint (m : Nat) (z : Rat) := 1/3-offset m z

theorem left_formula (m : Nat) (z : Rat) :
    leftPoint m z = shrink (twoIter (2*m+1) (2/3-z)) := by
  rw [two_formula]
  simp only [leftPoint,offset,shrink]
  have he : scale (2*m+2) = scale (2*m+1)/4 := rfl
  rw [he]
  grind

theorem right_formula (m : Nat) (z : Rat) :
    rightPoint m z = high (twoIter (2*m+1) (2/3-z)) := by
  rw [two_formula]
  simp only [rightPoint,offset,high]
  have he : scale (2*m+2) = scale (2*m+1)/4 := rfl
  rw [he]
  grind

theorem shift_formula (m : Nat) (z : Rat) :
    shiftPoint m z = onePairIter (m+1) (1/3-z) := by
  rw [pair_formula]
  have he : 2*(m+1)=2*m+2 := by omega
  rw [he]
  simp only [shiftPoint,offset]
  grind

def unionMem (x : Rat) : Prop := M.mem x ∨ M.mem (x-13/12)

theorem left_membership (m : Nat) (z : Rat) (hz : 0 < z) (hz' : z < 1/3) :
    unionMem M (leftPoint m z) ↔ M.mem (2/3-z) := by
  have h0 : 0 ≤ 2/3-z := by grind
  have h1 : 2/3-z < 1 := by grind
  have ht := two_range (2*m+1) (2/3-z) h0 h1
  have hp := scale_pos (2*m+2)
  have hneg : leftPoint m z - 13/12 < 0 := by
    have hprod : 0 < z*scale (2*m+2) := Rat.mul_pos hz hp
    grind [leftPoint,offset]
  have he : M.mem (leftPoint m z) ↔ M.mem (2/3-z) := by
    rw [left_formula,shrink_exact M _ ht.1 ht.2,two_mem M _ _ h0 h1]
  constructor
  · intro h
    rcases h with h | h
    · exact he.1 h
    · have h' := M.bounded _ h; grind
  · intro h
    exact Or.inl (he.2 h)

theorem right_membership (m : Nat) (z : Rat) (hz : 0 < z) (hz' : z < 1/3) :
    unionMem M (rightPoint m z) ↔ M.mem (2/3-z) ∨ M.mem (1/3-z) := by
  have h0 : 0 ≤ 2/3-z := by grind
  have h1 : 2/3-z < 1 := by grind
  have h0' : 0 ≤ 1/3-z := by grind
  have h1' : 1/3-z < 1 := by grind
  have ht := two_range (2*m+1) (2/3-z) h0 h1
  have he : rightPoint m z-13/12 = shiftPoint m z := by
    grind [rightPoint,shiftPoint,offset]
  unfold unionMem
  rw [he,right_formula,high_exact M _ ht.1 ht.2,two_mem M _ _ h0 h1,
      shift_formula,pair_mem M _ _ h0' h1']

theorem witness_difference (hseed : M.mem (2/15)) (m : Nat) :
    ¬ unionMem M (1/6 - (1/5)*scale (2*m+2)) ∧
      unionMem M (17/12 - (1/5)*scale (2*m+2)) := by
  have hl := left_membership M m (1/5) (by grind) (by grind)
  have hr := right_membership M m (1/5) (by grind) (by grind)
  have he : (2/3 : Rat)-1/5 = 7/15 := by grind
  have he' : (1/3 : Rat)-1/5 = 2/15 := by grind
  rw [he] at hl
  rw [he,he'] at hr
  exact ⟨fun h => (seed_excluded M).1 (hl.1 h),hr.2 (Or.inr hseed)⟩

theorem witness_common_gap (m : Nat) :
    ¬ unionMem M (1/6 - (2/9)*scale (2*m+2)) ∧
      ¬ unionMem M (17/12 - (2/9)*scale (2*m+2)) := by
  have hl := left_membership M m (2/9) (by grind) (by grind)
  have hr := right_membership M m (2/9) (by grind) (by grind)
  have he : (2/3 : Rat)-2/9 = 4/9 := by grind
  have he' : (1/3 : Rat)-2/9 = 1/9 := by grind
  rw [he] at hl
  rw [he,he'] at hr
  exact ⟨fun h => (seed_excluded M).2.1 (hl.1 h),
    fun h => (hr.1 h).elim (seed_excluded M).2.1 (seed_excluded M).2.2⟩

-- Concrete rational finite-cylinder approximations.
def approx : Nat → Rat → Prop
| 0, x => 0 ≤ x ∧ x ≤ 5/3
| n+1, x => approx n (4*x) ∨ approx n (4*x-2) ∨ approx n (4*x-3) ∨ approx n (4*x-5)

def actualMem (x : Rat) : Prop := ∀ n : Nat, approx n x

theorem approx_range (n : Nat) (x : Rat) : approx n x → 0 ≤ x ∧ x ≤ 5/3 := by
  induction n generalizing x with
  | zero => exact id
  | succ n ih =>
    intro h
    rcases h with h | h | h | h <;>
      have h' := ih _ h <;> grind

theorem approx_prev (n : Nat) (x : Rat) : approx (n+1) x → approx n x := by
  induction n generalizing x with
  | zero => exact approx_range 1 x
  | succ n ih =>
    intro h
    rcases h with h | h | h | h
    · exact Or.inl (ih _ h)
    · exact Or.inr (Or.inl (ih _ h))
    · exact Or.inr (Or.inr (Or.inl (ih _ h)))
    · exact Or.inr (Or.inr (Or.inr (ih _ h)))

theorem approx_antitone {m n : Nat} (h : m ≤ n) (x : Rat) :
    approx n x → approx m x := by
  induction n with
  | zero =>
    have hm : m=0 := by omega
    simp [hm]
  | succ n ih =>
    by_cases hm : m=n+1
    · simp [hm]
    · have hmn : m ≤ n := by omega
      intro hn
      exact ih hmn (approx_prev n x hn)

theorem actual_split (x : Rat) : actualMem x ↔
    actualMem (4*x) ∨ actualMem (4*x-2) ∨ actualMem (4*x-3) ∨ actualMem (4*x-5) := by
  constructor
  · intro hx
    classical
    by_cases h0 : actualMem (4*x)
    · exact Or.inl h0
    by_cases h2 : actualMem (4*x-2)
    · exact Or.inr (Or.inl h2)
    by_cases h3 : actualMem (4*x-3)
    · exact Or.inr (Or.inr (Or.inl h3))
    by_cases h5 : actualMem (4*x-5)
    · exact Or.inr (Or.inr (Or.inr h5))
    obtain ⟨n0,hn0⟩ := Classical.not_forall.mp h0
    obtain ⟨n2,hn2⟩ := Classical.not_forall.mp h2
    obtain ⟨n3,hn3⟩ := Classical.not_forall.mp h3
    obtain ⟨n5,hn5⟩ := Classical.not_forall.mp h5
    let n := n0+n2+n3+n5
    have hp := hx (n+1)
    have hl0 : n0 ≤ n := by dsimp [n]; omega
    have hl2 : n2 ≤ n := by dsimp [n]; omega
    have hl3 : n3 ≤ n := by dsimp [n]; omega
    have hl5 : n5 ≤ n := by dsimp [n]; omega
    rcases hp with h | h | h | h
    · exact False.elim (hn0 (approx_antitone hl0 _ h))
    · exact False.elim (hn2 (approx_antitone hl2 _ h))
    · exact False.elim (hn3 (approx_antitone hl3 _ h))
    · exact False.elim (hn5 (approx_antitone hl5 _ h))
  · intro h n
    cases n with
    | zero =>
      rcases h with h | h | h | h <;>
        have h' := approx_range 0 _ (h 0) <;>
        simp only [approx] <;> grind
    | succ n =>
      rcases h with h | h | h | h
      · exact Or.inl (h n)
      · exact Or.inr (Or.inl (h n))
      · exact Or.inr (Or.inr (Or.inl (h n)))
      · exact Or.inr (Or.inr (Or.inr (h n)))

def actualModel : DigitModel := {
  mem := actualMem
  bounded := fun _ h => h 0
  split := actual_split
}

theorem actual_seed : actualMem (2/15) := by
  have both : ∀ n, approx n (2/15) ∧ approx n (8/15) := by
    intro n
    induction n with
    | zero => simp only [approx]; grind
    | succ n ih =>
      constructor
      · apply Or.inl
        have he : (4 : Rat)*(2/15)=8/15 := by grind
        rw [he]; exact ih.2
      · apply Or.inr; apply Or.inl
        have he : (4 : Rat)*(8/15)-2=2/15 := by grind
        rw [he]; exact ih.1
  exact fun n => (both n).1

theorem actual_witness_difference (m : Nat) :
    ¬ (actualMem (1/6-(1/5)*scale (2*m+2)) ∨
       actualMem (1/6-(1/5)*scale (2*m+2)-13/12)) ∧
       (actualMem (17/12-(1/5)*scale (2*m+2)) ∨
        actualMem (17/12-(1/5)*scale (2*m+2)-13/12)) :=
  witness_difference actualModel actual_seed m

theorem actual_witness_common_gap (m : Nat) :
    ¬ (actualMem (1/6-(2/9)*scale (2*m+2)) ∨
       actualMem (1/6-(2/9)*scale (2*m+2)-13/12)) ∧
    ¬ (actualMem (17/12-(2/9)*scale (2*m+2)) ∨
       actualMem (17/12-(2/9)*scale (2*m+2)-13/12)) :=
  witness_common_gap actualModel m


-- At every finite depth one of the two integer lifts of any fraction is
-- covered. This is the complete-residue digit property, proved directly.
theorem approx_lift (n : Nat) (x : Rat) (h0 : 0 ≤ x) (h1 : x < 1) :
    approx n x ∨ approx n (x+1) := by
  induction n generalizing x with
  | zero => left; simp only [approx]; grind
  | succ n ih =>
    by_cases hA : x < 1/4
    · have h := ih (4*x) (by grind) (by grind)
      rcases h with h | h
      · exact Or.inl (Or.inl h)
      · right; right; right; left
        have he : 4*(x+1)-3=4*x+1 := by grind
        rw [he]; exact h
    by_cases hB : x < 1/2
    · have h := ih (4*x-1) (by grind) (by grind)
      rcases h with h | h
      · right; right; right; right
        have he : 4*(x+1)-5=4*x-1 := by grind
        rw [he]; exact h
      · left; left
        have he : 4*x-1+1=4*x := by grind
        rw [he] at h; exact h
    by_cases hC : x < 3/4
    · have h := ih (4*x-2) (by grind) (by grind)
      rcases h with h | h
      · left; right; left; exact h
      · right; right; right; right
        have he : 4*(x+1)-5=4*x-2+1 := by grind
        rw [he]; exact h
    · have h := ih (4*x-3) (by grind) (by grind)
      rcases h with h | h
      · left; right; right; left; exact h
      · left; right; left
        have he : 4*x-2=4*x-3+1 := by grind
        rw [he]; exact h

theorem fixed_two : actualMem (2/3) := by
  intro n
  induction n with
  | zero => simp only [approx]; grind
  | succ n ih =>
    right; left
    have he : (4 : Rat)*(2/3)-2=2/3 := by grind
    rw [he]; exact ih

theorem fixed_three : actualMem 1 := by
  intro n
  induction n with
  | zero => simp only [approx]; grind
  | succ n ih =>
    right; right; left
    have he : (4 : Rat)*1-3=1 := by grind
    rw [he]; exact ih

theorem actual_interval (x : Rat) (h0 : 2/3 ≤ x) (h1 : x ≤ 1) : actualMem x := by
  by_cases hE : x=2/3
  · rw [hE]; exact fixed_two
  by_cases hF : x=1
  · rw [hF]; exact fixed_three
  intro n
  have h := approx_lift n x (by grind) (by grind)
  rcases h with h | h
  · exact h
  · have h' := approx_range n _ h; grind

theorem actual_right_intervals (x : Rat) :
    ((1/6 ≤ x ∧ x ≤ 1/4) ∨ (17/12 ≤ x ∧ x ≤ 3/2)) → actualMem x := by
  intro h
  rcases h with h | h
  · apply (actual_split x).2
    left; exact actual_interval _ (by grind) (by grind)
  · apply (actual_split x).2
    right; right; right; exact actual_interval _ (by grind) (by grind)

-- All-depth nonmembership to the left of infinitely many components.
theorem scaled_gap (j k : Nat) :
    ¬ actualMem ((2/3)*scale j - (1/5)*scale (j+k)) := by
  have h := seed_excluded actualModel
  have h0 : 0 ≤ (7/15 : Rat) := by grind
  have h1 : (7/15 : Rat) < 1 := by grind
  have ht := two_range k (7/15) h0 h1
  have hs : scale (j+k) = scale j * scale k := by
    induction j with
    | zero => simp only [Nat.zero_add,scale]; grind
    | succ j ih =>
      have he : j+1+k=j+k+1 := by omega
      rw [he]
      simp only [scale,ih]; grind
  have he : (2/3)*scale j - (1/5)*scale (j+k) = zeroIter j (twoIter k (7/15)) := by
    rw [hs,zero_formula,two_formula]; grind
  rw [he]
  exact fun hp => h.1 ((two_mem actualModel k _ h0 h1).1 ((zero_mem actualModel j _ ht.1 ht.2).1 hp))

theorem scaled_interval (j : Nat) (x : Rat) (h0 : 2/3 ≤ x) (h1 : x ≤ 1) :
    actualMem (x*scale j) := by
  rw [← zero_formula]
  induction j with
  | zero => exact actual_interval x h0 h1
  | succ j ih =>
    apply (actual_split (zeroIter (j+1) x)).2
    left
    have he : 4*zeroIter (j+1) x=zeroIter j x := by grind [zeroIter,shrink]
    rw [he]; exact ih


#print axioms shrink_exact
#print axioms mid_exact
#print axioms high_exact
#print axioms twice_exact
#print axioms two_range
#print axioms pair_range
#print axioms zero_range
#print axioms two_mem
#print axioms pair_mem
#print axioms zero_mem
#print axioms seed_excluded
#print axioms scale_pos
#print axioms scale_le_one
#print axioms two_formula
#print axioms pair_formula
#print axioms zero_formula
#print axioms left_formula
#print axioms right_formula
#print axioms shift_formula
#print axioms left_membership
#print axioms right_membership
#print axioms witness_difference
#print axioms witness_common_gap
#print axioms approx_range
#print axioms approx_prev
#print axioms approx_antitone
#print axioms actual_split
#print axioms actual_seed
#print axioms actual_witness_difference
#print axioms actual_witness_common_gap
#print axioms approx_lift
#print axioms actual_interval
#print axioms actual_right_intervals
#print axioms scaled_gap
#print axioms scaled_interval
end EndpointGerms83
