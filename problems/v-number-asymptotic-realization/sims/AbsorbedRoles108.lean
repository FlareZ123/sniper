import Lean

/-! Finite combinatorial cores of the all-cubic absorbed-label reductions.
The simplicial homology and monomial-ideal bridges are proved in the manuscript. -/
namespace AbsorbedRoles108

private theorem uniqueThird (a b x y : Fin 3) (hab : a ≠ b)
    (hxa : x ≠ a) (hxb : x ≠ b) (hya : y ≠ a) (hyb : y ≠ b) : x = y := by
  omega

private theorem noFour (a b c d : Fin 3) (hab : a ≠ b)
    (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c)
    (hbd : b ≠ d) (hcd : c ≠ d) : False := by
  omega

/-- A family of nonempty disjoint two-role subsets of a three-point core.
Pairwise same-role intersection and absence of reciprocal role swaps force
one core point with a fixed role in every member, with no bound on the family. -/
theorem uniformRole {ι : Type} (B C : ι → Fin 3 → Prop)
    (hne : Nonempty ι)
    (hb : ∀ i, ∃ a, B i a) (hc : ∀ i, ∃ a, C i a)
    (hd : ∀ i a, B i a → C i a → False)
    (hcompat : ∀ i j, (∃ a, B i a ∧ B j a) ∨ (∃ a, C i a ∧ C j a))
    (hswap : ∀ i j a b, B i a → C j a → C i b → B j b → False) :
    (∃ a, ∀ i, B i a) ∨ (∃ a, ∀ i, C i a) := by
  classical
  by_cases hB : ∃ a, ∀ i, B i a
  · exact Or.inl hB
  by_cases hC : ∃ a, ∀ i, C i a
  · exact Or.inr hC
  exfalso
  have hnB (a : Fin 3) : ∃ i, ¬ B i a := by
    apply Classical.byContradiction
    intro h
    apply hB
    refine ⟨a, ?_⟩
    intro i
    apply Classical.byContradiction
    intro hi
    exact h ⟨i, hi⟩
  have hnC (a : Fin 3) : ∃ i, ¬ C i a := by
    apply Classical.byContradiction
    intro h
    apply hC
    refine ⟨a, ?_⟩
    intro i
    apply Classical.byContradiction
    intro hi
    exact h ⟨i, hi⟩
  by_cases hs : ∃ i a b, B i a ∧ C i b ∧
      (∀ x, B i x → x = a) ∧ (∀ x, C i x → x = b)
  · obtain ⟨i, a, b, hia, hib, hsa, hsb⟩ := hs
    have hab : a ≠ b := by
      intro h; subst b; exact hd i a hia hib
    obtain ⟨q, hqa⟩ := hnB a
    obtain ⟨r, hrb⟩ := hnC b
    have hqb : C q b := by
      rcases hcompat i q with ⟨x, hix, hqx⟩ | ⟨x, hix, hqx⟩
      · rw [hsa x hix] at hqx; exact False.elim (hqa hqx)
      · rwa [hsb x hix] at hqx
    have hra : B r a := by
      rcases hcompat i r with ⟨x, hix, hrx⟩ | ⟨x, hix, hrx⟩
      · rwa [hsa x hix] at hrx
      · rw [hsb x hix] at hrx; exact False.elim (hrb hrx)
    obtain ⟨x, hqx⟩ := hb q
    obtain ⟨y, hry⟩ := hc r
    have hxa : x ≠ a := by intro e; subst x; exact hqa hqx
    have hxb : x ≠ b := by intro e; subst x; exact hd q b hqx hqb
    have hya : y ≠ a := by intro e; subst y; exact hd r a hra hry
    have hyb : y ≠ b := by intro e; subst y; exact hrb hry
    rcases hcompat q r with ⟨z, hqz, hrz⟩ | ⟨z, hqz, hrz⟩
    · have hza : z ≠ a := by intro e; subst z; exact hqa hqz
      have hzb : z ≠ b := by intro e; subst z; exact hd q b hqz hqb
      have e : z = y := uniqueThird a b z y hab hza hzb hya hyb
      subst z; exact hd r y hrz hry
    · have hza : z ≠ a := by intro e; subst z; exact hd r a hra hrz
      have hzb : z ≠ b := by intro e; subst z; exact hrb hrz
      have e : z = x := uniqueThird a b z x hab hza hzb hxa hxb
      subst z; exact hd q x hqx hqz
  · have hcover (i : ι) (t : Fin 3) : B i t ∨ C i t := by
      by_cases hbt : B i t
      · exact Or.inl hbt
      by_cases hct : C i t
      · exact Or.inr hct
      exfalso
      obtain ⟨a, ha⟩ := hb i
      obtain ⟨b, hb'⟩ := hc i
      have hab : a ≠ b := by intro e; subst b; exact hd i a ha hb'
      have hat : a ≠ t := by intro e; subst a; exact hbt ha
      have hbt' : b ≠ t := by intro e; subst b; exact hct hb'
      apply hs
      refine ⟨i, a, b, ha, hb', ?_, ?_⟩
      · intro x hx
        have hxb : x ≠ b := by intro e; subst x; exact hd i b hx hb'
        have hxt : x ≠ t := by intro e; subst x; exact hbt hx
        exact uniqueThird b t x a hbt' hxb hxt hab hat
      · intro x hx
        have hxa : x ≠ a := by intro e; subst x; exact hd i a ha hx
        have hxt : x ≠ t := by intro e; subst x; exact hct hx
        exact uniqueThird a t x b hat hxa hxt (Ne.symm hab) hbt'
    obtain ⟨i⟩ := hne
    obtain ⟨a, hia⟩ := hb i
    obtain ⟨b, hib⟩ := hc i
    have hab : a ≠ b := by intro e; subst b; exact hd i a hia hib
    obtain ⟨q, hqa⟩ := hnB a
    have hqca : C q a := (hcover q a).resolve_left hqa
    have hsub (x : Fin 3) (hx : B q x) : B i x := by
      rcases hcover i x with h | h
      · exact h
      · exact False.elim (hswap i q a x hia hqca h hx)
    obtain ⟨c, hqc⟩ := hb q
    have hca : c ≠ a := by intro e; subst c; exact hqa hqc
    have hcb : c ≠ b := by intro e; subst c; exact hd i b (hsub b hqc) hib
    obtain ⟨r, hrc⟩ := hnB c
    have hrcc : C r c := (hcover r c).resolve_left hrc
    obtain ⟨d, hrd⟩ := hb r
    have hqd : B q d := by
      rcases hcover q d with h | h
      · exact h
      · exact False.elim (hswap q r c d hqc hrcc h hrd)
    have hda : d ≠ a := by intro e; subst d; exact hqa hqd
    have hdb : d ≠ b := by intro e; subst d; exact hd i b (hsub b hqd) hib
    have e : d = c := uniqueThird a b d c hab hda hdb hca hcb
    subst d; exact hrc hrd

