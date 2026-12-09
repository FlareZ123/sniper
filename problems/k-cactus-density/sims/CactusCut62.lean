import CactusHalf46

-- Agent 62. Generic list-family helpers are adapted from Agent 46's
-- CactusDense46. The cut-edge count and combined recurrence are new.

namespace CactusCut62
open CactusHalf46
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

variable {α β γ : Type} [BEq α] [LawfulBEq α]

def tagged (xs : List β) (f : β → List γ) : List (β × γ) :=
  xs.flatMap (fun x => (f x).map fun y => (x,y))

theorem mem_tagged {xs : List β} {f : β → List γ} {x : β} {y : γ} :
    (x,y) ∈ tagged xs f ↔ x ∈ xs ∧ y ∈ f x := by
  simp [tagged,List.mem_flatMap,List.mem_map,Prod.mk.injEq,and_assoc]

theorem filter_nodup (f : β → Bool) (xs : List β) (h : xs.Nodup) :
    (xs.filter f).Nodup := List.Sublist.nodup List.filter_sublist h

theorem map_nodup {xs : List β} {f : β → γ} (hn : xs.Nodup)
    (hi : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx,ht⟩ := List.nodup_cons.mp hn
    rw [List.map_cons,List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
      exact hx ((hi y (by simp [hy]) x (by simp) he) ▸ hy)
    · exact ih ht (fun a ha b hb => hi a (by simp [ha]) b (by simp [hb]))

theorem tagged_nodup (xs : List β) (f : β → List γ) (hn : xs.Nodup)
    (hf : ∀ x ∈ xs, (f x).Nodup) : (tagged xs f).Nodup := by
  change List.Pairwise (· ≠ ·) _
  rw [tagged,List.pairwise_flatMap]
  constructor
  · intro x hx
    exact map_nodup (hf x hx) (fun a _ b _ he => (Prod.mk.inj he).2)
  · exact hn.imp (by
      intro x y hxy a ha b hb he
      obtain ⟨a',_,rfl⟩ := List.mem_map.mp ha
      obtain ⟨b',_,rfl⟩ := List.mem_map.mp hb
      exact hxy (Prod.mk.inj he).1)

theorem tagged_lower (xs : List β) (f : β → List γ) (b c : Nat)
    (h : ∀ x ∈ xs, b ≤ c*(f x).length) : b*xs.length ≤ c*(tagged xs f).length := by
  induction xs with
  | nil => simp [tagged]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [tagged,List.flatMap_cons,List.length_append,List.length_map,
      List.length_cons,Nat.mul_add,Nat.mul_one] at ht ⊢
    omega

theorem tagged_const_len (xs : List β) (ys : List γ) :
    (tagged xs (fun _ => ys)).length = xs.length*ys.length := by
  induction xs with
  | nil => simp [tagged]
  | cons x xs ih =>
    change ((ys.map fun y => (x,y)) ++ tagged xs (fun _ => ys)).length = (xs.length+1)*ys.length
    rw [List.length_append,List.length_map,ih,Nat.add_mul,Nat.one_mul,Nat.add_comm]

theorem filter_partition {β : Type} (xs : List β) (f : β → Bool) :
    (xs.filter f).length + (xs.filter fun x => ! f x).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases h : f x <;> simp [h] <;> omega

theorem filter_subset {β : Type} (f : β → Bool) {xs ys : List β} (hs : xs ⊆ ys) :
    xs.filter f ⊆ ys.filter f := by
  intro x hx
  obtain ⟨hm,hf⟩ := List.mem_filter.mp hx
  exact List.mem_filter.mpr ⟨hs hm,hf⟩

theorem retain (f : α → Bool) (U B : List α) (hB : B.Nodup) (hs : B ⊆ U) :
    (U.filter f).length+B.length ≤ U.length+(B.filter f).length := by
  have h := (filter_nodup (fun x => !f x) B hB).length_le_of_subset
    (filter_subset (fun x => !f x) hs)
  have hU := filter_partition U f
  have hBB := filter_partition B f
  omega

def outside (U p : List α) : List α := U.filter fun v => ! p.contains v

theorem mem_outside {U p : List α} {v : α} : v ∈ outside U p ↔ v ∈ U ∧ v ∉ p := by
  simp [outside,List.contains_iff_mem]

theorem outside_nodup {U p : List α} (h : U.Nodup) : (outside U p).Nodup :=
  filter_nodup _ _ h

theorem inside_outside (f : α → Bool) (U p : List α) (hU : U.Nodup) :
    (U.filter f).length ≤ (p.filter f).length+((outside U p).filter f).length := by
  let B := (U.filter f).filter (fun x => p.contains x)
  have hs : B ⊆ p.filter f := by
    intro x hx
    obtain ⟨h1,h2⟩ := List.mem_filter.mp hx
    exact List.mem_filter.mpr ⟨List.contains_iff_mem.mp h2,(List.mem_filter.mp h1).2⟩
  have hb := (filter_nodup _ _ (filter_nodup _ _ hU)).length_le_of_subset hs
  have h := filter_partition (U.filter f) (fun x => p.contains x)
  have he : (U.filter f).filter (fun x => ! p.contains x) = (outside U p).filter f := by
    simp only [outside,List.filter_filter]; congr 1; funext x; exact Bool.and_comm _ _
  rw [he] at h
  change B.length ≤ (p.filter f).length at hb
  change B.length+((outside U p).filter f).length=(U.filter f).length at h
  omega

def cutEdges (g : α → α → Bool) (S T : List α) : List (α × α) :=
  tagged S (fun v => T.filter (g v))

theorem cut_nodup (g : α → α → Bool) (S T : List α) (hS : S.Nodup) (hT : T.Nodup) :
    (cutEdges g S T).Nodup := tagged_nodup _ _ hS (fun v _ => filter_nodup (g v) T hT)

theorem cut_reverse (g : α → α → Bool) (S T : List α) (hS : S.Nodup) (hT : T.Nodup)
    (sym : ∀ x y, g x y=g y x) : (cutEdges g S T).length=(cutEdges g T S).length := by
  have hST := cut_nodup g S T hS hT
  have hTS := cut_nodup g T S hT hS
  have hinj : ∀ a ∈ cutEdges g S T, ∀ b ∈ cutEdges g S T, Prod.swap a = Prod.swap b → a=b := by
    intro a _ b _ he
    exact congrArg Prod.swap he
  have hmap := map_nodup hST hinj
  have hsub : (cutEdges g S T).map Prod.swap ⊆ cutEdges g T S := by
    intro z hz
    obtain ⟨⟨x,y⟩,hp,rfl⟩ := List.mem_map.mp hz
    obtain ⟨hx,hy⟩ := mem_tagged.mp hp
    obtain ⟨hyt,he⟩ := List.mem_filter.mp hy
    apply mem_tagged.mpr
    exact ⟨hyt,List.mem_filter.mpr ⟨hx,(sym y x).trans he⟩⟩
  have hle := hmap.length_le_of_subset hsub
  have hinj' : ∀ a ∈ cutEdges g T S, ∀ b ∈ cutEdges g T S, Prod.swap a = Prod.swap b → a=b := by
    intro a _ b _ he
    exact congrArg Prod.swap he
  have hmap' := map_nodup hTS hinj'
  have hsub' : (cutEdges g T S).map Prod.swap ⊆ cutEdges g S T := by
    intro z hz
    obtain ⟨⟨x,y⟩,hp,rfl⟩ := List.mem_map.mp hz
    obtain ⟨hx,hy⟩ := mem_tagged.mp hp
    obtain ⟨hyt,he⟩ := List.mem_filter.mp hy
    apply mem_tagged.mpr
    exact ⟨hyt,List.mem_filter.mpr ⟨hx,(sym y x).trans he⟩⟩
  have hle' := hmap'.length_le_of_subset hsub'
  simp only [List.length_map] at hle hle'
  omega

theorem perm_sum {xs ys : List Nat} (h : xs.Perm ys) : xs.sum=ys.sum := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap => simp [Nat.add_comm,Nat.add_left_comm]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem cut_first_perm (g : α → α → Bool) (S S' T : List α) (hp : S.Perm S') :
    (cutEdges g S T).length=(cutEdges g S' T).length := by
  simp only [cutEdges,tagged,List.length_flatMap,List.length_map]
  exact perm_sum (hp.map (fun v => (T.filter (g v)).length))

def high (g : α → α → Bool) (S T : List α) (m n : Nat) : List α :=
  S.filter (fun v => decide (m ≤ n*(T.filter (g v)).length))

-- All actual cut edges, counted with their two endpoints. High boundary
-- vertices pay at least m/n distinct cut edges apiece.
theorem high_cost (g : α → α → Bool) (S T : List α) (hS : S.Nodup) (hT : T.Nodup) (m n : Nat) :
    m*(high g S T m n).length ≤ n*(cutEdges g S T).length := by
  let H := high g S T m n
  have hH : H.Nodup := filter_nodup _ _ hS
  have hHS : H⊆S := fun _ h => (List.mem_filter.mp h).1
  have hb := tagged_lower H (fun v => T.filter (g v)) m n (by
    intro v hv; exact of_decide_eq_true (List.mem_filter.mp hv).2)
  have hz : cutEdges g H T ⊆ cutEdges g S T := by
    intro z hz
    rcases z with ⟨x,y⟩
    obtain ⟨hx,hy⟩ := mem_tagged.mp hz
    exact mem_tagged.mpr ⟨hHS hx,hy⟩
  exact Nat.le_trans hb (Nat.mul_le_mul_left n ((cut_nodup g H T hH hT).length_le_of_subset hz))

def atV (p : List α) (root : α) (i : Nat) : α := p[i]?.getD root

theorem atV_eq (p : List α) (root : α) (i : Nat) (hi : i<p.length) :
    atV p root i=p[i] := by simp [atV,List.getElem?_eq_getElem hi]

theorem range_vertices (p : List α) (root : α) :
    (List.range p.length).map (atV p root) = p := by
  apply List.ext_getElem
  · simp
  · intro i h1 h2
    rw [List.getElem_map,List.getElem_range,atV_eq p root i h2]

theorem shift_last (p : List α) (root : α) (i : Nat) (hi : i<p.length) :
    (shift p (i+1)).getLast?=some (atV p root i) := by
  rw [shift,List.getLast?_append,List.getLast?_take]
  simp [atV,List.getElem?_eq_getElem hi]

-- Recut choices enumerate one tuple for each actual cut edge, not just
-- edges at a selected subset of rich vertices.
def recuts (g : α → α → Bool) (p T : List α) (root : α) : List (Nat × α) :=
  tagged (List.range p.length) (fun i => T.filter (g (atV p root i)))

theorem recuts_len (g : α → α → Bool) (p T : List α) (root : α) :
    (recuts g p T root).length=(cutEdges g p T).length := by
  have h := congrArg (List.map (fun v => (T.filter (g v)).length)) (range_vertices p root)
  have h' := congrArg List.sum h
  simp only [List.map_map,Function.comp_def] at h'
  simp only [recuts,cutEdges,tagged,List.length_flatMap,List.length_map]
  exact h'

theorem recuts_nodup (g : α → α → Bool) (p T : List α) (root : α) (hT : T.Nodup) :
    (recuts g p T root).Nodup := tagged_nodup _ _ List.nodup_range (fun i _ => filter_nodup _ _ hT)

theorem recut_valid (g : α → α → Bool) (p T : List α) (root : α)
    (h : Closed (fun a b => g a b=true) p) (hn : p.Nodup)
    (hdisj : ∀ w∈T, w∉p) (i : Nat) (w : α) (hiw : (i,w)∈recuts g p T root) :
    Walk (fun a b => g a b=true) (shift p (i+1)++[w]) ∧ (shift p (i+1)++[w]).Nodup := by
  obtain ⟨hi,hw⟩ := mem_tagged.mp hiw
  obtain ⟨hwT,he⟩ := List.mem_filter.mp hw
  apply shifted_extension _ p (i+1) w h hn (hdisj w hwT)
  intro x y hx hy
  rw [shift_last p root i (List.mem_range.mp hi)] at hx
  simp at hx hy
  subst x; subst y
  exact he

-- Literal length and cut-size equality after every admissible chord.
theorem rotated_recuts_len (g : α → α → Bool) (p T : List α) (root : α) (i : Nat) :
    (recuts g (rot p (i+1)) T root).length=(cutEdges g p T).length := by
  rw [recuts_len,cut_first_perm g _ _ T (rot_perm p (i+1))]


def leftI (g : α → α → Bool) (p : List α) (root : α) (j : Nat) : List Nat :=
  (List.range j).filter (fun i => g (atV p root 0) (atV p root (i+1)))
def rightI (g : α → α → Bool) (p : List α) (root : α) (j : Nat) : List Nat :=
  (List.range j).filter (fun i => g (atV p root j) (atV p root i))
def chords (g : α → α → Bool) (p : List α) (root : α) (j : Nat) : List Nat :=
  (leftI g p root j).filter (fun i => g (atV p root j) (atV p root i))

theorem left_count (g : α → α → Bool) (p : List α) (root : α) (j : Nat)
    (hl : p.length=j+1) (loop : ∀ v, g v v=false) :
    (leftI g p root j).length=(p.filter (g (atV p root 0))).length := by
  have h := range_vertices p root
  rw [hl,List.range_succ_eq_map,List.map_cons,List.map_map] at h
  have hh := congrArg (List.filter (g (atV p root 0))) h
  rw [List.filter_cons,loop] at hh
  simp only [Bool.false_eq_true,ite_false,List.filter_map,List.length_map,Function.comp_def] at hh
  have he := congrArg List.length hh
  simp only [List.length_map] at he
  exact he

theorem right_count (g : α → α → Bool) (p : List α) (root : α) (j : Nat)
    (hl : p.length=j+1) (loop : ∀ v, g v v=false) :
    (rightI g p root j).length=(p.filter (g (atV p root j))).length := by
  have h := range_vertices p root
  rw [hl,List.range_succ,List.map_append,List.map_singleton] at h
  have hh := congrArg (List.filter (g (atV p root j))) h
  rw [List.filter_append,List.filter_cons,loop] at hh
  simp only [Bool.false_eq_true,ite_false,List.filter_nil,List.append_nil,List.filter_map,Function.comp_def] at hh
  have he := congrArg List.length hh
  simp only [List.length_map] at he
  exact he

theorem chord_overlap_count (g : α → α → Bool) (p : List α) (root : α) (j : Nat) :
    (leftI g p root j).length+(rightI g p root j).length ≤ j+(chords g p root j).length := by
  let f := fun i => g (atV p root j) (atV p root i)
  let X := leftI g p root j
  have h1 := retain f (List.range j) X (filter_nodup _ _ List.nodup_range)
    (fun _ hx => (List.mem_filter.mp hx).1)
  simpa [f,X,rightI,chords,Nat.add_comm] using h1

theorem chord_range {g : α → α → Bool} {p : List α} {root : α} {j i : Nat}
    (h : i ∈ chords g p root j) : i<j ∧ g (atV p root 0) (atV p root (i+1))=true ∧
      g (atV p root j) (atV p root i)=true := by
  obtain ⟨hl,hr⟩ := List.mem_filter.mp h
  obtain ⟨hi,hx⟩ := List.mem_filter.mp hl
  exact ⟨List.mem_range.mp hi,hx,hr⟩

theorem chord_valid (g : α → α → Bool) (p : List α) (root : α) (j i : Nat)
    (hl : p.length=j+1) (sym : ∀ x y, g x y=g y x)
    (hwalk : Walk (fun a b => g a b=true) p) (hc : i∈chords g p root j) :
    Closed (fun a b => g a b=true) (rot p (i+1)) := by
  obtain ⟨hi,hleft,hright⟩ := chord_range hc
  have hi1 : i<p.length := by omega
  have hi2 : i+1<p.length := by omega
  have hj : j<p.length := by omega
  have hp0 : 0<p.length := by omega
  apply close_two_chords _ (fun x y h => (sym y x).trans h)
  · intro hn
    have hlen := congrArg List.length hn
    simp [List.length_take,Nat.min_eq_left (show i+1≤p.length by omega)] at hlen
  · intro hn
    have hlen := congrArg List.length hn
    simp [List.length_drop] at hlen
    omega
  · simpa using hwalk
  · intro a b ha hb
    rw [List.getLast?_take] at ha
    simp [List.getElem?_eq_getElem hi1] at ha
    rw [List.head?_reverse,List.getLast?_drop] at hb
    simp only [show ¬p.length≤i+1 by omega,ite_false] at hb
    rw [List.getLast?_eq_getElem?,show p.length-1=j by omega,List.getElem?_eq_getElem hj] at hb
    simp at hb
    subst a; subst b
    simpa [atV_eq p root i hi1,atV_eq p root j hj,sym (p[j]) (p[i])] using hright
  · intro a b ha hb
    rw [List.getLast?_reverse,List.head?_drop,List.getElem?_eq_getElem hi2] at ha
    simp at ha
    rw [List.head?_take,List.head?_eq_getElem?,List.getElem?_eq_getElem hp0] at hb
    simp at hb
    subst a; subst b
    simpa [atV_eq p root 0 hp0,atV_eq p root (i+1) hi2,sym (p[0]) (p[i+1])] using hleft

-- A path is an actual duplicate-free vertex list, not a counted oracle.
def valid (U : List α) (g : α → α → Bool) (j : Nat) (p : List α) : Prop :=
  p.length=j+1 ∧ p⊆U ∧ p.Nodup ∧ Walk (fun a b => g a b=true) p

def words (U : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => U.flatMap (fun x => (words U n).map (List.cons x))

theorem words_spec (U : List α) (n : Nat) (p : List α) :
    p ∈ words U n ↔ p.length=n ∧ p⊆U := by
  induction n generalizing p with
  | zero =>
    constructor
    · intro h
      have he : p=[] := by simpa [words] using h
      subst p
      simp
    · intro h
      have he := List.length_eq_zero_iff.mp h.1
      subst p
      simp [words]
  | succ n ih =>
    cases p with
    | nil => simp [words,List.mem_flatMap,List.mem_map]
    | cons x p =>
      simp only [words,List.mem_flatMap,List.mem_map,List.cons.injEq,List.length_cons,Nat.add_right_cancel_iff]
      constructor
      · rintro ⟨y,hy,q,hq,hxy,hpq⟩
        subst y; subst q
        obtain ⟨h1,h2⟩ := (ih p).mp hq
        exact ⟨h1, by intro z hz; rcases List.mem_cons.mp hz with rfl | hz; exact hy; exact h2 hz⟩
      · intro ⟨hl,hs⟩
        exact ⟨x,hs (by simp),p,(ih p).mpr ⟨hl,fun _ hp => hs (by simp [hp])⟩,rfl,rfl⟩

theorem words_nodup (U : List α) (n : Nat) (hU : U.Nodup) : (words U n).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    change List.Pairwise (· ≠ ·) _
    rw [words,List.pairwise_flatMap]
    refine ⟨fun x _ => map_nodup ih (fun a _ b _ h => (List.cons.inj h).2),?_⟩
    exact hU.imp (by
      intro a b hab x hx y hy he
      obtain ⟨p,_,rfl⟩ := List.mem_map.mp hx
      obtain ⟨q,_,rfl⟩ := List.mem_map.mp hy
      exact hab (List.cons.inj he).1)

def walkb (g : α → α → Bool) : List α → Bool
  | [] => true
  | [_] => true
  | a::b::xs => g a b && walkb g (b::xs)

theorem walkb_spec (g : α → α → Bool) (p : List α) :
    walkb g p = true ↔ Walk (fun a b => g a b=true) p := by
  induction p with
  | nil => simp [walkb,Walk]
  | cons x p ih =>
    cases p with
    | nil => simp [walkb,Walk]
    | cons y ys => simp only [walkb,Bool.and_eq_true,Walk,List.head?_cons,Option.some.injEq,forall_eq'];
                   exact and_congr_right (fun _ => ih)

def nodupb : List α → Bool
  | [] => true
  | x::xs => !xs.contains x && nodupb xs

theorem nodupb_spec (p : List α) : nodupb p=true ↔ p.Nodup := by
  induction p with
  | nil => simp [nodupb]
  | cons x xs ih => simp [nodupb,ih,List.nodup_cons]

def family (U : List α) (g : α → α → Bool) (j : Nat) : List (List α) :=
  (words U (j+1)).filter (fun p => nodupb p && walkb g p)

theorem family_spec (U : List α) (g : α → α → Bool) (j : Nat) (p : List α) :
    p ∈ family U g j ↔ valid U g j p := by
  simp only [family,List.mem_filter,words_spec,Bool.and_eq_true,nodupb_spec,walkb_spec,valid]
  exact and_assoc

theorem family_nodup (U : List α) (g : α → α → Bool) (j : Nat) (hU : U.Nodup) :
    (family U g j).Nodup := filter_nodup _ _ (words_nodup U _ hU)


def orient (p : List α) (r : Bool) : List α := if r then p.reverse else p

theorem orient_perm (p : List α) (r : Bool) : (orient p r).Perm p := by
  cases r <;> simp [orient,List.reverse_perm]

theorem orient_inv (p : List α) (r : Bool) : orient (orient p r) r=p := by
  cases r <;> simp [orient]

def endV (p : List α) (root : α) (r : Bool) : α := (orient p r).getLast?.getD root

def directChoices (U : List α) (g : α → α → Bool) (p : List α) (root : α) : List (Bool × α) :=
  tagged [false,true] (fun r => (outside U p).filter (g (endV p root r)))

theorem direct_len (U : List α) (g : α → α → Bool) (p : List α) (root : α) (j : Nat)
    (hl : p.length=j+1) :
    (directChoices U g p root).length = ((outside U p).filter (g (atV p root 0))).length +
      ((outside U p).filter (g (atV p root j))).length := by
  simp [directChoices,tagged,endV,orient,List.getLast?_eq_getElem?,List.head?_eq_getElem?,atV,hl,Nat.add_comm]

theorem directChoices_nodup (U : List α) (g : α → α → Bool) (p : List α) (root : α)
    (hU : U.Nodup) : (directChoices U g p root).Nodup := by
  exact tagged_nodup _ _ (by decide) (fun r _ => filter_nodup _ _ (outside_nodup hU))

theorem direct_valid (U : List α) (g : α → α → Bool) (p : List α) (root : α) (j : Nat)
    (sym : ∀ a b, g a b=g b a) (hp : p∈family U g j) (r : Bool) (w : α)
    (hrw : (r,w)∈directChoices U g p root) : orient p r++[w]∈family U g (j+1) := by
  obtain ⟨hl,hs,hn,hwalk⟩ := (family_spec U g j p).mp hp
  obtain ⟨hr,hw⟩ := mem_tagged.mp hrw
  obtain ⟨hwT,he⟩ := List.mem_filter.mp hw
  obtain ⟨hwU,hwP⟩ := mem_outside.mp hwT
  let q := orient p r
  have hperm := orient_perm p r
  have hqL : (orient p r).length=j+1 := hperm.length_eq.trans hl
  have hqN := hperm.nodup_iff.mpr hn
  have hqW : Walk (fun a b => g a b=true) q := by
    cases r
    · exact hwalk
    · exact walk_reverse _ (fun x y h => (sym y x).trans h) _ hwalk
  apply (family_spec U g (j+1) _).mpr
  refine ⟨by simp [hqL],?_,?_,?_⟩
  · intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact hs (hperm.mem_iff.mp hx)
    · simp at hx; subst x; exact hwU
  · rw [List.nodup_append]
    refine ⟨hqN,by simp,?_⟩
    intro a ha b hb hab
    simp at hb; subst b; subst a
    exact hwP (hperm.mem_iff.mp ha)
  · apply (walk_append _ _ _).mpr
    refine ⟨hqW,by simp [Walk],?_⟩
    intro a b ha hb
    simp at hb; subst b
    have hv : endV p root r=a := by simp [endV,ha]
    rw [←hv]; exact he

theorem append_inj (p q : List α) (v w : α) (h : p++[v]=q++[w]) : p=q ∧ v=w := by
  have h1 := congrArg List.dropLast h
  have h2 := congrArg List.getLast? h
  simp [List.getLast?_append] at h2
  simp at h1
  exact ⟨h1,h2⟩

theorem direct_tagged_bound (U : List α) (g : α → α → Bool) (root : α) (j : Nat)
    (sym : ∀ a b, g a b=g b a) (hU : U.Nodup)
    (D : List (List α)) (hD : D.Nodup) (hsub : D⊆family U g j) :
    (tagged D (fun p=>directChoices U g p root)).length≤2*(family U g (j+1)).length := by
  let Z := tagged D (fun p=>directChoices U g p root)
  let f : List α × (Bool × α) → List α × Bool := fun z=>(orient z.1 z.2.1++[z.2.2],z.2.1)
  let Y := tagged (family U g (j+1)) (fun _ => [false,true])
  have hZ : Z.Nodup := tagged_nodup _ _ hD (fun p _=>directChoices_nodup U g p root hU)
  have hf : (Z.map f).Nodup := map_nodup hZ (by
    rintro ⟨p,r,v⟩ hp ⟨q,r',w⟩ hq he
    have hr : r=r' := congrArg Prod.snd he
    subst r'
    obtain ⟨hpq,hvw⟩ := append_inj _ _ _ _ (congrArg Prod.fst he)
    have he' := congrArg (fun z=>orient z r) hpq
    rw [orient_inv,orient_inv] at he'
    change p=q at he'
    change v=w at hvw
    subst q; subst w; rfl)
  have hs : Z.map f⊆Y := by
    intro a ha
    obtain ⟨⟨p,r,w⟩,hp,rfl⟩ := List.mem_map.mp ha
    obtain ⟨hpD,hrw⟩ := mem_tagged.mp hp
    exact mem_tagged.mpr ⟨direct_valid U g p root j sym (hsub hpD) r w hrw,(mem_tagged.mp hrw).1⟩
  have hcard := hf.length_le_of_subset hs
  simp only [List.length_map,Y,tagged_const_len,List.length_cons,List.length_nil,Nat.zero_add,show 1+1=2 from rfl] at hcard
  simpa only [Z,Nat.mul_comm] using hcard

def cyclicChoices (U : List α) (g : α → α → Bool) (p : List α) (root : α) (j : Nat) : List (Nat × (Nat × α)) :=
  tagged (chords g p root j) (fun i => recuts g (rot p (i+1)) (outside U p) root)

theorem cyclicChoices_len (U : List α) (g : α → α → Bool) (p : List α) (root : α) (j : Nat) :
    (cyclicChoices U g p root j).length=(chords g p root j).length*(cutEdges g p (outside U p)).length := by
  simp only [cyclicChoices,tagged,List.length_flatMap,List.length_map,rotated_recuts_len]
  have h : ∀ xs : List Nat, (xs.map (fun _=>(cutEdges g p (outside U p)).length)).sum =
      xs.length*(cutEdges g p (outside U p)).length := by
    intro xs; induction xs with
    | nil => simp
    | cons a xs ih => simp [ih,Nat.add_mul,Nat.add_comm]
  exact h _

theorem cyclicChoices_nodup (U : List α) (g : α → α → Bool) (p : List α) (root : α) (j : Nat)
    (hU : U.Nodup) : (cyclicChoices U g p root j).Nodup := by
  exact tagged_nodup _ _ (filter_nodup _ _ (filter_nodup _ _ List.nodup_range))
    (fun i _ => recuts_nodup g _ _ root (outside_nodup hU))

theorem cyclic_valid (U : List α) (g : α → α → Bool) (p : List α) (root : α) (j : Nat)
    (sym : ∀ a b, g a b=g b a) (hp : p∈family U g j) (i r : Nat) (w : α)
    (hi : (i,r,w)∈cyclicChoices U g p root j) :
    shift (rot p (i+1)) (r+1)++[w]∈family U g (j+1) := by
  obtain ⟨hl,hs,hn,hwalk⟩ := (family_spec U g j p).mp hp
  obtain ⟨hc,hrw⟩ := mem_tagged.mp hi
  have hclosed := chord_valid g p root j i hl sym hwalk hc
  have hperm := rot_perm p (i+1)
  have hdisj : ∀ w∈outside U p, w∉rot p (i+1) := fun w hw he=>(mem_outside.mp hw).2 (hperm.mem_iff.mp he)
  obtain ⟨hW,hN⟩ := recut_valid g _ _ root hclosed (hperm.nodup_iff.mpr hn) hdisj r w hrw
  have hwU := (mem_outside.mp (List.mem_filter.mp (mem_tagged.mp hrw).2).1).1
  apply (family_spec U g (j+1) _).mpr
  refine ⟨by simp [shift_len,rot_len,hl],?_,hN,hW⟩
  intro x hx
  rcases List.mem_append.mp hx with hx | hx
  · exact hs (hperm.mem_iff.mp ((shift_perm _ _).mem_iff.mp hx))
  · simp at hx; subst x; exact hwU

-- The two index marks recover the entire input path and both edge endpoints.
theorem cyclic_tagged_bound (U : List α) (g : α → α → Bool) (root : α) (j : Nat)
    (sym : ∀ a b, g a b=g b a) (hU : U.Nodup)
    (R : List (List α)) (hR : R.Nodup) (hsub : R⊆family U g j) :
    (tagged R (fun p=>cyclicChoices U g p root j)).length≤j*(j+1)*(family U g (j+1)).length := by
  let Z := tagged R (fun p=>cyclicChoices U g p root j)
  let f : List α × (Nat × (Nat × α)) → List α × (Nat × Nat) := fun z=>
    (shift (rot z.1 (z.2.1+1)) (z.2.2.1+1)++[z.2.2.2],z.2.1,z.2.2.1)
  let I := tagged (List.range j) (fun _=>List.range (j+1))
  let Y := tagged (family U g (j+1)) (fun _=>I)
  have hZ : Z.Nodup := tagged_nodup _ _ hR (fun p _=>cyclicChoices_nodup U g p root j hU)
  have hf : (Z.map f).Nodup := map_nodup hZ (by
    rintro ⟨p,i,r,v⟩ hp ⟨q,i',r',w⟩ hq he
    have hi : i=i' := congrArg (fun z=>z.2.1) he
    have hr : r=r' := congrArg (fun z=>z.2.2) he
    subst i'; subst r'
    have hpi := (chord_range (mem_tagged.mp (mem_tagged.mp hp).2).1).1
    have hqi := (chord_range (mem_tagged.mp (mem_tagged.mp hq).2).1).1
    have hpl := ((family_spec U g j p).mp (hsub (mem_tagged.mp hp).1)).1
    have hql := ((family_spec U g j q).mp (hsub (mem_tagged.mp hq).1)).1
    obtain ⟨hpq,hvw⟩ := inverse_indices p q (i+1) (r+1) v w (by omega) (by omega) (congrArg Prod.fst he)
    subst q; subst w; rfl)
  have hs : Z.map f⊆Y := by
    intro a ha
    obtain ⟨⟨p,i,r,w⟩,hp,rfl⟩ := List.mem_map.mp ha
    obtain ⟨hpR,hirw⟩ := mem_tagged.mp hp
    have hpF := hsub hpR
    have hpl := ((family_spec U g j p).mp hpF).1
    obtain ⟨hi,hrw⟩ := mem_tagged.mp hirw
    have hi' := (chord_range hi).1
    have hr := List.mem_range.mp (mem_tagged.mp hrw).1
    rw [rot_len,hpl] at hr
    apply mem_tagged.mpr
    exact ⟨cyclic_valid U g p root j sym hpF i r w hirw,mem_tagged.mpr ⟨List.mem_range.mpr hi',List.mem_range.mpr hr⟩⟩
  have hcard := hf.length_le_of_subset hs
  simp only [List.length_map,Y,I,tagged_const_len,List.length_range] at hcard
  simpa only [Z,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hcard

theorem endpoint_chord_bound (U : List α) (g : α → α → Bool) (p : List α) (root : α) (j d : Nat)
    (hU : U.Nodup) (loop : ∀ a, g a a=false) (hp : p∈family U g j)
    (hdeg : ∀ v∈U, d≤(U.filter (g v)).length) :
    2*d ≤ j+(chords g p root j).length+(directChoices U g p root).length := by
  obtain ⟨hl,hs,hn,hw⟩ := (family_spec U g j p).mp hp
  have h0 : 0<p.length := by omega
  have hj : j<p.length := by omega
  have h0m := hs (show atV p root 0∈p by rw [atV_eq p root 0 h0]; exact List.getElem_mem h0)
  have hjm := hs (show atV p root j∈p by rw [atV_eq p root j hj]; exact List.getElem_mem hj)
  have h1 := hdeg _ h0m
  have h2 := hdeg _ hjm
  have h3 := inside_outside (g (atV p root 0)) U p hU
  have h4 := inside_outside (g (atV p root j)) U p hU
  rw [←left_count g p root j hl loop] at h3
  rw [←right_count g p root j hl loop] at h4
  have h5 := chord_overlap_count g p root j
  rw [direct_len U g p root j hl]
  omega

-- Weighted sum of the two literal families, with no assumption that
-- their images in the next path family are disjoint.
theorem combined_lower (xs : List β) (f : β → List γ) (g : β → List α) (a b c : Nat)
    (h : ∀ x∈xs, a≤b*(f x).length+c*(g x).length) :
    a*xs.length≤b*(tagged xs f).length+c*(tagged xs g).length := by
  induction xs with
  | nil => simp [tagged]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [tagged,List.flatMap_cons,List.length_append,List.length_map,
      List.length_cons,Nat.mul_add,Nat.mul_one] at ht ⊢
    omega

-- Stronger universal finite recurrence. If every path at level j has at
-- least b/c cut edges, its direct and cyclic extensions together force
-- (2d-j) b P_j <= (2b + c j(j+1)) P_(j+1). The theorem itself is a
-- literal path-count inequality, with no positivity or count oracle.
theorem cut_growth_all (U : List α) (g : α → α → Bool) (root : α) (j d b c : Nat)
    (hU : U.Nodup) (loop : ∀ a, g a a=false) (sym : ∀ a b, g a b=g b a)
    (hdeg : ∀ v∈U, d≤(U.filter (g v)).length)
    (hgood : ∀ p∈family U g j, b≤c*(cutEdges g p (outside U p)).length) :
    b*(2*d-j)*(family U g j).length ≤
      (2*b+c*j*(j+1))*(family U g (j+1)).length := by
  let F := family U g j
  let Q := (family U g (j+1)).length
  let E := (tagged F (fun p=>directChoices U g p root)).length
  let C := (tagged F (fun p=>cyclicChoices U g p root j)).length
  have hn := family_nodup U g j hU
  have he : E≤2*Q := direct_tagged_bound U g root j sym hU F hn (fun _ h=>h)
  have hc : C≤j*(j+1)*Q := cyclic_tagged_bound U g root j sym hU F hn (fun _ h=>h)
  have hsum : b*(2*d-j)*F.length≤b*E+c*C := by
    apply combined_lower
    intro p hp
    have hb := hgood p hp
    have hch := endpoint_chord_bound U g p root j d hU loop hp hdeg
    have hch' : 2*d-j≤(chords g p root j).length+(directChoices U g p root).length := by omega
    have hm := Nat.mul_le_mul_left b hch'
    rw [Nat.mul_add] at hm
    have hm' := Nat.mul_le_mul_right (chords g p root j).length hb
    have hh : b*(chords g p root j).length≤c*(cyclicChoices U g p root j).length := by
      rw [cyclicChoices_len]
      calc
        b*(chords g p root j).length ≤ (c*(cutEdges g p (outside U p)).length)*(chords g p root j).length := hm'
        _ = c*((chords g p root j).length*(cutEdges g p (outside U p)).length) := by ac_rfl
    omega
  calc
    b*(2*d-j)*F.length ≤ b*E+c*C := hsum
    _ ≤ b*(2*Q)+c*(j*(j+1)*Q) := Nat.add_le_add (Nat.mul_le_mul_left b he) (Nat.mul_le_mul_left c hc)
    _ = (2*b+c*j*(j+1))*Q := by rw [Nat.add_mul]; ac_rfl

def low (g : α → α → Bool) (S T : List α) (m n : Nat) : List α :=
  S.filter (fun v => !decide (m≤n*(T.filter (g v)).length))

theorem low_high_len (g : α → α → Bool) (S T : List α) (m n : Nat) :
    (high g S T m n).length+(low g S T m n).length=S.length := filter_partition S _

theorem high_small (m n h c : Nat) (hh : m*h≤n*c) (hc : n*n*c<m*m) : n*h<m := by
  have h1 := Nat.mul_le_mul_left n hh
  have h2 : m*(n*h)<m*m := calc
    m*(n*h) = n*(m*h) := by ac_rfl
    _ ≤ n*(n*c) := h1
    _ = n*n*c := by ac_rfl
    _ < m*m := hc
  exact Nat.lt_of_mul_lt_mul_left h2

theorem degree_split (f : α → Bool) (U S T : List α) (hU : U.Nodup)
    (cover : ∀ x∈U, x∈S ∨ x∈T) :
    (U.filter f).length≤(S.filter f).length+(T.filter f).length := by
  have hs : U.filter f⊆S.filter f++T.filter f := by
    intro x hx
    obtain ⟨hxu,hxf⟩ := List.mem_filter.mp hx
    rcases cover x hxu with h | h
    · exact List.mem_append_left _ (List.mem_filter.mpr ⟨h,hxf⟩)
    · exact List.mem_append_right _ (List.mem_filter.mpr ⟨h,hxf⟩)
  simpa using (filter_nodup f U hU).length_le_of_subset hs

-- A literal degree-retention theorem for both reservoirs. It uses no
-- connectivity or path-count oracle, only the full cut size and a cover.
theorem low_degree (U S T : List α) (g : α → α → Bool) (d m n : Nat)
    (hU : U.Nodup) (hS : S.Nodup) (hT : T.Nodup) (hsub : S⊆U)
    (cover : ∀ x∈U, x∈S ∨ x∈T) (hdeg : ∀ v∈U, d≤(U.filter (g v)).length)
    (hc : n*n*(cutEdges g S T).length<m*m)
    (v : α) (hv : v∈low g S T m n) :
    n*d < n*((low g S T m n).filter (g v)).length+2*m := by
  obtain ⟨hvS,hvL⟩ := List.mem_filter.mp hv
  have hvT : n*(T.filter (g v)).length<m := by simpa [Nat.not_le] using hvL
  have hh := high_small m n (high g S T m n).length (cutEdges g S T).length (high_cost g S T hS hT m n) hc
  have h1 := hdeg v (hsub hvS)
  have h2 := degree_split (g v) U S T hU cover
  let A := low g S T m n
  have hA : A.Nodup := filter_nodup _ _ hS
  have h3 := retain (g v) S A hA (fun x hx=>(List.mem_filter.mp hx).1)
  have h4 := low_high_len g S T m n
  change (high g S T m n).length+A.length=S.length at h4
  change (S.filter (g v)).length+A.length≤S.length+(A.filter (g v)).length at h3
  change n*d<n*(A.filter (g v)).length+2*m
  have h5 : d≤(A.filter (g v)).length+(T.filter (g v)).length+(high g S T m n).length := by omega
  have h6 := Nat.mul_le_mul_left n h5
  simp only [Nat.mul_add] at h6
  omega

theorem low_size (S T : List α) (g : α → α → Bool) (m n : Nat)
    (hS : S.Nodup) (hT : T.Nodup) (hc : n*n*(cutEdges g S T).length<m*m) :
    n*S.length < n*(low g S T m n).length+m := by
  have hh := high_small m n (high g S T m n).length (cutEdges g S T).length (high_cost g S T hS hT m n) hc
  have h := low_high_len g S T m n
  have he := congrArg (fun k=>n*k) h
  simp only [Nat.mul_add] at he
  omega

theorem outside_cover (U S : List α) : ∀ x∈U, x∈S ∨ x∈outside U S := by
  intro x hx
  by_cases hm : x∈S
  · exact Or.inl hm
  · exact Or.inr (mem_outside.mpr ⟨hx,hm⟩)

theorem two_reservoirs (U S : List α) (g : α → α → Bool) (d m n : Nat)
    (hU : U.Nodup) (hS : S.Nodup) (hsub : S⊆U)
    (sym : ∀ a b, g a b=g b a) (hdeg : ∀ v∈U, d≤(U.filter (g v)).length)
    (hc : n*n*(cutEdges g S (outside U S)).length<m*m) :
    let T := outside U S
    let A := low g S T m n
    let B := low g T S m n
    n*S.length < n*A.length+m ∧ n*T.length < n*B.length+m ∧
    (∀ v∈A, n*d<n*(A.filter (g v)).length+2*m) ∧
    (∀ v∈B, n*d<n*(B.filter (g v)).length+2*m) ∧
    (∀ v∈A, v∉B) := by
  dsimp only
  let T := outside U S
  have hT : T.Nodup := outside_nodup hU
  have htS : T⊆U := fun x hx=>(mem_outside.mp hx).1
  have hc' : n*n*(cutEdges g T S).length<m*m := by rw [←cut_reverse g S T hS hT sym]; exact hc
  refine ⟨low_size S T g m n hS hT hc,low_size T S g m n hT hS hc',?_,?_,?_⟩
  · intro v hv; exact low_degree U S T g d m n hU hS hT hsub (outside_cover U S) hdeg hc v hv
  · intro v hv; exact low_degree U T S g d m n hU hT hS htS (fun x hx=>(outside_cover U S x hx).symm) hdeg hc' v hv
  · intro v hva hvb
    have hs := (List.mem_filter.mp hva).1
    exact (mem_outside.mp (List.mem_filter.mp hvb).1).2 hs

-- Integer-cleared form of the positive Hamilton excess and the combined arm
-- length, with m/n the real boundary threshold.
theorem reservoir_arith (d j m n delta a : Int)
    (hn : 0<n) (h1 : 4*m<n*(2*d-j-1))
    (h2 : 3*m≤n*(j-d+1)) (h3 : n*(d-delta)≤2*m)
    (h4 : n*(j+1)<n*a+m) (h5 : a≤j+1) :
    0<2*delta-a ∧ 2*d≤(a-1)+delta := by
  have h6 := Int.mul_le_mul_of_nonneg_left h5 (show 0≤n by omega)
  have e1 : n*(2*d)=2*(n*d) := by ac_rfl
  have e2 : n*(2*delta)=2*(n*delta) := by ac_rfl
  have h7 : 0<n*(2*delta-a) := by
    simp only [Int.mul_sub,Int.mul_add,Int.mul_one,e1,e2] at h1 h3 h6 ⊢
    omega
  have h8 : n*(2*d-1)<n*((a-1)+delta) := by
    simp only [Int.mul_sub,Int.mul_add,Int.mul_one,e1,e2] at h2 h3 h4 ⊢
    omega
  exact ⟨Int.pos_of_mul_pos_right h7 (by omega),by
    have h := Int.lt_of_mul_lt_mul_left h8 (by omega)
    omega⟩

#print axioms cut_reverse
#print axioms high_cost
#print axioms chord_overlap_count
#print axioms chord_valid
#print axioms recut_valid
#print axioms cyclicChoices_len
#print axioms direct_tagged_bound
#print axioms cyclic_tagged_bound
#print axioms endpoint_chord_bound
#print axioms cut_growth_all
#print axioms two_reservoirs
#print axioms reservoir_arith
end CactusCut62
