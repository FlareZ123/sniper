import Lean

namespace AlternatingHall29

universe u v
variable {X : Type u} {Y : Type v}
variable (S T : X → Y → Prop) (r s : X → Y → Int)

/-- Even alternating walks, starting and ending on the source side. -/
inductive Walk : X → X → Type (max u v) where
  | nil (x : X) : Walk x x
  | step {x z u : X} (y : Y) (f : S x y) (b : T z y)
      (tail : Walk z u) : Walk x u

/-- The forward reward, minus reward and penalty on the reversed reference edge. -/
def Walk.weight {S T : X → Y → Prop} (r s : X → Y → Int) {x z : X} : Walk S T x z → Int
  | .nil _ => 0
  | .step y _ _ (x := x) (z := z) tail => r x y - r z y - s z y + Walk.weight r s tail

/-- Integer feasible potentials telescope over every alternating walk. -/
theorem walk_telescope (c : X → Int) (d : Y → Int)
    (hf : ∀ x y, S x y → r x y ≤ c x - d y)
    (hb : ∀ z y, T z y → c z - d y ≤ r z y + s z y)
    {x z : X} (w : Walk S T x z) : w.weight r s ≤ c x - c z := by
  induction w with
  | nil x => simp [Walk.weight]
  | @step x z u y f b tail ih =>
    have h1 := hf x y f
    have h2 := hb z y b
    simp only [Walk.weight]
    omega

/-- A nonempty predicate on natural numbers bounded by H has a maximum. -/
theorem nat_max_exists (P : Nat → Prop) (h0 : P 0) (H : Nat)
    (hH : ∀ n, P n → n ≤ H) : ∃ m, P m ∧ ∀ n, P n → n ≤ m := by
  induction H with
  | zero => exact ⟨0,h0,hH⟩
  | succ H ih =>
    classical
    by_cases h : P (H+1)
    · exact ⟨H+1,h,hH⟩
    · apply ih
      intro n hn
      have hh := hH n hn
      have hne : n ≠ H+1 := by
        intro e
        exact h (e ▸ hn)
      omega

/-- A set of integer weights containing 0 and bounded above by H has a maximum. -/
theorem int_max_exists (P : Int → Prop) (h0 : P 0) (H : Nat)
    (hH : ∀ n, P n → n ≤ (H : Int)) : ∃ m : Int, P m ∧ 0 ≤ m ∧ ∀ n, P n → n ≤ m := by
  obtain ⟨m, hm, hmax⟩ := nat_max_exists (fun n => P (n : Int)) h0 H (by
    intro n hn
    have h := hH n hn
    omega)
  refine ⟨(m : Int),hm,by omega,?_⟩
  intro n hn
  by_cases hneg : n < 0
  · omega
  · have hn0 : 0 ≤ n := by omega
    have hcast := Int.toNat_of_nonneg hn0
    have hP : P (n.toNat : Int) := by simpa [hcast] using hn
    have h := hmax n.toNat hP
    omega

/-- If all even walks have weight at most H, choose their maximal weight at each source. -/
theorem source_potential (H : Nat)
    (hwalk : ∀ x z, ∀ w : Walk S T x z, w.weight r s ≤ (H : Int)) :
    ∃ c : X → Int,
      (∀ x, 0 ≤ c x ∧ c x ≤ (H : Int)) ∧
      (∀ x z y, S x y → T z y → r x y - r z y - s z y + c z ≤ c x) := by
  classical
  let P (x : X) (n : Int) := ∃ z, ∃ w : Walk S T x z, w.weight r s = n
  have hm (x : X) : ∃ m : Int, P x m ∧ 0 ≤ m ∧ ∀ n, P x n → n ≤ m := by
    refine int_max_exists (P x) ⟨x,.nil x,rfl⟩ H ?_
    intro n ⟨z,w,hw⟩
    rw [← hw]
    exact hwalk x z w
  let c (x : X) := Classical.choose (hm x)
  have hc (x : X) : P x (c x) ∧ 0 ≤ c x ∧ ∀ n, P x n → n ≤ c x := Classical.choose_spec (hm x)
  refine ⟨c,?_,?_⟩
  · intro x
    obtain ⟨u,w,hw⟩ := (hc x).1
    have h := hwalk x u w
    rw [hw] at h
    exact ⟨(hc x).2.1,h⟩
  · intro x z y hf hb
    obtain ⟨u,w,hw⟩ := (hc z).1
    apply (hc x).2.2
    exact ⟨u,.step y hf hb w,by simp [Walk.weight, hw]⟩

