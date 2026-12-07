import Std

/-! Field-independent logical cores of the rank-two C55 argument.
The manuscript supplies the subspace and pairing realization, including
existence of the three complementary spread blocks. -/
namespace RankTwo53
universe u v w
variable {P : Type u}

/-- P consists of nonzero vectors or projective points, R is the common
    spread-block relation, and W is membership in a subspace. -/
def Saturated (R : P → P → Prop) (W : P → Prop) : Prop :=
  ∀ x y, R x y → W x → W y

def orth (pairZero : P → P → Prop) (W : P → Prop) : P → Prop :=
  fun x => ∀ y, W y → pairZero x y

theorem saturated_inter (R : P → P → Prop) (U W : P → Prop)
    (hu : Saturated R U) (hw : Saturated R W) :
    Saturated R (fun x => U x ∧ W x) := by
  intro x y hxy h
  exact ⟨hu x y hxy h.1, hw x y hxy h.2⟩

/-- If the restriction to any pair of blocks is zero or nondegenerate,
    orthogonality of one nonzero vector to a whole block implies
    orthogonality of every vector in its block to that other block.
    This is exactly the rank-one-flat pairing rule used in the proof. -/
theorem saturated_orth (R pairZero : P → P → Prop) (W : P → Prop)
    (hW : Saturated R W)
    (blockRule : ∀ x x' y, R x x' →
       (∀ z, R y z → pairZero x z) → pairZero x' y) :
    Saturated R (orth pairZero W) := by
  intro x x' hxx' hx y hy
  apply blockRule x x' y hxx'
  intro z hyz
  exact hx z (hW y z hyz hy)

/-- The subspace identity (U+W)^perp = U^perp ∩ W^perp and involutivity
    realize this double-orthogonal expression as the subspace sum. -/
theorem saturated_double_orth_inter (R pairZero : P → P → Prop)
    (U W : P → Prop) (hu : Saturated R U) (hw : Saturated R W)
    (blockRule : ∀ x x' y, R x x' →
       (∀ z, R y z → pairZero x z) → pairZero x' y) :
    Saturated R (orth pairZero (fun x => orth pairZero U x ∧ orth pairZero W x)) := by
  apply saturated_orth R pairZero _ _ blockRule
  exact saturated_inter R _ _ (saturated_orth R pairZero U hu blockRule)
    (saturated_orth R pairZero W hw blockRule)

/-- Explicit coefficient cancellation in three direct blocks. The scalar
    and vector operations are parameters so no unproved field library is
    needed. The assumptions state the exact linear-coordinate identities
    and closure of a block; the geometry supplying them is analytic. -/
theorem scattered_cancellation {K : Type v} {V : Type w}
    (zeroK : K) (zeroV : V) (mul subK : K → K → K)
    (smul : K → V → V) (subV : V → V → V)
    (coord : V → Fin 3 → K) (B : V → Prop)
    (mulComm : ∀ a b, mul a b = mul b a)
    (subSelf : ∀ a, subK a a = zeroK)
    (coordLinear : ∀ a b x y i,
      coord (subV (smul a x) (smul b y)) i =
        subK (mul a (coord x i)) (mul b (coord y i)))
    (blockClosed : ∀ a b x y, B x → B y → B (subV (smul a x) (smul b y)))
    (coordinateSaturated : ∀ z x i,
      B z → z ≠ zeroV → coord z i = zeroK → B x → coord x i = zeroK)
    (p q : V) (hp : B p) (hq : B q)
    (independent : ∀ a b, subV (smul a p) (smul b q) = zeroV →
      a = zeroK ∧ b = zeroK)
    (nonzeroCoordinate : ∃ i, coord p i ≠ zeroK) : False := by
  obtain ⟨i, hi⟩ := nonzeroCoordinate
  let z := subV (smul (coord q i) p) (smul (coord p i) q)
  have hz : z ≠ zeroV := by
    intro h
    exact hi (independent (coord q i) (coord p i) h).2
  have hzB : B z := blockClosed _ _ p q hp hq
  have hzi : coord z i = zeroK := by
    dsimp [z]
    rw [coordLinear, mulComm (coord q i) (coord p i), subSelf]
  exact hi (coordinateSaturated z p i hzB hz hzi hp)

/-- Exact relation of Definition 50 on projective points. -/
def circuitRelated {C : Type v} (member : P → C → Prop) (x y : P) : Prop :=
  x = y ∨ ∃ c, member x c ∧ member y c

/-- When all circuits lie inside spread blocks and each distinct pair of
    points in a block shares one circuit, the relation is exactly the
    spread equivalence relation, hence transitive. -/
theorem relation_eq_blocks {C : Type v} (R : P → P → Prop)
    (member : P → C → Prop)
    (refl : ∀ x, R x x)
    (inside : ∀ x y c, member x c → member y c → R x y)
    (covered : ∀ x y, R x y → x ≠ y → ∃ c, member x c ∧ member y c) :
    ∀ x y, circuitRelated member x y ↔ R x y := by
  intro x y
  constructor
  · intro h
    cases h with
    | inl he => subst y; exact refl x
    | inr hc => obtain ⟨c, hx, hy⟩ := hc; exact inside x y c hx hy
  · intro h
    by_cases he : x = y
    · exact Or.inl he
    · exact Or.inr (covered x y h he)

theorem circuit_transitive {C : Type v} (R : P → P → Prop)
    (member : P → C → Prop)
    (refl : ∀ x, R x x)
    (trans : ∀ x y z, R x y → R y z → R x z)
    (inside : ∀ x y c, member x c → member y c → R x y)
    (covered : ∀ x y, R x y → x ≠ y → ∃ c, member x c ∧ member y c) :
    ∀ x y z, circuitRelated member x y → circuitRelated member y z →
      circuitRelated member x z := by
  intro x y z hxy hyz
  have he := relation_eq_blocks R member refl inside covered
  exact (he x z).2 (trans x y z ((he x y).1 hxy) ((he y z).1 hyz))

#print axioms saturated_inter
#print axioms saturated_orth
#print axioms saturated_double_orth_inter
#print axioms scattered_cancellation
#print axioms relation_eq_blocks
#print axioms circuit_transitive
end RankTwo53
