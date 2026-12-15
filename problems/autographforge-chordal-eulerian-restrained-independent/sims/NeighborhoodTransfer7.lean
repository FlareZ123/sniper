import Std

namespace NeighborhoodTransfer7

variable {V : Type} (adj : V → V → Prop)

def Indep (S : V → Prop) : Prop := ∀ x y, S x → S y → ¬ adj x y
def Dom (S : V → Prop) : Prop := ∀ v, ¬ S v → ∃ w, S w ∧ adj v w
def OutsideN (v : V) (S : V → Prop) : V → Prop := fun w => adj v w ∧ ¬ S w

theorem extend_list (sym : ∀ x y, adj x y → adj y x) (irr : ∀ x, ¬ adj x x)
    (xs : List V) (S : V → Prop) (hS : Indep adj S) :
    ∃ T : V → Prop, Indep adj T ∧ (∀ x, S x → T x) ∧
      ∀ x ∈ xs, T x ∨ ∃ w, T w ∧ adj x w := by
  classical
  induction xs generalizing S with
  | nil => exact ⟨S,hS,fun _ h => h, by simp⟩
  | cons a xs ih =>
    by_cases h : S a ∨ ∃ w, S w ∧ adj a w
    · obtain ⟨T,ht,inc,hd⟩ := ih S hS
      refine ⟨T,ht,inc,?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with e | hx
      · subst x
        rcases h with ha | ⟨w,hw,haw⟩
        · exact Or.inl (inc a ha)
        · exact Or.inr ⟨w,inc w hw,haw⟩
      · exact hd x hx
    · let S' : V → Prop := fun x => S x ∨ x = a
      have hs' : Indep adj S' := by
        intro x y hx hy ha
        rcases hx with hx | hx <;> rcases hy with hy | hy
        · exact hS x y hx hy ha
        · subst y; exact h (Or.inr ⟨x,hx,sym x a ha⟩)
        · subst x; exact h (Or.inr ⟨y,hy,ha⟩)
        · subst x; subst y; exact irr a ha
      obtain ⟨T,ht,inc,hd⟩ := ih S' hs'
      refine ⟨T,ht,fun x hx => inc x (Or.inl hx),?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with e | hx
      · subst x; exact Or.inl (inc a (Or.inr rfl))
      · exact hd x hx

theorem extend_max (sym : ∀ x y, adj x y → adj y x) (irr : ∀ x, ¬ adj x x)
    (xs : List V) (cover : ∀ x, x ∈ xs) (S : V → Prop) (hS : Indep adj S) :
    ∃ T : V → Prop, Indep adj T ∧ Dom adj T ∧ (∀ x, S x → T x) := by
  obtain ⟨T,ht,inc,hd⟩ := extend_list adj sym irr xs S hS
  refine ⟨T,ht,?_,inc⟩
  intro x hx
  rcases hd x (cover x) with h | h
  · exact False.elim (hx h)
  · exact h

-- A monotone property of the residual open neighborhood, not of its cardinality alone.
def MonotoneLocal (P : V → (V → Prop) → Prop) : Prop :=
  ∀ v A B, (∀ w, A w → B w) → P v A → P v B

def Global (P : V → (V → Prop) → Prop) : Prop :=
  ∀ S, Indep adj S → Dom adj S → ∀ v, ¬ S v → P v (OutsideN adj v S)

def Local (P : V → (V → Prop) → Prop) : Prop :=
  ∀ v T, Indep adj T → (∃ w, T w) → (∀ w, T w → adj v w) → P v (OutsideN adj v T)

