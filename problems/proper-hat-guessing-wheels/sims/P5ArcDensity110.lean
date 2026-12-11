import Std

/-- The arithmetic core of the active-colour incidence argument. -/
theorem density_tight (v e : Nat) (hv : v ≤ 10) (he : e ≤ 11)
    (bound : 8 * e ≤ 9 * v) (notlt : ¬ 8 * e < 9 * v) (hvpos : 0 < v) :
    v = 8 ∧ e = 9 := by omega

/-- The only possible strict density violations not covered by the small
bicyclic-core exclusion have 8 or 9 active vertices and excess at least 2. -/
theorem density_cases (v e : Nat) (hv : v ≤ 10) (he : e ≤ 11)
    (small : v ≤ 7 → e ≤ v) (dense : 9 * v < 8 * e) :
    (v = 8 ∨ v = 9) ∧ v + 2 ≤ e := by omega

/-- A list of nonnegative slacks summing to zero has every slack zero.
Use sums of scaled edge/vertex counts to avoid subtraction. -/
theorem density_sum (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, 8 * p.2 ≤ 9 * p.1) :
    8 * (xs.map Prod.snd).sum ≤ 9 * (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem density_sum_equality (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, 8 * p.2 ≤ 9 * p.1)
    (eq : 8 * (xs.map Prod.snd).sum = 9 * (xs.map Prod.fst).sum) :
    ∀ p ∈ xs, 8 * p.2 = 9 * p.1 := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ xs, 8 * q.2 ≤ 9 * q.1 := fun q hq => h q (by simp [hq])
    have hs := density_sum xs ht
    simp only [List.map_cons, List.sum_cons] at eq
    have ep : 8 * p.2 = 9 * p.1 := by omega
    have es : 8 * (xs.map Prod.snd).sum = 9 * (xs.map Prod.fst).sum := by omega
    intro q hq
    rcases List.mem_cons.mp hq with rfl | hq
    · exact ep
    · exact ih ht es q hq

theorem map_sum_const (xs : List (Nat × Nat)) (c : Nat)
    (h : ∀ p ∈ xs, p.1 = c) : (xs.map Prod.fst).sum = xs.length * c := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp [hp, ht, Nat.add_mul, Nat.add_comm]

/-- A K10 edge cover with at most forty active-colour incidences and the
9/8 density bound must consist of exactly five nine-edge/eight-colour arcs. -/
theorem five_arcs_forced (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, 0 < p.1 ∧ p.1 ≤ 10 ∧ p.2 ≤ 11 ∧ 8 * p.2 ≤ 9 * p.1)
    (cover : 45 ≤ (xs.map Prod.snd).sum)
    (active : (xs.map Prod.fst).sum ≤ 40) :
    xs.length = 5 ∧ (∀ p ∈ xs, p = (8,9)) := by
  have hd : ∀ p ∈ xs, 8 * p.2 ≤ 9 * p.1 := fun p hp => (h p hp).2.2.2
  have hs := density_sum xs hd
  have eq : 8 * (xs.map Prod.snd).sum = 9 * (xs.map Prod.fst).sum := by omega
  have forty : (xs.map Prod.fst).sum = 40 := by omega
  have each : ∀ p ∈ xs, p = (8,9) := by
    intro p hp
    have a := h p hp
    have b := density_sum_equality xs hd eq p hp
    have c := density_tight p.1 p.2 a.2.1 a.2.2.1 a.2.2.2 (by omega) a.1
    exact Prod.ext c.1 c.2
  have hh : ∀ p ∈ xs, p.1 = 8 := fun p hp => congrArg Prod.fst (each p hp)
  have sumc := map_sum_const xs 8 hh
  exact ⟨by omega, each⟩

/-- At most four five-vertex disjoint arcs for any one active colour
on a rim of length less than 25. -/
theorem four_per_colour (m k : Nat) (small : m < 25) (disjoint : 5 * k ≤ m) : k ≤ 4 := by omega

#print axioms density_tight
#print axioms density_cases
#print axioms density_sum
#print axioms density_sum_equality
#print axioms map_sum_const
#print axioms five_arcs_forced
#print axioms four_per_colour
