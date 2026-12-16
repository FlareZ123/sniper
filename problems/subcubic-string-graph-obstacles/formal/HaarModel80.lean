import HaarRup80

namespace HaarRup80

structure Witness where
  labels : Nat
  parents : Nat
  roots : Nat
  mask : Nat
  deriving DecidableEq

def label (w : Witness) (v : Nat) : Nat := (w.labels >>> (3*v)) &&& 7
def parent (w : Witness) (v : Nat) : Nat := (w.parents >>> (5*v)) &&& 31
def root (w : Witness) (k : Nat) : Nat := (w.roots >>> (5*k)) &&& 31

def Adj (u v : Nat) : Prop := ∃ i, i<36 ∧ ((left i=u ∧ 12+right i=v) ∨ (left i=v ∧ 12+right i=u))
def adjB (u v : Nat) : Bool := (List.range 36).any fun i =>
  (left i==u && 12+right i==v) || (left i==v && 12+right i==u)

theorem adj_sound (u v : Nat) (h:adjB u v=true) : Adj u v := by
  obtain ⟨i,hi,hb⟩ := List.any_eq_true.mp h
  refine ⟨i,List.mem_range.mp hi,?_⟩
  simpa only [Bool.or_eq_true_iff,Bool.and_eq_true_iff,beq_iff_eq] using hb

inductive Walk (w : Witness) (k : Nat) : Nat → Nat → Prop where
  | refl {u : Nat} : u<24 → label w u=k → Walk w k u u
  | step {u v r : Nat} : u<24 → label w u=k → Adj u v → Walk w k v r → Walk w k u r

def here (w : Witness) (k v : Nat) : Bool := decide (v<24) && (label w v==k)

theorem here_sound (w : Witness) (k v : Nat) (h:here w k v=true) : v<24 ∧ label w v=k := by
  simpa [here] using h

def reach (w : Witness) (k r : Nat) : Nat → Nat → Bool
  | 0,v => here w k v && (v==r)
  | n+1,v => here w k v &&
      (if v==r then true else adjB v (parent w v) && reach w k r n (parent w v))

theorem reach_sound (w : Witness) (k r n v : Nat) (h:reach w k r n v=true) : Walk w k v r := by
  induction n generalizing v with
  | zero =>
    obtain ⟨h1,h2⟩ := Bool.and_eq_true_iff.mp h
    have he : v=r := beq_iff_eq.mp h2
    subst r
    obtain ⟨hv,hl⟩ := here_sound w k v h1
    exact Walk.refl hv hl
  | succ n ih =>
    obtain ⟨h1,h2⟩ := Bool.and_eq_true_iff.mp h
    obtain ⟨hv,hl⟩ := here_sound w k v h1
    split at h2 <;> rename_i hh
    · have he : v=r := beq_iff_eq.mp hh
      subst r; exact Walk.refl hv hl
    · obtain ⟨ha,hr⟩ := Bool.and_eq_true_iff.mp h2
      exact Walk.step hv hl (adj_sound _ _ ha) (ih _ hr)

def cross (w : Witness) (i : Nat) : Bool :=
  decide (label w (left i)<6) && decide (label w (12+right i)<6) && (label w (left i) != label w (12+right i))

def incidence (w : Witness) (k l : Nat) : Bool := (List.range 36).any fun i =>
  (label w (left i)==k && label w (12+right i)==l) ||
  (label w (left i)==l && label w (12+right i)==k)

def checkModel (w : Witness) : Bool :=
  (List.range 6).all (fun k => here w k (root w k)) &&
  (List.range 24).all (fun v => if label w v<6 then reach w (label w v) (root w (label w v)) 24 v else true) &&
  (List.range 3).all (fun k => (List.range 3).all (fun l => incidence w k (l+3))) &&
  (List.range 36).all (fun i => w.mask.testBit i == cross w i)

def Model (w : Witness) : Prop :=
  (∀ k, k<6 → root w k<24 ∧ label w (root w k)=k) ∧
  (∀ v, v<24 → label w v<6 → Walk w (label w v) v (root w (label w v))) ∧
  (∀ k l, k<3 → 3≤l → l<6 → ∃ i, i<36 ∧
    ((label w (left i)=k ∧ label w (12+right i)=l) ∨ (label w (left i)=l ∧ label w (12+right i)=k))) ∧
  (∀ i, i<36 → (w.mask.testBit i=true ↔ label w (left i)<6 ∧ label w (12+right i)<6 ∧ label w (left i) ≠ label w (12+right i)))

