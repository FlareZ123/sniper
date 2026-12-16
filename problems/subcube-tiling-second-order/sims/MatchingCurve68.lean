import Std

namespace MatchingCurve68

/-- The positive deficit below the real cap R = q + s/M, in units of 1/M.
    Here q,s,M are naturals and the fractional part satisfies s < M. -/
def capDeficit (q s M d : Nat) : Nat :=
  if d ≤ q then (q - d) * M + s else 0

/-- The positive excess above the real cap R = q + s/M, in units of 1/M. -/
def capExcess (q s M d : Nat) : Nat :=
  if q < d then (d - q) * M - s else 0

/-- A distinguished deletion is only made while the current degree exceeds q.
    If d0 is the initial degree and d1 the final degree, then cd is the number
    of distinguished decrements and cn the number of ordinary decrements. -/
theorem distinguished_deficit_charge
    (q s M d0 d1 cd cn : Nat)
    (hs : s < M)
    (hfinal : d1 ≤ q)
    (hdecomp : d0 = d1 + cd + cn)
    (hcd : cd ≤ d0 - q) :
    capDeficit q s M d1 ≤ capDeficit q s M d0 + (cn + 1) * M := by
  by_cases h0 : d0 ≤ q
  · have hcd0 : cd = 0 := by omega
    have hdiff : q - d1 = q - d0 + cn := by omega
    have hcn : cn * M ≤ (cn + 1) * M := by
      calc
        cn * M ≤ cn * M + M := Nat.le_add_right _ _
        _ = (cn + 1) * M := by simp [Nat.add_mul]
    have hsum : (q - d0) * M + cn * M + s ≤
        ((q - d0) * M + s) + (cn + 1) * M := by
      calc
        (q - d0) * M + cn * M + s = ((q - d0) * M + s) + cn * M := by omega
        _ ≤ ((q - d0) * M + s) + (cn + 1) * M := Nat.add_le_add_left hcn _
    have hrew : ((q - d0) + cn) * M + s = (q - d0) * M + cn * M + s := by
      simp [Nat.add_mul]
    simp [capDeficit, hfinal, h0]
    rw [hdiff, hrew]
    exact hsum
  · have hq : q < d0 := by omega
    have hnot : ¬ d0 ≤ q := by omega
    have hsmall : q - d1 ≤ cn := by omega
    have hmul : (q - d1) * M ≤ cn * M := Nat.mul_le_mul_right M hsmall
    have hsum : (q - d1) * M + s ≤ (cn + 1) * M := by
      calc
        (q - d1) * M + s ≤ cn * M + s := Nat.add_le_add_right hmul s
        _ ≤ cn * M + M := Nat.add_le_add_left (Nat.le_of_lt hs) (cn * M)
        _ = (cn + 1) * M := by simp [Nat.add_mul]
    simpa [capDeficit, hnot, hfinal] using hsum

/-- Each vertex's distinguished-deletion count is at most its initial
    integer excess above q. This converts the real excess to a count with
    an additive cost of at most one per vertex. -/
theorem distinguished_count_charge
    (q s M d cd : Nat)
    (hs : s < M)
    (hcd : cd ≤ d - q) :
    cd * M ≤ capExcess q s M d + M := by
  by_cases hd : d ≤ q
  · have hcd0 : cd = 0 := by omega
    simp [capExcess, hd, hcd0]
  · have hq : q < d := by omega
    have hmul : cd * M ≤ (d - q) * M := Nat.mul_le_mul_right M hcd
    have hbase : (d - q) * M ≤ ((d - q) * M - s) + M := by omega
    calc
      cd * M ≤ (d - q) * M := hmul
      _ ≤ ((d - q) * M - s) + M := hbase
      _ = capExcess q s M d + M := by simp [capExcess, hq]

/-- The limiting recurrence threshold is below the active-size variance
    threshold 1/(6(k-1)). -/
theorem limiting_threshold_le_size_threshold (k : Nat) (hk : 2 ≤ k) :
    6 * (k - 1) ≤ 2 * ((k - 1) * (k - 1) + 3) := by
  let a := k - 1
  have ha : 1 ≤ a := by dsimp [a]; omega
  have hgoal : 6 * a ≤ 2 * (a * a + 3) := by
    by_cases h1 : a = 1
    · simp [h1]
    by_cases h2 : a = 2
    · simp [h2]
    · have h3 : 3 ≤ a := by omega
      have hmul : a * 3 ≤ a * a := Nat.mul_le_mul_left a h3
      omega
  simpa [a] using hgoal

