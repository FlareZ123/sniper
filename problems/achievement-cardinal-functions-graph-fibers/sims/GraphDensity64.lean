import Std
import Std.Tactic

/-!
Independent check of the binary row mechanism and the integer arithmetic in the
separated-scale counterexample to the density question in Problem 2.9.
Real infinite-series summation and cardinal arithmetic are separate proofs.
-/
namespace GraphDensity64

structure State where
  a : Nat → Nat → Int
  p : Nat → Nat → Int
  deriving Inhabited

def Binary (s : State) : Prop :=
  (∀ i k, s.a i k = 0 ∨ s.a i k = 1) ∧
  (∀ i j, s.p i j = 0 ∨ s.p i j = 1)

-- Only entries i<j of p are coordinates; others are fixed to zero.
def Canonical (s : State) : Prop := ∀ i j, j ≤ i → s.p i j = 0

def SameRows (s t : State) : Prop :=
  (∀ i k, s.a i (k+1) - s.a i k = t.a i (k+1) - t.a i k) ∧
  (∀ i j, i < j → s.a i j + s.a j i - s.p i j =
                          t.a i j + t.a j i - t.p i j)

def Zero : State := ⟨fun _ _ => 0, fun _ _ => 0⟩

def unitRoot (r : Nat) (i : Nat) : Int := if i = r then 1 else 0

def singletonState (r : Nat) : State :=
  ⟨fun i _ => unitRoot r i,
   fun i j => if i < j then unitRoot r i + unitRoot r j else 0⟩

theorem root_diff (s t : State) (h : SameRows s t) (i k : Nat) :
    t.a i k - s.a i k = t.a i 0 - s.a i 0 := by
  induction k with
  | zero => rfl
  | succ k ih => have h' := h.1 i k; omega

theorem p_diff (s t : State) (h : SameRows s t) {i j : Nat} (hij : i < j) :
    t.p i j - s.p i j = (t.a i 0 - s.a i 0) + (t.a j 0 - s.a j 0) := by
  have h' := h.2 i j hij
  have h1 := root_diff s t h i j
  have h2 := root_diff s t h j i
  omega

theorem two_positive_impossible (s t : State) (hs : Binary s) (ht : Binary t)
    (h : SameRows s t) {i j : Nat} (hij : i < j) :
    ¬ (t.a i 0 - s.a i 0 = 1 ∧ t.a j 0 - s.a j 0 = 1) := by
  intro ⟨hi,hj⟩
  have hp := p_diff s t h hij
  rcases hs.2 i j with hs' | hs' <;> rcases ht.2 i j with ht' | ht' <;> omega

theorem two_negative_impossible (s t : State) (hs : Binary s) (ht : Binary t)
    (h : SameRows s t) {i j : Nat} (hij : i < j) :
    ¬ (t.a i 0 - s.a i 0 = -1 ∧ t.a j 0 - s.a j 0 = -1) := by
  intro ⟨hi,hj⟩
  have hp := p_diff s t h hij
  rcases hs.2 i j with hs' | hs' <;> rcases ht.2 i j with ht' | ht' <;> omega

