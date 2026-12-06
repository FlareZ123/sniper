import Std

namespace SingleBlock56

/-- Pascal binomial coefficients, including the zero convention. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, r + 1 => choose n r + choose n (r + 1)

@[simp] theorem choose_zero (n : Nat) : choose n 0 = 1 := by cases n <;> rfl

@[simp] theorem choose_pos (n r : Nat) : 0 < choose n r ↔ r ≤ n := by
  induction n generalizing r with
  | zero => cases r <;> simp [choose]
  | succ n ih =>
    cases r with
    | zero => simp
    | succ r =>
      change 0 < choose n r + choose n (r+1) ↔ r+1 ≤ n+1
      have a := ih r
      have b := ih (r+1)
      omega

theorem choose_mono (n m r : Nat) (hnm : n ≤ m) : choose n r ≤ choose m r := by
  induction m with
  | zero =>
    have he : n = 0 := by omega
    simp [he]
  | succ m ih =>
    by_cases h : n ≤ m
    · have h1 := ih h
      cases r with
      | zero => simp
      | succ r => change choose n (r+1) ≤ choose m r + choose m (r+1); omega
    · have : n = m+1 := by omega
      subst n
      exact Nat.le_refl _

theorem choose_strict (n m r : Nat) (hnm : n < m) (hr : 0 < r) (hrm : r ≤ m) :
    choose n r < choose m r := by
  cases m with
  | zero => omega
  | succ m =>
    cases r with
    | zero => omega
    | succ r =>
      have h1 := choose_mono n m (r+1) (by omega)
      have h2 : 0 < choose m r := (choose_pos m r).2 (by omega)
      change choose n (r+1) < choose m r + choose m (r+1)
      omega

/-- Finite sum over an initial interval, with the endpoint added last. -/
def fsum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => fsum f n + f n

theorem fsum_pos (f : Nat → Nat) (n : Nat) :
    0 < fsum f n ↔ ∃ r, r < n ∧ 0 < f r := by
  induction n with
  | zero => simp [fsum]
  | succ n ih =>
    constructor
    · intro h
      have hh : 0 < fsum f n + f n := h
      by_cases hp : 0 < fsum f n
      · obtain ⟨r, hr, hfr⟩ := ih.mp hp
        exact ⟨r, by omega, hfr⟩
      · exact ⟨n, by omega, by omega⟩
    · rintro ⟨r, hr, hfr⟩
      change 0 < fsum f n + f n
      by_cases h : r < n
      · have := ih.mpr ⟨r,h,hfr⟩
        omega
      · have : r = n := by omega
        subst r
        omega

theorem fsum_le (f g : Nat → Nat) (n : Nat) (H : ∀ r, r < n → f r ≤ g r) :
    fsum f n ≤ fsum g n := by
  induction n with
  | zero => simp [fsum]
  | succ n ih =>
    have hp := ih (fun r hr => H r (by omega))
    have hl := H n (by omega)
    change fsum f n + f n ≤ fsum g n + g n
    omega

theorem fsum_strict (f g : Nat → Nat) (n : Nat) (H : ∀ r, r < n → f r ≤ g r) :
    fsum f n < fsum g n ↔ ∃ r, r < n ∧ f r < g r := by
  induction n with
  | zero => simp [fsum]
  | succ n ih =>
    have H' : ∀ r, r < n → f r ≤ g r := fun r hr => H r (by omega)
    have hp := fsum_le f g n H'
    have hn := H n (by omega)
    have hh := ih H'
    constructor
    · intro h
      have h' : fsum f n + f n < fsum g n + g n := h
      by_cases hi : fsum f n < fsum g n
      · obtain ⟨r, hr, hfr⟩ := hh.mp hi
        exact ⟨r, by omega, hfr⟩
      · exact ⟨n, by omega, by omega⟩
    · rintro ⟨r, hr, hfr⟩
      change fsum f n + f n < fsum g n + g n
      by_cases hi : r < n
      · have := hh.mpr ⟨r,hi,hfr⟩
        omega
      · have : r = n := by omega
        subst r
        omega