/-- The limiting recurrence threshold is below 1/k. -/
theorem limiting_threshold_le_degree_threshold (k : Nat) (hk : 2 ≤ k) :
    k ≤ 2 * ((k - 1) * (k - 1) + 3) := by
  let a := k - 1
  have ha : 1 ≤ a := by dsimp [a]; omega
  have hmul : a ≤ a * a := by
    have h := Nat.mul_le_mul_left a ha
    simpa using h
  have hgoal : a + 1 ≤ 2 * (a * a + 3) := by omega
  dsimp [a] at hgoal
  omega

/-- The real-cap cutoff is also strictly inside the range needed by the
    dummy-completion upper branch: c < 1/(k(k-1)). -/
theorem upper_branch_threshold (k : Nat) (hk : 2 ≤ k) :
    k * (k - 1) < 2 * ((k - 1) * (k - 1) + 3) := by
  let a := k - 1
  have ha : 1 ≤ a := by dsimp [a]; omega
  have hmul : a ≤ a * a := by
    have h := Nat.mul_le_mul_left a ha
    simpa using h
  have hgoal : a * a + a < 2 * (a * a + 3) := by omega
  have hkEq : k = a + 1 := by dsimp [a]; omega
  calc
    k * (k - 1) = (a + 1) * a := by rw [hkEq]; simp
    _ = a * a + a := by simp [Nat.add_mul]
    _ < 2 * (a * a + 3) := hgoal
    _ = 2 * ((k - 1) * (k - 1) + 3) := by simp [a]

/-- A concrete exponent c=1/(5 k^2), with epsilon=c/20, satisfies all
    three strict parameter margins used by the real-cap proof. -/
theorem explicit_parameter_margins (k : Nat) (hk : 2 ≤ k) :
    42 * ((k - 1) * (k - 1) + 3) < 100 * k * k ∧
    126 * (k - 1) < 100 * k * k ∧
    21 * k < 100 * k * k := by
  let sq := k * k
  have hsq : 4 ≤ sq := by
    dsimp [sq]
    exact Nat.mul_le_mul hk hk
  have hsub : k - 1 ≤ k := Nat.sub_le _ _
  have hprodsub : (k - 1) * (k - 1) ≤ sq := by
    dsimp [sq]
    exact Nat.mul_le_mul hsub hsub
  have hfirst : 42 * ((k - 1) * (k - 1) + 3) < 100 * sq := by
    have hmul := Nat.mul_le_mul_left 42 (Nat.add_le_add_right hprodsub 3)
    have hlinear : 42 * (sq + 3) < 100 * sq := by omega
    exact Nat.lt_of_le_of_lt hmul hlinear
  have hsecond : 126 * (k - 1) < 100 * sq := by
    have hmul : 126 * (k - 1) ≤ 126 * k := Nat.mul_le_mul_left 126 hsub
    have hlinear : 126 * k < 100 * sq := by
      have h100 : 126 < 100 * k := by omega
      have hprod := Nat.mul_lt_mul_of_pos_right h100 (by omega : 0 < k)
      simpa [sq, Nat.mul_assoc] using hprod
    exact Nat.lt_of_le_of_lt hmul hlinear
  have hthird : 21 * k < 100 * sq := by
    have h100 : 21 < 100 * k := by omega
    have hprod := Nat.mul_lt_mul_of_pos_right h100 (by omega : 0 < k)
    simpa [sq, Nat.mul_assoc] using hprod
  exact ⟨by simpa [sq, Nat.mul_assoc] using hfirst,
    by simpa [sq, Nat.mul_assoc] using hsecond,
    by simpa [sq, Nat.mul_assoc] using hthird⟩

/-- Summing a pointwise natural-number inequality over a finite list. -/
theorem list_sum_map_le {α : Type} (xs : List α) (f g h : α → Nat)
    (hlocal : ∀ x, f x ≤ g x + h x) :
    (xs.map f).sum ≤ (xs.map g).sum + (xs.map h).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : f x ≤ g x + h x := hlocal x
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Moving a constant factor outside a finite sum. -/
theorem list_sum_mul_right {α : Type} (xs : List α) (f : α → Nat) (M : Nat) :
    (xs.map (fun x => f x * M)).sum = (xs.map f).sum * M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    simp [Nat.add_mul]

