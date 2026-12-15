import Lean

/-- Finite sum over the initial segment [0,n). -/
def sumRange (f : Nat -> Int) : Nat -> Int
  | 0 => 0
  | n + 1 => sumRange f n + f n

/-- The diameter-weighted transform of a signed sequence. -/
def weightedDirect (g : Nat -> Int) (n : Nat) : Int :=
  sumRange (fun m => ((n : Int) - (m : Int)) * g m) n

/-- Prefix sum through index n. -/
def prefixAt (g : Nat -> Int) (n : Nat) : Int :=
  sumRange g (n + 1)

def prefixSum (g : Nat -> Int) (n : Nat) : Int :=
  sumRange (prefixAt g) n

theorem sumRange_add (f g : Nat -> Int) (n : Nat) :
    sumRange (fun m => f m + g m) n = sumRange f n + sumRange g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp [sumRange, ih, Int.add_comm, Int.add_left_comm]

theorem sumRange_congr (f g : Nat -> Int) (n : Nat)
    (h : forall m, m < n -> f m = g m) :
    sumRange f n = sumRange g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [sumRange]
      rw [ih]
      · rw [h n (by omega)]
      · intro m hm
        exact h m (by omega)

theorem sumRange_nonpos (f : Nat -> Int) (n : Nat)
    (h : forall m, m < n -> f m <= 0) :
    sumRange f n <= 0 := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih =>
      have hn : f n <= 0 := h n (by omega)
      have ih' : sumRange f n <= 0 := ih (by
        intro m hm
        exact h m (by omega))
      simp only [sumRange]
      omega

theorem weighted_succ (g : Nat -> Int) (n : Nat) :
    weightedDirect g (n + 1) = weightedDirect g n + prefixAt g n := by
  unfold weightedDirect prefixAt
  have hpoint : forall m : Nat, (((n + 1 : Nat) : Int) - (m : Int)) * g m =
      (((n : Nat) : Int) - (m : Int)) * g m + g m := by
    intro m
    have hc : (((n + 1 : Nat) : Int) - (m : Int)) =
        (((n : Nat) : Int) - (m : Int)) + 1 := by omega
    rw [hc, Int.add_mul]
    simp
  have hcongr := sumRange_congr
    (fun m => (((n + 1 : Nat) : Int) - (m : Int)) * g m)
    (fun m => (((n : Nat) : Int) - (m : Int)) * g m + g m)
    (n + 1) (fun m _ => hpoint m)
  rw [hcongr, sumRange_add]
  simp [sumRange]

/-- The weighted transform is the double prefix sum of its increments. -/
theorem weighted_eq_prefixSum (g : Nat -> Int) (n : Nat) :
    weightedDirect g n = prefixSum g n := by
  induction n with
  | zero => simp [weightedDirect, prefixSum, sumRange]
  | succ n ih =>
      rw [weighted_succ, prefixSum, sumRange, ih]
      rfl

theorem prefix_nonpos_of_neg (g : Nat -> Int) (a n : Nat)
    (hneg : forall m, m < a -> g m <= 0)
    (hn : n < a) :
    prefixAt g n <= 0 := by
  unfold prefixAt
  apply sumRange_nonpos
  intro m hm
  exact hneg m (by omega)

theorem prefix_succ (g : Nat -> Int) (n : Nat) :
    prefixAt g (n + 1) = prefixAt g n + g (n + 1) := by
  unfold prefixAt
  simp [sumRange]

theorem prefix_mono_after (g : Nat -> Int) (a j n : Nat)
    (hpos : forall m, a <= m -> 0 <= g m)
    (haj : a <= j) (hjn : j <= n) :
    prefixAt g j <= prefixAt g n := by
  induction n generalizing j with
  | zero =>
      have : j = 0 := by omega
      subst j
      omega
  | succ n ih =>
      by_cases hj : j <= n
      · have hmono := ih j haj hj
        rw [prefix_succ]
        have hnonneg : 0 <= g (n + 1) := hpos (n + 1) (by omega)
        omega
      · have : j = n + 1 := by omega
        subst j
        omega

