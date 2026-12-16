import Std

namespace ZL59
abbrev Matrix (m n : Nat) := Fin m → Fin n → Bool

def C2 (O : Matrix m n) (i p : Fin m) (j q : Fin n) : Prop :=
  i ≠ p → j ≠ q → ¬ (O i q = true ∧ O p j = true)

def C3 (O : Matrix m n) (i p : Fin m) (j q : Fin n) : Prop :=
  ∀ k l, k ≠ i → k ≠ p → l ≠ j → l ≠ q →
  ¬ (O k l = true ∧ O k j = true ∧ O k q = true ∧
      O i l = true ∧ O p l = true)

def SameSupport (O : Matrix m n) (i p : Fin m) : Prop :=
  ∀ l, O i l = O p l

def Triple (O : Matrix m n) (k : Fin m) (j q l : Fin n) : Prop :=
  O k j = true ∧ O k q = true ∧ O k l = true

def AtMostOne (O : Matrix m n) (j q l : Fin n) : Prop :=
  ∀ k k', Triple O k j q l → Triple O k' j q l → k = k'

def NoneTriple (O : Matrix m n) (j q l : Fin n) : Prop :=
  ∀ k, ¬ Triple O k j q l

/-- The three exact profile cases, expressed using actual row supports and
actual zero/one/many triple occurrence predicates. This is a label rule,
not an assumption that equal labels necessarily mean the same row. -/
def PortRule (O : Matrix m n) (i p : Fin m) (j q : Fin n) : Prop :=
  (j = q ∧ ¬ SameSupport O i p ∧
    ∀ l, O i l = true → O p l = true → l = j) ∨
  (j ≠ q ∧ SameSupport O i p ∧
    (∃ l, l ≠ j ∧ l ≠ q ∧ O i l = true) ∧
    ∀ l, l ≠ j → l ≠ q → O i l = true → AtMostOne O j q l) ∨
  (j ≠ q ∧ ¬ SameSupport O i p ∧
    ¬ (O i q = true ∧ O p j = true) ∧
    ∀ l, l ≠ j → l ≠ q → O i l = true → O p l = true →
      ((Triple O i j q l ∨ Triple O p j q l) → AtMostOne O j q l) ∧
      (¬ (Triple O i j q l ∨ Triple O p j q l) → NoneTriple O j q l))

private theorem triple_endpoints (O : Matrix m n) (i p k : Fin m)
    (j q l : Fin n) (h : C3 O i p j q) (hlj : l ≠ j) (hlq : l ≠ q)
    (hi : O i l = true) (hp : O p l = true) (hk : Triple O k j q l) :
    k = i ∨ k = p := by
  by_cases a : k = i
  · exact Or.inl a
  by_cases b : k = p
  · exact Or.inr b
  exact False.elim (h k l a b hlj hlq ⟨hk.2.2,hk.1,hk.2.1,hi,hp⟩)

