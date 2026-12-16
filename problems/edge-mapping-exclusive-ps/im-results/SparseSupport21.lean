import Std

namespace SparseSupport21

/-- In a residual clique, a vertex receiving no hit from two other
    leaves must send to both. The two-image bound then determines its
    entire image. The hypotheses are the literal local image flags. -/
theorem zeroRowImage {V : Type} (F : V → V → V → Prop)
    (i v w a : V) (hwa : w ≠ a)
    (cliqueW : F i v w ∨ F i w v)
    (cliqueA : F i v a ∨ F i a v)
    (zeroW : ¬ F i w v) (zeroA : ¬ F i a v)
    (two : ∀ x y z, F i v x → F i v y → F i v z →
      x = y ∨ x = z ∨ y = z) :
    ∀ z, F i v z ↔ z = w ∨ z = a := by
  have hw : F i v w := cliqueW.resolve_right zeroW
  have ha : F i v a := cliqueA.resolve_right zeroA
  intro z
  constructor
  · intro hz
    rcases two w a z hw ha hz with h | h | h
    · exact False.elim (hwa h)
    · exact Or.inl h.symm
    · exact Or.inr h.symm
  · intro hz
    rcases hz with h | h
    · simpa only [h] using hw
    · simpa only [h] using ha

/-- Two mutually residual unit rows with distinct private leaves cannot
    both have zero actual internal tags at a common saturated leaf.
    `G` denotes the regular-five-group relation at that saturated leaf;
    the image-to-group and compulsory-hit hypotheses are explicit. -/
theorem simultaneousZeroImpossible {V : Type}
    (F : V → V → V → Prop) (G : V → V → Prop)
    (i j v w a b : V)
    (hiw : i ≠ w) (hib : i ≠ b) (hjw : j ≠ w) (hja : j ≠ a)
    (leftImage : ∀ z, F i v z ↔ z = w ∨ z = a)
    (rightImage : ∀ z, F j v z ↔ z = w ∨ z = b)
    (imageGroup : ∀ s t, F s v t → G s t)
    (sameGroup : G i w → G j w → G i j)
    (compulsory : G i j → F i v j ∨ F j v i) : False := by
  have hi : G i w := imageGroup i w ((leftImage w).mpr (Or.inl rfl))
  have hj : G j w := imageGroup j w ((rightImage w).mpr (Or.inl rfl))
  rcases compulsory (sameGroup hi hj) with h | h
  · rcases (leftImage j).mp h with h | h
    · exact hjw h
    · exact hja h
  · rcases (rightImage i).mp h with h | h
    · exact hiw h
    · exact hib h

/-- The exact actual-tag ledger, without restored mutual slots, bounds
    supported saturated vertices in the sparse four-unit branch. -/
theorem supportBudget (U n S D B h : Nat)
    (tags : U + 2*n + 2*S + 4*B ≤ 32)
    (sites : 8 + 2*D ≤ U + 2*h)
    (counterexample : 6 ≤ S + D) : n + 2*B ≤ 6 + h := by
  omega

/-- Two-hole odd one-path support excludes the asymmetric type at B=1,
    and forces equality for the one-mutual-hole type. -/
theorem twoHoleAtOneMutual (n h b : Nat)
    (hb : b ≤ 1) (hh : h ≤ 2)
    (upper : n + 2 ≤ 6 + h) (lower : 7 ≤ n + b) :
    b = 1 ∧ h = 2 ∧ n = 6 := by
  omega

/-- The isolated mutual pair already violates the actual pair ledger;
    no counterexample parity assumption is needed. -/
theorem isolatedMutualImpossible (U V : Nat)
    (sites : 12 ≤ U) (pairs : 18 ≤ V) (total : U+V = 28) : False := by
  omega

/-- Clean marked recipients force at least as many odd sites as marks
    in a no-mutual counterexample with no odd one-path site. -/
theorem cleanMarkBudget (U V S D m : Nat)
    (sites : 8+2*D ≤ U) (marked : 4*S+2*m ≤ V)
    (total : U+V = 32) (counterexample : 6 ≤ S+D) : m ≤ D := by
  omega

/-- Masks 1,3,7 have three clean marks, while their saturated-pair
    ledgers are at least 19 (and respectively 21,20,19). -/
theorem threeCleanImpossible (U V S D : Nat)
    (sites : 8+2*D ≤ U) (marked : 4*S+6 ≤ V)
    (pairs : 19 ≤ V) (total : U+V = 32)
    (counterexample : 6 ≤ S+D) : False := by
  omega

/-- The one-clean-row cases 73 and 98 have exactly four supported
    saturated vertices, all odd, with a sixteen-tag saturated budget. -/
theorem mutualCleanEquality (U V n S D : Nat)
    (sites : 8+2*D ≤ U) (charges : 2*n+2*S ≤ V)
    (total : U+V = 28) (pairs : 15 ≤ V)
    (clean : 4 ≤ n) (oddSupport : S ≤ n)
    (counterexample : 6 ≤ S+D) :
    n = 4 ∧ S = 4 ∧ D = 2 ∧ U = 12 ∧ V = 16 := by
  omega

/-- Under the four-tag equality a clean mark requires both possible
    zero actual internal memberships. -/
theorem markedRecipient (u z : Nat)
    (pointwise : u = 4) (marked : 6 ≤ u+z) (zeros : z ≤ 2) :
    z = 2 := by
  omega

/-- Two marks cannot share the same four-tag recipient when at most
    two rows have zero actual internal tags there. -/
theorem doubleMarkImpossible (u z : Nat)
    (pointwise : u = 4) (marked : 8 ≤ u+z) (zeros : z ≤ 2) : False := by
  omega

/-- The orbit theorem's c+1 exterior supports contradict the mixed
    actual ledger in any intrinsic-K=4 counterexample. -/
theorem mixedTenCycleImpossible (O Nout c q : Nat)
    (parityIndicator : q ≤ 1) (ledger : O+Nout ≤ 5+c+q)
    (orbit : c+1 ≤ Nout) (counterexample : 6 ≤ O) : False := by
  omega

#print axioms zeroRowImage
#print axioms simultaneousZeroImpossible
#print axioms supportBudget
#print axioms twoHoleAtOneMutual
#print axioms isolatedMutualImpossible
#print axioms cleanMarkBudget
#print axioms threeCleanImpossible
#print axioms mutualCleanEquality
#print axioms markedRecipient
#print axioms doubleMarkImpossible
#print axioms mixedTenCycleImpossible

end SparseSupport21
