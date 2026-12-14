import Lean

namespace FlatMemory5

/-- The arithmetic content of the finite-cut filtration. -/
def level (i : Nat) : Nat := (i - 1) / 6
def skipExponent (d : Nat) : Nat := max 1 ((d - 1) / 3)
theorem filtration (i j : Nat) (h : j < i) :
    level i - level j ≤ skipExponent (i - j) := by
  unfold level skipExponent
  omega

/-- Two distinct intermediate labels suffice to reach every label by one
    of the two allowed cyclic moves at the second step. -/
theorem two_step_reachability (u v j : Nat)
    (hu : u < 3) (hv : v < 3) (hj : j < 3) (hne : u ≠ v) :
    j = u ∨ j = (u+1)%3 ∨ j = v ∨ j = (v+1)%3 := by
  omega

/-- An injective sequence of labels from a set of s possibilities has at
    most s entries. A strict increase in the dimension-order label gives
    exactly this bound on the number of cuts. -/
theorem cut_count (s : Nat) (xs : List Nat) (hn : xs.Nodup)
    (hb : ∀ x ∈ xs, x < s) : xs.length ≤ s := by
  have hsub : xs ⊆ List.range s := by
    intro x hx
    exact List.mem_range.mpr (hb x hx)
  have h := List.Nodup.length_le_of_subset hn hsub
  simpa using h

/-- A cleared column norm equation forces a nonzero minority-row count and
    a denominator multiplier not divisible by the chosen prime. -/
theorem row_nondiv (a b ell zD zA zC nA nC : Nat)
    (hb : ell ∣ b) (hR : ¬ ell ∣ (a+b)*zD)
    (h : a*nA*zA+b*nC*zC=(a+b)*zD) :
    (¬ ell ∣ zA) ∧ 0 < nA := by
  obtain ⟨k, hk⟩ := hb
  constructor
  · intro hA
    obtain ⟨l, hl⟩ := hA
    apply hR
    refine ⟨a*nA*l+k*nC*zC, ?_⟩
    rw [← h, hk, hl]
    grind
  · apply Classical.byContradiction; intro hn
    have hz : nA = 0 := by omega
    apply hR
    refine ⟨k*nC*zC, ?_⟩
    rw [← h, hk, hz]
    grind

/-- Nonzero counts on D source coordinates require at least D target rows. -/
theorem length_le_sum_of_positive (xs : List Nat)
    (h : ∀ x ∈ xs, 0 < x) : xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 0 < x := h x (by simp)
    have hxs : ∀ y ∈ xs, 0 < y := fun y hy => h y (by simp [hy])
    have hi := ih hxs
    simp only [List.length_cons, List.sum_cons]
    omega

/-- Equality in that count forces a bijection of row labels and columns. -/
theorem all_one_of_sum_eq_length (xs : List Nat)
    (h : ∀ x ∈ xs, 0 < x) (he : xs.sum = xs.length) :
    ∀ x ∈ xs, x = 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 0 < x := h x (by simp)
    have hxs : ∀ y ∈ xs, 0 < y := fun y hy => h y (by simp [hy])
    have hl := length_le_sum_of_positive xs hxs
    simp only [List.sum_cons, List.length_cons] at he
    have hx1 : x = 1 := by omega
    have hes : xs.sum = xs.length := by omega
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with rfl | hy
    · exact hx1
    · exact ih hxs hes y hy

/-- Once minority row counts are all one, the cleared majority count equation
    forces the target dimension to be an exact positive multiple of D. -/
theorem majority_multiple (a b D dC zD zC L nC : Nat)
    (hb : 0 < b) (hzC : 0 < zC)
    (hD : zD*D=L) (hC : zC*dC=L)
    (h : a*zD+b*nC*zC=(a+b)*zD) : dC = D*nC := by
  have h1 : b*(nC*zC)=b*zD := by grind
  have h2 : nC*zC=zD := Nat.mul_left_cancel hb h1
  apply Nat.mul_left_cancel hzC
  calc
    zC*dC = L := hC
    _ = zD*D := hD.symm
    _ = zC*(D*nC) := by rw [← h2]; grind

