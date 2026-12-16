import Std

/- Arithmetic cores for the capped b-matching argument. Graph incidence,
   polyhedral extremality and the monomial interpretation are analytic in
   capped-odd-cycle-normalization-agent33.md. -/
namespace CappedOddCycle33

-- A J-factor needs one Q-token; an internal edge consumes one extra token.
theorem allocation_budget (b h v U k : Nat)
    (hb : b <= k) (hh : h <= k) (hu : h + v <= U)
    (hc : b + v <= U) : b - h <= k - h ∧ b - h <= U - (h + v) := by
  omega

theorem allocate_two (r A B : Nat) (h : r <= A + B) :
    ∃ a b : Nat, a <= A ∧ b <= B ∧ a + b = r := by
  refine ⟨min r A, r - min r A, ?_, ?_, ?_⟩ <;> omega

-- If consecutive positive fractional parts sum to the denominator,
-- an odd closed chain has fractional part exactly one half.
theorem alternating_even (D : Nat) (f : Nat → Nat) (k : Nat)
    (h : ∀ i, i < 2*k → f i + f (i+1) = D) : f (2*k) = f 0 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h' : ∀ i, i < 2*k → f i + f (i+1) = D := by
      intro i hi; exact h i (by omega)
    have h0 := ih h'
    have h1 := h (2*k) (by omega)
    have h2 := h (2*k+1) (by omega)
    have h3 : 2*(k+1) = 2*k+2 := by omega
    have h4 : 2*k+1+1 = 2*k+2 := by omega
    rw [h4] at h2
    rw [h3]
    omega

theorem odd_fraction_half (D : Nat) (f : Nat → Nat) (k : Nat)
    (h : ∀ i, i < 2*k+1 → f i + f (i+1) = D)
    (wrap : f (2*k+1) = f 0) : 2*f 0 = D := by
  have he := alternating_even D f k (by intro i hi; exact h i (by omega))
  have hl := h (2*k) (by omega)
  omega

-- Cycle edges numbered 0,...,2m, with edges 0 and 2m incident at
-- the chosen centre. Round down at even indices, up at odd, or vice versa.
def down (i n : Nat) : Nat := n + i % 2
def up (i n : Nat) : Nat := n + (i+1) % 2

theorem down_adjacent (i a b : Nat) :
    down i a + down (i+1) b = a+b+1 := by
  unfold down; omega

theorem up_adjacent (i a b : Nat) :
    up i a + up (i+1) b = a+b+1 := by
  unfold up; omega

theorem down_centre (m a b : Nat) :
    down 0 a + down (2*m) b = a+b := by
  unfold down; omega

theorem up_centre (m a b : Nat) :
    up 0 a + up (2*m) b = a+b+2 := by
  unfold up; omega

-- An integer cap either admits a bridge increment, or admits decrement,
-- or is zero. This is the only exceptional obstruction for two cycles.
theorem cap_repair (v T : Nat) (h : v <= T) :
    v+1 <= T ∨ (0 < v ∧ v-1 <= T) ∨ (v=0 ∧ T=0) := by omega

-- Both odd cycles rounded down lose one matching unit total. If the
-- doubled matching optimum is greater than 2k, that loss can only matter
-- at equality when two half-integral cycles are present.
theorem two_cycle_loss (M k : Nat) (h : k <= M) (hbad : ¬ k <= M-1)
    (hk : 0 < k) : M = k := by omega

theorem odd_total_no_matching (a b : Nat) (h : 2*a = 2*b+1) : False := by omega

-- A residual exponent budget can be split into extra Q-tokens at the
-- exceptional-pair generator and a degree-m mixed product.
theorem residual_split (k0 d m b H S : Nat)
    (hd : d <= k0) (hH : H <= m) (hb : b = d+H+S)
    (hdeg : b <= k0+m) :
    ∃ r : Nat, r <= S ∧ d+r <= k0 ∧ H <= b-(d+r) ∧
      b-(d+r) <= m ∧ b = (d+r)+(b-(d+r)) := by
  refine ⟨b-d-m, ?_, ?_, ?_, ?_, ?_⟩ <;> omega

-- When Q is precisely the bridge endpoints there is no slack there;
-- the exceptional pair always accounts for exactly two J-factors.
theorem two_token_residual (k0 m b H a : Nat)
    (hk : 2 <= k0) (hH : H <= m) (hb : b=2+H)
    (ha : a+b=k0+m) :
    b >= 2 ∧ a >= k0-2 ∧ b-2=H ∧ a-(k0-2)=m-H := by omega

-- Injectivity of edge-count incidence on an odd cycle: differences
-- alternate and close after an odd number of steps.
theorem alternating_diff_even (f : Nat → Int) (k : Nat)
    (h : ∀ i, i < 2*k → f i + f (i+1) = 0) : f (2*k) = f 0 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h' : ∀ i, i < 2*k → f i + f (i+1) = 0 := by
      intro i hi; exact h i (by omega)
    have h0 := ih h'
    have h1 := h (2*k) (by omega)
    have h2 := h (2*k+1) (by omega)
    have h3 : 2*(k+1) = 2*k+2 := by omega
    have h4 : 2*k+1+1 = 2*k+2 := by omega
    rw [h4] at h2
    rw [h3]
    omega

theorem odd_incidence_zero (f : Nat → Int) (k : Nat)
    (h : ∀ i, i < 2*k+1 → f i + f (i+1) = 0)
    (wrap : f (2*k+1) = f 0) : ∀ i, i <= 2*k+1 → f i = 0 := by
  have he := alternating_diff_even f k (by intro i hi; exact h i (by omega))
  have hl := h (2*k) (by omega)
  have hz : f 0 = 0 := by omega
  intro i hi
  induction i with
  | zero => exact hz
  | succ i ih =>
    have hj := ih (by omega)
    have hh := h i (by omega)
    omega

#print axioms allocation_budget
#print axioms allocate_two
#print axioms alternating_even
#print axioms odd_fraction_half
#print axioms down_adjacent
#print axioms up_adjacent
#print axioms down_centre
#print axioms up_centre
#print axioms cap_repair
#print axioms two_cycle_loss
#print axioms odd_total_no_matching
#print axioms residual_split
#print axioms two_token_residual
#print axioms alternating_diff_even
#print axioms odd_incidence_zero
end CappedOddCycle33
