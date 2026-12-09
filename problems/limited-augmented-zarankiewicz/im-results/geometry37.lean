import Std
namespace ZL37

abbrev Cell (m n : Nat) := Fin m × Fin n
abbrev Matrix (m n : Nat) := Fin m → Fin n → Bool

def C2 (O : Matrix m n) (x y : Cell m n) : Prop :=
  x.1 ≠ y.1 → x.2 ≠ y.2 → ¬(O x.1 y.2 = true ∧ O y.1 x.2 = true)

def C3 (O : Matrix m n) (x y : Cell m n) : Prop :=
  ∀ k l, k ≠ x.1 → k ≠ y.1 → l ≠ x.2 → l ≠ y.2 →
    ¬(O k l = true ∧ O k x.2 = true ∧ O k y.2 = true ∧
      O x.1 l = true ∧ O y.1 l = true)

def Allowed (O : Matrix m n) (x y : Cell m n) : Prop :=
  x ≠ y ∧ O x.1 x.2 = true ∧ O y.1 y.2 = true ∧ C2 O x y ∧ C3 O x y

def BaseSubset (B O : Matrix m n) : Prop := ∀ i j, B i j = true → O i j = true

def Saturated (B : Matrix m n) : Prop :=
  ∀ j l, j ≠ l → ∃ k, B k j = true ∧ B k l = true

/-- The literal C3 rule includes same-column (vertical) pairs: a covered
base column pair gives a third-row witness, since the endpoints are holes. -/
theorem vertical_covered_pair (B O : Matrix m n) (i p : Fin m) (j l : Fin n)
    (hb : BaseSubset B O) (hi : B i j = false) (hp : B p j = false)
    (hl : l ≠ j) (hcov : ∃ k, B k j = true ∧ B k l = true)
    (ha : C3 O (i,j) (p,j)) : ¬(O i l = true ∧ O p l = true) := by
  rintro ⟨hil,hpl⟩
  obtain ⟨k,hkj,hkl⟩ := hcov
  have hki : k ≠ i := by intro h; subst k; simp [hi] at hkj
  have hkp : k ≠ p := by intro h; subst k; simp [hp] at hkj
  exact ha k l hki hkp hl hl ⟨hb k l hkl,hb k j hkj,hb k j hkj,hil,hpl⟩

theorem vertical_saturated (B O : Matrix m n) (i p : Fin m) (j l : Fin n)
    (hb : BaseSubset B O) (hs : Saturated B)
    (hi : B i j = false) (hp : B p j = false)
    (ha : C3 O (i,j) (p,j)) (hil : O i l = true) (hpl : O p l = true) : l = j := by
  by_cases hn : l = j
  · exact hn
  · exact False.elim (vertical_covered_pair B O i p j l hb hi hp hn (hs j l (Ne.symm hn)) ha ⟨hil,hpl⟩)

/-- If two endpoint rows have identical occupied support, distinct-column
endpoints must lie in the same row. This is C2, not a heuristic. -/
theorem identical_support_horizontal (O : Matrix m n) (i p : Fin m) (j q : Fin n)
    (hS : ∀ l, O i l = O p l) (hjq : j ≠ q)
    (hi : O i j = true) (hp : O p q = true) (h : C2 O (i,j) (p,q)) : i = p := by
  by_cases hn : i = p
  · exact hn
  · exact False.elim (h hn hjq ⟨(hS q).trans hp,(hS j).symm.trans hi⟩)

/-- Any triple witness for C3 is necessarily an endpoint row. -/
theorem triple_witness_endpoint (O : Matrix m n) (i p k : Fin m) (j q l : Fin n)
    (hlj : l ≠ j) (hlq : l ≠ q) (hil : O i l = true) (hpl : O p l = true)
    (hkj : O k j = true) (hkq : O k q = true) (hkl : O k l = true)
    (h : C3 O (i,j) (p,q)) : k = i ∨ k = p := by
  by_cases hki : k = i
  · exact Or.inl hki
  by_cases hkp : k = p
  · exact Or.inr hkp
  exact False.elim (h k l hki hkp hlj hlq ⟨hkl,hkj,hkq,hil,hpl⟩)

/-- With distinct endpoint rows and columns, at most one row can contain
all three columns when the third column is common to the endpoint rows.
If neither endpoint row contains the triple, its count is zero. -/
theorem triple_witness_unique (O : Matrix m n) (i p k k' : Fin m) (j q l : Fin n)
    (hip : i ≠ p) (hjq : j ≠ q) (hlj : l ≠ j) (hlq : l ≠ q)
    (hil : O i l = true) (hpl : O p l = true)
    (hk : O k j = true ∧ O k q = true ∧ O k l = true)
    (hk' : O k' j = true ∧ O k' q = true ∧ O k' l = true)
    (h2 : C2 O (i,j) (p,q)) (h3 : C3 O (i,j) (p,q)) : k = k' := by
  obtain hki | hkp := triple_witness_endpoint O i p k j q l hlj hlq hil hpl hk.1 hk.2.1 hk.2.2 h3
  · obtain hk'i | hk'p := triple_witness_endpoint O i p k' j q l hlj hlq hil hpl hk'.1 hk'.2.1 hk'.2.2 h3
    · exact hki.trans hk'i.symm
    · subst k; subst k'; exact False.elim (h2 hip hjq ⟨hk.2.1,hk'.1⟩)
  · obtain hk'i | hk'p := triple_witness_endpoint O i p k' j q l hlj hlq hil hpl hk'.1 hk'.2.1 hk'.2.2 h3
    · subst k; subst k'; exact False.elim (h2 hip hjq ⟨hk'.2.1,hk.1⟩)
    · exact hkp.trans hk'p.symm

