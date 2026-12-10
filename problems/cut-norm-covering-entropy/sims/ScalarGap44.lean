import Std

namespace ScalarGap44

/-- The shared mass of two rectangles is a real interval variable.
    Here `A` is the maximum positive residual on the first rectangle,
    `B` the maximum negative residual on the second, and `t` their overlap. -/
theorem overlapFeasible (A B t d : Rat) (ht : 0 ≤ t) :
    (∃ w : Rat, 0 ≤ w ∧ w ≤ t ∧ d < A - t + w ∧ d < B - w) ↔
    d < A ∧ d < B ∧ 2*d < A+B-t := by
  constructor
  · rintro ⟨w, hw0, hwt, h1, h2⟩
    exact ⟨by grind, by grind, by grind⟩
  · rintro ⟨hA,hB,hAB⟩
    by_cases h0 : d < A-t
    · exact ⟨0, by grind, ht, by grind, by grind⟩
    · by_cases hT : d < B-t
      · exact ⟨t, ht, by grind, by grind, by grind⟩
      · let w : Rat := ((d-A+t)+(B-d))/2
        exact ⟨w, by grind, by grind, by grind, by grind⟩

/-- Strict failure at both adjacent scalar centers is exactly the two
    strict scalar thresholds, once the left cut has positive capacity. -/
theorem thresholdIff (A s t d q : Rat) (ht : 0 ≤ t) (hs : 0 < s)
    (hA : d < A) :
    (∃ w : Rat, 0 ≤ w ∧ w ≤ t ∧ d < A - t + w ∧ d < q*s - w) ↔
    d/s < q ∧ (2*d+t-A)/s < q := by
  rw [overlapFeasible A (q*s) t d ht]
  constructor
  · intro h
    exact ⟨(Rat.div_lt_iff hs).2 (by grind), (Rat.div_lt_iff hs).2 (by grind)⟩
  · intro h
    have hb := (Rat.div_lt_iff hs).1 h.1
    have hab := (Rat.div_lt_iff hs).1 h.2
    exact ⟨hA, hb, by grind⟩

/-- An affine function on a closed interval is at least the smaller
    of its endpoint values. No discretization is used. -/
theorem affineEnds (c b l x u z : Rat) (hl : l ≤ x) (hu : x ≤ u)
    (h1 : z ≤ c*l+b) (h2 : z ≤ c*u+b) : z ≤ c*x+b := by
  by_cases hc : 0 ≤ c
  · have h := Rat.mul_le_mul_of_nonneg_left hl hc
    grind
  · have h := Rat.mul_le_mul_of_nonneg_left hu (c := -c) (by grind)
    grind

/-- Unnormalized symmetric-difference count for minimally overlapping
    row and column sides, all at least a strict majority. -/
def diffMajor (n i j k l : Rat) : Rat :=
  n*n - i*j-k*l+2*(i+k-n)*(j+l-n)

/-- In a square with odd side n, all four majority-sized rectangle
    sides force at least n cells of difference from complementarity.
    Here n >= 3, and m=(n+1)/2. -/