theorem roots_injective (s t u : State) (ht : Canonical t) (hu : Canonical u)
    (h : SameRows s t) (h' : SameRows s u) (hr : ∀ i, t.a i 0 = u.a i 0) : t = u := by
  cases t with | mk ta tp =>
  cases u with | mk ua up =>
  have ha : ta = ua := by
    funext i k
    have ht' := root_diff s ⟨ta,tp⟩ h i k
    have hu' := root_diff s ⟨ua,up⟩ h' i k
    have hr' := hr i
    simp only at ht' hu' hr'
    omega
  have hp : tp = up := by
    funext i j
    by_cases hij : i < j
    · have ht' := p_diff s ⟨ta,tp⟩ h hij
      have hu' := p_diff s ⟨ua,up⟩ h' hij
      have hi := hr i
      have hj := hr j
      simp only at ht' hu' hi hj
      omega
    · have hji : j ≤ i := by omega
      have ht' := ht i j hji
      have hu' := hu i j hji
      simp only at ht' hu'
      omega
  cases ha; cases hp; rfl

theorem zero_binary : Binary Zero := ⟨fun _ _ => Or.inl rfl, fun _ _ => Or.inl rfl⟩
theorem zero_canonical : Canonical Zero := fun _ _ _ => rfl
theorem zero_rows : SameRows Zero Zero := by constructor <;> intros <;> rfl

theorem singleton_binary (r : Nat) : Binary (singletonState r) := by
  constructor
  · intro i k; by_cases h : i = r <;> simp [singletonState,unitRoot,h]
  · intro i j
    simp only [singletonState]
    split
    · rename_i hij
      by_cases hi : i = r <;> by_cases hj : j = r <;>
        simp [unitRoot,hi,hj] at * <;> omega
    · simp

theorem singleton_canonical (r : Nat) : Canonical (singletonState r) := by
  intro i j h; simp [singletonState,show ¬ i < j by omega]

theorem singleton_rows (r : Nat) : SameRows Zero (singletonState r) := by
  constructor
  · intro i k; simp [Zero,singletonState]
  · intro i j h; simp [Zero,singletonState,h]

theorem singleton_ne_zero (r : Nat) : singletonState r ≠ Zero := by
  intro h; have h' := congrArg (fun s : State => s.a r 0) h
  simp [singletonState,unitRoot,Zero] at h'

theorem singleton_inj {r t : Nat} (h : singletonState r = singletonState t) : r = t := by
  have h' := congrArg (fun s : State => s.a r 0) h
  apply Classical.byContradiction
  intro hn
  simp [singletonState,unitRoot,hn] at h'

theorem zero_fiber_exact (s : State) (hs : Binary s) (hc : Canonical s)
    (h : SameRows Zero s) : s = Zero ∨ ∃ r : Nat, s = singletonState r := by
  by_cases ex : ∃ r, s.a r 0 = 1
  · obtain ⟨r, hr⟩ := ex
    right; refine ⟨r, ?_⟩
    apply roots_injective Zero s (singletonState r) hc (singleton_canonical r) h (singleton_rows r)
    intro i
    by_cases hi : i = r
    · subst i; simp [singletonState,unitRoot,hr]
    · have hz : s.a i 0 = 0 := by
        rcases hs.1 i 0 with hz | ho
        · exact hz
        · have hord : i < r ∨ r < i := by omega
          cases hord with
          | inl hlt => exact False.elim (two_positive_impossible Zero s zero_binary hs h hlt (by simp [Zero,ho,hr]))
          | inr hlt => exact False.elim (two_positive_impossible Zero s zero_binary hs h hlt (by simp [Zero,ho,hr]))
      simp [singletonState,unitRoot,hi,hz]
  · left
    apply roots_injective Zero s Zero hc zero_canonical h zero_rows
    intro i; rcases hs.1 i 0 with hz | ho
    · exact hz
    · exact False.elim (ex ⟨i,ho⟩)

-- A bounded remainder inequality independent of any asymptotic approximation.
-- The tail of a 64-scaled, 3-bounded radix-256 series, in units of
-- 256^{-r}/255, lies between -192 and 192.
theorem signed_difference_gap (d t : Int) (hd : 1 ≤ d ∧ d ≤ 3)
    (ht : -192 ≤ t ∧ t ≤ 192) :
    8702 < 64 * 255 * d + t ∧ 64 * 255 * d + t < 256 * 255 := by omega

theorem negative_leading_sign (d t : Int) (hd : -3 ≤ d ∧ d ≤ -1)
    (ht : -192 ≤ t ∧ t ≤ 192) : 64 * 255 * d + t < 0 := by omega

theorem positive_B_gap (v : Int) (h : v ≤ 8702 ∨ 256*255 ≤ v) :
    ¬ (8702 < v ∧ v < 256*255) := by omega

-- Literal list of weights at a level, with two copies of each of the
-- eight low and high weights. The indices of equal atoms are distinguished.
def blockWeights : List Nat := (List.range 8).flatMap fun j => [256,256,256+2^j,256+2^j]

theorem block_length : blockWeights.length = 32 := by decide
theorem block_total : blockWeights.sum = 8702 := by decide
theorem block_min : ∀ x ∈ blockWeights, 256 ≤ x := by decide

-- Choose one atom from each pair of low/high choices; binary representation
-- of m gives the exact block subtotal 2048+m.
def chosenWeights (m : Nat) : List Nat := (List.range 8).map fun j => 256 + if m.testBit j then 2^j else 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 3000000 in
theorem all_digit_subtotals : ∀ m : Fin 256, (chosenWeights m.val).sum = 2048 + m.val := by decide

-- Label choice within a duplicated pair, at each level, is independently
-- recoverable from the representation. This is an injection for arbitrary
-- infinite streams, not a finite-prefix counting estimate.
def labeled (digits : Nat → Fin 256) (choices : Nat → Bool) : Nat → Fin 8 → Bool × Bool :=
  fun n j => ((digits n).val.testBit j.val, if j.val = 0 then choices n else false)

theorem infinite_label_injective (digits : Nat → Fin 256) (u v : Nat → Bool)
    (h : labeled digits u = labeled digits v) : u = v := by
  funext n
  have h' := congrArg (fun f => (f n (0 : Fin 8)).2) h
  simpa [labeled] using h'

#print axioms root_diff
#print axioms p_diff
#print axioms two_positive_impossible
#print axioms two_negative_impossible
#print axioms roots_injective
#print axioms singleton_binary
#print axioms singleton_canonical
#print axioms singleton_rows
#print axioms singleton_ne_zero
#print axioms singleton_inj
#print axioms zero_fiber_exact
#print axioms signed_difference_gap
#print axioms negative_leading_sign
#print axioms positive_B_gap
#print axioms block_length
#print axioms block_total
#print axioms block_min
#print axioms all_digit_subtotals
#print axioms infinite_label_injective
end GraphDensity64
