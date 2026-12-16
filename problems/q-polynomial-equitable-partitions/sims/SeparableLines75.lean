import Std

namespace SeparableLines75

-- The four possible two-point neighborhood signatures.
def sig {R : Type} [Zero R] [Add R] (a b : R) : Bool → Bool → R
  | false, false => 0
  | true, false => a
  | false, true => b
  | true, true => a + b

-- The algebraic hypotheses hold for distinct nonzero real coordinates.
theorem singletonSignatureUnique {R : Type} [Zero R] [Add R] (a b : R)
    (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b)
    (hsA : a + b ≠ a) (hsB : a + b ≠ b)
    (i j : Bool) :
    (sig a b i j = a → i = true ∧ j = false) ∧
    (sig a b i j = b → i = false ∧ j = true) := by
  have ha' : 0 ≠ a := Ne.symm ha
  have hb' : 0 ≠ b := Ne.symm hb
  have hab' : b ≠ a := Ne.symm hab
  cases i <;> cases j <;> simp_all [sig]

-- If all external vertices have the same signature, either every outside
-- vertex sees exactly one fixed endpoint, or the two external neighborhoods
-- coincide. This uses no finiteness assumption.
theorem constantPairSignature {R V : Type} [Zero R] [Add R] (a b c : R)
    (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b)
    (hsA : a + b ≠ a) (hsB : a + b ≠ b)
    (p q : V → Bool) (hc : ∀ v, sig a b (p v) (q v) = c) :
    (∀ v, p v = true ∧ q v = false) ∨
    (∀ v, p v = false ∧ q v = true) ∨
    (∀ v, p v = q v) := by
  classical
  by_cases h : ∃ v, p v ≠ q v
  · obtain ⟨v,hv⟩ := h
    have hsplit : (p v = true ∧ q v = false) ∨ (p v = false ∧ q v = true) := by
      cases hp : p v <;> cases hq : q v <;> simp_all
    rcases hsplit with ⟨hp,hq⟩ | ⟨hp,hq⟩
    · have hca : c = a := by simpa [hp,hq,sig] using (hc v).symm
      exact Or.inl (fun w => (singletonSignatureUnique a b ha hb hab hsA hsB (p w) (q w)).1 ((hc w).trans hca))
    · have hcb : c = b := by simpa [hp,hq,sig] using (hc v).symm
      exact Or.inr (Or.inl (fun w => (singletonSignatureUnique a b ha hb hab hsA hsB (p w) (q w)).2 ((hc w).trans hcb)))
  · exact Or.inr (Or.inr (fun v => by
    by_cases hv : p v = q v
    · exact hv
    · exact False.elim (h ⟨v,hv⟩)))

-- The two endpoint degrees use the same internal pair edge. Any nonempty
-- list of external vertices rules out a constant one-sided neighborhood.
theorem equalDegreesExcludeOneSided {V : Type} (outside : List V)
    (hne : outside ≠ []) (p q : V → Bool) (internal : Nat)
    (hdeg : (outside.filter p).length + internal = (outside.filter q).length + internal)
    (hp : ∀ v, p v = true) (hq : ∀ v, q v = false) : False := by
  have pfull : outside.filter p = outside := List.filter_eq_self.mpr (fun v _ => hp v)
  have qempty : outside.filter q = [] := List.filter_eq_nil_iff.mpr (fun v _ => by simp [hq v])
  rw [pfull,qempty] at hdeg
  simp at hdeg
  exact hne hdeg

theorem regularPairIsTwins {R V : Type} [Zero R] [Add R] (a b c : R)
    (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b)
    (hsA : a + b ≠ a) (hsB : a + b ≠ b)
    (p q : V → Bool) (hc : ∀ v, sig a b (p v) (q v) = c)
    (outside : List V) (hne : outside ≠ []) (internal : Nat)
    (hdeg : (outside.filter p).length + internal = (outside.filter q).length + internal) :
    ∀ v, p v = q v := by
  rcases constantPairSignature a b c ha hb hab hsA hsB p q hc with h | h | h
  · exact False.elim (equalDegreesExcludeOneSided outside hne p q internal hdeg (fun v => (h v).1) (fun v => (h v).2))
  · exact False.elim (equalDegreesExcludeOneSided outside hne q p internal hdeg.symm (fun v => (h v).2) (fun v => (h v).1))
  · exact h

-- Algebraic grade obstruction: the top-root list is preserved by inversion.
-- This general sum lemma applies to any additive commutative monoid.
theorem permSum {R : Type} [Zero R] [Add R]
    (assoc : ∀ a b c : R, (a+b)+c = a+(b+c))
    (comm : ∀ a b : R, a+b=b+a)
    {l m : List R} (h : l.Perm m) : l.sum = m.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [List.sum_cons, ih]
  | swap x y l => simp only [List.sum_cons]; rw [← assoc, comm y x, assoc]
  | trans _ _ h1 h2 => exact h1.trans h2

-- The power sums of the roots of unity at exponents 1 and n-1 agree
-- once the root index set is invariant under the inversion permutation.
theorem inversionGradeEquality {I R : Type} [Zero R] [Add R]
    (assoc : ∀ a b c : R, (a+b)+c = a+(b+c))
    (comm : ∀ a b : R, a+b=b+a)
    (roots : List I) (inv : I → I) (power1 powerLast : I → R)
    (hperm : (roots.map inv).Perm roots)
    (hpow : ∀ i, powerLast i = power1 (inv i)) :
    (roots.map power1).sum = (roots.map powerLast).sum := by
  have hmap : roots.map powerLast = (roots.map inv).map power1 := by
    rw [List.map_map]
    exact List.map_congr_left (fun i _ => hpow i)
  rw [hmap]
  exact (permSum assoc comm (hperm.map power1)).symm

-- The equality contradicts the local strict filtration with distinct grades.
theorem distinctGradeObstruction {R : Type} [Zero R] [Add R]
    (assoc : ∀ a b c : R, (a+b)+c = a+(b+c))
    (comm : ∀ a b : R, a+b=b+a)
    {I : Type} (n : Nat) (hn : 3 ≤ n) (lambda : Nat → R)
    (distinct : ∀ i j, 1 ≤ i → i < n → 1 ≤ j → j < n → i ≠ j → lambda i ≠ lambda j)
    (roots : List I) (inv : I → I) (power1 powerLast : I → R)
    (hperm : (roots.map inv).Perm roots)
    (hpow : ∀ i, powerLast i = power1 (inv i))
    (h1 : lambda 1 = (roots.map power1).sum)
    (hLast : lambda (n-1) = (roots.map powerLast).sum) : False := by
  have heq := inversionGradeEquality assoc comm roots inv power1 powerLast hperm hpow
  exact distinct 1 (n-1) (by omega) (by omega) (by omega) (by omega) (by omega)
    (h1.trans (heq.trans hLast.symm))

#print axioms singletonSignatureUnique
#print axioms constantPairSignature
#print axioms equalDegreesExcludeOneSided
#print axioms regularPairIsTwins
#print axioms inversionGradeEquality
#print axioms distinctGradeObstruction

end SeparableLines75