/-- Exact, bidirectional graph-to-profile correspondence for a candidate
pair, under the saturated maximum-base hypotheses and literal simplicity.
All three kinds of 2-edge are allowed. The global matching constraint
(no repeated cells) is separate; it is enforced by endpoint capacities. -/
theorem exact_port_iff (B O : Matrix m n) (i p : Fin m) (j q : Fin n)
    (hBO : ∀ r c, B r c = true → O r c = true)
    (hrow : ∀ r, ∃ c, B r c = true)
    (hsat : ∀ c d, c ≠ d → ∃ r, B r c = true ∧ B r d = true)
    (hneq : i ≠ p ∨ j ≠ q)
    (hij : O i j = true) (hpq : O p q = true)
    (hbij : B i j = false) (hbpq : B p q = false) :
    (C2 O i p j q ∧ C3 O i p j q) ↔ PortRule O i p j q := by
  classical
  constructor
  · rintro ⟨h2,h3⟩
    by_cases hjq : j = q
    · subst q
      have noCommon : ∀ l, O i l = true → O p l = true → l = j := by
        intro l hil hpl
        by_cases hlj : l = j
        · exact hlj
        obtain ⟨k,hkj,hkl⟩ := hsat j l (Ne.symm hlj)
        have hki : k ≠ i := by intro e; subst k; simp [hbij] at hkj
        have hkp : k ≠ p := by intro e; subst k; simp [hbpq] at hkj
        exact False.elim (h3 k l hki hkp hlj hlj
          ⟨hBO k l hkl,hBO k j hkj,hBO k j hkj,hil,hpl⟩)
      refine Or.inl ⟨rfl,?_,noCommon⟩
      intro eqs
      obtain ⟨l,hl⟩ := hrow i
      have hil := hBO i l hl
      have hpl := (eqs l).symm.trans hil
      have e := noCommon l hil hpl
      subst l
      simp [hbij] at hl
    · by_cases heq : SameSupport O i p
      · have hip : i = p := by
          by_cases h : i = p
          · exact h
          exact False.elim (h2 h hjq ⟨(heq q).trans hpq,(heq j).symm.trans hij⟩)
        subst p
        refine Or.inr (Or.inl ⟨hjq,heq,?_,?_⟩)
        · obtain ⟨l,hl⟩ := hrow i
          refine ⟨l,?_,?_,hBO i l hl⟩
          · intro e; subst l; simp [hbij] at hl
          · intro e; subst l; simp [hbpq] at hl
        · intro l hlj hlq hil k k' hk hk'
          have a := triple_endpoints O i i k j q l h3 hlj hlq hil hil hk
          have b := triple_endpoints O i i k' j q l h3 hlj hlq hil hil hk'
          exact (a.elim id id).trans (b.elim id id).symm
      · have hip : i ≠ p := by intro e; subst p; exact heq (fun _ => rfl)
        refine Or.inr (Or.inr ⟨hjq,heq,h2 hip hjq,?_⟩)
        intro l hlj hlq hil hpl
        constructor
        · intro _ k k' hk hk'
          obtain a | a := triple_endpoints O i p k j q l h3 hlj hlq hil hpl hk
          · obtain b | b := triple_endpoints O i p k' j q l h3 hlj hlq hil hpl hk'
            · exact a.trans b.symm
            · subst k; subst k'; exact False.elim (h2 hip hjq ⟨hk.2.1,hk'.1⟩)
          · obtain b | b := triple_endpoints O i p k' j q l h3 hlj hlq hil hpl hk'
            · subst k; subst k'; exact False.elim (h2 hip hjq ⟨hk'.2.1,hk.1⟩)
            · exact a.trans b.symm
        · intro hn k hk
          obtain e | e := triple_endpoints O i p k j q l h3 hlj hlq hil hpl hk
          · subst k; exact hn (Or.inl hk)
          · subst k; exact hn (Or.inr hk)
  · intro h
    rcases h with hv | hh | hd
    · obtain ⟨e,_,hcom⟩ := hv
      constructor
      · intro _ hne; exact False.elim (hne e)
      · intro k l _ _ hlj _ hc
        exact hlj (hcom l hc.2.2.2.1 hc.2.2.2.2)
    · obtain ⟨hjq,heq,⟨l,hlj,hlq,hil⟩,hu⟩ := hh
      have hiq := (heq q).trans hpq
      have hpj := (heq j).symm.trans hij
      have hpl := (heq l).symm.trans hil
      have e := hu l hlj hlq hil i p ⟨hij,hiq,hil⟩ ⟨hpj,hpq,hpl⟩
      subst p
      constructor
      · intro hne; exact False.elim (hne rfl)
      · intro k l hki _ hlj hlq hc
        exact hki (hu l hlj hlq hc.2.2.2.1 k i
          ⟨hc.2.1,hc.2.2.1,hc.1⟩ ⟨hij,hiq,hc.2.2.2.1⟩)
    · obtain ⟨hjq,heq,hcross,hprofiles⟩ := hd
      constructor
      · intro _ _; exact hcross
      · intro k l hki hkp hlj hlq hc
        have hk : Triple O k j q l := ⟨hc.2.1,hc.2.2.1,hc.1⟩
        obtain ⟨hu,hn⟩ := hprofiles l hlj hlq hc.2.2.2.1 hc.2.2.2.2
        by_cases he : Triple O i j q l ∨ Triple O p j q l
        · rcases he with hi | hp
          · exact hki (hu (Or.inl hi) k i hk hi)
          · exact hkp (hu (Or.inr hp) k p hk hp)
        · exact hn he k hk