/--
If g is nonpositive before a and nonnegative from a onward, then
positivity of its diameter-weighted transform can never be lost.
-/
theorem weighted_positive_persists (g : Nat -> Int) (a n : Nat)
    (hneg : forall m, m < a -> g m <= 0)
    (hpos : forall m, a <= m -> 0 <= g m)
    (hweight : 0 < weightedDirect g n) :
    0 < weightedDirect g (n + 1) := by
  have hprefix : 0 <= prefixAt g n := by
    by_cases hgood : 0 <= prefixAt g n
    · exact hgood
    · have hnneg : prefixAt g n < 0 := by omega
      have hnonpos : forall j, j < n -> prefixAt g j <= 0 := by
        intro j hj
        by_cases hja : j < a
        · exact prefix_nonpos_of_neg g a j hneg hja
        · have haj : a <= j := by omega
          have hmono : prefixAt g j <= prefixAt g n :=
            prefix_mono_after g a j n hpos haj (by omega)
          omega
      have hsum : prefixSum g n <= 0 := by
        unfold prefixSum
        apply sumRange_nonpos
        intro j hj
        exact hnonpos j hj
      have hcontra : weightedDirect g n <= 0 := by
        rw [weighted_eq_prefixSum]
        exact hsum
      omega
  rw [weighted_succ]
  omega

theorem weighted_positive_future (g : Nat -> Int) (a n k : Nat)
    (hneg : forall m, m < a -> g m <= 0)
    (hpos : forall m, a <= m -> 0 <= g m)
    (hweight : 0 < weightedDirect g n) :
    0 < weightedDirect g (n + k) := by
  induction k with
  | zero => simpa using hweight
  | succ k ih =>
      have hnext := weighted_positive_persists g a (n + k) hneg hpos ih
      simpa [Nat.add_assoc] using hnext

theorem sumRange_sub (f g : Nat -> Int) (n : Nat) :
    sumRange (fun m => f m - g m) n = sumRange f n - sumRange g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [sumRange]
      rw [ih]
      omega

theorem weightedDirect_sub (f g : Nat -> Int) (n : Nat) :
    weightedDirect (fun m => f m - g m) n =
      weightedDirect f n - weightedDirect g n := by
  unfold weightedDirect
  have hpoint : forall m : Nat, (((n : Nat) : Int) - (m : Int)) * (f m - g m) =
      (((n : Nat) : Int) - (m : Int)) * f m - (((n : Nat) : Int) - (m : Int)) * g m := by
    intro m
    exact Int.mul_sub _ _ _
  have hcongr := sumRange_congr
    (fun m => (((n : Nat) : Int) - (m : Int)) * (f m - g m))
    (fun m => (((n : Nat) : Int) - (m : Int)) * f m - (((n : Nat) : Int) - (m : Int)) * g m)
    n (fun m _ => hpoint m)
  rw [hcongr, sumRange_sub]

/-- H_m(h) may be read as normalized diameter-m shapes with h differences. -/
def countFromDiameter (H : Nat -> Nat -> Int) (h n : Nat) : Int :=
  weightedDirect (fun m => H m h) n

theorem count_gap_left (H : Nat -> Nat -> Int) (h n : Nat) :
    countFromDiameter H (h - 1) n - countFromDiameter H h n =
      weightedDirect (fun m => H m (h - 1) - H m h) n := by
  unfold countFromDiameter
  rw [weightedDirect_sub]

theorem count_gap_right (H : Nat -> Nat -> Int) (h n : Nat) :
    countFromDiameter H (h + 1) n - countFromDiameter H h n =
      weightedDirect (fun m => H m (h + 1) - H m h) n := by
  unfold countFromDiameter
  rw [weightedDirect_sub]

/--
Sufficient criterion for HAMP C4.2: if each adjacent-bin normalized-diameter
increment changes sign at most once, from nonpositive to nonnegative, then
every divot persists. The combinatorial one-crossing hypotheses are NOT
proved here; this theorem isolates the remaining mathematical obligation.
-/
theorem divot_persistence_of_one_crossings
    (H : Nat -> Nat -> Int) (h n0 aLeft aRight : Nat)
    (leftNeg : forall m, m < aLeft -> H m (h - 1) - H m h <= 0)
    (leftPos : forall m, aLeft <= m -> 0 <= H m (h - 1) - H m h)
    (rightNeg : forall m, m < aRight -> H m (h + 1) - H m h <= 0)
    (rightPos : forall m, aRight <= m -> 0 <= H m (h + 1) - H m h)
    (leftAtN0 : 0 < countFromDiameter H (h - 1) n0 - countFromDiameter H h n0)
    (rightAtN0 : 0 < countFromDiameter H (h + 1) n0 - countFromDiameter H h n0)
    (n : Nat) (hn : n0 <= n) :
    0 < countFromDiameter H (h - 1) n - countFromDiameter H h n /\
    0 < countFromDiameter H (h + 1) n - countFromDiameter H h n := by
  have leftAt : 0 < weightedDirect (fun m => H m (h - 1) - H m h) n0 := by
    rw [← count_gap_left]
    exact leftAtN0
  have rightAt : 0 < weightedDirect (fun m => H m (h + 1) - H m h) n0 := by
    rw [← count_gap_right]
    exact rightAtN0
  have leftFuture := weighted_positive_future
    (fun m => H m (h - 1) - H m h) aLeft n0 (n - n0) leftNeg leftPos leftAt
  have rightFuture := weighted_positive_future
    (fun m => H m (h + 1) - H m h) aRight n0 (n - n0) rightNeg rightPos rightAt
  have hsum : n0 + (n - n0) = n := by omega
  rw [hsum] at leftFuture rightFuture
  constructor
  · rw [count_gap_left]
    exact leftFuture
  · rw [count_gap_right]
    exact rightFuture

