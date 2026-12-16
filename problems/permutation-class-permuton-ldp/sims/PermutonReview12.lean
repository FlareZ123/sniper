import Std

namespace PermutonReview12

/-- The block-coordinate obstruction for an induced C4 in a path blow-up:
    edges stay in one block or join consecutive blocks; consecutive blocks
    are complete to one another; every nonendpoint block is a clique.
    Vertices of the induced C4 are distinct, so a same-block opposite pair
    is possible only in an endpoint block. -/
theorem induced_four_cycle_endpoint
    (L a b c d : Nat) (hL : 2 ≤ L)
    (ha : a ≤ L) (hb : b ≤ L) (hc : c ≤ L) (hd : d ≤ L)
    (hab : a ≤ b+1 ∧ b ≤ a+1)
    (hbc : b ≤ c+1 ∧ c ≤ b+1)
    (hcd : c ≤ d+1 ∧ d ≤ c+1)
    (hda : d ≤ a+1 ∧ a ≤ d+1)
    (hac : a+1 ≠ c ∧ c+1 ≠ a)
    (hbd : b+1 ≠ d ∧ d+1 ≠ b)
    (hace : a = c → a = 0 ∨ a = L)
    (hbde : b = d → b = 0 ∨ b = L) :
    a = b ∧ b = c ∧ c = d ∧ (a = 0 ∨ a = L) := by
  omega

#print axioms induced_four_cycle_endpoint
end PermutonReview12

namespace PermutonReview12

/-- W1 coupling of equal intervals scales mass times length; replacing all
    small blocks by diagonal dust has total quadratic weight at most t*n. -/
theorem small_block_square (xs : List Nat) (t : Nat)
    (h : ∀ x ∈ xs, x ≤ t) :
    (xs.map (fun x => x*x)).sum ≤ t * xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ t := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hx' : x*x ≤ t*x := Nat.mul_le_mul_right x hx
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    omega

/-- A common upper bound on the within-block rank-transport numerator
    adds at most C*n after the second (mass) scaling. -/
theorem weighted_local_error (xs : List (Nat × Nat)) (C : Nat)
    (h : ∀ x ∈ xs, x.1*x.2 ≤ C) :
    (xs.map (fun x => x.1*(x.1*x.2))).sum ≤ C * (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hx' := Nat.mul_le_mul_left x.1 hx
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    rw [Nat.mul_comm C x.1]
    omega

/-- A threshold of t implies at most n/t large blocks, in product form. -/
theorem large_block_count (xs : List Nat) (t n : Nat)
    (h : ∀ x ∈ xs, t ≤ x) (hn : xs.sum ≤ n) :
    t * xs.length ≤ n := by
  suffices hh : t * xs.length ≤ xs.sum from Nat.le_trans hh hn
  clear hn n
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, Nat.mul_add, Nat.mul_one, List.sum_cons]
    omega

/-- Marked high-cost mass is bounded by the total cost. No assumption on
    the signs or sizes of the unmarked blocks is needed beyond Nat. -/
theorem bad_mass_bound (xs : List (Nat × Nat)) (t : Nat)
    (h : ∀ x ∈ xs, t ≤ x.2) :
    t * (xs.map Prod.fst).sum ≤ (xs.map (fun x => x.1*x.2)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hx' := Nat.mul_le_mul_left x.1 hx
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    rw [Nat.mul_comm t x.1]
    omega

#print axioms small_block_square
#print axioms weighted_local_error
#print axioms large_block_count
#print axioms bad_mass_bound
end PermutonReview12

namespace PermutonReview12

/-- The assumptions are literal graph properties of a path blow-up with
    complete links, no long links, and clique interior blocks. -/
structure PathBlowup (V : Type) where
  last : Nat
  block : V → Nat
  adj : V → V → Prop
  hlast : 2 ≤ last
  bound : ∀ u, block u ≤ last
  localEdge : ∀ u v, adj u v → block u ≤ block v + 1 ∧ block v ≤ block u + 1
  completeLink : ∀ u v, (block u + 1 = block v ∨ block v + 1 = block u) → adj u v
  completeInterior : ∀ u v, u ≠ v → block u = block v → 0 < block u → block u < last → adj u v

theorem graph_induced_C4_endpoint {V : Type} (G : PathBlowup V)
    (a b c d : V) (hne1 : a ≠ c) (hne2 : b ≠ d)
    (hab : G.adj a b) (hbc : G.adj b c) (hcd : G.adj c d) (hda : G.adj d a)
    (hac : ¬ G.adj a c) (hbd : ¬ G.adj b d) :
    G.block a = G.block b ∧ G.block b = G.block c ∧ G.block c = G.block d ∧
      (G.block a = 0 ∨ G.block a = G.last) := by
  apply induced_four_cycle_endpoint G.last _ _ _ _ G.hlast
    (G.bound a) (G.bound b) (G.bound c) (G.bound d)
    (G.localEdge a b hab) (G.localEdge b c hbc) (G.localEdge c d hcd) (G.localEdge d a hda)
  · exact ⟨fun h => hac (G.completeLink a c (Or.inl h)), fun h => hac (G.completeLink a c (Or.inr h))⟩
  · exact ⟨fun h => hbd (G.completeLink b d (Or.inl h)), fun h => hbd (G.completeLink b d (Or.inr h))⟩
  · intro he
    by_cases h0 : G.block a = 0
    · exact Or.inl h0
    by_cases h1 : G.block a = G.last
    · exact Or.inr h1
    have hbnd := G.bound a
    have hpos : 0 < G.block a := by omega
    have hlt : G.block a < G.last := by omega
    exact False.elim (hac (G.completeInterior a c hne1 he hpos hlt))
  · intro he
    by_cases h0 : G.block b = 0
    · exact Or.inl h0
    by_cases h1 : G.block b = G.last
    · exact Or.inr h1
    have hbnd := G.bound b
    have hpos : 0 < G.block b := by omega
    have hlt : G.block b < G.last := by omega
    exact False.elim (hbd (G.completeInterior b d hne2 he hpos hlt))

#print axioms graph_induced_C4_endpoint
end PermutonReview12
