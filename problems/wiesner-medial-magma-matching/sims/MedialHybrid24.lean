import Lean

/-! Finite combinatorial core of the hybrid entropy reduction.
The semilattice/affine decomposition and Shannon entropy steps are in
hybrid-terminal-entropy-agent24.md, not formalized here. -/
namespace MedialHybrid24

variable {I A : Type} (join : I → I → I) (inside : I → Prop)
  (H : I → A → Prop) (add : A → A → A)

/-- The non-prefix coordinate is closed under the hybrid operation on
indices in the chosen principal-ideal intersection. -/
theorem group_coord_closed
    (hjoin : ∀ i j, inside i → inside j → inside (join i j))
    (hl : ∀ i j a, inside i → inside j → H i a → H (join i j) a)
    (hr : ∀ i j a, inside i → inside j → H j a → H (join i j) a)
    (hadd : ∀ i a b, H i a → H i b → H i (add a b))
    (i j : I) (a b : A) (hi : inside i) (hj : inside j)
    (ha : H i a) (hb : H j b) :
    inside (join i j) ∧ H (join i j) (add a b) :=
  ⟨hjoin i j hi hj, hadd _ _ _ (hl i j a hi hj ha) (hr i j b hi hj hb)⟩

variable {X Y : Type}

/-- Weighted finite sum bound, no decidable equality or distinctness needed. -/
theorem sum_map_le_of_pointwise (xs : List X) (f g : X → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

/-- Sum over a finite set of constant contributions. -/
theorem sum_map_const (xs : List X) (c : Nat) :
    (xs.map (fun _ => c)).sum = xs.length * c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

/-- The sum of a pointwise sum is the sum of sums. -/
theorem sum_map_add (xs : List X) (f g : X → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

/-- A weighted-incidence budget can be summed in either order. -/
theorem transpose_budget (xs : List X) (ys : List Y) (f : X → Y → Nat) :
    (xs.map (fun x => (ys.map (f x)).sum)).sum =
    (ys.map (fun y => (xs.map (fun x => f x y)).sum)).sum := by
  induction xs with
  | nil => simp [sum_map_const]
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    rw [sum_map_add]

theorem sum_map_mul (xs : List X) (w : X → Nat) (L : Nat) :
    (xs.map (fun x => w x * L)).sum = (xs.map w).sum * L := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul]

/-- Count high-frequency factors using a per-fiber contribution budget. -/
theorem count_high_factors (xs : List X) (ys : List Y)
    (f : X → Y → Nat) (w : X → Nat) (L delta : Nat)
    (hf : ∀ x ∈ xs, (ys.map (f x)).sum ≤ w x * L)
    (hg : ∀ y ∈ ys, delta ≤ (xs.map (fun x => f x y)).sum) :
    ys.length * delta ≤ (xs.map w).sum * L := by
  have h1 := sum_map_le_of_pointwise ys (fun _ => delta)
    (fun y => (xs.map (fun x => f x y)).sum) hg
  rw [sum_map_const] at h1
  have h2 := sum_map_le_of_pointwise xs (fun x => (ys.map (f x)).sum)
    (fun x => w x * L) hf
  rw [← transpose_budget xs ys f] at h1
  rw [sum_map_mul] at h2
  exact Nat.le_trans h1 h2

/-- Dual weighted-incidence bound: the expected size of an intersection
is at most one (the identity) plus the per-nonidentity membership budget.
Here `ds` lists the nonidentity elements of one fixed subgroup, and
`f x d` is the input-fiber weight if d lies in the other subgroup. -/
theorem intersection_budget (xs : List X) (ds : List Y)
    (w : X → Nat) (f : X → Y → Nat) (s : Nat)
    (h : ∀ d ∈ ds, (xs.map (fun x => f x d)).sum ≤ s) :
    (xs.map (fun x => w x + (ds.map (f x)).sum)).sum ≤
      (xs.map w).sum + ds.length * s := by
  rw [sum_map_add, transpose_budget]
  apply Nat.add_le_add_left
  have hh := sum_map_le_of_pointwise ds
    (fun d => (xs.map (fun x => f x d)).sum) (fun _ => s) h
  rw [sum_map_const] at hh
  exact hh

/-- Mass of a filtered list and of its complementary filter. -/
theorem mass_partition (xs : List X) (p : X → Bool) (w : X → Nat) :
    ((xs.filter p).map w).sum + ((xs.filter (fun x => !p x)).map w).sum =
      (xs.map w).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases hp : p x <;> simp [hp, ← ih] <;> omega

/-- Monotonicity of weighted mass under filtering. -/
theorem filter_mass_le (xs : List X) (p : X → Bool) (w : X → Nat) :
    ((xs.filter p).map w).sum ≤ (xs.map w).sum := by
  have h := mass_partition xs p w
  omega

/-- Restricting to the intersection of q downsets loses at most qR mass. -/
theorem restrict_mass (xs : List X) (ps : List (X → Bool)) (w : X → Nat) (R : Nat)
    (h : ∀ p ∈ ps, ((xs.filter (fun x => !p x)).map w).sum ≤ R) :
    (xs.map w).sum ≤ ((xs.filter (fun x => ps.all (fun p => p x))).map w).sum +
      ps.length * R := by
  induction ps with
  | nil =>
    have he : xs.filter (fun _ => true) = xs := by induction xs with
      | nil => rfl
      | cons x xs ih => simp [ih]
    simp [he]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hpart := mass_partition (xs.filter (fun x => ps.all (fun q => q x))) p w
    have hl : (((xs.filter (fun x => ps.all (fun q => q x))).filter (fun x => !p x)).map w).sum ≤ R := by
      have he : (xs.filter (fun x => ps.all (fun q => q x))).filter (fun x => !p x) =
          (xs.filter (fun x => !p x)).filter (fun x => ps.all (fun q => q x)) := by
        simp only [List.filter_filter]
        congr 1
        funext x
        exact Bool.and_comm _ _
      rw [he]
      exact Nat.le_trans (filter_mass_le _ _ _) hp
    have he : xs.filter (fun x => (p :: ps).all (fun q => q x)) =
        (xs.filter (fun x => ps.all (fun q => q x))).filter p := by
      simp [List.filter_filter]
    rw [he]
    simp only [List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- A scalar form of the threshold argument. If each bad factor costs
at least delta budget and the total budget is nL, then a loss of n/2
is impossible when 2RL < delta. -/
theorem small_removed {n r b l d : Nat} (hn : 0 < n)
    (hbudget : b * d ≤ n * l) (hd : 2 * r * l < d) : 2 * b * r < n := by
  apply Nat.lt_of_not_ge
  intro hnr
  have h1 : n * d ≤ (2 * b * r) * d := Nat.mul_le_mul_right d hnr
  have h2 : (2 * b * r) * d ≤ (2 * r) * (n * l) := by
    calc
      _ = (2 * r) * (b * d) := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul_left (2 * r) hbudget
  have h3 : (2 * r) * (n * l) < n * d := by
    calc
      _ = n * (2 * r * l) := by ac_rfl
      _ < _ := Nat.mul_lt_mul_of_pos_left hd hn
  exact (Nat.not_lt_of_ge (Nat.le_trans h1 h2)) h3

#print axioms group_coord_closed
#print axioms sum_map_le_of_pointwise
#print axioms sum_map_const
#print axioms sum_map_add
#print axioms transpose_budget
#print axioms sum_map_mul
#print axioms count_high_factors
#print axioms intersection_budget
#print axioms mass_partition
#print axioms filter_mass_le
#print axioms restrict_mass
#print axioms small_removed
end MedialHybrid24