#print axioms weighted_positive_persists
#print axioms weighted_positive_future
#print axioms divot_persistence_of_one_crossings


/-- A direct persistence criterion: nonnegative future slopes suffice. -/
theorem weighted_positive_future_of_prefix_nonneg (g : Nat -> Int) (n k : Nat)
    (hprefix : forall j, n <= j -> 0 <= prefixAt g j)
    (hweight : 0 < weightedDirect g n) :
    0 < weightedDirect g (n + k) := by
  induction k with
  | zero => simpa using hweight
  | succ k ih =>
      have hslope : 0 <= prefixAt g (n + k) := hprefix (n + k) (by omega)
      have hnext : 0 < weightedDirect g (n + k + 1) := by
        rw [weighted_succ]
        omega
      simpa [Nat.add_assoc] using hnext

/-- Apply the nonnegative-slope criterion to both adjacent-bin HAMP gaps. -/
theorem divot_persistence_of_nonnegative_slopes
    (H : Nat -> Nat -> Int) (h n0 : Nat)
    (leftSlope : forall j, n0 <= j ->
      0 <= prefixAt (fun m => H m (h - 1) - H m h) j)
    (rightSlope : forall j, n0 <= j ->
      0 <= prefixAt (fun m => H m (h + 1) - H m h) j)
    (leftAtN0 : 0 < countFromDiameter H (h - 1) n0 - countFromDiameter H h n0)
    (rightAtN0 : 0 < countFromDiameter H (h + 1) n0 - countFromDiameter H h n0)
    (n : Nat) (hn : n0 <= n) :
    0 < countFromDiameter H (h - 1) n - countFromDiameter H h n /\
    0 < countFromDiameter H (h + 1) n - countFromDiameter H h n := by
  have leftAt : 0 < weightedDirect (fun m => H m (h - 1) - H m h) n0 := by
    rw [← count_gap_left]
    exact leftAtN0
  have rightAt : 0 < weightedDirect (fun m => H m (h + 1) - H m h) n0 := by
    rw [← count_gap_right]
    exact rightAtN0
  have leftFuture := weighted_positive_future_of_prefix_nonneg
    (fun m => H m (h - 1) - H m h) n0 (n - n0) leftSlope leftAt
  have rightFuture := weighted_positive_future_of_prefix_nonneg
    (fun m => H m (h + 1) - H m h) n0 (n - n0) rightSlope rightAt
  have hsum : n0 + (n - n0) = n := by omega
  rw [hsum] at leftFuture rightFuture
  constructor
  · rw [count_gap_left]
    exact leftFuture
  · rw [count_gap_right]
    exact rightFuture

#print axioms weighted_positive_future_of_prefix_nonneg
#print axioms divot_persistence_of_nonnegative_slopes


def negPart (x : Int) : Int := if x < 0 then -x else 0

theorem negPart_lower_bound (x : Int) : -negPart x <= x := by
  by_cases h : x < 0 <;> simp [negPart, h] <;> omega

theorem sumRange_ge_negPart (f : Nat -> Int) (n : Nat) :
    -sumRange (fun m => negPart (f m)) n <= sumRange f n := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih =>
      simp only [sumRange]
      have hb := negPart_lower_bound (f n)
      omega

theorem weighted_shift (g : Nat -> Int) (n k : Nat) :
    weightedDirect g (n + k) =
      weightedDirect g n + sumRange (fun j => prefixAt g (n + j)) k := by
  induction k with
  | zero => simp [sumRange]
  | succ k ih =>
      rw [show n + (k + 1) = (n + k) + 1 by omega, weighted_succ, ih]
      simp [sumRange, Int.add_assoc]

theorem weighted_positive_if_negative_budget (g : Nat -> Int) (n k : Nat)
    (hbudget : sumRange (fun j => negPart (prefixAt g (n + j))) k < weightedDirect g n) :
    0 < weightedDirect g (n + k) := by
  rw [weighted_shift]
  have hsum := sumRange_ge_negPart (fun j => prefixAt g (n + j)) k
  omega

