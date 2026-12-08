import Lean
open Lean.Grind

namespace DivisionMatrix6

variable {I R V : Type} [DecidableEq I] [Ring R] [IntModule V]

/-- The noncommutative commutator. -/
def bracket (a b : R) : R := a*b - b*a

def H (e : I → I → R) (i j : I) := e i i - e j j

/-- Matrix-unit rules and the data of a bilinear tensor quotient. `T`
stands for the trace-zero subspace; q may be extended arbitrarily outside T.
The differential identity is imposed only on T, avoiding any assumption
that the identity matrix splits off from T in modular characteristic. -/
structure QuotientData (I R V : Type) [DecidableEq I] [Ring R] [IntModule V] where
  e : I → I → R
  mul_e : ∀ i j k l, e i j * e k l = if j = k then e i l else 0
  T : R → Prop
  te : ∀ i j, i ≠ j → T (e i j)
  th : ∀ i j, T (H e i j)
  q : R → R → V
  addL : ∀ x y z, q (x+y) z = q x z + q y z
  addR : ∀ x y z, q x (y+z) = q x y + q x z
  negL : ∀ x y, q (-x) y = -(q x y)
  negR : ∀ x y, q x (-y) = -(q x y)
  zeroL : ∀ y, q 0 y = 0
  zeroR : ∀ x, q x 0 = 0
  doubleCancel : ∀ a b : V, a+a = b+b → a=b
  d : I → I → V → V
  dzero : ∀ i j, d i j 0 = 0
  diff : ∀ i j x y, i ≠ j → T x → T y →
    d i j (q x y) = q (bracket (e i j) x) y + q x (bracket (e i j) y)
  killOppL : ∀ i j, i ≠ j → q (H e i j) (e i j) = 0
  killOppR : ∀ i j, i ≠ j → q (e i j) (H e i j) = 0
  killDisL : ∀ i j k l, i ≠ j → k ≠ l → i ≠ k → i ≠ l → j ≠ k → j ≠ l →
    q (H e k l) (e i j) = 0
  killDisR : ∀ i j k l, i ≠ j → k ≠ l → i ≠ k → i ≠ l → j ≠ k → j ≠ l →
    q (e i j) (H e k l) = 0

variable (A : QuotientData I R V)

/-- Matrix-unit commutator with a diagonal difference, all coincidences. -/
theorem bracketH (k l i j : I) :
    bracket (A.e k l) (H A.e i j) =
      (if l = i then A.e k i else 0) - (if l = j then A.e k j else 0) -
      ((if i = k then A.e i l else 0) - (if j = k then A.e j l else 0)) := by
  simp [bracket, H, AddCommGroup.sub_eq_add_neg, Semiring.left_distrib, Semiring.right_distrib, Ring.mul_neg, Ring.neg_mul, A.mul_e]

/-- Opposite matrix units give the negative diagonal difference. -/
theorem bracketOpp (i j : I) : bracket (A.e j i) (A.e i j) = -H A.e i j := by
  simp [bracket, H, A.mul_e]
  grind

/-- The diagonal commutator used in the opposite-unit differentiation. -/
theorem bracketOppH (i j : I) (h : i ≠ j) :
    bracket (A.e j i) (H A.e i j) = A.e j i + A.e j i := by
  rw [bracketH]
  simp [h]
  grind

/-- Differentiating the original balanced-sign zero relations gives
both opposite-unit formulas, without assuming n invertible. -/
theorem opposite (i j : I) (h : i ≠ j) :
    A.q (H A.e i j) (H A.e i j) = A.q (A.e j i) (A.e i j) + A.q (A.e j i) (A.e i j) ∧
    A.q (H A.e i j) (H A.e i j) = A.q (A.e i j) (A.e j i) + A.q (A.e i j) (A.e j i) := by
  have h1 := A.diff j i (H A.e i j) (A.e i j) (Ne.symm h) (A.th i j) (A.te i j h)
  have h2 := A.diff j i (A.e i j) (H A.e i j) (Ne.symm h) (A.te i j h) (A.th i j)
  rw [A.killOppL i j h, A.dzero, bracketOppH A i j h, bracketOpp A i j, A.addL, A.negR] at h1
  rw [A.killOppR i j h, A.dzero, bracketOppH A i j h, bracketOpp A i j, A.addR, A.negL] at h2
  grind