/-- Destination potential: max(-K, reversed reference requirements). -/
theorem destination_potential (K H : Nat)
    (hT : ∀ x y, T x y → S x y)
    (hr : ∀ x y, S x y → 0 ≤ r x y ∧ r x y ≤ (K : Int))
    (hs : ∀ x y, T x y → 0 ≤ s x y)
    (c : X → Int) (hc : ∀ x, 0 ≤ c x ∧ c x ≤ (H : Int))
    (hstep : ∀ x z y, S x y → T z y → r x y - r z y - s z y + c z ≤ c x) :
    ∃ d : Y → Int,
      (∀ y, -(K : Int) ≤ d y ∧ d y ≤ (H : Int)) ∧
      (∀ x y, S x y → r x y ≤ c x - d y) ∧
      (∀ z y, T z y → c z - d y ≤ r z y + s z y) := by
  classical
  let P (y : Y) (n : Int) := n = 0 ∨ ∃ z, T z y ∧ n = c z - r z y - s z y + (K : Int)
  have hm (y : Y) : ∃ m : Int, P y m ∧ 0 ≤ m ∧ ∀ n, P y n → n ≤ m := by
    apply int_max_exists (P y) (Or.inl rfl) (H+K)
    intro n hn
    rcases hn with h | ⟨z,ht,h⟩
    · omega
    · have h1 := hc z
      have h2 := hr z y (hT z y ht)
      have h3 := hs z y ht
      omega
  let m (y : Y) := Classical.choose (hm y)
  let d (y : Y) := m y - (K : Int)
  have hd (y : Y) : P y (m y) ∧ 0 ≤ m y ∧ ∀ n, P y n → n ≤ m y := Classical.choose_spec (hm y)
  refine ⟨d,?_,?_,?_⟩
  · intro y
    have hn := (hd y).2.1
    change -(K : Int) ≤ m y - (K : Int) ∧ m y - (K : Int) ≤ (H : Int)
    rcases (hd y).1 with h | ⟨z,ht,h⟩
    · omega
    · have h1 := hc z
      have h2 := hr z y (hT z y ht)
      have h3 := hs z y ht
      omega
  · intro x y hf
    have h1 := hc x
    have h2 := hr x y hf
    change r x y ≤ c x - (m y - (K : Int))
    rcases (hd y).1 with h | ⟨z,ht,h⟩
    · omega
    · have h3 := hstep x z y hf ht
      omega
  · intro z y ht
    have h := (hd y).2.2 (c z - r z y - s z y + (K : Int)) (Or.inr ⟨z,ht,rfl⟩)
    change c z - (m y - (K : Int)) ≤ r z y + s z y
    omega

/-- Exact equivalence between the all-walk penalty budget and bounded dual potentials. -/
theorem budget_iff (K H : Nat)
    (hT : ∀ x y, T x y → S x y)
    (hr : ∀ x y, S x y → 0 ≤ r x y ∧ r x y ≤ (K : Int))
    (hs : ∀ x y, T x y → 0 ≤ s x y) :
    (∀ x z, ∀ w : Walk S T x z, w.weight r s ≤ (H : Int)) ↔
    ∃ (c : X → Int) (d : Y → Int),
      (∀ x, 0 ≤ c x ∧ c x ≤ (H : Int)) ∧
      (∀ y, -(K : Int) ≤ d y ∧ d y ≤ (H : Int)) ∧
      (∀ x y, S x y → r x y ≤ c x - d y) ∧
      (∀ z y, T z y → c z - d y ≤ r z y + s z y) := by
  constructor
  · intro h
    obtain ⟨c,hc,hstep⟩ := source_potential S T r s H h
    obtain ⟨d,hd,hf,hb⟩ := destination_potential S T r s K H hT hr hs c hc hstep
    exact ⟨c,d,hc,hd,hf,hb⟩
  · rintro ⟨c,d,hc,hd,hf,hb⟩ x z w
    have h := walk_telescope S T r s c d hf hb w
    have h1 := hc x
    have h2 := hc z
    omega

/-- Exact local clipping preserving the forward lower constraint. -/
theorem clip_forward (x y r R H : Int)
    (_hr : 0 ≤ r) (hrR : r ≤ R) (hxy : r ≤ x-y) :
    r ≤ min x H - min y (H-R) := by
  omega

/-- Clipping both endpoints first contracts their nonnegative gap. -/
theorem clip_gap (x y H : Int) (hxy : y ≤ x) :
    min x H - min y H ≤ x-y := by omega

/-- Extra destination clipping is exactly bounded by the local tail of y. -/
theorem clip_local (x y R H : Int) (hxy : y ≤ x) (hR : 0 ≤ R) :
    min x H - min y (H-R) ≤ x-y + min R (max 0 (y+R-H)) := by
  omega

#print axioms walk_telescope
#print axioms nat_max_exists
#print axioms int_max_exists
#print axioms source_potential
#print axioms destination_potential
#print axioms budget_iff
#print axioms clip_forward
#print axioms clip_gap
#print axioms clip_local
end AlternatingHall29