theorem checkModel_sound (w : Witness) (h:checkModel w=true) : Model w := by
  simp only [checkModel,Bool.and_eq_true_iff,List.all_eq_true] at h
  obtain ⟨⟨⟨hroot,hreach⟩,hcross⟩,hmask⟩ := h
  refine ⟨?_,?_,?_,?_⟩
  · intro k hk; exact here_sound w k (root w k) (hroot k (List.mem_range.mpr hk))
  · intro v hv hl
    have h := hreach v (List.mem_range.mpr hv)
    simp [hl] at h
    exact reach_sound w _ _ 24 v h
  · intro k l hk hl hlt
    have h := hcross k (List.mem_range.mpr hk) (l-3) (List.mem_range.mpr (by omega))
    rw [show l-3+3=l by omega] at h
    obtain ⟨i,hi,hh⟩ := List.any_eq_true.mp h
    refine ⟨i,List.mem_range.mp hi,?_⟩
    simpa only [Bool.or_eq_true_iff,Bool.and_eq_true_iff,beq_iff_eq] using hh
  · intro i hi
    have h := hmask i (List.mem_range.mpr hi)
    have he : w.mask.testBit i = cross w i := beq_iff_eq.mp h
    rw [he]
    simp [cross, and_assoc]

inductive AllModels : List Witness → Prop where
  | nil : AllModels []
  | cons {w ws} : checkModel w=true → AllModels ws → AllModels (w::ws)

theorem allModel_sound (ws : List Witness) (h:AllModels ws) (w : Witness) (hw:w∈ws) : Model w := by
  induction h with
  | nil => simp at hw
  | cons h1 h2 ih =>
    rcases List.mem_cons.mp hw with hh | hh
    · subst w; exact checkModel_sound _ h1
    · exact ih hh

-- Surviving branch model statement: no matched edge joins two different
-- active branch sets, so images of connected branch sets remain disjoint.
theorem avoided_no_cross (M : Nat → Bool) (w : Witness) (hw:Model w) (ha:¬hits M w.mask) :
  ∀ i, i<36 → M i=true → label w (left i)<6 → label w (12+right i)<6 → label w (left i)=label w (12+right i) := by
  intro i hi hm hl hr
  by_cases he : label w (left i)=label w (12+right i)
  · exact he
  · exact False.elim (ha ⟨i,hi,(hw.2.2.2 i hi).2 ⟨hl,hr,he⟩,hm⟩)

-- A quotient vertex is an equivalence class of original vertices. A matching
-- makes every class a singleton or the two endpoints of one matched edge.
def Merged (M : Nat → Bool) (u v : Nat) : Prop :=
  u=v ∨ ∃ i, i<36 ∧ M i=true ∧ ((left i=u ∧ 12+right i=v) ∨ (left i=v ∧ 12+right i=u))

theorem left_bound (i : Nat) (hi:i<36) : left i<12 := by unfold left; omega
theorem right_bound (i : Nat) : right i<12 := Nat.mod_lt _ (by decide)

theorem merged_refl (M : Nat → Bool) (u : Nat) : Merged M u u := Or.inl rfl

theorem merged_symm (M : Nat → Bool) {u v : Nat} (h:Merged M u v) : Merged M v u := by
  rcases h with h | ⟨i,hi,hm,he⟩
  · exact Or.inl h.symm
  · exact Or.inr ⟨i,hi,hm,he.elim Or.inr Or.inl⟩

theorem merged_trans (M : Nat → Bool) (hm:matching M) {u v w : Nat}
    (h1:Merged M u v) (h2:Merged M v w) : Merged M u w := by
  rcases h1 with h | ⟨i,hi,hmi,hei⟩
  · subst u; exact h2
  rcases h2 with h | ⟨j,hj,hmj,hej⟩
  · subst w; exact Or.inr ⟨i,hi,hmi,hei⟩
  have hli := left_bound i hi
  have hlj := left_bound j hj
  have hij : i=j := by
    by_cases h : i=j
    · exact h
    · obtain ⟨hleft,hright⟩ := hm i j hi hj h hmi hmj
      rcases hei with h1 | h1 <;> rcases hej with h2 | h2 <;> omega
  subst j
  left
  rcases hei with h1 | h1 <;> rcases hej with h2 | h2 <;> omega