/-- Four distinct indices give a zero diagonal-pair class. -/
theorem disjointDiagonal (i j k l : I) (hij : i ≠ j) (hkl : k ≠ l)
    (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k) (hjl : j ≠ l) :
    A.q (H A.e k l) (H A.e i j) = 0 := by
  have h := A.diff j i (H A.e k l) (A.e i j) (Ne.symm hij) (A.th k l) (A.te i j hij)
  have hz : bracket (A.e j i) (H A.e k l) = 0 := by
    rw [bracketH]
    simp [hik, hil, Ne.symm hjk, Ne.symm hjl]
    grind
  rw [A.killDisL i j k l hij hkl hik hil hjk hjl, A.dzero, hz, bracketOpp A i j, A.zeroL, A.negR] at h
  grind

/-- The path relation is derived from the actual commutators and the
starting balanced-sign relation. -/
theorem pathRelation (i k j : I) (hik : i ≠ k) (hij : i ≠ j) (hkj : k ≠ j) :
    A.q (H A.e j k) (A.e i j) = A.q (A.e i k) (A.e k j) ∧
    A.q (A.e i j) (H A.e j k) = A.q (A.e k j) (A.e i k) := by
  have hb : bracket (A.e i k) (H A.e j k) = -(A.e i k) := by
    rw [bracketH]
    simp [hkj, Ne.symm hij, Ne.symm hik]
    grind
  have hc : bracket (A.e i k) (A.e k j) = A.e i j := by
    simp [bracket, A.mul_e, Ne.symm hij]
    grind
  have hH : H A.e j k = -(H A.e k j) := by simp [H]; grind
  have hz1 : A.q (H A.e j k) (A.e k j) = 0 := by
    rw [hH, A.negL, A.killOppL k j hkj]; grind
  have hz2 : A.q (A.e k j) (H A.e j k) = 0 := by
    rw [hH, A.negR, A.killOppR k j hkj]; grind
  have h1 := A.diff i k (H A.e j k) (A.e k j) hik (A.th j k) (A.te k j hkj)
  have h2 := A.diff i k (A.e k j) (H A.e j k) hik (A.te k j hkj) (A.th j k)
  rw [hz1, A.dzero, hb, hc, A.negL] at h1
  rw [hz2, A.dzero, hb, hc, A.negR] at h2
  grind

