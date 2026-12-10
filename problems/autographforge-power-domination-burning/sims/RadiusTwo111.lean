import Cograph111

namespace RadiusTwo111
open Cograph111 SlaterExact111

/-- Independent fort proof for the standard observation relation. -/
def Fort {V : Type} (adj : V → V → Prop) (F : V → Prop) : Prop :=
  (∃ v, F v) ∧ ∀ u v, ¬ F u → F v → adj u v → ∃ w, F w ∧ adj u w ∧ w ≠ v

def Meets {V : Type} (adj : V → V → Prop) (F : V → Prop) (S : List V) : Prop :=
  ∃ u ∈ S, F u ∨ ∃ v, F v ∧ adj u v

theorem fort_obstruction {V : Type} {adj : V → V → Prop} {F : V → Prop}
    {S : List V} (hf : Fort adj F) (hm : ¬ Meets adj F S) {v : V}
    (h : Obs adj (· ∈ S) v) : ¬ F v := by
  apply obs_invariant (Q := fun v => ¬ F v) _ _ _ h
  · intro v hv hF
    exact hm ⟨v,hv,Or.inl hF⟩
  · intro u v hu ha hF
    exact hm ⟨u,hu,Or.inr ⟨v,hF,ha⟩⟩
  · intro u v hu ha hr hF
    obtain ⟨w,hw,haw,hne⟩ := hf.2 u v hu hF ha
    exact hr w haw hne hw

theorem fort_meet {V : Type} {adj : V → V → Prop} {F : V → Prop}
    {S : List V} (hf : Fort adj F) (hp : PD adj (· ∈ S)) : Meets adj F S := by
  classical
  by_cases hm : Meets adj F S
  · exact hm
  · obtain ⟨v,hv⟩ := hf.1
    exact False.elim (fort_obstruction hf hm (hp v) hv)

theorem fort_count {V : Type} {adj : V → V → Prop} {n : Nat}
    (F : Fin n → V → Prop) (label : V → Option (Fin n))
    (hf : ∀ i, Fort adj (F i))
    (hl : ∀ i u, (F i u ∨ ∃ v, F i v ∧ adj u v) → label u = some i)
    (S : List V) (hp : PD adj (· ∈ S)) : n ≤ S.length := by
  have sub : List.finRange n ⊆ S.filterMap label := by
    intro i hi
    obtain ⟨u,hu,hN⟩ := fort_meet (hf i) hp
    exact List.mem_filterMap.mpr ⟨u,hu,hl i u hN⟩
  have h := (List.nodup_finRange n).length_le_of_subset sub
  rw [List.length_finRange] at h
  exact Nat.le_trans h (List.length_filterMap_le label S)

/-- A radius-at-most-two tree, rooted at root. Hard branches have at least
    two leaves; light branches have at most one leaf. h gives the number
    of additional leaves in each hard branch. l gives the light leaf count. -/
inductive T (n m : Nat) (h : Fin n → Nat) (l : Fin m → Nat)
| root : T n m h l
| hard : (i : Fin n) → Fin (h i + 3) → T n m h l
| light : (i : Fin m) → Fin (l i + 1) → T n m h l

variable {n m : Nat} {h : Fin n → Nat} {l : Fin m → Nat}