-- All maximal independent sets can be replaced by local nonempty independent
-- deletions, for every inclusion-monotone property of a residual neighborhood.
theorem local_global (sym : ∀ x y, adj x y → adj y x) (irr : ∀ x, ¬ adj x x)
    (xs : List V) (cover : ∀ x, x ∈ xs) (P : V → (V → Prop) → Prop)
    (mono : MonotoneLocal P) : Global adj P ↔ Local adj P := by
  constructor
  · intro hg v T ht hne hsub
    obtain ⟨S,hs,hd,inc⟩ := extend_max adj sym irr xs cover T ht
    obtain ⟨w,hw⟩ := hne
    have hv : ¬ S v := fun hv => hs v w hv (inc w hw) (hsub w hw)
    apply mono v (OutsideN adj v S) (OutsideN adj v T)
    · intro x hx
      exact ⟨hx.1,fun h => hx.2 (inc x h)⟩
    · exact hg S hs hd v hv
  · intro hl S hs hd v hv
    let T : V → Prop := fun w => adj v w ∧ S w
    have ht : Indep adj T := by intro x y hx hy; exact hs x y hx.2 hy.2
    obtain ⟨w,hw,ha⟩ := hd v hv
    have hp := hl v T ht ⟨w,ha,hw⟩ (fun _ hx => hx.1)
    apply mono v (OutsideN adj v T) (OutsideN adj v S)
    · intro x hx
      exact ⟨hx.1,fun h => hx.2 ⟨hx.1,h⟩⟩
    · exact hp

-- Cardinality-at-least k is expressed by an injective Fin k indexing of witnesses.
def AtLeast (k : Nat) (A : V → Prop) : Prop :=
  ∃ f : Fin k → V, (∀ i, A (f i)) ∧ (∀ i j, f i = f j → i = j)

theorem cardinal_mono (k : Nat) : MonotoneLocal (fun (_ : V) A => AtLeast k A) := by
  intro v A B inc h
  obtain ⟨f,hf,inj⟩ := h
  exact ⟨f,fun i => inc (f i) (hf i),inj⟩

theorem k_restrained_iff (sym : ∀ x y, adj x y → adj y x) (irr : ∀ x, ¬ adj x x)
    (xs : List V) (cover : ∀ x, x ∈ xs) (k : Nat) :
    (∀ S, Indep adj S → Dom adj S → ∀ v, ¬ S v → AtLeast k (OutsideN adj v S)) ↔
    (∀ v T, Indep adj T → (∃ w, T w) → (∀ w, T w → adj v w) →
       AtLeast k (OutsideN adj v T)) :=
  local_global adj sym irr xs cover (fun _ A => AtLeast k A) (cardinal_mono k)

-- A maximum possible set of stranded outside vertices is an exact simultaneous
-- local obstruction.  A set U can all be stranded by one maximal independent
-- set iff U has no isolates in G, is independent, and its open neighborhood is independent.
def OpenN (U : V → Prop) : V → Prop := fun w => ∃ u, U u ∧ adj u w

def Stranded (S : V → Prop) (v : V) : Prop := ¬ S v ∧ ∀ w, adj v w → S w

theorem stranded_characterization (sym : ∀ x y, adj x y → adj y x)
    (irr : ∀ x, ¬ adj x x) (xs : List V) (cover : ∀ x, x ∈ xs)
    (U : V → Prop) :
    (∃ S, Indep adj S ∧ Dom adj S ∧ ∀ u, U u → Stranded adj S u) ↔
    Indep adj U ∧ Indep adj (OpenN adj U) ∧ (∀ u, U u → ∃ w, adj u w) := by
  constructor
  · rintro ⟨S,hs,hd,hstr⟩
    refine ⟨?_,?_,?_⟩
    · intro u v hu hv huv
      exact (hstr v hv).1 ((hstr u hu).2 v huv)
    · intro x y hx hy hxy
      obtain ⟨u,hu,hux⟩ := hx
      obtain ⟨v,hv,hvy⟩ := hy
      exact hs x y ((hstr u hu).2 x hux) ((hstr v hv).2 y hvy) hxy
    · intro u hu
      obtain ⟨w,_,huw⟩ := hd u (hstr u hu).1
      exact ⟨w,huw⟩
  · rintro ⟨hu,hn,hne⟩
    obtain ⟨S,hs,hd,inc⟩ := extend_max adj sym irr xs cover (OpenN adj U) hn
    refine ⟨S,hs,hd,?_⟩
    intro u huu
    obtain ⟨w,huw⟩ := hne u huu
    have hsw : S w := inc w ⟨u,huu,huw⟩
    exact ⟨fun hsu => hs u w hsu hsw huw, fun z huz => inc z ⟨u,huu,huz⟩⟩

