import Std

/-! Finite kernel-checked combinatorics for the two-layer gamma divisor
    selection theorem. Integers model common-denominator scaled rational
    grids, with floor supplied by Euclidean division. The analytic gamma,
    Bessel, Pólya-Schur and infinite product arguments are in the manuscript. -/
namespace FoxBuffer95

/-- Floor increment differs from the floor of its length by at most one. -/
theorem floor_increment (p q d : Int) (hd : 0 < d) :
    q/d ≤ (p+q)/d-p/d ∧ (p+q)/d-p/d ≤ q/d+1 := by
  rw [Int.add_ediv (by omega : d ≠ 0)]
  have hs : d.sign = 1 := Int.sign_eq_one_of_pos hd
  rw [hs]
  split <;> omega

/-- Superadditivity of floors, for a common positive denominator. -/
theorem floor_superadd (p q d : Int) (hd : 0 < d) :
    p/d+q/d ≤ (p+q)/d := by
  have h := (floor_increment p q d hd).1
  omega

/-- Any two pole lattices with aggregate slope no larger than the zero
    lattice have an interval deficit at most two, allowing arbitrary offsets.
    All six arguments are scaled numerators at the initial endpoint and over
    the length of the interval; q0 >= q1+q2 represents slope domination. -/
theorem two_grid_deficit (p0 p1 p2 q0 q1 q2 d : Int) (hd : 0 < d)
    (h : q1+q2 ≤ q0) :
    ((p1+q1)/d-p1/d)+((p2+q2)/d-p2/d)
       ≤ ((p0+q0)/d-p0/d)+2 := by
  have h0 := (floor_increment p0 q0 d hd).1
  have h1 := (floor_increment p1 q1 d hd).2
  have h2 := (floor_increment p2 q2 d hd).2
  have ha := floor_superadd q1 q2 d hd
  have hb := Int.ediv_le_ediv hd h
  omega

/-- Prefix domination is certified by real affine domination in scaled form. -/
theorem prefix_floor (z p q d : Int) (hd : 0 < d) (h : p+q ≤ z) :
    p/d+q/d ≤ z/d := by
  have h1 := floor_superadd p q d hd
  have h2 := Int.ediv_le_ediv hd h
  omega

/-- Maximal surplus discarded by a buffer of capacity K. N is the original
    cumulative zero-minus-pole count after simultaneous cancellation. -/
def discarded (K : Nat) (N : Nat → Nat) : Nat → Nat
  | 0 => N 0-K
  | n+1 => max (discarded K N n) (N (n+1)-K)

def buffer (K : Nat) (N : Nat → Nat) (n : Nat) := N n-discarded K N n

/-- The discarded count dominates each past overflow. -/
theorem discarded_ge (K : Nat) (N : Nat → Nat) (n j : Nat) (h : j ≤ n) :
    N j-K ≤ discarded K N n := by
  induction n with
  | zero =>
    have hj : j=0 := by omega
    subst j
    exact Nat.le_refl _
  | succ n ih =>
    by_cases hj : j=n+1
    · subst j; exact Nat.le_max_right _ _
    · exact Nat.le_trans (ih (by omega)) (Nat.le_max_left _ _)

/-- The discarded count is at most every upper bound on past overflows. -/
theorem discarded_le (K : Nat) (N : Nat → Nat) (n B : Nat)
    (h : ∀ j ≤ n, N j-K ≤ B) : discarded K N n ≤ B := by
  induction n with
  | zero => exact h 0 (by omega)
  | succ n ih =>
    exact Nat.max_le.mpr ⟨ih (fun j hj => h j (by omega)),h (n+1) (by omega)⟩

/-- Exactly the interval-deficit condition is necessary and sufficient for
    greedy clipping to retain a nonnegative original balance. -/
theorem buffer_feasible_iff (K : Nat) (N : Nat → Nat) (n : Nat) :
    discarded K N n ≤ N n ↔ ∀ j ≤ n, N j ≤ N n+K := by
  constructor
  · intro h j hj
    have hh := discarded_ge K N n j hj
    omega
  · intro h
    apply discarded_le
    intro j hj
    have hh := h j hj
    omega

/-- Buffer never exceeds its capacity. -/
theorem buffer_capacity (K : Nat) (N : Nat → Nat) (n : Nat) :
    buffer K N n ≤ K := by
  have h := discarded_ge K N n n (by omega)
  unfold buffer
  omega

/-- If there is no underflow, the buffer accounts for the complete original
    balance exactly, without truncated subtraction. -/
theorem accounting (K : Nat) (N : Nat → Nat) (n : Nat)
    (h : ∀ j ≤ n, N j ≤ N n+K) :
    buffer K N n+discarded K N n=N n := by
  have hh := (buffer_feasible_iff K N n).2 h
  unfold buffer
  omega

