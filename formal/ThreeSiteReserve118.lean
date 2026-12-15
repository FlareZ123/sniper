import Std

/-- If a finite host list contains the residual row and four distinct
    vertices outside it (the asymmetric site and both edge images), then
    the host has at least four more elements than the residual row. -/
theorem reserve_list {α : Type} {R W : List α} (y i a b : α)
    (h : List.Sublist (R ++ [y, i, a, b]) W) :
    R.length + 4 ≤ W.length := by
  have hlen := h.length_le
  simpa using hlen

/-- Hall's 14z <= 4+12m estimate gives no zero memberships when m=0. -/
theorem hall_zero_m0 (z : Nat) (h : 14*z ≤ 4 + 12*0) : z = 0 := by
  omega

/-- With at most one mutual incidence, at most one zero membership remains. -/
theorem hall_zero_m1 (z m : Nat) (hm : m ≤ 1)
    (h : 14*z ≤ 4 + 12*m) : z ≤ 1 := by
  omega

/-- For q=8,k=2,m=0 the support reserve contradicts n=8,s=3. -/
theorem reserve_q8_b0 : 8 + 3 < 8 + 4 - 0 := by decide

/-- For q=8,k=2,m=1 the reserve contradicts n=7,s=3. -/
theorem reserve_q8_b1 : 7 + 3 < 8 + 4 - 1 := by decide

/-- A one-path even recipient has two tags, fewer than three nonzero
    row memberships force distinct tags. -/
theorem one_path_three_exposures : ∀ u r : Nat,
    u = 2 → 3 ≤ r → r ≤ u → False := by omega

/-- Hall and the support-cardinality requirement cannot both hold in the
    B=0, n=8, s=3 maximal q8 case. -/
theorem q8_b0_hall_reserve (z : Nat)
    (hh : 14*z ≤ 4) (hc : 11 ≥ 12-z) : False := by omega

/-- Hall and the support-cardinality requirement cannot both hold in the
    B=1, n=7, s=3 maximal q8 case. -/
theorem q8_b1_hall_reserve (z : Nat)
    (hh : 14*z ≤ 16) (hc : 10 ≥ 12-z) : False := by omega

/-- Local five-tournament counting lemma used in the multi-group reserve.
    For a nonempty source set A of size a, let T be A together with all
    out-neighbors of A. Internal arcs contribute at most one per source pair;
    each vertex of T\\A receives at most two arcs. -/
theorem five_tournament_union_bound (a t inside outside : Nat)
    (ha0 : 1 ≤ a) (ha5 : a ≤ 5)
    (ht0 : a ≤ t) (ht5 : t ≤ 5)
    (ht1 : a = 1 → 3 ≤ t)
    (htotal : 2*a = inside + outside)
    (hin : 2*inside ≤ a*(a-1))
    (hout : outside ≤ 2*(t-a)) :
    min (a+2) 5 ≤ t := by
  cases a with
  | zero => omega
  | succ a =>
    cases a with
    | zero => simp at ht1; omega
    | succ a =>
      cases a with
      | zero => omega
      | succ a =>
        cases a with
        | zero => omega
        | succ a =>
          cases a with
          | zero => omega
          | succ a => omega

/-- Residue 0 represents a full group of size 5; residues 1..4 represent
    the corresponding incomplete group sizes. -/
def partSize (r : Fin 5) : Nat := if r.val = 0 then 5 else r.val
def partBound (r : Fin 5) : Nat := min (partSize r + 2) 5
def remainderBound (r : Fin 5) : Nat := r.val + remainderOverhead r

theorem partBound_eq : ∀ r : Fin 5, partBound r = partSize r + partOverhead r := by
  decide

theorem sum_partSize_mod (xs : List (Fin 5)) :
    (xs.map partSize).sum % 5 = xs.sum.val := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have hp : partSize x % 5 = x.val := by
      by_cases hx : x.val = 0
      · simp [partSize, hx]
      · simp [partSize, hx, Nat.mod_eq_of_lt x.isLt]
    rw [Nat.add_mod, hp, ih, Fin.val_add]

theorem sum_partBound_eq (xs : List (Fin 5)) :
    (xs.map partBound).sum = (xs.map partSize).sum + (xs.map partOverhead).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [partBound_eq x, ih]
    omega

/-- Summing the local five-group bound over disjoint regular groups yields
    the exact 5h+g(r) residue lower bound used in the multi-group reserve. -/
theorem aggregate_group_bound (xs : List (Fin 5)) :
    5 * ((xs.map partSize).sum / 5) + remainderBound xs.sum
      ≤ (xs.map partBound).sum := by
  have hmod := sum_partSize_mod xs
  have hparts := overhead_list xs
  have hsum := sum_partBound_eq xs
  rw [hsum]
  unfold remainderBound
  omega