theorem horizontal_triple_unique (O : Matrix m n) (i k : Fin m) (j q l : Fin n)
    (hlj : l ≠ j) (hlq : l ≠ q) (hil : O i l = true)
    (hk : O k j = true ∧ O k q = true ∧ O k l = true)
    (h : C3 O (i,j) (i,q)) : k = i := by
  exact (triple_witness_endpoint O i i k j q l hlj hlq hil hil hk.1 hk.2.1 hk.2.2 h).elim id id

/-- All occupied rows omit one of three column blocks. The selected pair
uses the exclusive block of each of its two row types. This proves both
literal C2 and C3 for the width-six construction, including any omissions
of non-base cells and arbitrary row multiplicities. -/
theorem three_block_pair (O : Matrix m n) (block : Fin n → Fin 3) (missing : Fin m → Fin 3)
    (hO : ∀ i j, O i j = true → block j ≠ missing i)
    (i p : Fin m) (j q : Fin n) (hip : missing i ≠ missing p)
    (hj : block j = missing p) (hq : block q = missing i) : C2 O (i,j) (p,q) ∧ C3 O (i,j) (p,q) := by
  constructor
  · intro _ _ hh
    exact hO i q hh.1 hq
  · intro k l _ _ _ _ hh
    have hl_i := hO i l hh.2.2.2.1
    have hl_p := hO p l hh.2.2.2.2
    have hk_l := hO k l hh.1
    have hk_j := hO k j hh.2.1
    have hk_q := hO k q hh.2.2.1
    rw [hj] at hk_j
    rw [hq] at hk_q
    have a : (missing i).val ≠ (missing p).val := by intro h; exact hip (Fin.ext h)
    have b : (block l).val ≠ (missing i).val := by intro h; exact hl_i (Fin.ext h)
    have c : (block l).val ≠ (missing p).val := by intro h; exact hl_p (Fin.ext h)
    have d : (block l).val ≠ (missing k).val := by intro h; exact hk_l (Fin.ext h)
    have e : (missing p).val ≠ (missing k).val := by intro h; exact hk_j (Fin.ext h)
    have f : (missing i).val ≠ (missing k).val := by intro h; exact hk_q (Fin.ext h)
    have ai := (missing i).isLt
    have ap := (missing p).isLt
    have ak := (missing k).isLt
    have al := (block l).isLt
    omega

/-- One endpoint may be in the common block if it is the only column in
that block. This is the exceptional V-U pairing direction at width five. -/
theorem common_singleton_pair (O : Matrix m n) (block : Fin n → Fin 3) (missing : Fin m → Fin 3)
    (hO : ∀ i j, O i j = true → block j ≠ missing i)
    (i p : Fin m) (j q : Fin n) (hip : missing i ≠ missing p)
    (hj : block j ≠ missing i) (hj' : block j ≠ missing p)
    (hq : block q = missing i) (hs : ∀ l, block l = block j → l = j) : C2 O (i,j) (p,q) ∧ C3 O (i,j) (p,q) := by
  constructor
  · intro _ _ hh
    exact hO i q hh.1 hq
  · intro k l _ _ hlj _ hh
    have hl_i := hO i l hh.2.2.2.1
    have hl_p := hO p l hh.2.2.2.2
    have heq : block l = block j := by
      apply Fin.ext
      have a : (missing i).val ≠ (missing p).val := by intro h; exact hip (Fin.ext h)
      have b : (block l).val ≠ (missing i).val := by intro h; exact hl_i (Fin.ext h)
      have c : (block l).val ≠ (missing p).val := by intro h; exact hl_p (Fin.ext h)
      have d : (block j).val ≠ (missing i).val := by intro h; exact hj (Fin.ext h)
      have e : (block j).val ≠ (missing p).val := by intro h; exact hj' (Fin.ext h)
      have ai := (missing i).isLt
      have ap := (missing p).isLt
      have aj := (block j).isLt
      have al := (block l).isLt
      omega
    exact hlj (hs l heq)

#print axioms vertical_covered_pair
#print axioms vertical_saturated
#print axioms identical_support_horizontal
#print axioms triple_witness_endpoint
#print axioms triple_witness_unique
#print axioms horizontal_triple_unique
#print axioms three_block_pair
#print axioms common_singleton_pair
end ZL37
