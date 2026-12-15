import TypedOddCycle9
import RomanPacking73

namespace RomanCoreBridge9
open RomanPacking73
set_option linter.unusedSectionVars false

variable {C W : Type} [DecidableEq C]

abbrev Touch (L R : W → C) (x : C) (w : W) : Prop := L w = x ∨ R w = x
abbrev Near (L R : W → C) (x : C) := {w : W // Touch L R x w}

def other (L R : W → C) (x : C) (w : W) : C := if L w = x then R w else L w

theorem other_ne (L R : W → C) (hne : ∀ w, L w ≠ R w)
    {x : C} {w : W} (h : Touch L R x w) : other L R x w ≠ x := by
  rcases h with h | h
  · simp [other,h, show R w ≠ x from fun e => hne w (h.trans e.symm)]
  · have hh : L w ≠ x := fun e => hne w (e.trans h.symm)
    simp [other,hh]

theorem other_touches (L R : W → C) {x : C} {w : W} : Touch L R (other L R x w) w := by
  unfold other
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

theorem other_unique (L R : W → C) {x y : C} {w : W}
    (hx : Touch L R x w) (hy : Touch L R y w) (hxy : y ≠ x) : other L R x w = y := by
  unfold other
  split <;> rcases hx with hx|hx <;> rcases hy with hy|hy <;> grind

-- The degree assumption concerns distinct other cores, not the number of
-- physical witnesses. Arbitrarily many parallel witnesses are allowed.
def ThreeTypes (L R : W → C) : Prop := ∀ x : C,
  ∃ a b c : Near L R x, other L R x a.val ≠ other L R x b.val ∧
    other L R x a.val ≠ other L R x c.val ∧ other L R x b.val ≠ other L R x c.val

theorem localClustering (L R : W → C) (E : Sum C W → Sum C W → Prop)
    (sym : ∀ v w, E v w → E w v) (claw : TypedOddCycle9.ClawFree E)
    (hne : ∀ w, L w ≠ R w)
    (incidence : ∀ x w, E (.inl x) (.inr w) ↔ Touch L R x w)
    (deg : ThreeTypes L R) (x : C) :
    ∃ B : Near L R x → Prop, ∀ u v, u≠v → (B u ↔ B v) → E (.inr u.val) (.inr v.val) := by
  classical
  obtain ⟨a,b,c,hab,hac,hbc⟩ := deg x
  let w : Near L R x → Sum C W := fun z => .inr z.val
  let t : Near L R x → Sum C W := fun z => .inl (other L R x z.val)
  have inj : ∀ u v, w u=w v → u=v := by
    intro u v h
    apply Subtype.ext
    exact Sum.inr.inj h
  have atCore : ∀ u, E (.inl x) (w u) := fun u => (incidence x u.val).2 u.property
  have atOther : ∀ u, E (w u) (t u) := fun u => sym _ _ ((incidence _ _).2 (other_touches L R))
  have disjoint : ∀ u v, w u≠t v := by intro u v h; cases h
  have exactOther : ∀ u v, E (w u) (t v) → t u=t v := by
    intro u v h
    apply congrArg Sum.inl
    exact other_unique L R u.property ((incidence _ _).1 (sym _ _ h)) (other_ne L R hne v.property)
  have hab' : t a≠t b := fun h => hab (Sum.inl.inj h)
  have hac' : t a≠t c := fun h => hac (Sum.inl.inj h)
  have hbc' : t b≠t c := fun h => hbc (Sum.inl.inj h)
  exact TypedOddCycle9.literalTwoCliques E sym claw (.inl x) w t inj atCore atOther disjoint exactOther a b c hab' hac' hbc'

noncomputable def port (L R : W → C) (B : ∀ x, Near L R x → Prop) (x : C) (w : W) : Bool := by
  classical
  exact if h : Touch L R x w then (if B x ⟨w,h⟩ then true else false) else false

theorem port_same (L R : W → C) (B : ∀ x, Near L R x → Prop)
    (x : C) (u v : Near L R x) (h : port L R B x u.val = port L R B x v.val) : B x u ↔ B x v := by
  classical
  have hu := u.property
  have hv := v.property
  simp only [port, dite_eq_left hu, dite_eq_left hv] at h
  by_cases bu : B x u <;> by_cases bv : B x v <;> simp_all

noncomputable def rootEnds (L R : W → C) (B : ∀ x, Near L R x → Prop) : Sum C W → (C×Bool)×(C×Bool)
  | .inl x => ((x,false),(x,true))
  | .inr w => ((L w,port L R B (L w) w),(R w,port L R B (R w) w))

theorem root_core_inc (L R : W → C) (B : ∀ x, Near L R x → Prop) (x y : C) (b : Bool) :
    Inc (rootEnds L R B) (.inl x) (y,b) ↔ x=y := by
  cases b <;> simp [Inc,rootEnds]

theorem root_witness_inc (L R : W → C) (B : ∀ x, Near L R x → Prop) (w : W) (x : C) (b : Bool) :
    Inc (rootEnds L R B) (.inr w) (x,b) ↔ Touch L R x w ∧ port L R B x w=b := by
  simp only [Inc,rootEnds,Prod.mk.injEq]
  constructor
  · rintro (⟨h,hb⟩|⟨h,hb⟩)
    · subst x; exact ⟨Or.inl rfl,hb⟩
    · subst x; exact ⟨Or.inr rfl,hb⟩
  · rintro ⟨h,hb⟩
    rcases h with h|h <;> subst x <;> simp_all

theorem root_loopless (L R : W → C) (B : ∀ x, Near L R x → Prop) (hne : ∀ w, L w ≠ R w) :
    ∀ e, (rootEnds L R B e).1 ≠ (rootEnds L R B e).2 := by
  rintro (x|w)
  · simp [rootEnds]
  · simp [rootEnds,hne w]

theorem rootFaithful (L R : W → C) (B : ∀ x, Near L R x → Prop) (E : Sum C W → Sum C W → Prop)
    (sym : ∀ v w, E v w → E w v)
    (incidence : ∀ x w, E (.inl x) (.inr w) ↔ Touch L R x w)
    (clique : ∀ x (u v : Near L R x), u≠v → (B x u ↔ B x v) → E (.inr u.val) (.inr v.val)) :
    ∀ e f, f≠e → Shares (rootEnds L R B) e f → E e f := by
  rintro (x|u) (y|v) hne ⟨⟨z,b⟩,he,hf⟩
  · have hx := (root_core_inc L R B x z b).1 he
    have hy := (root_core_inc L R B y z b).1 hf
    exact False.elim (hne (congrArg Sum.inl (hy.trans hx.symm)))
  · have hx := (root_core_inc L R B x z b).1 he
    have hv := (root_witness_inc L R B v z b).1 hf
    subst z
    exact (incidence _ _).2 hv.1
  · have hu := (root_witness_inc L R B u z b).1 he
    have hy := (root_core_inc L R B y z b).1 hf
    subst z
    exact sym _ _ ((incidence _ _).2 hu.1)
  · obtain ⟨hu,bu⟩ := (root_witness_inc L R B u z b).1 he
    obtain ⟨hv,bv⟩ := (root_witness_inc L R B v z b).1 hf
    exact clique z ⟨u,hu⟩ ⟨v,hv⟩ (fun e => hne (congrArg Sum.inr (congrArg Subtype.val e).symm))
      (port_same L R B z ⟨u,hu⟩ ⟨v,hv⟩ (bu.trans bv.symm))

theorem rootNoPair (L R : W → C) (B : ∀ x, Near L R x → Prop) (hne : ∀ w, L w ≠ R w)
    (deg : ThreeTypes L R) : NoPairComponent (rootEnds L R B) := by
  rintro (x|w)
  · obtain ⟨a,_,_,_,_,_⟩ := deg x
    let y := other L R x a.val
    let b := port L R B x a.val
    let c := port L R B y a.val
    refine ⟨.inr a.val,(x,b),(y,c),?_,?_,?_,?_⟩
    · exact (root_core_inc L R B x x b).2 rfl
    · exact (root_witness_inc L R B a.val x b).2 ⟨a.property,rfl⟩
    · exact (root_witness_inc L R B a.val y c).2 ⟨other_touches L R,rfl⟩
    · exact fun h => other_ne L R hne a.property ((root_core_inc L R B x y c).1 h).symm
  · let x := L w
    let b := port L R B x w
    refine ⟨.inl x,(x,b),(x,!b),?_,?_,?_,?_⟩
    · exact (root_witness_inc L R B w x b).2 ⟨Or.inl rfl,rfl⟩
    · exact (root_core_inc L R B x x b).2 rfl
    · exact (root_core_inc L R B x x (!b)).2 rfl
    · intro h
      have hh := (root_witness_inc L R B w x (!b)).1 h
      have he : b= !b := hh.2
      cases hb : b <;> simp [hb] at he

def ports (cs : List C) : List (C×Bool) := cs.map (fun x => (x,false)) ++ cs.map (fun x => (x,true))

theorem nodup_map_inj' {A B : Type} (f : A → B) (hf : ∀ a b, f a=f b → a=b) (xs : List A) (hn : xs.Nodup) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.nodup_cons] at hn
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih hn.2⟩
    intro h
    obtain ⟨b,hb,hfba⟩ := List.mem_map.1 h
    exact hn.1 ((hf b a hfba) ▸ hb)

theorem portsNodup (cs : List C) (hn : cs.Nodup) : (ports cs).Nodup := by
  apply List.nodup_append.2
  refine ⟨nodup_map_inj' _ (fun a b e => congrArg Prod.fst e) cs hn,
    nodup_map_inj' _ (fun a b e => congrArg Prod.fst e) cs hn, ?_⟩
  intro a ha b hb e
  obtain ⟨x,_,hx⟩ := List.mem_map.1 ha
  obtain ⟨y,_,hy⟩ := List.mem_map.1 hb
  have hh : (x,false)=(y,true) := hx.trans (e.trans hy.symm)
  cases hh

theorem portsComplete (cs : List C) (hc : ∀ x : C, x∈cs) : ∀ x : C×Bool, x∈ports cs := by
  rintro ⟨x,b⟩
  cases b
  · exact List.mem_append.2 (Or.inl (List.mem_map.2 ⟨x,hc x,rfl⟩))
  · exact List.mem_append.2 (Or.inr (List.mem_map.2 ⟨x,hc x,rfl⟩))

-- Full residual minimum-degree-three stage: genuine local claw-free
-- adjacency, exact pair incidence and finite core, not assumed root graph.
theorem residualTotalDomination (L R : W → C) (E : Sum C W → Sum C W → Prop)
    (sym : ∀ v w, E v w → E w v) (claw : TypedOddCycle9.ClawFree E)
    (hne : ∀ w, L w ≠ R w)
    (incidence : ∀ x w, E (.inl x) (.inr w) ↔ Touch L R x w)
    (deg : ThreeTypes L R) (cs : List C) (hn : cs.Nodup) (hc : ∀ x : C, x∈cs) :
    ∃ S : List (Sum C W), 3*S.length ≤ 4*cs.length ∧ ∀ e, ∃ f∈S, E e f := by
  classical
  let B : ∀ x, Near L R x → Prop := fun x => Classical.choose (localClustering L R E sym claw hne incidence deg x)
  have cl : ∀ x (u v : Near L R x), u≠v → (B x u ↔ B x v) → E (.inr u.val) (.inr v.val) :=
    fun x => Classical.choose_spec (localClustering L R E sym claw hne incidence deg x)
  obtain ⟨S,hs,hd⟩ := transferTotalDomination (rootEnds L R B) (ports cs) E (portsNodup cs hn)
    (fun e => ⟨portsComplete cs hc _,portsComplete cs hc _⟩) (root_loopless L R B hne)
    (rootNoPair L R B hne deg) (rootFaithful L R B E sym incidence cl)
  refine ⟨S,?_,hd⟩
  simp [ports] at hs
  omega

end RomanCoreBridge9
#print axioms RomanCoreBridge9.localClustering
#print axioms RomanCoreBridge9.port_same
#print axioms RomanCoreBridge9.rootFaithful
#print axioms RomanCoreBridge9.rootNoPair
#print axioms RomanCoreBridge9.residualTotalDomination