/-- The diagonal starting relations also cover every ordered pair of
nonopposite off-diagonal matrix units with both products zero. -/
theorem zeroProducts (i j k l : I) (hij : i ≠ j) (hkl : k ≠ l)
    (hli : l ≠ i) (hjk : j ≠ k) :
    A.q (A.e k l) (A.e i j) = 0 ∧ A.q (A.e i j) (A.e k l) = 0 := by
  have hz : bracket (A.e k l) (A.e i j) = 0 := by
    simp [bracket, A.mul_e, hli, hjk]
    grind
  have step (a b : I) (hl : A.q (H A.e a b) (A.e i j) = 0)
      (hr : A.q (A.e i j) (H A.e a b) = 0) :
      A.q (bracket (A.e k l) (H A.e a b)) (A.e i j) = 0 ∧
      A.q (A.e i j) (bracket (A.e k l) (H A.e a b)) = 0 := by
    have h1 := A.diff k l (H A.e a b) (A.e i j) hkl (A.th a b) (A.te i j hij)
    have h2 := A.diff k l (A.e i j) (H A.e a b) hkl (A.te i j hij) (A.th a b)
    rw [hl, A.dzero, hz, A.zeroR] at h1
    rw [hr, A.dzero, hz, A.zeroL] at h2
    grind
  by_cases hki : k = i
  · subst k
    by_cases hlj : l = j
    · subst l
      have hd := step i j (A.killOppL i j hij) (A.killOppR i j hij)
      have hb : bracket (A.e i j) (H A.e i j) = -(A.e i j + A.e i j) := by
        rw [bracketH]
        simp [Ne.symm hij]
        grind
      rw [hb, A.negL, A.addL, A.negR, A.addR] at hd
      have ⟨hl,hr⟩ := hd
      constructor <;> apply A.doubleCancel <;> grind
    · have hd := step i j (A.killOppL i j hij) (A.killOppR i j hij)
      have hb : bracket (A.e i l) (H A.e i j) = -(A.e i l) := by
        rw [bracketH]
        simp [hli, hlj, Ne.symm hij]
        grind
      rw [hb, A.negL, A.negR] at hd
      grind
  · by_cases hlj : l = j
    · subst l
      have hd := step i j (A.killOppL i j hij) (A.killOppR i j hij)
      have hb : bracket (A.e k j) (H A.e i j) = -(A.e k j) := by
        rw [bracketH]
        simp [Ne.symm hij, Ne.symm hki, hjk]
        grind
      rw [hb, A.negL, A.negR] at hd
      grind
    · have hd := step l k
          (A.killDisL i j l k hij (Ne.symm hkl) (Ne.symm hli) (Ne.symm hki) (Ne.symm hlj) hjk)
          (A.killDisR i j l k hij (Ne.symm hkl) (Ne.symm hli) (Ne.symm hki) (Ne.symm hlj) hjk)
      rw [bracketOppH A l k (Ne.symm hkl), A.addL, A.addR] at hd
      have ⟨hl,hr⟩ := hd
      constructor <;> apply A.doubleCancel <;> grind

/-- Opposite and chain tensor classes are symmetric. -/
theorem oppositeSymmetry (i j : I) (hij : i ≠ j) :
    A.q (A.e j i) (A.e i j) = A.q (A.e i j) (A.e j i) := by
  have ⟨h1,h2⟩ := opposite A i j hij
  apply A.doubleCancel
  exact h1.symm.trans h2

theorem pathSymmetry (i k j : I) (hik : i ≠ k) (hij : i ≠ j) (hkj : k ≠ j) :
    A.q (A.e i k) (A.e k j) = A.q (A.e k j) (A.e i k) := by
  have h := congrArg (A.d i j) (oppositeSymmetry A k i (Ne.symm hik))
  have hz : bracket (A.e i j) (A.e i k) = 0 := by
    simp [bracket, A.mul_e, Ne.symm hij, Ne.symm hik]
    grind
  have hb : bracket (A.e i j) (A.e k i) = -(A.e k j) := by
    simp [bracket, A.mul_e, Ne.symm hkj]
    grind
  rw [A.diff i j (A.e i k) (A.e k i) hij (A.te i k hik) (A.te k i (Ne.symm hik)),
      A.diff i j (A.e k i) (A.e i k) hij (A.te k i (Ne.symm hik)) (A.te i k hik),
      hz, hb, A.zeroL, A.zeroR, A.negL, A.negR] at h
  grind

/-- All possible index patterns of off-diagonal pairs are covered,
including repeated units and the modular characteristic case. -/
theorem offdiagSymmetry (i j k l : I) (hij : i ≠ j) (hkl : k ≠ l) :
    A.q (A.e i j) (A.e k l) = A.q (A.e k l) (A.e i j) := by
  by_cases hjk : j = k
  · subst k
    by_cases hli : l = i
    · subst l; exact (oppositeSymmetry A i j hij).symm
    · exact pathSymmetry A i j l hij (Ne.symm hli) hkl
  · by_cases hli : l = i
    · subst l
      exact (pathSymmetry A k i j hkl (Ne.symm hjk) hij).symm
    · have ⟨h1,h2⟩ := zeroProducts A i j k l hij hkl hli hjk
      exact h2.trans h1.symm