/-- Entire integer row-count argument. The two order hypotheses are exactly
    the consequences of maximal lexicographic (prime valuation, dimension)
    at the source cut over the target-cut types. -/
theorem row_counts (a b ell D dA dC zD zA zC L : Nat)
    (rows : List (Nat × Nat))
    (hDpos : 0 < D) (hCpos : 0 < dC) (hbpos : 0 < b) (hzC : 0 < zC)
    (hb : ell ∣ b) (hR : ¬ ell ∣ (a+b)*zD)
    (hD : zD*D=L) (hA : zA*dA=L) (hC : zC*dC=L)
    (hlen : rows.length = D)
    (hsA : (rows.map Prod.fst).sum=dA)
    (hrow : ∀ r ∈ rows, a*r.1*zA+b*r.2*zC=(a+b)*zD)
    (hmaxA : (¬ ell ∣ zA) → dA ≤ D)
    (hmaxC : D ∣ dC → dC ≤ D) :
    dA = D ∧ dC = D ∧ ∀ r ∈ rows, r = (1,1) := by
  have hnonempty : rows ≠ [] := List.ne_nil_iff_length_pos.mpr (by omega)
  obtain ⟨r0, hr0⟩ := List.exists_mem_of_ne_nil rows hnonempty
  have hn := (row_nondiv a b ell zD zA zC r0.1 r0.2 hb hR (hrow r0 hr0)).1
  have hleA := hmaxA hn
  have hpA : ∀ x ∈ rows.map Prod.fst, 0 < x := by
    intro x hx
    obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hx
    exact (row_nondiv a b ell zD zA zC r.1 r.2 hb hR (hrow r hr)).2
  have hgeA := length_le_sum_of_positive _ hpA
  rw [List.length_map, hlen, hsA] at hgeA
  have heA : dA = D := by omega
  have hslen : (rows.map Prod.fst).sum = (rows.map Prod.fst).length := by
    rw [hsA, List.length_map, hlen, heA]
  have honeA : ∀ r ∈ rows, r.1 = 1 := by
    intro r hr
    exact all_one_of_sum_eq_length _ hpA hslen _ (List.mem_map.mpr ⟨r, hr, rfl⟩)
  have hzA : zA = zD := Nat.mul_right_cancel hDpos (by calc
    zA * D = zA * dA := by rw [heA]
    _ = L := hA
    _ = zD * D := hD.symm)
  have hmult : ∀ r ∈ rows, dC = D*r.2 := by
    intro r hr
    have he := hrow r hr
    rw [honeA r hr, hzA] at he
    apply majority_multiple a b D dC zD zC L r.2 hbpos hzC hD hC
    simpa using he
  have hdvd : D ∣ dC := ⟨r0.2, hmult r0 hr0⟩
  have heC : dC = D := by
    have hl := hmaxC hdvd
    have hg := Nat.le_of_dvd hCpos hdvd
    omega
  refine ⟨heA, heC, ?_⟩
  intro r hr
  have hsecond : r.2 = 1 := by
    have hm := hmult r hr
    rw [heC] at hm
    exact (Nat.mul_left_cancel hDpos (by simpa using hm.symm))
  exact Prod.ext (honeA r hr) hsecond

/-- Cancellation by a positive majority row norm leaves strictly too little
    total dimension in the other source types to cancel a selected type. -/
theorem majority_budget (a b D other : Rat)
    (ha : 0 < a) (hab : a < b) (hD : 0 < D)
    (h : b*(D+other) ≤ (a+b)*D) : other < D := by
  apply Classical.byContradiction; intro hn
  have ho : D ≤ other := by grind
  have hb : 0 < b := by grind
  have hx : 0 < (b-a)*D := by exact Rat.mul_pos (by grind) hD
  have hy : 0 ≤ b*(other-D) := by exact Rat.mul_nonneg (by grind) (by grind)
  grind

/-- The triangle inequality and the budget cannot coexist if another sum
    cancels the selected nonzero monomial contribution. -/
theorem cancellation_impossible (c D other : Rat)
    (hc : 0 < c) (h : other < D) : ¬ c*D ≤ c*other := by
  intro hbad
  have hx : 0 < c*(D-other) := Rat.mul_pos hc (by grind)
  grind

end FlatMemory5