/-- A zero is retained exactly when there is space in the buffer. -/
theorem zero_step (K : Nat) (N : Nat → Nat) (n : Nat)
    (hN : N (n+1)=N n+1) (hF : discarded K N n≤N n) :
    (buffer K N n < K →
       discarded K N (n+1)=discarded K N n ∧ buffer K N (n+1)=buffer K N n+1) ∧
    (buffer K N n=K →
       discarded K N (n+1)=discarded K N n+1 ∧ buffer K N (n+1)=K) := by
  unfold buffer
  constructor
  · intro h
    have hd : N (n+1)-K ≤ discarded K N n := by omega
    have he : discarded K N (n+1)=discarded K N n := by
      simp [discarded, Nat.max_eq_left hd]
    rw [he]
    omega
  · intro h
    have hd : N (n+1)-K = discarded K N n+1 := by omega
    have he : discarded K N (n+1)=discarded K N n+1 := by
      simp [discarded, hd]
    rw [he]
    omega

/-- A pole is never discarded. Feasibility at the next prefix forces the
    current buffer to be nonempty and decreases its height exactly one. -/
theorem pole_step (K : Nat) (N : Nat → Nat) (n : Nat)
    (hN : N n=N (n+1)+1) (hF : discarded K N (n+1)≤N (n+1)) :
    discarded K N (n+1)=discarded K N n ∧
    buffer K N (n+1)+1=buffer K N n ∧ 0<buffer K N n := by
  have hG := discarded_ge K N n n (by omega)
  have hd : N (n+1)-K ≤ discarded K N n := by omega
  have he : discarded K N (n+1)=discarded K N n := by
    simp [discarded, Nat.max_eq_left hd]
  rw [he] at hF
  unfold buffer
  rw [he]
  omega

/-- A uniform two-lattice deficit gives a two-layer height bound for every
    prefix, regardless of the total surplus. -/
theorem two_layer_capacity (N : Nat → Nat)
    (h : ∀ j n, j ≤ n → N j ≤ N n+2) (n : Nat) :
    discarded 2 N n ≤ N n ∧ buffer 2 N n ≤ 2 ∧
      buffer 2 N n+discarded 2 N n=N n := by
  exact ⟨(buffer_feasible_iff 2 N n).2 (fun j hj => h j n hj),
    buffer_capacity 2 N n, accounting 2 N n (fun j hj => h j n hj)⟩

/-- Exact affine relation for the shifted one-numerator prefix inequality.
    Here C=A+delta and d<=nu+(delta-1)*B; t>=B. Rational arithmetic models
    the cleared inequality; no rounding argument is left implicit. -/
theorem shifted_prefix (a delta d nu B t : Rat)
    (hd : 1 ≤ delta) (hB : B ≤ t) (h : d ≤ nu+(delta-1)*B) :
    a*t+(t-nu) ≤ (a+delta)*t-d := by
  have hh := Rat.mul_le_mul_of_nonneg_left hB (by grind : 0 ≤ delta-1)
  grind

/-- Shifted-grid first-zero bound for the basic region. -/
theorem first_zero (a delta nu : Rat) (hd : 1 ≤ delta)
    (ha : 0 < a) (_hn : 0 ≤ nu) (hB : a*(nu+1) ≤ 1) :
    (a+delta)*nu < delta*(nu+1) := by
  have h : a*nu < 1 := by grind
  grind

/-- Improved shifted basis, large reciprocal slope. Exact arithmetic
    for rho = B(B-1/2)/(B+1/2), clearing its positive denominator. -/
theorem shifted_large (B delta : Rat) (hB : 2 ≤ B) (hd : 1 ≤ delta) :
    (delta*B+1)*(B-1/2) ≤ delta*B*(B+1/2) := by
  have h : B ≤ delta*B := by
    have h := Rat.mul_le_mul_of_nonneg_right hd (by grind : 0 ≤ B)
    grind
  grind

/-- Improved shifted basis, 3/2 <= B <= 2. -/
theorem shifted_mid (B delta : Rat) (hB : 3/2 ≤ B) (hB' : B ≤ 2)
    (hd : 1 ≤ delta) :
    (delta*B+1)*(2*B-5/2) ≤ delta*B*(5/2) := by
  have hp : 0 ≤ delta*B := Rat.mul_nonneg (by grind) (by grind)
  have h1 : 0 ≤ delta*B+1 := by grind
  have h2 : (2*B-5/2) ≤ 3/2 := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 h1
  have h4 : B ≤ delta*B := by
    have h := Rat.mul_le_mul_of_nonneg_right hd (by grind : 0 ≤ B)
    grind
  grind

end FoxBuffer95
#print axioms FoxBuffer95.floor_increment
#print axioms FoxBuffer95.floor_superadd
#print axioms FoxBuffer95.two_grid_deficit
#print axioms FoxBuffer95.prefix_floor
#print axioms FoxBuffer95.discarded_ge
#print axioms FoxBuffer95.discarded_le
#print axioms FoxBuffer95.buffer_feasible_iff
#print axioms FoxBuffer95.buffer_capacity
#print axioms FoxBuffer95.accounting
#print axioms FoxBuffer95.zero_step
#print axioms FoxBuffer95.pole_step
#print axioms FoxBuffer95.two_layer_capacity
#print axioms FoxBuffer95.shifted_prefix
#print axioms FoxBuffer95.first_zero
#print axioms FoxBuffer95.shifted_large
#print axioms FoxBuffer95.shifted_mid