-- Adding exactly the stranded vertices repairs every dominating set; for any
-- outside vertex with an outside neighbor, that neighbor cannot be stranded.
def Repair (S : V → Prop) : V → Prop := fun v => S v ∨ Stranded adj S v

def Restrained (S : V → Prop) : Prop := Dom adj S ∧ ∀ v, ¬ S v → ∃ w, ¬ S w ∧ adj v w

theorem repair_restrained (sym : ∀ x y, adj x y → adj y x)
    (S : V → Prop) (hd : Dom adj S) : Restrained adj (Repair adj S) := by
  classical
  refine ⟨?_,?_⟩
  · intro v hv
    have hvs : ¬ S v := fun h => hv (Or.inl h)
    obtain ⟨w,hw,hvw⟩ := hd v hvs
    exact ⟨w,Or.inl hw,hvw⟩
  · intro v hv
    have hvs : ¬ S v := fun h => hv (Or.inl h)
    have he : ∃ w, adj v w ∧ ¬ S w := by
      by_cases hn : ∃ w, adj v w ∧ ¬ S w
      · exact hn
      · exfalso
        apply hv
        refine Or.inr ⟨hvs,?_⟩
        intro w hw
        by_cases h : S w
        · exact h
        · exact False.elim (hn ⟨w,hw,h⟩)
    obtain ⟨w,hvw,hws⟩ := he
    refine ⟨w,?_,hvw⟩
    intro hw
    rcases hw with hw | hw
    · exact hws hw
    · exact hvs (hw.2 v (sym v w hvw))

-- A length-three walk u-x-y-v obstructs simultaneous stranding.
-- The endpoint set can consist only of nonisolated vertices with no closed
-- three-walk, and distinct endpoints must have no connecting three-walk.
def Walk3 (u v : V) : Prop := ∃ x y, adj u x ∧ adj x y ∧ adj y v

theorem stranded_walk3_iff (sym : ∀ x y, adj x y → adj y x)
    (irr : ∀ x, ¬ adj x x) (xs : List V) (cover : ∀ x, x ∈ xs)
    (U : V → Prop) :
    (∃ S, Indep adj S ∧ Dom adj S ∧ ∀ u, U u → Stranded adj S u) ↔
    (∀ u, U u → ∃ w, adj u w) ∧ (∀ u v, U u → U v → ¬ Walk3 adj u v) := by
  rw [stranded_characterization adj sym irr xs cover U]
  constructor
  · rintro ⟨_,hn,hne⟩
    refine ⟨hne,?_⟩
    intro u v hu hv hw
    obtain ⟨x,y,hux,hxy,hyv⟩ := hw
    exact hn x y ⟨u,hu,hux⟩ ⟨v,hv,sym y v hyv⟩ hxy
  · rintro ⟨hne,hno⟩
    refine ⟨?_,?_,hne⟩
    · intro u v hu hv huv
      exact hno u v hu hv ⟨v,u,huv,sym u v huv,huv⟩
    · intro x y hx hy hxy
      obtain ⟨u,hu,hux⟩ := hx
      obtain ⟨v,hv,hvy⟩ := hy
      exact hno u v hu hv ⟨x,y,hux,hxy,sym v y hvy⟩

-- Repair is inclusion-least among restrained supersets, not merely one repair.
theorem repair_least (S R : V → Prop) (hR : Restrained adj R)
    (inc : ∀ v, S v → R v) : ∀ v, Repair adj S v → R v := by
  classical
  intro v hv
  rcases hv with h | hs
  · exact inc v h
  · by_cases hr : R v
    · exact hr
    · obtain ⟨w,hw,hvw⟩ := hR.2 v hr
      exact False.elim (hw (inc w (hs.2 w hvw)))

#print axioms local_global
#print axioms k_restrained_iff
#print axioms stranded_characterization
#print axioms repair_restrained
#print axioms stranded_walk3_iff
#print axioms repair_least

end NeighborhoodTransfer7