/-- Weighted binomial sums after shifting the tail polynomial to 1+t. -/
def score (base k : Nat) (w : Nat → Nat) : Nat :=
  fsum (fun r => choose base (k-1-r) * w r) k

theorem score_positive (k : Nat) (w : Nat → Nat) :
    0 < score k k w ↔ ∃ r, r < k ∧ 0 < w r := by
  unfold score
  rw [fsum_pos]
  constructor
  · rintro ⟨r,hr,hp⟩
    by_cases hw : 0 < w r
    · exact ⟨r,hr,hw⟩
    · have he : w r = 0 := by omega
      simp [he] at hp
  · rintro ⟨r,hr,hp⟩
    have hc : 0 < choose k (k-1-r) := (choose_pos _ _).mpr (by omega)
    exact ⟨r,hr,Nat.mul_pos hc hp⟩

theorem score_gap (k b : Nat) (w : Nat → Nat) (hb : b < k) :
    score b k w < score k k w ↔ ∃ r, r < k-1 ∧ 0 < w r := by
  unfold score
  rw [fsum_strict]
  · constructor
    · rintro ⟨r,hr,hg⟩
      have hp : 0 < w r := by
        by_cases hp : 0 < w r
        · exact hp
        · have he : w r = 0 := by omega
          simp [he] at hg
      have hi : r < k-1 := by
        by_cases hi : r < k-1
        · exact hi
        · have he : k-1-r = 0 := by omega
          simp [he] at hg
      exact ⟨r,hi,hp⟩
    · rintro ⟨r,hr,hp⟩
      have hc := choose_strict b k (k-1-r) hb (by omega) (by omega)
      exact ⟨r,by omega,Nat.mul_lt_mul_of_pos_right hc hp⟩
  · intro r hr
    exact Nat.mul_le_mul_right _ (choose_mono b k _ (by omega))

/-- The nonzero support interval of the positive tail moments reduces the
    two signed-sum cancellation cases to exact linear inequalities. -/
theorem positive_weight_interval (a ell h k : Nat) (w : Nat → Nat)
    (hell : 1 ≤ ell ∧ ell ≤ a) (hh : h < a) (hk : 0 < k)
    (hw : ∀ r, 0 < w r ↔ ell-1 ≤ h+r ∧ h+r < a) :
    (0 < score k k w ↔ ell ≤ h+k) := by
  rw [score_positive]
  constructor
  · rintro ⟨r,hr,hpr⟩
    have := (hw r).mp hpr
    omega
  · intro he
    let r := ell-1-h
    have hr : r < k := by dsimp [r]; omega
    have hp : 0 < w r := (hw r).mpr (by dsimp [r]; omega)
    exact ⟨r,hr,hp⟩

theorem strict_weight_interval (a ell h k b : Nat) (w : Nat → Nat)
    (hell : 1 ≤ ell ∧ ell ≤ a) (hh : h < a) (hk : 2 ≤ k) (hb : b < k)
    (hw : ∀ r, 0 < w r ↔ ell-1 ≤ h+r ∧ h+r < a) :
    (score b k w < score k k w ↔ ell ≤ h+k-1) := by
  rw [score_gap k b w hb]
  constructor
  · rintro ⟨r,hr,hpr⟩
    have := (hw r).mp hpr
    omega
  · intro he
    let r := ell-1-h
    have hr : r < k-1 := by dsimp [r]; omega
    have hp : 0 < w r := (hw r).mpr (by dsimp [r]; omega)
    exact ⟨r,hr,hp⟩

#print axioms choose_pos
#print axioms choose_strict
#print axioms score_positive
#print axioms score_gap
#print axioms positive_weight_interval
#print axioms strict_weight_interval
end SingleBlock56