theorem merged_valid (M : Nat → Bool) {u v : Nat} (hu:u<24) (h:Merged M u v) : v<24 := by
  rcases h with h | ⟨i,hi,_,h⟩
  · subst v; exact hu
  · have hl := left_bound i hi
    have hr := right_bound i
    rcases h with h | h <;> omega

theorem merged_equivalence (M : Nat → Bool) (hm:matching M) : Equivalence (Merged M) :=
  ⟨merged_refl M,merged_symm M,merged_trans M hm⟩

theorem merged_label_eq (M : Nat → Bool) (w : Witness) (hw:Model w) (ha:¬hits M w.mask)
    {u v : Nat} (h:Merged M u v) (hu:label w u<6) (hv:label w v<6) : label w u=label w v := by
  rcases h with h | ⟨i,hi,hm,he⟩
  · subst v; rfl
  · rcases he with ⟨h1,h2⟩ | ⟨h1,h2⟩
    · subst u; subst v; exact avoided_no_cross M w hw ha i hi hm hu hv
    · subst u; subst v; exact (avoided_no_cross M w hw ha i hi hm hv hu).symm

def QAdj (M : Nat → Bool) (u v : Nat) : Prop := ¬Merged M u v ∧
  ∃ x y, Merged M u x ∧ Merged M v y ∧ Adj x y

theorem qAdj_respects (M : Nat → Bool) (hm:matching M) {u u' v v' : Nat}
    (hu:Merged M u u') (hv:Merged M v v') (ha:QAdj M u v) : QAdj M u' v' := by
  obtain ⟨hn,x,y,hx,hy,he⟩ := ha
  refine ⟨?_,x,y,merged_trans M hm (merged_symm M hu) hx,merged_trans M hm (merged_symm M hv) hy,he⟩
  intro hh
  exact hn (merged_trans M hm (merged_trans M hm hu hh) (merged_symm M hv))

def InImage (M : Nat → Bool) (w : Witness) (k u : Nat) : Prop :=
  ∃ x, x<24 ∧ label w x=k ∧ Merged M x u

theorem image_self (M : Nat → Bool) (w : Witness) (k u : Nat) (hu:u<24) (hl:label w u=k) : InImage M w k u :=
  ⟨u,hu,hl,merged_refl M u⟩

theorem image_valid (M : Nat → Bool) (w : Witness) (k u : Nat) (h:InImage M w k u) : u<24 := by
  obtain ⟨x,hx,_,hm⟩ := h
  exact merged_valid M hx hm

theorem image_respects (M : Nat → Bool) (hm:matching M) (w : Witness) (k u v : Nat)
    (h:InImage M w k u) (he:Merged M u v) : InImage M w k v := by
  obtain ⟨x,hx,hl,hh⟩ := h
  exact ⟨x,hx,hl,merged_trans M hm hh he⟩

theorem image_disjoint (M : Nat → Bool) (hm:matching M) (w : Witness) (hw:Model w) (ha:¬hits M w.mask)
    {k l u : Nat} (hk:k<6) (hl:l<6) (h1:InImage M w k u) (h2:InImage M w l u) : k=l := by
  obtain ⟨x,_,hx,hxu⟩ := h1
  obtain ⟨y,_,hy,hyu⟩ := h2
  have hxy := merged_trans M hm hxu (merged_symm M hyu)
  have he := merged_label_eq M w hw ha hxy (hx ▸ hk) (hy ▸ hl)
  rwa [hx,hy] at he

-- A walk of quotient representatives permits stuttering along equal classes.
inductive QWalk (M : Nat → Bool) (w : Witness) (k : Nat) : Nat → Nat → Prop where
  | refl {u : Nat} : InImage M w k u → QWalk M w k u u
  | step {u v r : Nat} : InImage M w k u → (Merged M u v ∨ QAdj M u v) →
      QWalk M w k v r → QWalk M w k u r

