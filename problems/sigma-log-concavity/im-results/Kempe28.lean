import Std

namespace Kempe28

-- A symmetric graph relation, with a bipartition. No finiteness is needed for
-- the switching argument itself. Specialize V to Fin n and C to Fin q.
structure BipGraph (V : Type) where
  adj : V → V → Prop
  symm : ∀ {u v}, adj u v → adj v u
  side : V → Bool
  opposite : ∀ {u v}, adj u v → side u ≠ side v

def Proper {V C : Type} (G : BipGraph V) (f : V → C) : Prop :=
  ∀ {u v}, G.adj u v → f u ≠ f v

def Two {C : Type} (a b x : C) : Prop := x = a ∨ x = b

inductive Reach {V C : Type} (G : BipGraph V) (f : V → C) (a b : C) : V → V → Prop where
  | refl {u} : Two a b (f u) → Reach G f a b u u
  | step {u v w} : Reach G f a b u v → G.adj v w → Two a b (f w) → Reach G f a b u w

theorem reach_left {V C : Type} {G : BipGraph V} {f : V → C} {a b : C} {u v : V}
    (h : Reach G f a b u v) : Two a b (f u) := by
  induction h with
  | refl h => exact h
  | step _ _ _ ih => exact ih

theorem reach_right {V C : Type} {G : BipGraph V} {f : V → C} {a b : C} {u v : V}
    (h : Reach G f a b u v) : Two a b (f v) := by
  cases h with
  | refl h => exact h
  | step _ _ h => exact h

theorem reach_trans {V C : Type} {G : BipGraph V} {f : V → C} {a b : C} {u v w : V}
    (h : Reach G f a b u v) (k : Reach G f a b v w) : Reach G f a b u w := by
  induction k with
  | refl _ => exact h
  | step _ e hw ih => exact Reach.step ih e hw

theorem reach_symm {V C : Type} {G : BipGraph V} {f : V → C} {a b : C} {u v : V}
    (h : Reach G f a b u v) : Reach G f a b v u := by
  induction h with
  | refl hu => exact Reach.refl hu
  | step p e hw ih =>
    exact reach_trans (Reach.step (Reach.refl hw) (G.symm e) (reach_right p)) ih

theorem two_flip {C : Type} {a b x y z : C} (hx : Two a b x) (hy : Two a b y)
    (hz : Two a b z) (hxy : x ≠ y) (hyz : y ≠ z) : x = z := by
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;> rcases hz with rfl|rfl <;> simp_all

theorem opposite_flip (a b c : Bool) (hab : a ≠ b) (hbc : b ≠ c) : a = c := by
  cases a <;> cases b <;> cases c <;> simp_all

-- A bichromatic path determines whether the endpoints agree from the side.
theorem reach_parity {V C : Type} {G : BipGraph V} {f : V → C} {a b : C} {u v : V}
    (hp : Proper G f) (h : Reach G f a b u v) :
    (G.side u = G.side v ↔ f u = f v) := by
  induction h with
  | refl _ => simp
  | @step v w p e hw ih =>
    have he := hp e
    have hs := G.opposite e
    have hu := reach_left p
    have hv := reach_right p
    constructor
    · intro huw
      have huv : G.side u ≠ G.side v := by
        intro hh; exact hs (hh.symm.trans huw)
      have hn : f u ≠ f v := fun hc => huv (ih.mpr hc)
      exact two_flip hu hv hw hn he
    · intro hc
      have hn : f u ≠ f v := by
        intro hh; exact he (hh.symm.trans hc)
      have huv : G.side u ≠ G.side v := fun hs' => hn (ih.mp hs')
      exact opposite_flip _ _ _ huv hs

def flip {C : Type} [DecidableEq C] (a b x : C) : C :=
  if x = a then b else if x = b then a else x

theorem flip_invol {C : Type} [DecidableEq C] (a b x : C) : flip a b (flip a b x) = x := by
  by_cases hab : a = b
  · subst b; by_cases hx : x = a <;> simp [flip,hx]
  · by_cases hx : x = a
    · subst x; simp [flip, Ne.symm hab]
    · by_cases hy : x = b
      · subst x; simp [flip, Ne.symm hab]
      · simp [flip,hx,hy]

