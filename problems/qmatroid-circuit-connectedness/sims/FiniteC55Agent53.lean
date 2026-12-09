import Std

/-! Finite-field C55 core. The full analytic proof is in
c55-finite-fields-agent53.md. This file checks the exact rank/circuit
relation definitions, count cancellation, dimension constraints and the
logical proof interfaces. All hypotheses representing geometric choices
are explicit; this is not an end-to-end vector-space development. -/
namespace FiniteC55Agent53

-- Sections 1 and 5: exact partition counting with positive weights.
def insideWeight (weights : List Nat) : Nat :=
  (weights.map (fun x => x - 1)).sum

theorem weight_sum_eq_inside_add_length (weights : List Nat)
    (pos : ∀ w ∈ weights, 0 < w) :
    weights.sum = insideWeight weights + weights.length := by
  induction weights with
  | nil => simp [insideWeight]
  | cons w ws ih =>
    have hp : 0 < w := pos w (by simp)
    have hps : ∀ a ∈ ws, 0 < a := fun a ha => pos a (by simp [ha])
    have he := ih hps
    unfold insideWeight at he ⊢
    simp only [List.sum_cons, List.map_cons, List.length_cons]
    omega

/-- In a partition by subspaces all transverse to a hyperplane of
    codimension d, weights are q^(dim B-d), Q=q^d, M=q^(n-d).
    Counting outside gives (Q-1)*sum=M*(Q-1); inside gives sum(w-1)=M-1.
    These equalities force one block, impossible in rank >=2. -/
theorem partition_transverse_one (weights : List Nat) (Q M : Nat)
    (hQ : 2 ≤ Q) (hM : 0 < M)
    (pos : ∀ w ∈ weights, 0 < w)
    (outside : (Q - 1) * weights.sum = (Q - 1) * M)
    (inside : insideWeight weights = M - 1) : weights.length = 1 := by
  have hmult : 0 < Q - 1 := by omega
  have hsum : weights.sum = M := Nat.eq_of_mul_eq_mul_left hmult outside
  have h := weight_sum_eq_inside_add_length weights pos
  omega

/-- With lattice dimensions divisible by d, a positive intersection
    codimension bounded by d is exactly d. -/
theorem positive_multiple_le_unit (d a : Nat) (_hd : 0 < d)
    (ha : 0 < a) (hle : a ≤ d) (hm : ∃ k, a = d * k) : a = d := by
  obtain ⟨k, hk⟩ := hm
  have hkpos : 0 < k := by
    by_cases hz : k = 0
    · simp [hz] at hk
      omega
    · omega
  have hkm : 1 ≤ k := hkpos
  have hlow : d * 1 ≤ d * k := Nat.mul_le_mul_left d hkm
  simp at hlow
  omega

/-- Rank-step extension: once each nonterminal flat inside X can grow
    by one rank, a hyperplane flat inside X exists. The geometric
    count establishes `step` in both the ordinary and saturated lattices. -/
theorem finite_rank_extension {S : Type} (rank : S → Nat)
    (good : S → Prop) (R : Nat)
    (step : ∀ F, good F → rank F < R → ∃ G, good G ∧ rank G = rank F + 1)
    (F : S) (hF : good F) (hr : rank F ≤ R) :
    ∃ H, good H ∧ rank H = R := by
  let P := fun t => ∀ G, good G → rank G ≤ R → R - rank G = t →
    ∃ H, good H ∧ rank H = R
  have hP : ∀ t, P t := by
    intro t
    induction t with
    | zero =>
      intro G hG hle he
      exact ⟨G, hG, by omega⟩
    | succ t ih =>
      intro G hG hle he
      have hlt : rank G < R := by omega
      obtain ⟨G', hG', he'⟩ := step G hG hlt
      exact ih G' hG' (by omega) (by omega)
  exact hP (R-rank F) F hF hr rfl