theorem original_step_image (M : Nat → Bool) {u v : Nat} (ha:Adj u v) : Merged M u v ∨ QAdj M u v := by
  by_cases h : Merged M u v
  · exact Or.inl h
  · exact Or.inr ⟨h,u,v,merged_refl M u,merged_refl M v,ha⟩

theorem walk_image (M : Nat → Bool) (w : Witness) (k : Nat) {u r : Nat} (h:Walk w k u r) : QWalk M w k u r := by
  induction h with
  | refl hu hl => exact QWalk.refl (image_self M w k _ hu hl)
  | step hu hl ha _ ih => exact QWalk.step (image_self M w k _ hu hl) (original_step_image M ha) ih

theorem image_connected (M : Nat → Bool) (w : Witness) (hw:Model w) (k u : Nat)
    (hk:k<6) (h:InImage M w k u) : QWalk M w k u (root w k) := by
  obtain ⟨x,hx,hl,hxu⟩ := h
  have hh := hw.2.1 x hx (hl ▸ hk)
  rw [hl] at hh
  exact QWalk.step ⟨x,hx,hl,hxu⟩ (Or.inl (merged_symm M hxu)) (walk_image M w k hh)

theorem cross_image (M : Nat → Bool) (w : Witness) (hw:Model w) (ha:¬hits M w.mask)
    (k l : Nat) (hk:k<3) (hl:3≤l) (hlt:l<6) :
    ∃ u v, InImage M w k u ∧ InImage M w l v ∧ QAdj M u v := by
  obtain ⟨i,hi,he⟩ := hw.2.2.1 k l hk hl hlt
  have hleft := left_bound i hi
  have hright := right_bound i
  rcases he with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · refine ⟨left i,12+right i,image_self M w k _ (by omega) h1,image_self M w l _ (by omega) h2,?_,left i,12+right i,merged_refl M _,merged_refl M _,i,hi,Or.inl ⟨rfl,rfl⟩⟩
    intro hm
    have he := merged_label_eq M w hw ha hm (h1 ▸ (show k<6 by omega)) (h2 ▸ hlt)
    rw [h1,h2] at he; omega
  · refine ⟨12+right i,left i,image_self M w k _ (by omega) h2,image_self M w l _ (by omega) h1,?_,12+right i,left i,merged_refl M _,merged_refl M _,i,hi,Or.inr ⟨rfl,rfl⟩⟩
    intro hm
    have he := merged_label_eq M w hw ha hm (h2 ▸ (show k<6 by omega)) (h1 ▸ hlt)
    rw [h2,h1] at he; omega

-- All six branch sets are nonempty, connected, pairwise disjoint as quotient
-- classes, and each left/right pair has a quotient edge. Extra edges allowed.
def K33Model (M : Nat → Bool) (w : Witness) : Prop :=
  (∀ k, k<6 → InImage M w k (root w k)) ∧
  (∀ k u, k<6 → InImage M w k u → QWalk M w k u (root w k)) ∧
  (∀ k l u, k<6 → l<6 → InImage M w k u → InImage M w l u → k=l) ∧
  (∀ k l, k<3 → 3≤l → l<6 → ∃ u v, InImage M w k u ∧ InImage M w l v ∧ QAdj M u v)

theorem surviving_K33 (M : Nat → Bool) (hm:matching M) (w : Witness) (hw:Model w) (ha:¬hits M w.mask) : K33Model M w := by
  refine ⟨?_,?_,?_,?_⟩
  · intro k hk; obtain ⟨hr,hl⟩ := hw.1 k hk; exact image_self M w k _ hr hl
  · intro k u hk h; exact image_connected M w hw k u hk h
  · intro k l u hk hl h1 h2; exact image_disjoint M hm w hw ha hk hl h1 h2
  · intro k l hk hl hlt; exact cross_image M w hw ha k l hk hl hlt

#print axioms merged_equivalence
#print axioms qAdj_respects
#print axioms image_valid
#print axioms image_respects
#print axioms merged_trans
#print axioms surviving_K33
#print axioms checkModel_sound
#print axioms allModel_sound
#print axioms avoided_no_cross
end HaarRup80