theorem flip_inj {C : Type} [DecidableEq C] {a b x y : C} (h : flip a b x = flip a b y) : x = y := by
  have h' := congrArg (flip a b) h
  simpa only [flip_invol] using h'

theorem flip_two {C : Type} [DecidableEq C] (a b x : C) : Two a b (flip a b x) ↔ Two a b x := by
  by_cases hx : x = a
  · subst x; simp [flip, Two]
  · by_cases hy : x = b
    · subst x; simp [flip, Two, hx]
    · simp [flip,Two,hx,hy]

noncomputable def switch {V C : Type} [DecidableEq C] (G : BipGraph V) (f : V → C)
    (a b : C) (root : V) : V → C := by
  classical
  exact fun v => if Reach G f a b root v then flip a b (f v) else f v

theorem switch_on {V C : Type} [DecidableEq C] {G : BipGraph V} {f : V → C} {a b : C} {r v : V}
    (h : Reach G f a b r v) : switch G f a b r v = flip a b (f v) := by
  classical
  simp [switch,h]

theorem switch_off {V C : Type} [DecidableEq C] {G : BipGraph V} {f : V → C} {a b : C} {r v : V}
    (h : ¬ Reach G f a b r v) : switch G f a b r v = f v := by
  classical
  simp [switch,h]

theorem switch_two {V C : Type} [DecidableEq C] (G : BipGraph V) (f : V → C) (a b : C) (r v : V) :
    Two a b (switch G f a b r v) ↔ Two a b (f v) := by
  classical
  by_cases h : Reach G f a b r v
  · rw [switch_on h,flip_two]
  · rw [switch_off h]

theorem reach_map {V C : Type} {G : BipGraph V} {f g : V → C} {a b : C} {u v : V}
    (h : ∀ w, Two a b (f w) ↔ Two a b (g w)) (p : Reach G f a b u v) : Reach G g a b u v := by
  induction p with
  | refl hu => exact Reach.refl ((h _).mp hu)
  | step _ e hw ih => exact Reach.step ih e ((h _).mp hw)

theorem switch_reach {V C : Type} [DecidableEq C] (G : BipGraph V) (f : V → C) (a b : C) (r u v : V) :
    Reach G (switch G f a b r) a b u v ↔ Reach G f a b u v := by
  constructor
  · exact reach_map (fun w => switch_two G f a b r w)
  · exact reach_map (fun w => (switch_two G f a b r w).symm)

theorem switch_proper {V C : Type} [DecidableEq C] {G : BipGraph V} {f : V → C} {a b : C} {r : V}
    (hp : Proper G f) : Proper G (switch G f a b r) := by
  classical
  intro u v e
  by_cases hu : Reach G f a b r u <;> by_cases hv : Reach G f a b r v
  · rw [switch_on hu,switch_on hv]
    exact fun hh => hp e (flip_inj hh)
  · rw [switch_on hu,switch_off hv]
    intro hh
    have ht : Two a b (f v) := by
      rw [← hh]; exact (flip_two a b (f u)).mpr (reach_right hu)
    exact hv (Reach.step hu e ht)
  · rw [switch_off hu,switch_on hv]
    intro hh
    have ht : Two a b (f u) := by
      rw [hh]; exact (flip_two a b (f v)).mpr (reach_right hv)
    exact hu (Reach.step hv (G.symm e) ht)
  · rw [switch_off hu,switch_off hv]
    exact hp e

theorem switch_twice {V C : Type} [DecidableEq C] (G : BipGraph V) (f : V → C) (a b : C) (r : V) :
    switch G (switch G f a b r) a b r = f := by
  classical
  funext v
  by_cases h : Reach G f a b r v
  · rw [switch_on ((switch_reach G f a b r r v).mpr h),switch_on h,flip_invol]
  · rw [switch_off (fun hh => h ((switch_reach G f a b r r v).mp hh)),switch_off h]