-- Section 1 Lemma 3: a minimum circuit can be cut in dimension 1 or 2.
theorem min_circuit_cut_bounds (c s meetDim : Nat) (hc : 2 ≤ c)
    (hs : s = c - 2) (hpos : 0 < meetDim)
    (hupper : meetDim ≤ c - s) : meetDim = 1 ∨ meetDim = 2 := by
  omega

/-- Section 2: choose a loop shear of rank k-1 on the intersection.
    The analytic graph construction yields rank-nullity for its kernel. -/
theorem loop_shear_dimension (ell k imageDim kernelDim : Nat)
    (hL : 0 < ell) (hk : k = 1 ∨ k = 2)
    (himage : imageDim = k - 1) (hrn : k = imageDim + kernelDim) :
    imageDim ≤ ell ∧ kernelDim = 1 := by
  omega

-- Sections 3--4: all-flat jump and maximal-flat patch.
structure FlatData (F : Type) where
  dim : F → Nat
  pairRank : F → F → Nat

/-- Derived from N by extending a flat inside x^perp. -/
def AllFlatJump {F : Type} (G : FlatData F) (k : Nat) : Prop :=
  ∀ A B, k < G.dim A → k ≤ G.pairRank A B → G.pairRank A B = G.dim A

theorem jump_from_cut {F : Type} (G : FlatData F) (k : Nat)
    (cut : ∀ A B, k < G.dim A → k ≤ G.pairRank A B →
      G.pairRank A B < G.dim A → False)
    (bound : ∀ A B, G.pairRank A B ≤ G.dim A) : AllFlatJump G k := by
  intro A B ha hp
  have hb := bound A B
  by_cases he : G.pairRank A B = G.dim A
  · exact he
  · exact False.elim (cut A B ha hp (by omega))

theorem max_graph {F : Type} (G : FlatData F) (k : Nat)
    (jump : AllFlatJump G k) (sym : ∀ A B, G.pairRank A B = G.pairRank B A)
    (bound : ∀ A B, G.pairRank A B ≤ G.dim A)
    (H A : F) (large : k < G.dim H) (maxH : ∀ B, G.dim B ≤ G.dim H)
    (high : k ≤ G.pairRank A H) :
    G.dim A = G.dim H ∧ G.pairRank A H = G.dim H := by
  have hs := sym A H
  have hfull := jump H A large (by omega)
  have hba := bound A H
  have hmax := maxH A
  omega

theorem overlapping_patch_params (k h a s : Nat)
    (hk : 2 ≤ k) (hh : k < h) (ha : k ≤ a) (hs : s = k - 1) :
    2 ≤ h - s ∧ 1 ≤ a - s ∧ 2 ≤ k ∧ s + 1 = k := by omega

theorem max_graph_patch_impossible {F : Type} (G : FlatData F) (k : Nat)
    (jump : AllFlatJump G k) (sym : ∀ A B, G.pairRank A B = G.pairRank B A)
    (bound : ∀ A B, G.pairRank A B ≤ G.dim A)
    (H A K : F) (large : k < G.dim H) (maxH : ∀ B, G.dim B ≤ G.dim H)
    (high : k ≤ G.pairRank A H)
    (patch : G.dim A = G.dim H → G.pairRank A H = G.dim H →
      k ≤ G.pairRank A K ∧ G.pairRank A K < G.dim A) : False := by
  obtain ⟨ha, hp⟩ := max_graph G k jump sym bound H A large maxH high
  obtain ⟨hhi, hlo⟩ := patch ha hp
  have he := jump A K (by omega) hhi
  omega

-- Section 6: saturated dimension and greedy choice inequalities.
theorem transversal_room (d k t : Nat) (hd : 2 ≤ d) (hk : 3 ≤ k)
    (ht : 1 ≤ t ∧ t ≤ 2) : k - 1 ≤ d * (k - t) := by
  have hsub : k - 2 ≤ k - t := by omega
  have hm1 : 2 * (k - 2) ≤ d * (k - 2) := Nat.mul_le_mul_right _ hd
  have hm2 : d * (k - 2) ≤ d * (k - t) := Nat.mul_le_mul_left _ hsub
  omega