/-- Width-five construction arithmetic, including the small odd seed
change. These are precisely the available singleton counts and all
endpoint-count equalities in the manuscript. -/
theorem five_counts (m : Nat) (hm : 24 ≤ m) :
    let k := (m+2)/8; let r := (m+2)%8; let d := r%2
    let a : Int := if k = 3 ∧ d = 1 then 0 else 1
    let K : Int := k; let D : Int := d
    let b : Int := 3*K-1+((r+1)/2 : Nat)
    let c : Int := 3*K-1+(r/2 : Nat)
    let sa := K-2-a-D; let sb := K-3+D
    let ea := 3*K-2-a+D; let eb := 3*K-3-D
    let x := a-1+(r/2 : Nat); let y := ((r+1)/2 : Nat)
    0 ≤ sa ∧ 0 ≤ sb ∧ 0 ≤ b-2 ∧ 0 ≤ c-3+a ∧
    0 ≤ x ∧ 0 ≤ y ∧ 2*K+b+c = m ∧
    b-2-ea=x ∧ c-2-eb=y ∧ c-1+a-x=3*K-1 ∧ b-y=3*K-1 := by
  dsimp
  split <;> omega

/-- The arithmetic obstruction at the last exceptional orders is enough
for every positive period, not just the period shown by the tail. -/
theorem minimal_five (F : Nat → Nat)
    (h : ∀ m, 24 ≤ m → F m = m-5+(m+2)/8) (hex : F 23 ≤ 20) :
    (∀ m, 24 ≤ m → 8*(F (m+8) : Int)-9*(m+8 : Nat) = 8*(F m : Int)-9*(m : Int)) ∧
    (∀ p t, 0 < p → (∀ m, t ≤ m → 8*(F (m+p) : Int)-9*(m+p : Nat) = 8*(F m : Int)-9*(m : Int)) → 8 ∣ p ∧ 24 ≤ t) := by
  constructor
  · intro m hm
    rw [h m hm,h (m+8) (by omega)]
    omega
  · intro p t hp hper
    have e := hper t (by omega)
    have hmod : p%8=0 := by omega
    refine ⟨Nat.dvd_of_mod_eq_zero hmod,?_⟩
    by_cases ht : 24 ≤ t
    · exact ht
    · have e' := hper 23 (by omega)
      rw [h (23+p) (by omega)] at e'
      omega

theorem minimal_six (F : Nat → Nat)
    (h : ∀ m, 20 ≤ m → F m = (3*m-15)/2) (hex : F 19 ≤ 20) :
    (∀ m, 20 ≤ m → 2*(F (m+2) : Int)-3*(m+2 : Nat) = 2*(F m : Int)-3*(m : Int)) ∧
    (∀ p t, 0 < p → (∀ m, t ≤ m → 2*(F (m+p) : Int)-3*(m+p : Nat) = 2*(F m : Int)-3*(m : Int)) → 2 ∣ p ∧ 20 ≤ t) := by
  constructor
  · intro m hm
    rw [h m hm,h (m+2) (by omega)]
    omega
  · intro p t hp hper
    have e := hper t (by omega)
    have hmod : p%2=0 := by omega
    refine ⟨Nat.dvd_of_mod_eq_zero hmod,?_⟩
    by_cases ht : 20 ≤ t
    · exact ht
    · have e' := hper 19 (by omega)
      rw [h (19+p) (by omega)] at e'
      omega

#print axioms exact_port_iff
#print axioms five_counts
#print axioms minimal_five
#print axioms minimal_six
end ZL59