theorem sumRange_mono_nonneg (f : Nat -> Int) (n m : Nat)
    (hnm : n <= m) (hpos : forall i, 0 <= f i) :
    sumRange f n <= sumRange f m := by
  induction m generalizing n with
  | zero =>
      have : n = 0 := by omega
      subst n
      omega
  | succ m ih =>
      by_cases h : n <= m
      · have hmono := ih n h hpos
        have hlast : 0 <= f m := hpos m
        simp only [sumRange]
        omega
      · have : n = m + 1 := by omega
        subst n
        omega

theorem weighted_positive_persists_of_eventual_nonneg
    (g : Nat -> Int) (n K : Nat)
    (hnK : n <= K)
    (hbudget : sumRange (fun j => negPart (prefixAt g (n + j))) (K - n) <
      weightedDirect g n)
    (hfuture : forall j, K <= j -> 0 <= prefixAt g j)
    (k : Nat) :
    0 < weightedDirect g (n + k) := by
  by_cases hk : k <= K - n
  · have hmono := sumRange_mono_nonneg
      (fun j => negPart (prefixAt g (n + j))) k (K - n) hk
      (fun j => by unfold negPart; split <;> omega)
    have hbudgetK : sumRange
        (fun j => negPart (prefixAt g (n + j))) k < weightedDirect g n := by
      omega
    exact weighted_positive_if_negative_budget g n k hbudgetK
  · have hK : 0 < weightedDirect g K := by
      have h := weighted_positive_if_negative_budget g n (K - n) hbudget
      simpa [Nat.add_sub_of_le hnK] using h
    have hfutureK := weighted_positive_future_of_prefix_nonneg g K (k - (K - n))
      (fun j hj => hfuture j (by omega)) hK
    have hsum : K + (k - (K - n)) = n + k := by omega
    simpa [hsum] using hfutureK

theorem divot_persistence_of_negative_budgets
    (H : Nat -> Nat -> Int) (h n0 : Nat)
    (leftBudget : forall k, sumRange
      (fun j => negPart (prefixAt (fun m => H m (h - 1) - H m h) (n0 + j))) k <
      countFromDiameter H (h - 1) n0 - countFromDiameter H h n0)
    (rightBudget : forall k, sumRange
      (fun j => negPart (prefixAt (fun m => H m (h + 1) - H m h) (n0 + j))) k <
      countFromDiameter H (h + 1) n0 - countFromDiameter H h n0)
    (n : Nat) (hn : n0 <= n)
    (leftAtN0 : 0 < countFromDiameter H (h - 1) n0 - countFromDiameter H h n0)
    (rightAtN0 : 0 < countFromDiameter H (h + 1) n0 - countFromDiameter H h n0) :
    0 < countFromDiameter H (h - 1) n - countFromDiameter H h n /\
    0 < countFromDiameter H (h + 1) n - countFromDiameter H h n := by
  have leftAt : 0 < weightedDirect (fun m => H m (h - 1) - H m h) n0 := by
    rw [← count_gap_left]
    exact leftAtN0
  have rightAt : 0 < weightedDirect (fun m => H m (h + 1) - H m h) n0 := by
    rw [← count_gap_right]
    exact rightAtN0
  have leftBud : sumRange
      (fun j => negPart (prefixAt (fun m => H m (h - 1) - H m h) (n0 + j)))
      (n - n0) < weightedDirect (fun m => H m (h - 1) - H m h) n0 := by
    rw [← count_gap_left]
    exact leftBudget (n - n0)
  have rightBud : sumRange
      (fun j => negPart (prefixAt (fun m => H m (h + 1) - H m h) (n0 + j)))
      (n - n0) < weightedDirect (fun m => H m (h + 1) - H m h) n0 := by
    rw [← count_gap_right]
    exact rightBudget (n - n0)
  have leftFuture := weighted_positive_if_negative_budget
    (fun m => H m (h - 1) - H m h) n0 (n - n0) leftBud
  have rightFuture := weighted_positive_if_negative_budget
    (fun m => H m (h + 1) - H m h) n0 (n - n0) rightBud
  have hsum : n0 + (n - n0) = n := by omega
  rw [hsum] at leftFuture rightFuture
  constructor
  · rw [count_gap_left]
    exact leftFuture
  · rw [count_gap_right]
    exact rightFuture

#print axioms weighted_positive_if_negative_budget
#print axioms weighted_positive_persists_of_eventual_nonneg
#print axioms divot_persistence_of_negative_budgets