def Adj : T n m h l → T n m h l → Prop
| .root, .hard _ j | .hard _ j, .root => j.val = 0
| .root, .light _ j | .light _ j, .root => j.val = 0
| .hard i j, .hard i' j' => ∃ _e : i = i', (j.val = 0 ∧ j'.val ≠ 0) ∨ (j.val ≠ 0 ∧ j'.val = 0)
| .light i j, .light i' j' => ∃ _e : i = i', (j.val = 0 ∧ j'.val ≠ 0) ∨ (j.val ≠ 0 ∧ j'.val = 0)
| _, _ => False

theorem adj_symm {u v : T n m h l} (ha : Adj u v) : Adj v u := by
  cases u <;> cases v <;> simp [Adj] at * <;> grind

theorem adj_irrefl (u : T n m h l) : ¬ Adj u u := by
  cases u <;> simp [Adj]

def hardFort (i : Fin n) : T n m h l → Prop
| .hard i' j => i = i' ∧ j.val ≠ 0
| _ => False

def lightFort : T n m h l → Prop
| .light _ _ => True
| _ => False

theorem hard_fort (i : Fin n) : Fort (@Adj n m h l) (hardFort i) := by
  refine ⟨⟨.hard i ⟨1,by omega⟩,by simp [hardFort]⟩,?_⟩
  intro u v hu hv ha
  cases v with
  | root => exact False.elim hv
  | light j k => exact False.elim hv
  | hard j k =>
    change i = j ∧ k.val ≠ 0 at hv
    obtain ⟨he,hk⟩ := hv
    subst j
    cases u with
    | root => exact False.elim (hk ha)
    | light j k' => exact False.elim ha
    | hard j k' =>
      obtain ⟨he,ha⟩ := ha
      subst j
      have hz : k'.val = 0 := by rcases ha with h | h <;> omega
      by_cases h1 : k.val = 1
      · refine ⟨.hard i ⟨2,by omega⟩,by simp [hardFort],⟨rfl,Or.inl ⟨hz,by simp⟩⟩,?_⟩
        intro he
        have hv := congrArg (fun x : T n m h l => match x with | .hard _ z => z.val | _ => 0) he
        change (2 : Nat) = k.val at hv
        omega
      · refine ⟨.hard i ⟨1,by omega⟩,by simp [hardFort],⟨rfl,Or.inl ⟨hz,by simp⟩⟩,?_⟩
        intro he
        have hv := congrArg (fun x : T n m h l => match x with | .hard _ z => z.val | _ => 0) he
        change (1 : Nat) = k.val at hv
        omega

theorem light_fort (hm : 2 ≤ m) : Fort (@Adj n m h l) lightFort := by
  let j0 : Fin m := ⟨0,by omega⟩
  let j1 : Fin m := ⟨1,by omega⟩
  refine ⟨⟨.light j0 0,by trivial⟩,?_⟩
  intro u v hu hv ha
  cases v with
  | root => exact False.elim hv
  | hard j k => exact False.elim hv
  | light j k =>
    cases u with
    | hard i s => exact False.elim ha
    | light i s => exact False.elim (hu trivial)
    | root =>
      by_cases he : j = j0
      · subst j
        refine ⟨.light j1 0,by trivial,by trivial,?_⟩
        intro hh
        have he' := congrArg (fun x : T n m h l => match x with | .light k _ => k.val | _ => 0) hh
        change j1.val = j0.val at he'
        simp [j0,j1] at he'
      · refine ⟨.light j0 0,by trivial,by trivial,?_⟩
        intro hh
        apply he
        apply Fin.ext
        exact (congrArg (fun x : T n m h l => match x with | .light k _ => k.val | _ => 0) hh).symm

def hardLabel : T n m h l → Option (Fin n)
| .hard i _ => some i
| _ => none

theorem hard_label (i : Fin n) (u : T n m h l)
    (hu : hardFort i u ∨ ∃ v, hardFort i v ∧ Adj u v) : hardLabel u = some i := by
  rcases hu with hu | ⟨v,hv,ha⟩
  · cases u <;> simp [hardFort,hardLabel] at * <;> grind
  · cases v with
    | root => exact False.elim hv
    | light i j => exact False.elim hv
    | hard i' k =>
      obtain ⟨he,hk⟩ := hv
      subst i'
      cases u with
      | root => exact False.elim (hk ha)
      | light i j => exact False.elim ha
      | hard j k' =>
        obtain ⟨he,_⟩ := ha
        subst j
        rfl

theorem hard_lower (S : List (T n m h l)) (hp : PD Adj (· ∈ S)) : n ≤ S.length :=
  fort_count hardFort hardLabel hard_fort hard_label S hp

def allFort (i : Fin (n+1)) : T n m h l → Prop :=
  if hi : i.val < n then hardFort ⟨i.val,hi⟩ else lightFort

def allLabel : T n m h l → Option (Fin (n+1))
| .hard i _ => some i.castSucc
| _ => some (Fin.last n)

theorem all_fort (hm : 2 ≤ m) (i : Fin (n+1)) : Fort (@Adj n m h l) (allFort i) := by
  unfold allFort
  split
  · exact hard_fort _
  · exact light_fort hm

theorem all_label (i : Fin (n+1)) (u : T n m h l)
    (hu : allFort i u ∨ ∃ v, allFort i v ∧ Adj u v) : allLabel u = some i := by
  by_cases hi : i.val < n
  · simp [allFort,hi] at hu
    have hl := hard_label ⟨i.val,hi⟩ u hu
    cases u with
    | root => simp [hardLabel] at hl
    | light j k => simp [hardLabel] at hl
    | hard j k =>
      simp [hardLabel] at hl
      change some j.castSucc = some i
      congr 1
      apply Fin.ext
      exact congrArg (fun x : Fin n => x.val) hl
  · have he : i = Fin.last n := Fin.ext (by simp; have := i.isLt; omega)
    subst i
    simp [allFort] at hu
    cases u with
    | root => rfl
    | light j k => rfl
    | hard j k =>
      rcases hu with hu | ⟨v,hv,ha⟩
      · exact False.elim hu
      · cases v <;> first | exact False.elim hv | exact False.elim ha

theorem light_lower (hm : 2 ≤ m) (S : List (T n m h l)) (hp : PD Adj (· ∈ S)) : n+1 ≤ S.length :=
  fort_count allFort allLabel (all_fort hm) all_label S hp

theorem nonempty_lower (S : List (T n m h l)) (hp : PD Adj (· ∈ S)) : 1 ≤ S.length := by
  cases S with
  | nil =>
    have he : ∀ v : T n m h l, ¬ Obs Adj (· ∈ ([] : List (T n m h l))) v := by
      intro v ho
      apply obs_invariant (Q := fun _ => False) _ _ _ ho
      · simp
      · simp
      · intro u v hu; exact False.elim hu
    exact False.elim (he .root (hp .root))
  | cons a S => simp

/-- Each hard branch center is seeded. The root is additionally seeded
    precisely when there are two or more light branches, or no hard branch. -/
def hardSeeds : List (T n m h l) := (List.finRange n).map (fun i => T.hard i 0)

def cost (n m : Nat) : Nat := if n = 0 ∨ 2 ≤ m then n+1 else n

def seeds (n m : Nat) (h : Fin n → Nat) (l : Fin m → Nat) : List (T n m h l) :=
  if n = 0 ∨ 2 ≤ m then T.root :: hardSeeds else hardSeeds

theorem seeds_length (n m : Nat) (h : Fin n → Nat) (l : Fin m → Nat) :
    (seeds n m h l).length = cost n m := by
  by_cases he : n = 0 ∨ 2 ≤ m <;> simp [seeds,cost,he,hardSeeds,List.length_finRange]

theorem hard_seed_mem (i : Fin n) : T.hard i 0 ∈ seeds n m h l := by
  have hm : T.hard i 0 ∈ (hardSeeds : List (T n m h l)) := by
    exact List.mem_map.mpr ⟨i,List.mem_finRange _,rfl⟩
  unfold seeds
  split
  · exact List.mem_cons.mpr (Or.inr hm)
  · exact hm

theorem all_hard_obs (i : Fin n) (j : Fin (h i+3)) :
    Obs Adj (· ∈ seeds n m h l) (.hard i j) := by
  by_cases hj : j.val = 0
  · have he : j = 0 := Fin.ext hj
    subst j
    exact Obs.seed (hard_seed_mem i)
  · exact Obs.neighbor (u := T.hard i 0) (hard_seed_mem i) ⟨rfl,Or.inl ⟨rfl,hj⟩⟩

theorem root_obs : Obs Adj (· ∈ seeds n m h l) T.root := by
  by_cases he : n = 0 ∨ 2 ≤ m
  · exact Obs.seed (by simp [seeds,he])
  · have hn : n > 0 := by omega
    let i : Fin n := ⟨0,hn⟩
    exact Obs.neighbor (u := T.hard i 0) (hard_seed_mem i) (by trivial)

theorem light_center_obs (i : Fin m) : Obs Adj (· ∈ seeds n m h l) (.light i 0) := by
  by_cases he : n = 0 ∨ 2 ≤ m
  · exact Obs.neighbor (u := T.root) (by simp [seeds,he]) (by trivial)
  · have hm : m ≤ 1 := by omega
    apply Obs.force (u := T.root) root_obs
    · trivial
    · intro w hw hne
      cases w with
      | root => exact False.elim hw
      | hard j k => exact all_hard_obs j k
      | light j k =>
        have hj : j = i := Fin.ext (by have := j.isLt; have := i.isLt; omega)
        subst j
        have hk : k = 0 := Fin.ext hw
        subst k
        exact False.elim (hne rfl)

theorem all_light_obs (hl : ∀ i : Fin m, l i ≤ 1) (i : Fin m) (j : Fin (l i+1)) :
    Obs Adj (· ∈ seeds n m h l) (.light i j) := by
  by_cases hj : j.val = 0
  · have he : j = 0 := Fin.ext hj
    subst j
    exact light_center_obs i
  · apply Obs.force (u := T.light i 0) (light_center_obs i)
    · exact ⟨rfl,Or.inl ⟨rfl,hj⟩⟩
    · intro w hw hne
      cases w with
      | root => exact root_obs
      | hard j k => exact False.elim hw
      | light i' k =>
        obtain ⟨he,hh⟩ := hw
        subst i'
        have hk : k.val ≠ 0 := by
          have hz : (0 : Fin (l i+1)).val = 0 := by simp
          rcases hh with hh | hh
          · exact hh.2
          · exact False.elim (hh.1 hz)
        have he : k = j := Fin.ext (by have := hl i; have := k.isLt; have := j.isLt; omega)
        subst k
        exact False.elim (hne rfl)

theorem seeds_dom (hl : ∀ i : Fin m, l i ≤ 1) : PD (@Adj n m h l) (· ∈ seeds n m h l) := by
  intro v
  cases v with
  | root => exact root_obs
  | hard i j => exact all_hard_obs i j
  | light i j => exact all_light_obs hl i j

/-- Complete exact power domination formula on every rooted depth-two
    tree: hard branches plus one iff no hard branch or >=2 light branches. -/
theorem radius_two_pd_exact (hl : ∀ i : Fin m, l i ≤ 1) :
    (∃ S : List (T n m h l), PD Adj (· ∈ S) ∧ S.length = cost n m) ∧
    (∀ S : List (T n m h l), PD Adj (· ∈ S) → cost n m ≤ S.length) := by
  refine ⟨⟨seeds n m h l,seeds_dom hl,seeds_length n m h l⟩,?_⟩
  intro S hp
  by_cases he : n = 0
  · subst n; simpa [cost] using nonempty_lower S hp
  · by_cases hm : 2 ≤ m
    · simpa [cost,he,hm] using light_lower hm S hp
    · simpa [cost,he,hm] using hard_lower S hp

theorem radius_two (v : T n m h l) : Reach Adj 2 T.root v := by
  cases v with
  | root => exact .wait (.wait (.refl _))
  | hard i j =>
    by_cases hj : j.val = 0
    · exact .wait (.step (.refl _) hj)
    · exact .step (.step (.refl _) (by trivial : Adj T.root (T.hard i 0))) ⟨rfl,Or.inl ⟨rfl,hj⟩⟩
  | light i j =>
    by_cases hj : j.val = 0
    · exact .wait (.step (.refl _) hj)
    · exact .step (.step (.refl _) (by trivial : Adj T.root (T.light i 0))) ⟨rfl,Or.inl ⟨rfl,hj⟩⟩

theorem burns_three : BurnsIn (@Adj n m h l) 3 :=
  ⟨fun _ => T.root, fun v => ⟨⟨2,by decide⟩,radius_two v⟩⟩

/-- The original counterexample family, plus all radius-two trees with
    at least five hard branches. Every burning cover has a feasible
    3-round witness; every PDS has at least five seeds. -/
theorem original_refutation (hn : 5 ≤ n) :
    BurnsIn (@Adj n m h l) 3 ∧
    ¬ (∀ k, BurnsIn (@Adj n m h l) k →
      ∃ S : List (T n m h l), PD Adj (· ∈ S) ∧ S.length + 5 ≤ 3*k) := by
  refine ⟨burns_three,?_⟩
  intro hbd
  obtain ⟨S,hp,hs⟩ := hbd 3 burns_three
  have hlow := hard_lower S hp
  omega

#print axioms fort_obstruction
#print axioms fort_count
#print axioms adj_symm
#print axioms adj_irrefl
#print axioms hard_fort
#print axioms light_fort
#print axioms hard_lower
#print axioms light_lower
#print axioms nonempty_lower
#print axioms seeds_dom
#print axioms radius_two_pd_exact
#print axioms radius_two
#print axioms burns_three
#print axioms original_refutation

end RadiusTwo111