/-- Exact two-by-three pigeonhole core of the mixed cross-neighbor obstruction.
C is present in every cell; A cannot coexist with B in a cell. -/
theorem twoByThree (A B : Fin 2 → Fin 3 → Prop)
    (hdisj : ∀ i j, A i j → B i j → False)
    (hcol : ∀ j, B 0 j ∨ B 1 j)
    (hrow : ∀ i, ∃ j k, j ≠ k ∧ A i j ∧ A i k) : False := by
  have hcross (j : Fin 3) : A 0 j → A 1 j → False := by
    intro ha hb
    rcases hcol j with h | h
    · exact hdisj 0 j ha h
    · exact hdisj 1 j hb h
  obtain ⟨a,b,hab,ha,hb⟩ := hrow 0
  obtain ⟨c,d,hcd,hc,hd⟩ := hrow 1
  have hac : a ≠ c := by intro e; subst c; exact hcross a ha hc
  have had : a ≠ d := by intro e; subst d; exact hcross a ha hd
  have hbc : b ≠ c := by intro e; subst c; exact hcross b hb hc
  have hbd : b ≠ d := by intro e; subst d; exact hcross b hb hd
  exact noFour a b c d hab hac had hbc hbd hcd

/-- The first-step and role-reversal hypotheses are exactly the local
consequences proved in the manuscript for two incident common-colon edges.
The outside triple cannot have both colors. -/
theorem reversalForcesIntersection
    (Bp Cp Bq Cq Br Cr : Fin 3 → Prop) (Bo Co : Prop)
    (hdp : ∀ a, Bp a → Cp a → False)
    (hdq : ∀ a, Bq a → Cq a → False)
    (hrev : ∀ a, Bp a → Cq a → ¬ Br a ∧ ¬ Cr a)
    (hbstep : ∀ a c, a ≠ c → Bp a → Bq c → Bp c ∨ Bq a ∨ Br a ∨ Bo)
    (hcstep : ∀ a b, a ≠ b → Cq a → Cp b → Cq b ∨ Cp a ∨ Cr a ∨ Co)
    (houtside : Bo → Co → False)
    (a b c : Fin 3) (ha : Bp a) (ha' : Cq a) (hb : Cp b) (hc : Bq c) :
    Bp c ∨ Cq b := by
  classical
  by_cases h1 : Bp c
  · exact Or.inl h1
  by_cases h2 : Cq b
  · exact Or.inr h2
  exfalso
  have hac : a ≠ c := by intro e; subst c; exact hdq a hc ha'
  have hab : a ≠ b := by intro e; subst b; exact hdp a ha hb
  have hbr := (hrev a ha ha').1
  have hcr := (hrev a ha ha').2
  have hbo : Bo := by
    rcases hbstep a c hac ha hc with h | h | h | h
    · exact False.elim (h1 h)
    · exact False.elim (hdq a h ha')
    · exact False.elim (hbr h)
    · exact h
  have hco : Co := by
    rcases hcstep a b hab ha' hb with h | h | h | h
    · exact False.elim (h2 h)
    · exact False.elim (hdp a ha h)
    · exact False.elim (hcr h)
    · exact h
  exact houtside hbo hco

/-- In particular, reciprocal role swaps cannot occur. -/
theorem noReciprocalSwap
    (Bp Cp Bq Cq Br Cr : Fin 3 → Prop) (Bo Co : Prop)
    (hdp : ∀ a, Bp a → Cp a → False)
    (hdq : ∀ a, Bq a → Cq a → False)
    (hrev : ∀ a, Bp a → Cq a → ¬ Br a ∧ ¬ Cr a)
    (hbstep : ∀ a c, a ≠ c → Bp a → Bq c → Bp c ∨ Bq a ∨ Br a ∨ Bo)
    (hcstep : ∀ a b, a ≠ b → Cq a → Cp b → Cq b ∨ Cp a ∨ Cr a ∨ Co)
    (houtside : Bo → Co → False)
    (a b : Fin 3) (ha : Bp a) (ha' : Cq a) (hb : Cp b) (hb' : Bq b) : False := by
  rcases reversalForcesIntersection Bp Cp Bq Cq Br Cr Bo Co hdp hdq hrev hbstep hcstep houtside a b b ha ha' hb hb' with h | h
  · exact hdp b h hb
  · exact hdq b hb' h

/-- Four nonempty pairwise disjoint role slots cannot fit a three-point core.
Thus absence of both same-role intersections forces at least one reversal. -/
theorem reversalExists (Bp Cp Bq Cq : Fin 3 → Prop)
    (hb : ∃ a, Bp a) (hc : ∃ a, Cp a) (hb' : ∃ a, Bq a) (hc' : ∃ a, Cq a)
    (hdp : ∀ a, Bp a → Cp a → False)
    (hdq : ∀ a, Bq a → Cq a → False)
    (hdb : ∀ a, Bp a → Bq a → False)
    (hdc : ∀ a, Cp a → Cq a → False) :
    (∃ a, Bp a ∧ Cq a) ∨ (∃ a, Cp a ∧ Bq a) := by
  classical
  obtain ⟨a,ha⟩ := hb
  obtain ⟨b,hb0⟩ := hc
  obtain ⟨c,hc0⟩ := hb'
  obtain ⟨d,hd0⟩ := hc'
  by_cases had : a = d
  · subst d; exact Or.inl ⟨a,ha,hd0⟩
  by_cases hbc : b = c
  · subst c; exact Or.inr ⟨b,hb0,hc0⟩
  exfalso
  have hab : a ≠ b := by intro e; subst b; exact hdp a ha hb0
  have hac : a ≠ c := by intro e; subst c; exact hdb a ha hc0
  have hbd : b ≠ d := by intro e; subst d; exact hdc b hb0 hd0
  have hcd : c ≠ d := by intro e; subst d; exact hdq c hc0 hd0
  exact noFour a b c d hab hac had hbc hbd hcd

#print axioms uniformRole
#print axioms twoByThree
#print axioms reversalForcesIntersection
#print axioms noReciprocalSwap
#print axioms reversalExists
end AbsorbedRoles108
