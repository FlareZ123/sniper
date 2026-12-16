import Std

/-!
Literal finite exact-cover ledger for IRDCS, Agent 104, 2026-12-14.

All weights are integers; rational applications clear a common positive
denominator first. A row is the full residue class within `0,...,n-1`.
`IsSystem` asserts exactly-once coverage, distinct moduli, and row sizes 4..9.
The final inequality retains the modulus budget of a nine-hit B-row exactly
once. Its analytic polynomial majorants are explicit hypotheses.
-/

namespace OverlapCover104

def isum {α : Type} (xs : List α) (f : α → Int) : Int := (xs.map f).sum

@[simp] theorem isum_nil {α : Type} (f : α → Int) : isum [] f = 0 := rfl
@[simp] theorem isum_cons {α : Type} (x : α) (xs : List α) (f : α → Int) :
    isum (x :: xs) f = f x + isum xs f := rfl

theorem isum_perm {α : Type} {xs ys : List α} (h : xs.Perm ys) (f : α → Int) :
    isum xs f = isum ys f := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap => simp [Int.add_left_comm]
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem isum_nonneg {α : Type} (xs : List α) (f : α → Int)
    (h : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ isum xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (List.mem_cons_self ..)
    have hs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [isum_cons]
    omega

theorem isum_mono {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : isum xs f ≤ isum xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (List.mem_cons_self ..)
    have hs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [isum_cons]
    omega

theorem isum_add {α : Type} (xs : List α) (f g : α → Int) :
    isum xs (fun x => f x + g x) = isum xs f + isum xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [isum_cons, ih]; omega

theorem isum_sub {α : Type} (xs : List α) (f g : α → Int) :
    isum xs (fun x => f x - g x) = isum xs f - isum xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [isum_cons, ih]; omega

theorem isum_append {α : Type} (xs ys : List α) (f : α → Int) :
    isum (xs ++ ys) f = isum xs f + isum ys f := by
  simp [isum, List.map_append, List.sum_append]

theorem isum_flatMap {α β : Type} (xs : List α) (r : α → List β) (f : β → Int) :
    isum (xs.flatMap r) f = isum xs (fun x => isum (r x) f) := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih => simp only [List.flatMap_cons, isum_append, isum_cons, ih]

theorem isum_erase {α : Type} [BEq α] [LawfulBEq α] {xs : List α} {x : α}
    (h : x ∈ xs) (f : α → Int) : isum xs f = f x + isum (xs.erase x) f := by
  simpa only [isum_cons] using isum_perm (List.perm_cons_erase h) f

/-- Nonnegative budgets can be enlarged to an ambient set, without duplicating
    any selected modulus. The ambient list need not itself be duplicate-free. -/
theorem isum_le_of_nodup_subset {α : Type} [BEq α] [LawfulBEq α]
    {xs ys : List α} (hd : xs.Nodup) (hs : xs ⊆ ys) (f : α → Int)
    (hf : ∀ y ∈ ys, 0 ≤ f y) : isum xs f ≤ isum ys f := by
  induction xs generalizing ys with
  | nil => exact isum_nonneg ys f hf
  | cons x xs ih =>
    have hd' := List.nodup_cons.mp hd
    have hx : x ∈ ys := hs (List.mem_cons_self ..)
    have hsub : xs ⊆ ys.erase x := by
      intro z hz
      have hzx : z ≠ x := fun he => hd'.1 (he ▸ hz)
      exact (List.mem_erase_of_ne hzx).2 (hs (List.mem_cons_of_mem _ hz))
    have hi := ih hd'.2 hsub (fun z hz => hf z (List.mem_of_mem_erase hz))
    rw [isum_cons, isum_erase hx]
    omega

theorem isum_filter {α : Type} (xs : List α) (p : α → Bool) (f : α → Int) :
    isum xs (fun x => if p x then f x else 0) = isum (xs.filter p) f := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> simp [hp, ih]

theorem isum_const {α : Type} (xs : List α) (c : Int) :
    isum xs (fun _ => c) = c * (xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add, Int.add_comm]

theorem isum_mul {α : Type} (xs : List α) (c : Int) (f : α → Int) :
    isum xs (fun x => c * f x) = c * isum xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

theorem isum_ite_const {α : Type} (xs : List α) (p : α → Bool) (c : Int) :
    isum xs (fun x => if p x then c else 0) = c * ((xs.filter p).length : Int) := by
  rw [isum_filter, isum_const]

theorem isum_ite_sub {α : Type} (xs : List α) (p : α → Bool)
    (c : Int) (e : α → Int) :
    isum xs (fun x => if p x then c - e x else 0) =
      c * ((xs.filter p).length : Int) - isum (xs.filter p) e := by
  rw [isum_filter, isum_sub, isum_const]

structure Row where
  d : Nat
  a : Nat
  deriving DecidableEq

def points (n : Nat) (r : Row) : List Nat :=
  (List.range n).filter (fun x => x % r.d == r.a)

def rowWeight (n : Nat) (w : Nat → Int) (r : Row) : Int := isum (points n r) w

structure IsSystem (n : Nat) (rs : List Row) : Prop where
  valid : ∀ r ∈ rs, 1 < r.d ∧ r.a < r.d ∧
    4 ≤ (points n r).length ∧ (points n r).length ≤ 9
  distinct : (rs.map Row.d).Nodup
  partition : (rs.flatMap (points n)).Perm (List.range n)

theorem mem_points {n x : Nat} {r : Row} :
    x ∈ points n r ↔ x < n ∧ x % r.d = r.a := by
  simp [points]

theorem points_nodup (n : Nat) (r : Row) : (points n r).Nodup := by
  exact List.Pairwise.filter _ List.nodup_range

theorem row_length_le {n k : Nat} {r : Row} (hd : 0 < r.d)
    (hn : n ≤ k * r.d) : (points n r).length ≤ k := by
  have hdistinct : ((points n r).map (fun x => x / r.d)).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ (points_nodup n r)
    intro x y hx hy hne hq
    apply hne
    apply Nat.ext_div_mod hq
    exact (mem_points.mp hx).2.trans (mem_points.mp hy).2.symm
  have hsub : (points n r).map (fun x => x / r.d) ⊆ List.range k := by
    intro z hz
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hz
    apply List.mem_range.mpr
    apply (Nat.div_lt_iff_lt_mul hd).mpr
    exact Nat.lt_of_lt_of_le (mem_points.mp hx).1 hn
  have hh := hdistinct.length_le_of_subset hsub
  simpa only [List.length_map, List.length_range] using hh

theorem row_length_ge {n k : Nat} {r : Row} (hd : 0 < r.d)
    (ha : r.a < r.d) (hn : k * r.d ≤ n) : k ≤ (points n r).length := by
  have hdistinct : ((List.range k).map (fun j => r.a + j * r.d)).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp _ List.nodup_range
    intro i j hne he
    apply hne
    exact Nat.mul_right_cancel hd (Nat.add_left_cancel he)
  have hsub : (List.range k).map (fun j => r.a + j * r.d) ⊆ points n r := by
    intro z hz
    obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hz
    have hjk : j < k := List.mem_range.mp hj
    apply mem_points.mpr
    constructor
    · calc
        r.a + j * r.d < r.d + j * r.d := Nat.add_lt_add_right ha _
        _ = (j + 1) * r.d := by simp [Nat.add_mul, Nat.add_comm]
        _ ≤ k * r.d := Nat.mul_le_mul_right r.d (by omega)
        _ ≤ n := hn
    · simp [Nat.mod_eq_of_lt ha]
  have hh := hdistinct.length_le_of_subset hsub
  simpa only [List.length_map, List.length_range] using hh

/-- Fullness and the actual cardinality force the precise open nine-hit band. -/
theorem nine_hit_modulus_band {n : Nat} {r : Row} (hd : 0 < r.d)
    (ha : r.a < r.d) (hk : (points n r).length = 9) :
    n < 10 * r.d ∧ 8 * r.d < n := by
  constructor
  · apply Nat.lt_of_not_ge
    intro hn
    have hh := row_length_ge hd ha hn
    omega
  · apply Nat.lt_of_not_ge
    intro hn
    have hh := row_length_le hd hn
    omega

/-- The modulus lies below n as soon as its full row contains two points. -/
theorem modulus_lt_of_two_hits {n : Nat} {r : Row}
    (h : 2 ≤ (points n r).length) : r.d < n := by
  apply Nat.lt_of_not_ge
  intro hnd
  have hsub : points n r ⊆ [r.a] := by
    intro x hx
    obtain ⟨hxn, hmod⟩ := mem_points.mp hx
    have hxd : x < r.d := Nat.lt_of_lt_of_le hxn hnd
    rw [Nat.mod_eq_of_lt hxd] at hmod
    simp [hmod]
  have hl := (points_nodup n r).length_le_of_subset hsub
  simp only [List.length_singleton] at hl
  omega

theorem selected_moduli_subset {n : Nat} {rs : List Row} (h : IsSystem n rs) :
    rs.map Row.d ⊆ List.range n := by
  intro d hd
  obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hd
  apply List.mem_range.mpr
  apply modulus_lt_of_two_hits
  have hv := (h.valid r hr).2.2.1
  omega

theorem exact_weight_sum {n : Nat} {rs : List Row} (h : IsSystem n rs)
    (w : Nat → Int) : isum (List.range n) w = isum rs (rowWeight n w) := by
  rw [← isum_perm h.partition w, isum_flatMap]
  rfl

theorem modulus_budget {n : Nat} {rs : List Row} (h : IsSystem n rs)
    (f : Nat → Int) (hf : ∀ d ∈ List.range n, 0 ≤ f d) :
    isum rs (fun r => f r.d) ≤ isum (List.range n) f := by
  have hb := isum_le_of_nodup_subset h.distinct (selected_moduli_subset h) f hf
  simpa [isum, List.map_map, Function.comp_def] using hb

/-- The exact literal-cover ledger. `p` marks A-rows and `q` marks B-rows.
    The nonnegative modulus budget is included once for every row, including
    B-rows. No disjointness of p and q is needed by this generic statement. -/
theorem overlap_ledger {n : Nat} {rs : List Row} (h : IsSystem n rs)
    (w f : Nat → Int) (p q : Row → Bool) (c ε : Int) (energy : Row → Int)
    (hf : ∀ d ∈ List.range n, 0 ≤ f d)
    (hrow : ∀ r ∈ rs, rowWeight n w r ≤ f r.d +
      (if p r then c - energy r else 0) + (if q r then ε else 0)) :
    isum (List.range n) w - isum (List.range n) f ≤
      c * ((rs.filter p).length : Int) - isum (rs.filter p) energy +
      ε * ((rs.filter q).length : Int) := by
  have hw := isum_mono rs (rowWeight n w)
    (fun r => f r.d + (if p r then c - energy r else 0) +
      (if q r then ε else 0)) hrow
  rw [isum_add, isum_add, isum_ite_sub, isum_ite_const] at hw
  have hb := modulus_budget h f hf
  rw [exact_weight_sum h w]
  omega

def isA (n : Nat) (r : Row) : Bool :=
  decide ((points n r).length = 9 ∧ n < 10 * r.d ∧ 9 * r.d ≤ n)

def isB (n : Nat) (r : Row) : Bool :=
  decide ((points n r).length = 9 ∧ n < 9 * r.d ∧ 8 * r.d < n)

theorem nine_hit_split {n : Nat} {rs : List Row} (h : IsSystem n rs)
    {r : Row} (hr : r ∈ rs) (hk : (points n r).length = 9) :
    isA n r = true ∨ isB n r = true := by
  have hv := h.valid r hr
  have hb := nine_hit_modulus_band (by omega : 0 < r.d) hv.2.1 hk
  by_cases hn : 9 * r.d ≤ n
  · left
    simp [isA, hk, hb.1, hn]
  · right
    have hn' : n < 9 * r.d := by omega
    simp [isB, hk, hb.2, hn']

theorem regions_disjoint (n : Nat) (r : Row) :
    ¬ (isA n r = true ∧ isB n r = true) := by
  simp only [isA, isB, decide_eq_true_eq]
  omega

/-- A/B specialization of the literal exact-cover theorem. Analytic premises
    are separated by the actual row cardinality and its forced modulus band. -/
theorem nine_hit_overlap_ledger {n : Nat} {rs : List Row} (h : IsSystem n rs)
    (w f : Nat → Int) (c ε : Int) (energy : Row → Int)
    (hf : ∀ d ∈ List.range n, 0 ≤ f d)
    (hz : ∀ d, 9 * d ≤ n → f d = 0)
    (hsmall : ∀ r ∈ rs, (points n r).length < 9 → rowWeight n w r ≤ f r.d)
    (ha : ∀ r ∈ rs, isA n r = true → rowWeight n w r ≤ c - energy r)
    (hb : ∀ r ∈ rs, isB n r = true → rowWeight n w r ≤ f r.d + ε) :
    isum (List.range n) w - isum (List.range n) f ≤
      c * ((rs.filter (isA n)).length : Int) -
        isum (rs.filter (isA n)) energy + ε * ((rs.filter (isB n)).length : Int) := by
  apply overlap_ledger h w f (isA n) (isB n) c ε energy hf
  intro r hr
  by_cases hk : (points n r).length = 9
  · rcases nine_hit_split h hr hk with hA | hB
    · have hnotB : isB n r = false := by
        cases he : isB n r
        · rfl
        · exact False.elim (regions_disjoint n r ⟨hA, he⟩)
      have hcap : f r.d = 0 := hz r.d ((of_decide_eq_true hA).2.2)
      simpa only [hcap, hA, hnotB, Bool.false_eq_true, ite_false, ite_true,
        Int.zero_add, Int.add_zero] using ha r hr hA
    · have hnotA : isA n r = false := by
        cases he : isA n r
        · rfl
        · exact False.elim (regions_disjoint n r ⟨he, hB⟩)
      simpa only [hnotA, hB, Bool.false_eq_true, ite_false, ite_true,
        Int.add_zero] using hb r hr hB
  · have hl := (h.valid r hr).2.2.2
    have hs := hsmall r hr (by omega)
    have hA : isA n r = false := by simp [isA, hk]
    have hB : isB n r = false := by simp [isB, hk]
    simpa only [hA, hB, Bool.false_eq_true, ite_false, Int.add_zero] using hs

private theorem sorted_spacing (xs : List Nat) (hs : xs.Pairwise (· < ·))
    (b : Nat) (hb : ∀ x ∈ xs, b ≤ x) :
    (xs.length : Int) * (2 * (b : Int) + (xs.length : Int) - 1) ≤
      2 * isum xs (fun x => (x : Int)) := by
  induction xs generalizing b with
  | nil => simp
  | cons x xs ih =>
    have hx : b ≤ x := hb x (List.mem_cons_self ..)
    have hs' := List.pairwise_cons.mp hs
    have htail : ∀ y ∈ xs, b + 1 ≤ y := by
      intro y hy
      have hxy := hs'.1 y hy
      omega
    have hi := ih hs'.2 (b + 1) htail
    simp only [Int.natCast_add, Int.natCast_one] at hi
    simp only [List.length_cons, Int.natCast_add, Int.natCast_one, isum_cons]
    have hx' : (b : Int) ≤ (x : Int) := by omega
    have hid : ((xs.length : Int) + 1) * (2 * (b : Int) + ((xs.length : Int) + 1) - 1) =
        2 * (b : Int) + (xs.length : Int) * (2 * ((b : Int) + 1) + (xs.length : Int) - 1) := by
      simp only [Int.add_mul, Int.mul_add, Int.mul_sub, Int.one_mul, Int.mul_one]
      omega
    rw [hid]
    omega

/-- The first k distinct integers at or above b minimize their total. -/
theorem distinct_spacing {xs : List Nat} (hd : xs.Nodup) (b : Nat)
    (hb : ∀ x ∈ xs, b ≤ x) :
    (xs.length : Int) * (2 * (b : Int) + (xs.length : Int) - 1) ≤
      2 * isum xs (fun x => (x : Int)) := by
  let le : Nat → Nat → Bool := fun x y => decide (x ≤ y)
  have hp := List.mergeSort_perm xs le
  have hn := hp.nodup_iff.mpr hd
  have hl : (xs.mergeSort le).Pairwise (fun x y => x ≤ y) := by
    have hh := List.pairwise_mergeSort (le := le)
      (by intro x y z hxy hyz; simpa [le] using Nat.le_trans (of_decide_eq_true hxy) (of_decide_eq_true hyz))
      (by intro x y; simp [le]; omega) xs
    simpa [le] using hh
  have hs : (xs.mergeSort le).Pairwise (· < ·) :=
    List.Pairwise.imp₂ (fun x y hle hne => by omega) hl hn
  have hh := sorted_spacing (xs.mergeSort le) hs b (fun x hx => hb x (hp.mem_iff.mp hx))
  rw [hp.length_eq, isum_perm hp] at hh
  exact hh

theorem filtered_moduli_nodup {n : Nat} {rs : List Row} (h : IsSystem n rs)
    (p : Row → Bool) : ((rs.filter p).map Row.d).Nodup := by
  apply List.pairwise_map.mpr
  exact List.Pairwise.filter p (List.pairwise_map.mp h.distinct)

theorem A_moduli_capacity {n : Nat} {rs : List Row} (h : IsSystem n rs) :
    (rs.filter (isA n)).length ≤ n / 9 - n / 10 := by
  have hsub : (rs.filter (isA n)).map Row.d ⊆
      List.range' (n / 10 + 1) (n / 9 - n / 10) := by
    intro d hd
    obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hd
    have ha := (List.mem_filter.mp hr).2
    have hn := of_decide_eq_true ha
    apply List.mem_range'_1.mpr
    omega
  have hh := (filtered_moduli_nodup h (isA n)).length_le_of_subset hsub
  simpa only [List.length_map, List.length_range'] using hh

theorem B_moduli_capacity {n : Nat} {rs : List Row} (h : IsSystem n rs) :
    (rs.filter (isB n)).length ≤ (n - 1) / 8 - n / 9 := by
  have hsub : (rs.filter (isB n)).map Row.d ⊆
      List.range' (n / 9 + 1) ((n - 1) / 8 - n / 9) := by
    intro d hd
    obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hd
    have ha := (List.mem_filter.mp hr).2
    have hn := of_decide_eq_true ha
    apply List.mem_range'_1.mpr
    omega
  have hh := (filtered_moduli_nodup h (isB n)).length_le_of_subset hsub
  simpa only [List.length_map, List.length_range'] using hh

theorem B_moduli_capacity_linear {n : Nat} {rs : List Row} (h : IsSystem n rs) :
    72 * (rs.filter (isB n)).length ≤ n + 55 := by
  have hh := B_moduli_capacity h
  omega

/-- Positive defect cannot be hidden among arbitrarily many B-rows: their
    distinct moduli have the exact finite capacity displayed here. -/
theorem localized_A_ledger {n : Nat} {rs : List Row} (h : IsSystem n rs)
    (w f : Nat → Int) (c ε : Int) (energy : Row → Int)
    (hf : ∀ d ∈ List.range n, 0 ≤ f d)
    (hz : ∀ d, 9 * d ≤ n → f d = 0)
    (hsmall : ∀ r ∈ rs, (points n r).length < 9 → rowWeight n w r ≤ f r.d)
    (ha : ∀ r ∈ rs, isA n r = true → rowWeight n w r ≤ c - energy r)
    (hb : ∀ r ∈ rs, isB n r = true → rowWeight n w r ≤ f r.d + ε)
    (he : 0 ≤ ε) :
    isum (List.range n) w - isum (List.range n) f ≤
      c * ((rs.filter (isA n)).length : Int) -
        isum (rs.filter (isA n)) energy + ε * (((n - 1) / 8 - n / 9 : Nat) : Int) := by
  have hledger := nine_hit_overlap_ledger h w f c ε energy hf hz hsmall ha hb
  have hcap : ((rs.filter (isB n)).length : Int) ≤
      (((n - 1) / 8 - n / 9 : Nat) : Int) := by
    exact Int.ofNat_le.mpr (B_moduli_capacity h)
  have hmul := Int.mul_le_mul_of_nonneg_left hcap he
  omega

/-- Exact distinct-modulus spacing for the narrow A band. All inequalities
    here use literal integer moduli, including n not divisible by ten. -/
theorem A_moduli_spacing {n : Nat} {rs : List Row} (h : IsSystem n rs) :
    let k : Int := ((rs.filter (isA n)).length : Int)
    k * (2 * ((n / 10 + 1 : Nat) : Int) + k - 1) ≤
      2 * isum (rs.filter (isA n)) (fun r => (r.d : Int)) := by
  have hmin : ∀ d ∈ (rs.filter (isA n)).map Row.d, n / 10 + 1 ≤ d := by
    intro d hd
    obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hd
    have ha := (List.mem_filter.mp hr).2
    have hn : n < 10 * r.d := (of_decide_eq_true ha).2.1
    have hdiv : n / 10 < r.d := (Nat.div_lt_iff_lt_mul (by decide : 0 < 10)).mpr (by omega)
    omega
  have hh := distinct_spacing (filtered_moduli_nodup h (isA n)) (n / 10 + 1) hmin
  simpa only [List.length_map, isum, List.map_map, Function.comp_def] using hh

theorem A_energy_spacing {n : Nat} {rs : List Row} (h : IsSystem n rs) :
    let k : Int := ((rs.filter (isA n)).length : Int)
    90 * k * (2 * ((n / 10 + 1 : Nat) : Int) + k - 1) - 18 * (n : Int) * k ≤
      2 * isum (rs.filter (isA n)) (fun r => 90 * (r.d : Int) - 9 * (n : Int)) := by
  have hh := A_moduli_spacing h
  dsimp only at hh ⊢
  have hh' := Int.mul_le_mul_of_nonneg_left hh (by decide : (0 : Int) ≤ 90)
  rw [isum_sub, isum_mul, isum_const]
  simp only [Int.mul_assoc, Int.mul_sub, Int.mul_add] at hh' ⊢
  omega

#print axioms exact_weight_sum
#print axioms modulus_budget
#print axioms overlap_ledger
#print axioms nine_hit_modulus_band
#print axioms nine_hit_overlap_ledger
#print axioms A_moduli_spacing
#print axioms A_energy_spacing
#print axioms B_moduli_capacity
#print axioms B_moduli_capacity_linear
#print axioms localized_A_ledger

end OverlapCover104
