import Std

namespace C55SmallCyclic70

/-! Independent arithmetic and relational cores for the cyclic-flat cardinality
reduction. The geometric subspace and infinite-cardinal covering lemmas are
proved in the companion manuscript, not asserted as Lean axioms. -/

/-- The arithmetic content of the cyclic-part identity: the lower bound
comes from an independent complement witness, the upper bound from line
extension. -/
theorem cyclic_part_rank_identity (rA rZ dA dZ : Nat)
    (hle : dZ ≤ dA) (hlo : rZ + (dA - dZ) ≤ rA)
    (hhi : rA ≤ rZ + (dA - dZ)) :
    rA + dZ = rZ + dA := by omega

/-- If the cyclic part of A is contained in F ≤ A, the rank difference
is exactly the dimension difference; monotonicity of nullity gives the
upper inequality, and the rank Lipschitz bound gives the other. -/
theorem intermediate_same_nullity (rA rF rZ dA dF dZ : Nat)
    (hdZF : dZ ≤ dF) (hdFA : dF ≤ dA)
    (hAZ : rA + dZ = rZ + dA)
    (hFZ : rF + dZ ≤ rZ + dF)
    (hAF : rA + dF ≤ rF + dA) :
    rA + dF = rF + dA := by omega

/-- Nontrivial rank-one quotient flats must carry a cyclic part outside F. -/
theorem nontrivial_cover_requires_new_cyclic_part
    (rA rF dA dF : Nat) (hr : rA = rF + 1)
    (hd : dF + 2 ≤ dA) : rA + dF ≠ rF + dA := by omega

/-- An abstract injectivity lemma: distinct rank-one cover flats of a fixed
flat cannot have the same cyclic part, provided that part recovers its cover. -/
theorem cover_injection {S : Type} (cyc closeJoinF : S → S)
    (isCover : S → Prop)
    (hrecover : ∀ A, isCover A → closeJoinF (cyc A) = A)
    {A B : S} (ha : isCover A) (hb : isCover B)
    (heq : cyc A = cyc B) : A = B := by
  calc
    A = closeJoinF (cyc A) := (hrecover A ha).symm
    _ = closeJoinF (cyc B) := congrArg closeJoinF heq
    _ = B := hrecover B hb

/-- Rank zero / free / loop quotient relation is equality; the uniform
intermediate-rank relation is universal. In the block case it is equality
of a block identifier. This is the exact relation used in C55. -/
def CircuitRelation {P S : Type} (inSpace : P → S → Prop)
    (circuit : S → Prop) (x y : P) : Prop :=
  x = y ∨ ∃ C, circuit C ∧ inSpace x C ∧ inSpace y C

theorem relation_equivalence_of_blocks {P S B : Type}
    (inSpace : P → S → Prop) (circuit : S → Prop) (block : P → B)
    (h : ∀ x y, CircuitRelation inSpace circuit x y ↔ block x = block y) :
    Equivalence (CircuitRelation inSpace circuit) where
  refl x := (h x x).mpr rfl
  symm hab := (h _ _).mpr ((h _ _).mp hab).symm
  trans hab hbc := (h _ _).mpr (((h _ _).mp hab).trans ((h _ _).mp hbc))

/-- The graph-lift dimension obstruction used in the loop reduction. -/
theorem graph_lift_rank_feasible (ell t : Nat)
    (he : 1 ≤ ell) (ht : 1 ≤ t) (ht' : t ≤ 2) :
    t - 1 ≤ ell ∧ t - (t - 1) = 1 := by omega

/-- The last graph-patch contradiction works in arbitrary characteristic
and depends only on the indicated rank inequalities. -/
theorem graph_patch_obstruction (k h s image kernel : Nat)
    (hs : s + 1 = k) (hi : s + 1 ≤ image)
    (hk : 1 ≤ kernel) (hd : image + kernel = h)
    (jump : k ≤ image → image = h) : False := by
  have hki : k ≤ image := by omega
  have he := jump hki
  omega

#print axioms cyclic_part_rank_identity
#print axioms intermediate_same_nullity
#print axioms nontrivial_cover_requires_new_cyclic_part
#print axioms cover_injection
#print axioms relation_equivalence_of_blocks
#print axioms graph_lift_rank_feasible
#print axioms graph_patch_obstruction

end C55SmallCyclic70