theorem majorityDiff (n i j k l : Rat) (hn : 3 ≤ n)
    (hi : (n+1)/2 ≤ i) (hi' : i ≤ n)
    (hj : (n+1)/2 ≤ j) (hj' : j ≤ n)
    (hk : (n+1)/2 ≤ k) (hk' : k ≤ n)
    (hl : (n+1)/2 ≤ l) (hl' : l ≤ n) : n ≤ diffMajor n i j k l := by
  let m := (n+1)/2
  have corner : ∀ a b c d : Rat,
      (a=m ∨ a=n) → (b=m ∨ b=n) → (c=m ∨ c=n) → (d=m ∨ d=n) →
      n ≤ diffMajor n a b c d := by
    intro a b c d ha hb hc hd
    have hnn : 0 ≤ (n-1)*(n-3) := Rat.mul_nonneg (by grind) (by grind)
    have hnn2 : 0 ≤ (n-1)*(n-1) := Rat.mul_nonneg (by grind) (by grind)
    have hnn3 : 0 ≤ n*(n-1) := Rat.mul_nonneg (by grind) (by grind)
    rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;>
      rcases hc with rfl|rfl <;> rcases hd with rfl|rfl <;>
      unfold diffMajor <;> (try dsimp [m] at *) <;> grind
  have extL : ∀ a b c : Rat, (a=m ∨ a=n) → (b=m ∨ b=n) → (c=m ∨ c=n) → n ≤ diffMajor n a b c l := by
    intro a b c ha hb hc
    have h1 := corner a b c m ha hb hc (Or.inl rfl)
    have h2 := corner a b c n ha hb hc (Or.inr rfl)
    let C := 2*(a+c-n)-c
    let B := n*n-a*b+2*(a+c-n)*(b-n)
    have e : ∀ x : Rat, diffMajor n a b c x = C*x+B := by
      intro x; unfold diffMajor; dsimp [C,B]; grind
    rw [e] at h1 h2 ⊢
    exact affineEnds C B m l n n hl hl' h1 h2
  have extK : ∀ a b : Rat, (a=m ∨ a=n) → (b=m ∨ b=n) → n ≤ diffMajor n a b k l := by
    intro a b ha hb
    have h1 := extL a b m ha hb (Or.inl rfl)
    have h2 := extL a b n ha hb (Or.inr rfl)
    let C := 2*(b+l-n)-l
    let B := n*n-a*b+2*(a-n)*(b+l-n)
    have e : ∀ x : Rat, diffMajor n a b x l = C*x+B := by
      intro x; unfold diffMajor; dsimp [C,B]; grind
    rw [e] at h1 h2 ⊢
    exact affineEnds C B m k n n hk hk' h1 h2
  have extJ : ∀ a : Rat, (a=m ∨ a=n) → n ≤ diffMajor n a j k l := by
    intro a ha
    have h1 := extK a m ha (Or.inl rfl)
    have h2 := extK a n ha (Or.inr rfl)
    let C := 2*(a+k-n)-a
    let B := n*n-k*l+2*(a+k-n)*(l-n)
    have e : ∀ x : Rat, diffMajor n a x k l = C*x+B := by
      intro x; unfold diffMajor; dsimp [C,B]; grind
    rw [e] at h1 h2 ⊢
    exact affineEnds C B m j n n hj hj' h1 h2
  have h1 := extJ m (Or.inl rfl)
  have h2 := extJ n (Or.inr rfl)
  let C := 2*(j+l-n)-j
  let B := n*n-k*l+2*(k-n)*(j+l-n)
  have e : ∀ x : Rat, diffMajor n x j k l = C*x+B := by
    intro x; unfold diffMajor; dsimp [C,B]; grind
  rw [e] at h1 h2 ⊢
  exact affineEnds C B m i n n hi hi' h1 h2

/-- The odd-side difference bound implies the two-center mixed-cut
    inequality at the proposed optimal radius. The inequality is scaled
    by 3*n+1 so that the denominator never obscures the endpoint. -/
theorem oddGapBound (n r s t d : Rat) (hn : 0 < n)
    (hd : d = 1-r-s+2*t) (hD : 1 <= n*d) (htd : t <= d) :
    (2*n+1)*(r+s)-(3*n+1)*t <= 2*n := by
  have h := Rat.mul_nonneg (a := n+1) (b := d-t) (by grind) (by grind)
  have e : (2*n+1)*(r+s)-(3*n+1)*t = 2*n+1 - n*d - (n+1)*(d-t) := by
    rw [hd]; grind
  rw [e]
  grind

/-- Universal bound for two scalar centers of radius at least 1/3,
    from inclusion-exclusion for the two cut rectangles. -/
theorem evenGapBound (r s t d : Rat) (_hr : 0 <= r) (_hs : 0 <= s)
    (ht : 0 <= t) (hunion : r+s-t <= 1) (hd : 1/3 <= d) (hd' : d <= 1) :
    (1-d)*(r+s)-t <= 2*d := by
  have h := Rat.mul_le_mul_of_nonneg_left hunion (c := 1-d) (by grind)
  have h' := Rat.mul_nonneg (a := d) (b := t) (by grind) ht
  grind

/-- The two intersecting strict-majority strips on an odd grid witness
    failure at every smaller radius. Both first-cut capacity and the
    combined capacity are strict. All inequalities are multiplied by n. -/
theorem oddWitness (n d : Rat) (_hn : 1 <= n) (_hd : 0 <= d)
    (h : d*(3*n+1) < n) :
    2*n*d < (1-d)*(n+1) ∧
    2*n*d < (1-d)*(n+1)-1 := by
  constructor <;> grind

end ScalarGap44
#print axioms ScalarGap44.overlapFeasible
#print axioms ScalarGap44.thresholdIff
#print axioms ScalarGap44.affineEnds
#print axioms ScalarGap44.majorityDiff
#print axioms ScalarGap44.oddGapBound
#print axioms ScalarGap44.evenGapBound
#print axioms ScalarGap44.oddWitness