-- Fixed colors a,b: the exact opposite-side equal/disconnected-distinct
-- bijection used in the insertion formula. Both directions use the same map.
theorem opposite_switch_forward {V C : Type} [DecidableEq C] {G : BipGraph V} {f : V → C}
    {a b : C} {u v : V} (_hab : a ≠ b) (hs : G.side u ≠ G.side v)
    (hp : Proper G f) (hu : f u = a) (hv : f v = a) :
    Proper G (switch G f a b v) ∧ switch G f a b v u = a ∧
    switch G f a b v v = b ∧ ¬ Reach G (switch G f a b v) a b v u := by
  have hn : ¬ Reach G f a b v u := by
    intro h; exact hs ((reach_parity hp h).mpr (hv.trans hu.symm)).symm
  have hr : Reach G f a b v v := Reach.refl (Or.inl hv)
  refine ⟨switch_proper hp, ?_, ?_, ?_⟩
  · rw [switch_off hn, hu]
  · rw [switch_on hr,hv]; simp [flip]
  · exact fun h => hn ((switch_reach G f a b v v u).mp h)

theorem opposite_switch_backward {V C : Type} [DecidableEq C] {G : BipGraph V} {f : V → C}
    {a b : C} {u v : V} (hab : a ≠ b) (hp : Proper G f)
    (hu : f u = a) (hv : f v = b) (hn : ¬ Reach G f a b v u) :
    Proper G (switch G f a b v) ∧ switch G f a b v u = a ∧ switch G f a b v v = a := by
  refine ⟨switch_proper hp, ?_, ?_⟩
  · rw [switch_off hn, hu]
  · rw [switch_on (Reach.refl (Or.inr hv)),hv]; simp [flip,Ne.symm hab]