theorem greedy_room (d k t i : Nat) (hd : 2 ≤ d) (hk : 3 ≤ k)
    (ht : 1 ≤ t ∧ t ≤ 2) (hi : 1 ≤ i ∧ i < k) :
    i < k ∧ i - 1 < d * (k - t) := by
  have h := transversal_room d k t hd hk ht
  omega

/-- Triangular pivot directness for the row-echelon argument.
    `coeff` gives coordinate components of each alleged summand. In a
    nonzero summand its pivot coefficient is nonzero; later pivot
    summands vanish there. The zero-sum hypothesis requires the sole
    possible nonzero coordinate to vanish. This interface isolates the
    exact no-cancellation argument from the vector-space construction. -/
theorem triangular_nonzero_pivot {K : Type} (zero : K)
    (pivot : Nat → Nat) (coeff : Nat → Nat → K) (nonzero : Nat → Prop)
    (strict : ∀ i j, i < j → pivot i < pivot j)
    (pivotNZ : ∀ i, nonzero i → coeff i (pivot i) ≠ zero)
    (before : ∀ i p, p < pivot i → coeff i p = zero)
    (zeroRow : ∀ i, ¬ nonzero i → ∀ p, coeff i p = zero)
    (oneTermZero : ∀ i p, (∀ j, j ≠ i → coeff j p = zero) → coeff i p = zero)
    (least : Nat) (hnz : nonzero least)
    (earlier : ∀ i, i < least → ¬ nonzero i) : False := by
  apply pivotNZ least hnz
  apply oneTermZero least (pivot least)
  intro j hj
  by_cases hlt : j < least
  · exact zeroRow j (earlier j hlt) _
  · have hgt : least < j := by omega
    exact before j _ (strict least j hgt)

-- Exact source statements on an abstract finite-dimensional subspace lattice.
structure SpaceData (S : Type) where
  le : S → S → Prop
  dim : S → Nat
  meet : S → S → S
  join : S → S → S
  perp : S → S
  top : S
  le_refl : ∀ X, le X X
  le_trans : ∀ X Y Z, le X Y → le Y Z → le X Z
  le_antisymm : ∀ X Y, le X Y → le Y X → X = Y
  dim_mono : ∀ X Y, le X Y → dim X ≤ dim Y
  dim_strict : ∀ X Y, le X Y → X ≠ Y → dim X < dim Y

structure RankData {S : Type} (G : SpaceData S) where
  rank : S → Nat
  bound : ∀ X, rank X ≤ G.dim X
  mono : ∀ X Y, G.le X Y → rank X ≤ rank Y
  submod : ∀ X Y, rank (G.join X Y) + rank (G.meet X Y) ≤ rank X + rank Y

variable {S : Type} (G : SpaceData S) (M : RankData G)

def Point (X : S) : Prop := G.dim X = 1

def Independent (X : S) : Prop := M.rank X = G.dim X

def Circuit (X : S) : Prop := M.rank X < G.dim X ∧
  ∀ Y, G.le Y X → Y ≠ X → Independent G M Y

/-- Equivalent to the dual rank formula's strict dependence inequality;
    avoiding Nat subtraction retains exactly the correct comparison. -/
def DualDependent (X : S) : Prop := M.rank (G.perp X) < M.rank G.top

def Cocircuit (X : S) : Prop := DualDependent G M X ∧
  ∀ Y, G.le Y X → Y ≠ X → ¬ DualDependent G M Y

def NoOne (G : SpaceData S) (M : RankData G) : Prop :=
  ∀ C D, Circuit G M C → Cocircuit G M D → G.dim (G.meet C D) ≠ 1

