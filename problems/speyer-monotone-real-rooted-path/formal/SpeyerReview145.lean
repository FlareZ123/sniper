import Std

namespace SpeyerReview145

-- A nonintersecting choice of intermediate row sets for a full-column
-- Toeplitz minor, in every dimension. Indices may be 0-based instead
-- of 1-based since the order and displacement are unchanged.
def route (i h d : Nat) : Nat := i + min h d

theorem route_strict (i j h di dj : Nat)
    (hij : i < j) (hd : di <= dj) : route i h di < route j h dj := by
  unfold route
  omega

theorem route_step (i h d : Nat) :
    route i h d <= route i (h+1) d ∧ route i (h+1) d <= route i h d + 1 := by
  unfold route
  omega

theorem route_endpoints (i m d : Nat) (hd : d <= m) :
    route i 0 d = i ∧ route i m d = i+d := by
  unfold route
  omega

-- Generic interval ordering on rational magnitudes. The same endpoint
-- comparisons, independent of rationality, apply to the real proof.
theorem opposite_blocks_up_down (a b c d x y : Rat)
    (_hab : a <= b) (_hcd : d <= c) (hbd : b < d)
    (hx : a <= x ∧ x <= b) (hy : d <= y ∧ y <= c) : x < y := by
  grind

theorem opposite_blocks_down_up (a b c d x y : Rat)
    (_hab : b <= a) (_hcd : c <= d) (hac : a < c)
    (hx : b <= x ∧ x <= a) (hy : c <= y ∧ y <= d) : x < y := by
  grind

-- Inactive roots strictly separate both endpoints of any moving root.
theorem inactive_left (p a b x : Rat) (ha : p < a) (hb : p < b)
    (hx : a <= x ∨ b <= x) : p < x := by
  grind

theorem inactive_right (p a b x : Rat) (ha : a < p) (hb : b < p)
    (hx : x <= a ∨ x <= b) : x < p := by
  grind

-- Shared interpolation preserves the strict order of two roots in the
-- same block. Here we write the difference in nonnegative weights.
theorem same_block_gap (u v s t : Rat) (hu : 0 < u) (hv : 0 < v)
    (hs : 0 <= s) (ht : 0 <= t) (hst : 0 < s+t) : 0 < s*u+t*v := by
  by_cases hp : 0 < s
  · have h1 : 0 < s*u := Rat.mul_pos hp hu
    have h2 : 0 <= t*v := Rat.mul_nonneg ht (Rat.le_of_lt hv)
    grind
  · have h0 : s = 0 := by grind
    have ht' : 0 < t := by grind
    have h1 : 0 < t*v := Rat.mul_pos ht' hv
    grind

-- Encode alternating block signs by parity (true = plus). This lemma is
-- unbounded: when there is no r-block run with the prescribed initial
-- sign, a B-row run in the prescribed list opposes all B block signs.
def alt (s : Bool) (i : Nat) : Bool := if i % 2 = 0 then s else !s

theorem alt_zero (s : Bool) : alt s 0 = s := by simp [alt]

theorem alt_shift (s : Bool) (i : Nat) : alt s (i+1) = !(alt s i) := by
  unfold alt
  by_cases h : i % 2 = 0
  · have h' : (i+1)%2 ≠ 0 := by omega
    simp [h,h']
  · have h' : (i+1)%2 = 0 := by omega
    simp [h,h']

theorem alt_flip (s : Bool) (i : Nat) : alt (!s) i = !(alt s i) := by
  unfold alt
  by_cases h : i % 2 = 0 <;> simp [h]

theorem oriented_run_or_opposing_rows (B r : Nat) (s tau : Bool)
    (_hB : 0 < B) (_hr : 0 < r) :
    (∃ o : Nat, o <= 1 ∧ o+r <= B ∧ ∀ i, i < r → alt s (o+i) = alt tau i) ∨
    (∃ o : Nat, o <= 1 ∧ o+B <= r ∧ ∀ i, i < B → alt tau (o+i) = !(alt s i)) := by
  by_cases hsame : s = tau
  · subst tau
    by_cases h : r <= B
    · left
      exact ⟨0, by omega, by omega, by intro i hi; simp⟩
    · right
      refine ⟨1, by omega, by omega, ?_⟩
      intro i hi
      rw [Nat.add_comm 1 i, alt_shift]
  · have hflip : tau = !s := by cases s <;> cases tau <;> simp_all
    subst tau
    by_cases h : r < B
    · left
      refine ⟨1, by omega, by omega, ?_⟩
      intro i hi
      rw [Nat.add_comm 1 i, alt_shift, alt_flip]
    · right
      exact ⟨0, by omega, by omega, by intro i hi; simp [alt_flip]⟩

-- The zero-padding count includes the trailing product row but the
-- cofactor freezes only interior rows. This checks both ends of that
-- indexing interface without bounding n.
theorem selected_count_bound (a b free cost n : Nat)
    (hb : 1 <= b) (hf : 1 <= free) (h : a+b+free+cost <= n) :
    2 <= 1+a+b+cost ∧ 1+a+b+cost <= n := by omega

#print axioms route_strict
#print axioms route_step
#print axioms route_endpoints
#print axioms opposite_blocks_up_down
#print axioms opposite_blocks_down_up
#print axioms inactive_left
#print axioms inactive_right
#print axioms same_block_gap
#print axioms alt_shift
#print axioms alt_flip
#print axioms oriented_run_or_opposing_rows
#print axioms selected_count_bound
end SpeyerReview145