/-- The off-diagonal path class does not depend on its intermediate index. -/
theorem pathIndependent (i j k l : I) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hil : i ≠ l) (hjl : j ≠ l) :
    A.q (A.e i k) (A.e k j) = A.q (A.e i l) (A.e l j) := by
  by_cases hkl : k = l
  · subst l; rfl
  have h : H A.e j k = H A.e j l + H A.e l k := by simp [H]; grind
  have hz := A.killDisL i j l k hij (Ne.symm hkl) hil hik hjl hjk
  have h1 := (pathRelation A i k j hik hij (Ne.symm hjk)).1
  have h2 := (pathRelation A i l j hil hij (Ne.symm hjl)).1
  rw [h, A.addL, hz] at h1
  grind

theorem subL (x y z : R) : A.q (x-y) z = A.q x z - A.q y z := by
  simp [AddCommGroup.sub_eq_add_neg, A.addL, A.negL]

theorem subR (x y z : R) : A.q x (y-z) = A.q x y - A.q x z := by
  simp [AddCommGroup.sub_eq_add_neg, A.addR, A.negR]

/-- Every diagonal-difference/off-diagonal pair is symmetric. -/
theorem diagOffSymmetry (a b i j : I) (hij : i ≠ j) :
    A.q (H A.e a b) (A.e i j) = A.q (A.e i j) (H A.e a b) := by
  have hrefl (x : I) : H A.e x x = 0 := by simp [H]; grind
  have hrev (x y : I) : H A.e x y = -(H A.e y x) := by simp [H]; grind
  have hab (x y z : I) : H A.e x z = H A.e x y + H A.e y z := by simp [H]; grind
  have hz (x : I) (hix : i ≠ x) (hjx : j ≠ x) :
      A.q (H A.e j x) (A.e i j) = A.q (A.e i j) (H A.e j x) := by
    have ⟨hl,hr⟩ := pathRelation A i x j hix hij (Ne.symm hjx)
    exact hl.trans ((pathSymmetry A i x j hix hij (Ne.symm hjx)).trans hr.symm)
  have hz' (x : I) (hix : i ≠ x) (hjx : j ≠ x) :
      A.q (H A.e i x) (A.e i j) = A.q (A.e i j) (H A.e i x) := by
    rw [hab i j x, A.addL, A.addR, A.killOppL i j hij, A.killOppR i j hij, hz x hix hjx]
  by_cases hab' : a = b
  · subst b; rw [hrefl, A.zeroL, A.zeroR]
  · by_cases hai : a = i
    · subst a
      by_cases hbj : b = j
      · subst b; rw [A.killOppL i j hij, A.killOppR i j hij]
      · exact hz' b hab' (Ne.symm hbj)
    · by_cases haj : a = j
      · subst a
        by_cases hbi : b = i
        · subst b; rw [hrev j i, A.negL, A.negR, A.killOppL i j hij, A.killOppR i j hij]
        · exact hz b (Ne.symm hbi) hab'
      · by_cases hbi : b = i
        · subst b; rw [hrev a i, A.negL, A.negR, hz' a (Ne.symm hai) (Ne.symm haj)]
        · by_cases hbj : b = j
          · subst b; rw [hrev a j, A.negL, A.negR, hz a (Ne.symm hai) (Ne.symm haj)]
          · rw [A.killDisL i j a b hij hab' (Ne.symm hai) (Ne.symm hbi) (Ne.symm haj) (Ne.symm hbj),
                A.killDisR i j a b hij hab' (Ne.symm hai) (Ne.symm hbi) (Ne.symm haj) (Ne.symm hbj)]

/-- The diagonal commutator is an integer multiple of an off-diagonal
unit, so it is symmetric against the opposite unit. -/
theorem bracketOffSymmetry (i j a b : I) (hij : i ≠ j) :
    A.q (bracket (A.e j i) (H A.e a b)) (A.e i j) =
      A.q (A.e i j) (bracket (A.e j i) (H A.e a b)) := by
  rw [bracketH, subL, subR, subL, subL, subR, subR]
  have h := oppositeSymmetry A i j hij
  have h1 : A.q (if i = a then A.e j a else 0) (A.e i j) =
      A.q (A.e i j) (if i = a then A.e j a else 0) := by
    by_cases hia : i = a
    · subst a; simpa using h
    · simp [hia, A.zeroL, A.zeroR]
  have h2 : A.q (if i = b then A.e j b else 0) (A.e i j) =
      A.q (A.e i j) (if i = b then A.e j b else 0) := by
    by_cases hib : i = b
    · subst b; simpa using h
    · simp [hib, A.zeroL, A.zeroR]
  have h3 : A.q (if a = j then A.e a i else 0) (A.e i j) =
      A.q (A.e i j) (if a = j then A.e a i else 0) := by
    by_cases haj : a = j
    · subst a; simpa using h
    · simp [haj, A.zeroL, A.zeroR]
  have h4 : A.q (if b = j then A.e b i else 0) (A.e i j) =
      A.q (A.e i j) (if b = j then A.e b i else 0) := by
    by_cases hbj : b = j
    · subst b; simpa using h
    · simp [hbj, A.zeroL, A.zeroR]
  rw [h1,h2,h3,h4]

/-- Symmetry of all trace-zero diagonal-difference pairs follows by
simultaneous differentiation, not by symmetry of the original bilinear form. -/
theorem diagSymmetry (a b i j : I) :
    A.q (H A.e a b) (H A.e i j) = A.q (H A.e i j) (H A.e a b) := by
  by_cases hij : i = j
  · subst j
    have hz : H A.e i i = 0 := by simp [H]; grind
    rw [hz, A.zeroL, A.zeroR]
  · have h := congrArg (A.d j i) (diagOffSymmetry A a b i j hij)
    rw [A.diff j i (H A.e a b) (A.e i j) (Ne.symm hij) (A.th a b) (A.te i j hij),
        A.diff j i (A.e i j) (H A.e a b) (Ne.symm hij) (A.te i j hij) (A.th a b),
        bracketOpp A i j, A.negL, A.negR, bracketOffSymmetry A i j a b hij] at h
    grind

/-- For distinct i,j away from an anchor a, the diagonal Gram entry is
an explicit linear combination of opposite-unit classes. -/
theorem diagonalGram (i j a : I) (hij : i ≠ j) (hia : i ≠ a) (hja : j ≠ a) :
    A.q (H A.e i a) (H A.e j a) =
      A.q (A.e i a) (A.e a i) + A.q (A.e j a) (A.e a j) - A.q (A.e i j) (A.e j i) := by
  have he : H A.e i j = H A.e i a - H A.e j a := by simp [H]; grind
  have h1 := (opposite A i a hia).2
  have h2 := (opposite A j a hja).2
  have h3 := (opposite A i j hij).2
  rw [he, subL, subR, subR, diagSymmetry A j a i a, h1, h2] at h3
  apply A.doubleCancel
  grind

/-- The all-index four-point relation among opposite-unit classes. -/
theorem fourPoint (i j k l : I) (hij : i ≠ j) (hik : i ≠ k) (hil : i ≠ l)
    (hjk : j ≠ k) (hjl : j ≠ l) (hkl : k ≠ l) :
    A.q (A.e i k) (A.e k i) + A.q (A.e j l) (A.e l j) =
      A.q (A.e i l) (A.e l i) + A.q (A.e j k) (A.e k j) := by
  have he : H A.e i j = H A.e i l - H A.e j l := by simp [H]; grind
  have h := disjointDiagonal A i j k l hij hkl hik hil hjk hjl
  rw [he, subR, diagSymmetry A k l i l, diagSymmetry A k l j l,
      diagonalGram A i k l hik hil hkl, diagonalGram A j k l hjk hjl hkl] at h
  grind

/-- The factor on the full matrix-unit basis exists by linear extension
once opposite classes admit their pair-sum decomposition and path classes
are independent. Here we explicitly check the remaining comparison on
generator pairs against the actual Jordan product. -/
structure Factor (A : QuotientData I R V) where
  f : R → V
  add : ∀ x y, f (x+y) = f x + f y
  neg : ∀ x, f (-x) = -(f x)
  zero : f 0 = 0
  pair : ∀ i j, i ≠ j → A.q (A.e i j) (A.e j i) = f (A.e i i) + f (A.e j j)
  path : ∀ i k j, i ≠ k → i ≠ j → k ≠ j → A.q (A.e i k) (A.e k j) = f (A.e i j)

variable (F : Factor A)

def J (x y : R) : R := x*y + y*x

theorem factorOffdiag (i j k l : I) (hij : i ≠ j) (hkl : k ≠ l) :
    A.q (A.e i j) (A.e k l) = F.f (J (A.e i j) (A.e k l)) := by
  by_cases hjk : j = k
  · subst k
    by_cases hli : l = i
    · subst l
      rw [J, A.mul_e, A.mul_e, ite_eq_left rfl, ite_eq_left rfl, F.add]
      exact F.pair i j hij
    · rw [J, A.mul_e, A.mul_e, ite_eq_left rfl, ite_eq_right hli, F.add, F.zero]
      have h := F.path i j l hij (Ne.symm hli) hkl
      grind
  · by_cases hli : l = i
    · subst l
      rw [J, A.mul_e, A.mul_e, ite_eq_right hjk, ite_eq_left rfl, F.add, F.zero,
          offdiagSymmetry A i j k i hij hkl]
      have h := F.path k i j hkl (Ne.symm hjk) hij
      grind
    · rw [J, A.mul_e, A.mul_e, ite_eq_right hjk, ite_eq_right hli, F.add, F.zero]
      have h := (zeroProducts A i j k l hij hkl hli hjk).2
      grind

theorem Jdiag (a b i j : I) : J (H A.e a b) (A.e i j) =
    ((if a = i then A.e a j else 0) - (if b = i then A.e b j else 0)) +
    ((if j = a then A.e i a else 0) - (if j = b then A.e i b else 0)) := by
  simp [J, H, AddCommGroup.sub_eq_add_neg, Semiring.left_distrib,
    Semiring.right_distrib, Ring.neg_mul, Ring.mul_neg, A.mul_e]

theorem factorDiagOff (a b i j : I) (hij : i ≠ j) :
    A.q (H A.e a b) (A.e i j) = F.f (J (H A.e a b) (A.e i j)) := by
  have hrefl (x : I) : H A.e x x = 0 := by simp [H]; grind
  have hrev (x y : I) : H A.e x y = -(H A.e y x) := by simp [H]; grind
  have hchain (x y z : I) : H A.e x z = H A.e x y + H A.e y z := by simp [H]; grind
  have jneg (x y : R) : J (-x) y = -(J x y) := by simp [J, Ring.neg_mul, Ring.mul_neg]; grind
  have jadd (x y z : R) : J (x+y) z = J x z + J y z := by
    simp [J, Semiring.left_distrib, Semiring.right_distrib]; grind
  have hz : A.q (H A.e i j) (A.e i j) = F.f (J (H A.e i j) (A.e i j)) := by
    rw [A.killOppL i j hij, Jdiag]
    simp [Ne.symm hij, AddCommGroup.sub_eq_add_neg]
    simp only [F.add, F.neg, F.zero]
    grind
  have hp (x : I) (hix : i ≠ x) (hjx : j ≠ x) :
      A.q (H A.e j x) (A.e i j) = F.f (J (H A.e j x) (A.e i j)) := by
    rw [(pathRelation A i x j hix hij (Ne.symm hjx)).1, F.path i x j hix hij (Ne.symm hjx), Jdiag]
    simp [Ne.symm hij, Ne.symm hix, hjx, AddCommGroup.sub_eq_add_neg]
    simp only [F.add, F.neg, F.zero]
    grind
  have hp' (x : I) (hix : i ≠ x) (hjx : j ≠ x) :
      A.q (H A.e i x) (A.e i j) = F.f (J (H A.e i x) (A.e i j)) := by
    rw [hchain i j x, A.addL, jadd, F.add, hz, hp x hix hjx]
  have reverse (x y : I) (h : A.q (H A.e y x) (A.e i j) = F.f (J (H A.e y x) (A.e i j))) :
      A.q (H A.e x y) (A.e i j) = F.f (J (H A.e x y) (A.e i j)) := by
    rw [hrev x y, A.negL, jneg, F.neg, h]
  by_cases hab : a = b
  · subst b; rw [hrefl, A.zeroL]; simp [J, Semiring.zero_mul, Semiring.mul_zero, F.add, F.zero]; grind
  · by_cases hai : a = i
    · subst a
      by_cases hbj : b = j
      · subst b; exact hz
      · exact hp' b hab (Ne.symm hbj)
    · by_cases haj : a = j
      · subst a
        by_cases hbi : b = i
        · subst b; exact reverse j i hz
        · exact hp b (Ne.symm hbi) hab
      · by_cases hbi : b = i
        · subst b; exact reverse a i (hp' a (Ne.symm hai) (Ne.symm haj))
        · by_cases hbj : b = j
          · subst b; exact reverse a j (hp a (Ne.symm hai) (Ne.symm haj))
          · rw [A.killDisL i j a b hij hab (Ne.symm hai) (Ne.symm hbi) (Ne.symm haj) (Ne.symm hbj), Jdiag]
            simp [hai,hbi,Ne.symm haj,Ne.symm hbj,AddCommGroup.sub_eq_add_neg]
            simp only [F.add, F.neg, F.zero]
            grind

theorem factorAnchoredDiag (i j a : I) (hia : i ≠ a) (hja : j ≠ a) :
    A.q (H A.e i a) (H A.e j a) = F.f (J (H A.e i a) (H A.e j a)) := by
  have hj : J (H A.e i a) (H A.e j a) =
      ((if i = j then A.e i j else 0) + A.e a a) +
      ((if j = i then A.e j i else 0) + A.e a a) := by
    simp [J,H,AddCommGroup.sub_eq_add_neg,Semiring.left_distrib,Semiring.right_distrib,
      Ring.neg_mul,Ring.mul_neg,A.mul_e, hia,hja,Ne.symm hia,Ne.symm hja]
    grind
  rw [hj]
  by_cases hij : i = j
  · subst j
    rw [ite_eq_left rfl,F.add,F.add,(opposite A i a hia).2,F.pair i a hia]
  · rw [ite_eq_right hij,ite_eq_right (Ne.symm hij),diagonalGram A i j a hij hia hja,
      F.pair i a hia,F.pair j a hja,F.pair i j hij,F.add,F.add,F.zero]
    grind

/-- This covers the complete trace-zero spanning family relative to any
anchor. Extension from generators by field-bilinearity is analytic. -/
def Generator (a : I) (x : R) : Prop :=
    (∃ i j, i ≠ j ∧ x = A.e i j) ∨ (∃ i, i ≠ a ∧ x = H A.e i a)

theorem factorOnGenerators (a : I) (x y : R) (hx : Generator A a x) (hy : Generator A a y) :
    A.q x y = F.f (J x y) := by
  rcases hx with ⟨i,j,hij,rfl⟩ | ⟨i,hia,rfl⟩ <;>
    rcases hy with ⟨k,l,hkl,rfl⟩ | ⟨k,hka,rfl⟩
  · exact factorOffdiag A F i j k l hij hkl
  · rw [← diagOffSymmetry A k a i j hij, factorDiagOff A F k a i j hij]
    have he : J (H A.e k a) (A.e i j) = J (A.e i j) (H A.e k a) := by simp [J]; grind
    rw [he]
  · exact factorDiagOff A F i a k l hkl
  · exact factorAnchoredDiag A F i k a hia hka

#print axioms bracketH
#print axioms bracketOpp
#print axioms bracketOppH
#print axioms opposite
#print axioms disjointDiagonal
#print axioms pathRelation
#print axioms zeroProducts
#print axioms oppositeSymmetry
#print axioms pathSymmetry
#print axioms offdiagSymmetry
#print axioms pathIndependent
#print axioms subL
#print axioms subR
#print axioms diagOffSymmetry
#print axioms bracketOffSymmetry
#print axioms diagSymmetry
#print axioms diagonalGram
#print axioms fourPoint
#print axioms factorOffdiag
#print axioms Jdiag
#print axioms factorDiagOff
#print axioms factorAnchoredDiag
#print axioms factorOnGenerators

end DivisionMatrix6