def CircuitRel (X Y : S) : Prop := X = Y ∨ ∃ C, Circuit G M C ∧ G.le X C ∧ G.le Y C

def CocircuitRel (X Y : S) : Prop := X = Y ∨ ∃ D, Cocircuit G M D ∧ G.le X D ∧ G.le Y D

def TransOnPoints (R : S → S → Prop) : Prop :=
  ∀ X Y Z, Point G X → Point G Y → Point G Z → R X Y → R Y Z → R X Z

/-- The literal C55 proposition; no extra restrictions on circuit dimensions,
    representability, or chosen witnesses. The finite-field geometry is
    the analytic part, not encoded by this abstract lattice record. -/
def C55 : Prop := NoOne G M → TransOnPoints G (CircuitRel G M)

theorem one_dim_circuit_relation (allLines : ∀ C, Circuit G M C → G.dim C = 1) :
    ∀ X Y, Point G X → Point G Y → CircuitRel G M X Y → X = Y := by
  intro X Y hX hY h
  cases h with
  | inl he => exact he
  | inr hc =>
    obtain ⟨C, hC, hXC, hYC⟩ := hc
    have hdim := allLines C hC
    have heX : X = C := by
      by_cases he : X = C
      · exact he
      · have hs := G.dim_strict X C hXC he
        unfold Point at hX
        omega
    have heY : Y = C := by
      by_cases he : Y = C
      · exact he
      · have hs := G.dim_strict Y C hYC he
        unfold Point at hY
        omega
    exact heX.trans heY.symm

theorem line_case_trans (allLines : ∀ C, Circuit G M C → G.dim C = 1) :
    TransOnPoints G (CircuitRel G M) := by
  intro X Y Z hX hY hZ hxy hyz
  exact Or.inl ((one_dim_circuit_relation G M allLines X Y hX hY hxy).trans
    (one_dim_circuit_relation G M allLines Y Z hY hZ hyz))

/-- Rank-preserving transversal implies minimal dependence, using the
    literal circuit definition rather than an informal dependent witness. -/
theorem transversal_is_circuit (C : S) (dep : M.rank C < G.dim C)
    (proper : ∀ U, G.le U C → U ≠ C → M.rank U = G.dim U) : Circuit G M C :=
  ⟨dep, proper⟩

/-- The final classification-to-C55 step. The three exhaustive analytic
    alternatives are equality (loops/free), universal (uniform), and the
    same-block relation (spread). All three give the literal conclusion. -/
theorem c55_from_classification (classify : NoOne G M →
    (∀ C, Circuit G M C → G.dim C = 1) ∨
    (∀ X Y, Point G X → Point G Y → CircuitRel G M X Y) ∨
    ∃ (B : Type) (block : S → B),
      ∀ X Y, Point G X → Point G Y → (CircuitRel G M X Y ↔ block X = block Y)) :
    C55 G M := by
  intro hN
  rcases classify hN with h | h | ⟨B, block, hb⟩
  · exact line_case_trans G M h
  · intro X Y Z hX hY hZ _ _
    exact h X Z hX hZ
  · intro X Y Z hX hY hZ hxy hyz
    exact (hb X Z hX hZ).2 (((hb X Y hX hY).1 hxy).trans ((hb Y Z hY hZ).1 hyz))

#print axioms weight_sum_eq_inside_add_length
#print axioms partition_transverse_one
#print axioms positive_multiple_le_unit
#print axioms finite_rank_extension
#print axioms min_circuit_cut_bounds
#print axioms loop_shear_dimension
#print axioms jump_from_cut
#print axioms max_graph
#print axioms overlapping_patch_params
#print axioms max_graph_patch_impossible
#print axioms transversal_room
#print axioms greedy_room
#print axioms triangular_nonzero_pivot
#print axioms one_dim_circuit_relation
#print axioms line_case_trans
#print axioms transversal_is_circuit
#print axioms c55_from_classification
end FiniteC55Agent53