-- Same-side distinct colors are automatically disconnected. If a third
-- color c is fixed at a common neighbor (or any fixed vertex), it is untouched.
theorem same_side_switch {V C : Type} [DecidableEq C] {G : BipGraph V} {f : V → C}
    {a b c : C} {u v w : V} (hab : a ≠ b) (hca : c ≠ a) (hcb : c ≠ b)
    (hs : G.side u = G.side v) (hp : Proper G f)
    (hu : f u = a) (hv : f v = b) (hw : f w = c) :
    Proper G (switch G f a b v) ∧ switch G f a b v u = a ∧
    switch G f a b v v = a ∧ switch G f a b v w = c := by
  have hn : ¬ Reach G f a b v u := by
    intro h
    have h' := (reach_parity hp h).mp hs.symm
    exact hab (hu.symm.trans (h'.symm.trans hv))
  obtain ⟨p,h1,h2⟩ := opposite_switch_backward hab hp hu hv hn
  refine ⟨p,h1,h2,?_⟩
  have hnot : ¬ Reach G f a b v w := by
    intro h; rcases reach_right h with h|h
    · exact hca (hw.symm.trans h)
    · exact hcb (hw.symm.trans h)
  rw [switch_off hnot,hw]

-- Counting a literal finite list of all colorings. A map that is involutive
-- is injective; the image of the relevant filtered list is a subset of the
-- other list. The hypothesis on the enumeration is made explicit.
theorem map_nodup_of_inj {A B : Type} (f : A → B)
    (hf : ∀ x y, f x = f y → x = y) (l : List A) (hn : l.Nodup) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.nodup_cons,List.map_cons] at hn ⊢
    refine ⟨?_,ih hn.2⟩
    intro hm
    obtain ⟨x,hx,he⟩ := List.mem_map.mp hm
    exact hn.1 ((hf x a he) ▸ hx)

noncomputable def subsetList {A : Type} (xs : List A) (P : A → Prop) : List A := by
  classical
  exact xs.filter (fun x => decide (P x))

theorem mem_subsetList {A : Type} (xs : List A) (P : A → Prop) (x : A) :
    x ∈ subsetList xs P ↔ x ∈ xs ∧ P x := by
  classical
  simp [subsetList]

theorem subsetList_nodup {A : Type} (xs : List A) (P : A → Prop) (h : xs.Nodup) :
    (subsetList xs P).Nodup := by
  classical
  unfold subsetList
  exact List.Nodup.sublist List.filter_sublist h

theorem count_inj {A : Type} (xs : List A) (P Q : A → Prop) (f : A → A)
    (hnd : xs.Nodup) (hcomplete : ∀ x, x ∈ xs)
    (hinj : ∀ x y, f x = f y → x = y) (hmap : ∀ x, P x → Q (f x)) :
    (subsetList xs P).length ≤ (subsetList xs Q).length := by
  have hn := map_nodup_of_inj f hinj _ (subsetList_nodup xs P hnd)
  have hs : (subsetList xs P).map f ⊆ subsetList xs Q := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    exact (mem_subsetList xs Q _).mpr ⟨hcomplete _,hmap _ ((mem_subsetList xs P _).mp hy).2⟩
  simpa only [List.length_map] using List.Nodup.length_le_of_subset hn hs

def equalClass {V C : Type} (G : BipGraph V) (u v : V) (a : C) (f : V → C) : Prop :=
  Proper G f ∧ f u = a ∧ f v = a

def disjointClass {V C : Type} (G : BipGraph V) (u v : V) (a b : C) (f : V → C) : Prop :=
  Proper G f ∧ f u = a ∧ f v = b ∧ ¬ Reach G f a b v u

theorem switch_injective {V C : Type} [DecidableEq C] (G : BipGraph V) (a b : C) (v : V) :
    ∀ x y, switch G x a b v = switch G y a b v → x = y := by
  intro x y h
  have h' := congrArg (fun f => switch G f a b v) h
  simpa only [switch_twice] using h'

theorem opposite_exact_card {V C : Type} [DecidableEq C] (G : BipGraph V)
    (xs : List (V → C)) (hnd : xs.Nodup) (hcomplete : ∀ f, f ∈ xs)
    (u v : V) (a b : C) (hab : a ≠ b) (hs : G.side u ≠ G.side v) :
    (subsetList xs (equalClass G u v a)).length =
    (subsetList xs (disjointClass G u v a b)).length := by
  apply Nat.le_antisymm
  · apply count_inj xs _ _ (fun f => switch G f a b v) hnd hcomplete (switch_injective G a b v)
    rintro f ⟨hp,hu,hv⟩
    exact opposite_switch_forward hab hs hp hu hv
  · apply count_inj xs _ _ (fun f => switch G f a b v) hnd hcomplete (switch_injective G a b v)
    rintro f ⟨hp,hu,hv,hn⟩
    exact opposite_switch_backward hab hp hu hv hn

theorem same_side_card {V C : Type} [DecidableEq C] (G : BipGraph V)
    (xs : List (V → C)) (hnd : xs.Nodup) (hcomplete : ∀ f, f ∈ xs)
    (u v w : V) (a b c : C) (hab : a ≠ b) (hca : c ≠ a) (hcb : c ≠ b)
    (hs : G.side u = G.side v) :
    (subsetList xs (fun f => Proper G f ∧ f u = a ∧ f v = b ∧ f w = c)).length ≤
    (subsetList xs (fun f => Proper G f ∧ f u = a ∧ f v = a ∧ f w = c)).length := by
  apply count_inj xs _ _ (fun f => switch G f a b v) hnd hcomplete (switch_injective G a b v)
  rintro f ⟨hp,hu,hv,hw⟩
  exact same_side_switch hab hca hcb hs hp hu hv hw

-- Algebraic graph-to-sigma bridge: the literal falling-factorial formulas
-- for any graph with an edge. Naturals avoid truncated subtraction.
theorem sigma_gate (s2 s3 s4 : Nat) :
    2*(6*s2+6*s3)^2 ≥ 3*(2*s2)*(12*s2+24*s3+24*s4) ↔
    s3^2 ≥ 2*s2*s4 := by
  grind

#print axioms opposite_exact_card
#print axioms same_side_card
#print axioms sigma_gate
#print axioms reach_parity
#print axioms switch_proper
#print axioms switch_twice
#print axioms opposite_switch_forward
#print axioms opposite_switch_backward
#print axioms same_side_switch

end Kempe28
