import Std
namespace MixedTags

/-- A tag is identified by its template role, code stage and digit. -/
structure Tag where
  role : Nat
  stage : Nat
  digit : Nat
  deriving DecidableEq

def GoodPair (a b : Option Tag) : Prop := a.isSome = true ∧ b.isSome = true ∧ a ≠ b

/-- Different stages make a leaf tag independent of the existence test for a
nonleaf tag, even when both tag candidates change with the root. -/
theorem other_stage_leaf (a : Option Tag) (b : Tag) (g : Nat)
    (ha : ∀ t, a = some t → t.stage = g) (hb : b.stage ≠ g) :
    GoodPair a (some b) ↔ a.isSome = true := by
  cases a with
  | none => simp [GoodPair]
  | some t =>
    have ht := ha t rfl
    have hne : t ≠ b := by intro h; subst t; exact hb ht
    simp [GoodPair,hne]

/-- For a fixed stable tag, the two-tag validity change is exactly the
change in the exclusion of a collision with the changing leaf. -/
def countPair (a b : Option Tag) : Int := if a.isSome && b.isSome && (a != b) then 1 else 0

def collision (a b : Option Tag) : Int := if a.isSome && b.isSome && (a == b) then 1 else 0

theorem pair_collision_difference (u v : Tag) (stable : Option Tag) :
    countPair (some v) stable - countPair (some u) stable =
      -(collision (some v) stable - collision (some u) stable) := by
  cases stable with
  | none => simp [countPair,collision]
  | some t =>
    by_cases hu : u=t <;> by_cases hv : v=t <;>
      simp [countPair,collision,hu,hv]

/-- The only possible change in global validity (when existence is preserved
and equality among two changing candidates is preserved) is a collision
between a changing candidate and a stable candidate. This is the Type II
classification, independent of graph size or geometry. -/
def Valid {I : Type} (a : I → Option Tag) : Prop :=
  (∀ i, (a i).isSome = true) ∧ (∀ i j, i ≠ j → a i ≠ a j)

theorem cross_collision {I : Type} (a b : I → Option Tag) (C : I → Prop)
    (exists_same : ∀ i, (a i).isSome = (b i).isSome)
    (stable : ∀ i, ¬ C i → a i = b i)
    (same : ∀ i j, C i → C j → (a i = a j ↔ b i = b j))
    (ha : Valid a) (hb : ¬ Valid b) :
    ∃ i j, C i ∧ ¬ C j ∧ i ≠ j ∧ b i = b j ∧ a i ≠ a j := by
  classical
  have hsome : ∀ i, (b i).isSome = true := by
    intro i; rw [← exists_same i]; exact ha.1 i
  have hex : ∃ i j, i ≠ j ∧ b i = b j := by
    apply Classical.byContradiction
    intro hn
    apply hb
    refine ⟨hsome, ?_⟩
    intro i j hne he
    exact hn ⟨i,j,hne,he⟩
  obtain ⟨i,j,hne,he⟩ := hex
  have hna := ha.2 i j hne
  by_cases hi : C i
  · by_cases hj : C j
    · exact False.elim (hna ((same i j hi hj).mpr he))
    · exact ⟨i,j,hi,hj,hne,he,hna⟩
  · by_cases hj : C j
    · exact ⟨j,i,hj,hi,Ne.symm hne,he.symm,Ne.symm hna⟩
    · exact False.elim (hna ((stable i hi).trans (he.trans (stable j hj).symm)))

/-- A common role/stage is necessary for a collision. -/
theorem collision_same_role_stage (a b : Tag) (h : some a = some b) :
    a.role = b.role ∧ a.stage = b.stage := by
  have hh : a=b := Option.some.inj h
  subst b
  exact ⟨rfl,rfl⟩

/-- If the root-side tag moves its digit but a second candidate is stable,
its collision status can change only if they have the same role and stage. -/
theorem changed_leaf_same_role_stage (u v t : Tag) (hr : u.role = v.role)
    (hg : u.stage = v.stage)
    (h : (some u = some t ∧ some v ≠ some t) ∨ (some v = some t ∧ some u ≠ some t)) :
    t.role = u.role ∧ t.stage = u.stage := by
  rcases h with ⟨h,_⟩ | ⟨h,_⟩
  · exact ⟨(collision_same_role_stage u t h).1.symm,(collision_same_role_stage u t h).2.symm⟩
  · have hh := collision_same_role_stage v t h
    exact ⟨hh.1.symm.trans hr.symm,hh.2.symm.trans hg.symm⟩

/-- Arithmetic bound underlying the new fine-stage regime: C/E tends to
zero as L^4/n tends to zero whenever r <= d+4. -/
theorem fine_collision_bound (L n r d : Nat) (hL : 1 ≤ L)
    (hr : r ≤ d+4) (hn : L^4 < n) : L^r < n * L^d := by
  have h1 : L^r ≤ L^(d+4) := Nat.pow_le_pow_right hL hr
  have hp : 0 < L^d := Nat.pow_pos (by omega)
  have h2 : L^4 * L^d < n * L^d := Nat.mul_lt_mul_of_pos_right hn hp
  rw [← Nat.pow_add] at h2
  rw [Nat.add_comm 4 d] at h2
  exact Nat.lt_of_le_of_lt h1 h2

/-- The root nonproportionality witness excludes a possible folded pendant
path (deleted edge count <=2) or pendant triangle (<=3). -/
theorem witness_edge_loss_nonadjacent (dz dz' : Nat) (hz : 2 ≤ dz) (hz' : dz' ≤ 1) :
    2 + dz' < 2 + dz := by omega

theorem witness_edge_loss_adjacent (dz dz' : Nat) (hz : 3 ≤ dz) (hz' : dz' ≤ 2) :
    2 + dz' - 1 < 2 + dz - 1 := by omega

#print axioms other_stage_leaf
#print axioms pair_collision_difference
#print axioms cross_collision
#print axioms collision_same_role_stage
#print axioms changed_leaf_same_role_stage
#print axioms fine_collision_bound
#print axioms witness_edge_loss_nonadjacent
#print axioms witness_edge_loss_adjacent
end MixedTags
