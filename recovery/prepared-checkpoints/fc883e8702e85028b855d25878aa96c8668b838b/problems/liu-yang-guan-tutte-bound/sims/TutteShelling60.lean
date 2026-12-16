import Std

/-! A finite-order basis-exchange interface for partially NBC shellings.
Actual sets are predicates on ordered labels Nat. The two fundamental-circuit
exchange properties are exposed assumptions; this checks the shelling interval
and external activity preservation from those properties, not the matroid axioms
or Cohen--Macaulay consequences themselves. -/
namespace TutteShelling60
abbrev Face := Nat → Prop

def Sub (A B : Face) : Prop := ∀ x, A x → B x

def Earlier (A B : Face) : Prop := ∃ e, A e ∧ ¬ B e ∧ ∀ x, x < e → (A x ↔ B x)

def Exchange (B : Face) (e b : Nat) : Face := fun x => x = e ∨ (B x ∧ x ≠ b)

structure OrderedBases where
  basis : Face → Prop
  indep : Face → Prop
  circ : Face → Prop
  -- A member of the fundamental circuit other than the external element.
  fundamental : Face → Nat → Nat → Prop
  exchange : ∀ B e b, basis B → ¬ B e → fundamental B e b →
    B b ∧ basis (Exchange B e b)
  -- Every competing lexicographically earlier extension has a fundamental
  -- circuit exchange at the first differing element, outside that extension.
  competing : ∀ B B' e, basis B → basis B' → B' e → ¬ B e →
    (∀ x, x < e → (B' x ↔ B x)) →
    ∃ b, B b ∧ ¬ B' b ∧ e < b ∧ fundamental B e b
  -- Fundamental-circuit identity for external activity on an independent
  -- face contained in a basis. Existence of a circuit with minimum e is
  -- equivalent to e externally active in the basis and its support contained
  -- in the face. This is the unique fundamental-circuit property, not the
  -- lexicographic extension/interval conclusion.
  fundamentalSpec : ∀ B I e, basis B → Sub I B →
    ((¬ I e ∧ ∃ C : Face, circ C ∧ C e ∧
      (∀ x, C x → e ≤ x) ∧ (∀ x, C x → x = e ∨ I x)) ↔
    (¬ B e ∧ (∀ b, fundamental B e b → e < b) ∧
      (∃ C : Face, circ C ∧ C e ∧ ∀ x, C x → x = e ∨ B x) ∧
      ∀ b, fundamental B e b → I b))
  downward : ∀ I B, basis B → Sub I B → indep I
  extMonotone : ∀ I J e, indep I → indep J → Sub I J →
    (¬ I e ∧ ∃ C : Face, circ C ∧ C e ∧
      (∀ x, C x → e ≤ x) ∧ (∀ x, C x → x = e ∨ I x)) →
    (¬ J e ∧ ∃ C : Face, circ C ∧ C e ∧
      (∀ x, C x → e ≤ x) ∧ (∀ x, C x → x = e ∨ J x))
  greedyExists : ∀ I, indep I → ∃ B, basis B ∧ Sub I B ∧
    ∀ B', basis B' → Sub I B' → ¬ Earlier B' B

variable (M : OrderedBases)

def Passive (B : Face) : Face := fun b => B b ∧ ∃ e, ¬ B e ∧ e < b ∧ M.fundamental B e b

def Ext (I : Face) (e : Nat) : Prop := ¬ I e ∧ ∃ C : Face, M.circ C ∧ C e ∧
  (∀ x, C x → e ≤ x) ∧ (∀ x, C x → x = e ∨ I x)

def Greedy (I B : Face) : Prop := M.basis B ∧ Sub I B ∧
  ∀ B', M.basis B' → Sub I B' → ¬ Earlier B' B

def Good (S I : Face) : Prop := M.indep I ∧ ∀ e, S e → ¬ Ext M I e

theorem exchange_earlier {B : Face} {e b : Nat} (he : ¬ B e) (heb : e < b) :
    Earlier (Exchange B e b) B := by
  refine ⟨e, Or.inl rfl, he, ?_⟩
  intro x hx
  unfold Exchange
  constructor
  · intro h
    rcases h with h | h
    · omega
    · exact h.1
  · intro hxB
    exact Or.inr ⟨hxB, by omega⟩

theorem greedy_iff_interval {I B : Face} (hB : M.basis B) (hIB : Sub I B) :
    Greedy M I B ↔ Sub (Passive M B) I := by
  classical
  constructor
  · intro hg b hb
    by_cases hbI : I b
    · exact hbI
    · exfalso
      
      rcases hb.2 with ⟨e, he, heb, hf⟩
      have hexc := M.exchange B e b hB he hf
      have hsub : Sub I (Exchange B e b) := by
        intro x hx
        exact Or.inr ⟨hIB x hx, by intro heq; subst x; exact hbI hx⟩
      exact hg.2.2 _ hexc.2 hsub (exchange_earlier he heb)
  · intro hp
    refine ⟨hB, hIB, ?_⟩
    intro B' hB' hIB' hlt
    rcases hlt with ⟨e, he', he, hfirst⟩
    rcases M.competing B B' e hB hB' he' he hfirst with ⟨b, hb, hbn, heb, hf⟩
    exact hbn (hIB' b (hp b ⟨hb, e, he, heb, hf⟩))

theorem ext_greedy_eq {I B : Face} (hg : Greedy M I B) (e : Nat) :
    Ext M I e ↔ Ext M B e := by
  have hB := hg.1
  have hIB := hg.2.1
  have hp := (greedy_iff_interval M hB hIB).mp hg
  have hsI := M.fundamentalSpec B I e hB hIB
  have hsB := M.fundamentalSpec B B e hB (fun _ hx => hx)
  unfold Ext
  rw [hsI, hsB]
  constructor
  · rintro ⟨he, hmin, hC, hsub⟩
    exact ⟨he, hmin, hC, fun b hb => (M.exchange B e b hB he hb).1⟩
  · rintro ⟨he, hmin, hC, hsub⟩
    exact ⟨he, hmin, hC, fun b hb => hp b ⟨hsub b hb, e, he, hmin b hb, hb⟩⟩

theorem greedy_preserves_good {S I B : Face} (hg : Greedy M I B) :
    Good M S I ↔ Good M S B := by
  unfold Good
  have hi := M.downward I B hg.1 hg.2.1
  have hb := M.downward B B hg.1 (fun _ hx => hx)
  constructor
  · intro h
    exact ⟨hb, fun e he hex => h.2 e he ((ext_greedy_eq M hg e).mpr hex)⟩
  · intro h
    exact ⟨hi, fun e he hex => h.2 e he ((ext_greedy_eq M hg e).mp hex)⟩

theorem good_face_downward {S I B : Face} (hB : M.basis B) (hIB : Sub I B)
    (hgood : Good M S B) : Good M S I := by
  have hi := M.downward I B hB hIB
  exact ⟨hi, fun e he hx => hgood.2 e he (M.extMonotone I B e hi hgood.1 hIB hx)⟩

theorem good_has_selected_extension {S I : Face} (hi : Good M S I) :
    ∃ B, Greedy M I B ∧ Good M S B := by
  obtain ⟨B,hB,hIB,hmin⟩ := M.greedyExists I hi.1
  exact ⟨B, ⟨hB,hIB,hmin⟩, (greedy_preserves_good M ⟨hB,hIB,hmin⟩).mp hi⟩

-- Among the selected bases, the faces not seen earlier have exactly the
-- original internally-passive restriction set, not a modified statistic.
theorem selected_shelling_interval {S I B : Face} (hB : M.basis B)
    (hIB : Sub I B) (hgood : Good M S B) :
    (∀ B', M.basis B' → Good M S B' → Sub I B' → ¬ Earlier B' B) ↔
    Sub (Passive M B) I := by
  classical
  constructor
  · intro hnew
    have hi := good_face_downward M hB hIB hgood
    obtain ⟨B', hg', hgood'⟩ := good_has_selected_extension M hi
    apply Classical.byContradiction
    intro hn
    -- Since the greedy B' is earlier than B unless equal, the only missing
    -- step is elementary trichotomy of finite sets at first difference.
    have hgB : Greedy M I B := by
      refine ⟨hB, hIB, ?_⟩
      intro C hC hIC hlt
      have hx : ∃ e, (B' e ∧ ¬ B e) ∨ (B e ∧ ¬ B' e) := by
        apply Classical.byContradiction
        intro hn'
        have hEq : B' = B := by
          funext x
          apply propext
          constructor <;> intro hx <;> apply Classical.byContradiction <;> intro hc
          · exact hn' ⟨x, Or.inl ⟨hx,hc⟩⟩
          · exact hn' ⟨x, Or.inr ⟨hx,hc⟩⟩
        exact hg'.2.2 C hC hIC (hEq.symm ▸ hlt)
      let P : Nat → Prop := fun e => (B' e ∧ ¬ B e) ∨ (B e ∧ ¬ B' e)
      obtain ⟨j, hj, hjmin⟩ : ∃ j, P j ∧ ∀ i, i < j → ¬ P i := by
        have aux : ∀ n, P n → ∃ j, P j ∧ ∀ i, i < j → ¬ P i := by
          intro n
          induction n using Nat.strongRecOn with
          | ind n ih =>
            intro hn
            by_cases h : ∃ i, i < n ∧ P i
            · obtain ⟨i,hi,hPi⟩ := h
              exact ih i hi hPi
            · exact ⟨n,hn,fun i hi hPi => h ⟨i,hi,hPi⟩⟩
        obtain ⟨n,hn⟩ := hx
        exact aux n hn
      have heq : ∀ i, i < j → (B' i ↔ B i) := by
        intro i hi
        constructor <;> intro hx <;> apply Classical.byContradiction <;> intro hc
        · exact hjmin i hi (Or.inl ⟨hx,hc⟩)
        · exact hjmin i hi (Or.inr ⟨hx,hc⟩)
      rcases hj with hj | hj
      · exact hnew B' hg'.1 hgood' hg'.2.1 ⟨j,hj.1,hj.2,heq⟩
      · exact hg'.2.2 B hB hIB ⟨j,hj.1,hj.2,fun i hi => (heq i hi).symm⟩
    exact hn ((greedy_iff_interval M hB hIB).mp hgB)
  · intro hp B' hB' _ hIB'
    exact ((greedy_iff_interval M hB hIB).mpr hp).2.2 B' hB' hIB'

#print axioms greedy_iff_interval
#print axioms ext_greedy_eq
#print axioms greedy_preserves_good
#print axioms good_has_selected_extension
#print axioms selected_shelling_interval
end TutteShelling60