/-- The sum of a constant over a list is its length times that constant. -/
theorem list_sum_const {α : Type} (xs : List α) (M : Nat) :
    (xs.map (fun _ : α => M)).sum = xs.length * M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [ih]
    calc
      M + xs.length * M = xs.length * M + M := by omega
      _ = (xs.length + 1) * M := by simp [Nat.add_mul]

/-- Global distinguished-count bound: if each vertex's distinguished count
    is bounded by its initial integer excess above q, then the total number
    of distinguished deletions m obeys M*m <= scaled real excess + M*N. -/
theorem total_distinguished_count_charge {α : Type} (xs : List α)
    (d cd : α → Nat) (q s M m E : Nat)
    (hs : s < M)
    (hcount : (xs.map cd).sum = m)
    (hexcess : (xs.map (fun x => capExcess q s M (d x))).sum = E)
    (hlocal : ∀ x, cd x ≤ d x - q) :
    m * M ≤ E + xs.length * M := by
  have hsum := list_sum_map_le xs (fun x => cd x * M)
    (fun x => capExcess q s M (d x)) (fun _ => M)
    (by intro x; exact distinguished_count_charge q s M (d x) (cd x) hs (hlocal x))
  rw [list_sum_mul_right xs cd M, hcount, hexcess, list_sum_const xs M] at hsum
  exact hsum

/-- Global deficit charge: summing the per-vertex cap lemma charges only
    ordinary endpoints plus one fractional unit per vertex. -/
theorem total_cap_deficit_charge {α : Type} (xs : List α)
    (d0 d1 cd cn : α → Nat) (q s M : Nat)
    (hs : s < M)
    (hfinal : ∀ x, d1 x ≤ q)
    (hdecomp : ∀ x, d0 x = d1 x + cd x + cn x)
    (hcd : ∀ x, cd x ≤ d0 x - q) :
    (xs.map (fun x => capDeficit q s M (d1 x))).sum ≤
      (xs.map (fun x => capDeficit q s M (d0 x))).sum +
      (xs.map (fun x => (cn x + 1) * M)).sum := by
  have hlocal : ∀ x,
      capDeficit q s M (d1 x) ≤ capDeficit q s M (d0 x) + (cn x + 1) * M := by
    intro x
    exact distinguished_deficit_charge q s M (d0 x) (d1 x) (cd x) (cn x)
      hs (hfinal x) (hdecomp x) (hcd x)
  exact list_sum_map_le xs
    (fun x => capDeficit q s M (d1 x))
    (fun x => capDeficit q s M (d0 x))
    (fun x => (cn x + 1) * M) hlocal

/-- Summing the local charge (cn+1) over a list gives total ordinary
    decrements plus one unit for each vertex. -/
theorem list_sum_add_one_mul {α : Type} (xs : List α) (cn : α → Nat) (M : Nat) :
    (xs.map (fun x => (cn x + 1) * M)).sum =
      ((xs.map cn).sum + xs.length) * M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [ih]
    simp [Nat.add_mul, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

/-- If the total ordinary-endpoint count is (k-1)m, the global cap charge
    is exactly (k-1)m plus one unit per vertex, in scaled units. -/
theorem total_cap_deficit_charge_compact {α : Type} (xs : List α)
    (d0 d1 cd cn : α → Nat) (q s M k m : Nat)
    (hs : s < M)
    (hfinal : ∀ x, d1 x ≤ q)
    (hdecomp : ∀ x, d0 x = d1 x + cd x + cn x)
    (hcd : ∀ x, cd x ≤ d0 x - q)
    (hordinary : (xs.map cn).sum = (k - 1) * m) :
    (xs.map (fun x => capDeficit q s M (d1 x))).sum ≤
      (xs.map (fun x => capDeficit q s M (d0 x))).sum +
      ((k - 1) * m + xs.length) * M := by
  have h := total_cap_deficit_charge xs d0 d1 cd cn q s M hs hfinal hdecomp hcd
  rw [list_sum_add_one_mul xs cn M, hordinary] at h
  exact h

#print axioms distinguished_deficit_charge
#print axioms distinguished_count_charge
#print axioms total_distinguished_count_charge
#print axioms total_cap_deficit_charge
#print axioms total_cap_deficit_charge_compact
#print axioms explicit_parameter_margins
#print axioms upper_branch_threshold
#print axioms limiting_threshold_le_size_threshold
#print axioms limiting_threshold_le_degree_threshold

end MatchingCurve68
