import Std

/-! Independent cup-stacking tree model and private-leaf selector.
An incoming tree records the exact history of one final move into the target.
Leaves are initial cup labels; a join transfers the left stack onto the right.
The cover uses a permutation, not just a set cover. -/
namespace LeafTarget20

inductive Tree (V : Type) where
  | leaf : V → Tree V
  | join : Tree V → Tree V → Tree V
  deriving Repr

namespace Tree

def labels : Tree V → List V
  | .leaf x => [x]
  | .join a b => a.labels ++ b.labels

def root : Tree V → V
  | .leaf x => x
  | .join _ b => b.root

def mass (t : Tree V) : Nat := t.labels.length

def valid (d : V → V → Nat) : Tree V → Prop
  | .leaf _ => True
  | .join a b => a.valid d ∧ b.valid d ∧ d a.root b.root = a.mass

def map (f : V → W) : Tree V → Tree W
  | .leaf x => .leaf (f x)
  | .join a b => .join (a.map f) (b.map f)

@[simp] theorem labels_map (f : V → W) (t : Tree V) : (t.map f).labels = t.labels.map f := by
  induction t <;> simp [map, labels, *]
@[simp] theorem root_map (f : V → W) (t : Tree V) : (t.map f).root = f t.root := by
  induction t <;> simp [map, root, *]
@[simp] theorem mass_map (f : V → W) (t : Tree V) : (t.map f).mass = t.mass := by simp [mass]
@[simp] theorem mass_leaf (x : V) : (leaf x).mass = 1 := rfl
@[simp] theorem mass_join (a b : Tree V) : (join a b).mass = a.mass + b.mass := by simp [mass, labels]

theorem mass_pos (t : Tree V) : 0 < t.mass := by
  induction t <;> simp_all <;> omega

theorem root_mem (t : Tree V) : t.root ∈ t.labels := by
  induction t <;> simp_all [root, labels]

theorem valid_map_of (f : V → W) (d : V → V → Nat) (e : W → W → Nat) (t : Tree V)
    (hv : t.valid d) (he : ∀ x ∈ t.labels, ∀ y ∈ t.labels, e (f x) (f y) = d x y) :
    (t.map f).valid e := by
  induction t with
  | leaf x => trivial
  | join a b ia ib =>
    rcases hv with ⟨ha,hb,hm⟩
    have hl : ∀ x ∈ a.labels, ∀ y ∈ a.labels, e (f x) (f y) = d x y := by
      intro x hx y hy; exact he x (by simp [labels,hx]) y (by simp [labels,hy])
    have hr : ∀ x ∈ b.labels, ∀ y ∈ b.labels, e (f x) (f y) = d x y := by
      intro x hx y hy; exact he x (by simp [labels,hx]) y (by simp [labels,hy])
    refine ⟨ia ha hl, ib hb hr, ?_⟩
    rw [root_map, root_map, mass_map, he a.root (by simp [labels, root_mem]) b.root (by simp [labels, root_mem]), hm]

end Tree

def cover (gs : List (Tree V)) : List V := gs.flatMap Tree.labels

def incoming (d : V → V → Nat) (r : V) (t : Tree V) : Prop :=
  t.valid d ∧ d t.root r = t.mass

def Stackable (d : V → V → Nat) (r : V) (others : List V) : Prop :=
  ∃ gs : List (Tree V), (cover gs).Perm others ∧ ∀ t ∈ gs, incoming d r t

@[simp] theorem cover_nil : cover ([] : List (Tree V)) = [] := rfl
@[simp] theorem cover_cons (t : Tree V) (gs : List (Tree V)) : cover (t::gs) = t.labels ++ cover gs := rfl
@[simp] theorem cover_append (gs hs : List (Tree V)) : cover (gs++hs) = cover gs ++ cover hs := by simp [cover]
@[simp] theorem cover_map (f : V → W) (gs : List (Tree V)) : cover (gs.map (Tree.map f)) = (cover gs).map f := by
  induction gs <;> simp [*]
@[simp] theorem cover_leaves (vs : List V) : cover (vs.map Tree.leaf) = vs := by induction vs <;> simp [*, Tree.labels]

def old? : Sum O L → Option O
  | .inl x => some x
  | .inr _ => none

def oldOf (r : O) : Sum O L → O
  | .inl x => x
  | .inr _ => r

def isOld : Sum O L → Bool
  | .inl _ => true
  | .inr _ => false

def isNew : Sum O L → Bool := fun x => !isOld x

def dExt [DecidableEq L] (d : O → O → Nat) (r : O) : Sum O L → Sum O L → Nat
  | .inl x, .inl y => d x y
  | .inl x, .inr _ => d x r + 1
  | .inr _, .inl y => d r y + 1
  | .inr x, .inr y => if x = y then 0 else 2

-- A nontrivial legal tree of only new leaves cannot exist: its bottom merge
-- needs distance one, whereas every new-new distance is zero or two.
theorem new_only_leaf [DecidableEq L] (d : O → O → Nat) (r : O) (t : Tree (Sum O L))
    (hv : t.valid (dExt d r)) (hall : ∀ x ∈ t.labels, isOld x = false) : t.mass = 1 := by
  induction t with
  | leaf x => rfl
  | join a b ia ib =>
    rcases hv with ⟨ha,hb,hm⟩
    have hma := ia ha (fun x hx => hall x (by simp [Tree.labels,hx]))
    have hmb := ib hb (fun x hx => hall x (by simp [Tree.labels,hx]))
    have hxa := hall a.root (by simp [Tree.labels,Tree.root_mem])
    have hxb := hall b.root (by simp [Tree.labels,Tree.root_mem])
    rw [hma] at hm
    cases h1 : a.root <;> cases h2 : b.root <;> simp [h1,h2,isOld] at hxa hxb
    simp [dExt,h1,h2] at hm
    split at hm <;> omega

-- At the designated root, an internal singleton transfer involving a new
-- leaf is impossible when neither endpoint is the root.
theorem unit_edge_old [DecidableEq L] (d : O → O → Nat) (r : O)
    (hpos : ∀ x, x ≠ r → 0 < d x r ∧ 0 < d r x)
    {x y : Sum O L} (hx : x ≠ .inl r) (hy : y ≠ .inl r)
    (hd : dExt d r x y = 1) : isOld x = true ∧ isOld y = true := by
  cases x with
  | inl a =>
    cases y with
    | inl b => simp [isOld]
    | inr b =>
      have hp := (hpos a (by intro h; exact hx (congrArg Sum.inl h))).1
      simp [dExt] at hd
      omega
  | inr a =>
    cases y with
    | inl b =>
      have hp := (hpos b (by intro h; exact hy (congrArg Sum.inl h))).2
      simp [dExt] at hd
      omega
    | inr b =>
      simp [dExt] at hd
      split at hd <;> omega

-- Any valid incoming group at r with size at most three is either entirely
-- old or is a singleton. This handles both possible three-cup merge trees.
theorem root_group_old_or_single [DecidableEq L] (d : O → O → Nat) (r : O)
    (hpos : ∀ x, x ≠ r → 0 < d x r ∧ 0 < d r x) (hrr : d r r = 0)
    (t : Tree (Sum O L)) (hv : incoming (dExt d r) (.inl r) t)
    (hsize : t.mass ≤ 3) (hnr : ∀ x ∈ t.labels, x ≠ .inl r) :
    (∀ x ∈ t.labels, isOld x = true) ∨ ∃ l : L, t = .leaf (.inr l) := by
  cases t with
  | leaf x =>
    cases x with
    | inl a => left; simp [Tree.labels,isOld]
    | inr b => exact Or.inr ⟨b,rfl⟩
  | join a b =>
    left
    rcases hv with ⟨⟨ha,hb,hm⟩,hf⟩
    cases a with
    | leaf x =>
      have hr : b.root ≠ Sum.inl r := hnr b.root (by simp [Tree.labels,Tree.root_mem])
      have hx : x ≠ Sum.inl r := hnr x (by simp [Tree.labels])
      have hh := unit_edge_old d r hpos hx hr hm
      cases b with
      | leaf y => have hy : isOld y = true := hh.2; simp [Tree.labels,hh.1,hy]
      | join c e =>
        have hszc := Tree.mass_pos c; have hsze := Tree.mass_pos e
        simp at hsize
        cases c with
        | join c1 c2 => have p1 := Tree.mass_pos c1; have p2 := Tree.mass_pos c2; simp at hsize; omega
        | leaf y =>
          cases e with
          | join e1 e2 => have p1 := Tree.mass_pos e1; have p2 := Tree.mass_pos e2; simp at hsize; omega
          | leaf z =>
            have hj := unit_edge_old d r hpos (hnr y (by simp [Tree.labels])) (hnr z (by simp [Tree.labels])) hb.2.2
            simp [Tree.labels,hh.1,hj.1,hj.2]
    | join a1 a2 =>
      have hp1 := Tree.mass_pos a1; have hp2 := Tree.mass_pos a2; have hpb := Tree.mass_pos b
      simp at hsize
      cases a1 with
      | join c e => have hc := Tree.mass_pos c; have he := Tree.mass_pos e; simp at hsize; omega
      | leaf x =>
        cases a2 with
        | join c e => have hc := Tree.mass_pos c; have he := Tree.mass_pos e; simp at hsize; omega
        | leaf y =>
          cases b with
          | join c e => have hc := Tree.mass_pos c; have he := Tree.mass_pos e; simp at hsize; omega
          | leaf z =>
            have hj := unit_edge_old d r hpos (hnr x (by simp [Tree.labels])) (hnr y (by simp [Tree.labels])) ha.2.2
            have hz : isOld z = true := by
              cases z with
              | inl v => rfl
              | inr l => simp [dExt,Tree.root,hrr] at hf
            simp [Tree.labels,hj.1,hj.2,hz]


theorem filterMap_old_eq_map (r : O) (xs : List (Sum O L))
    (h : ∀ x ∈ xs, isOld x = true) : xs.filterMap old? = xs.map (oldOf r) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    cases x <;> simp [isOld] at hx
    simp [old?,oldOf,ht]

theorem old_tree_project [DecidableEq L] (d : O → O → Nat) (r : O)
    (t : Tree (Sum O L)) (ht : incoming (dExt d r) (.inl r) t)
    (ho : ∀ x ∈ t.labels, isOld x = true) : incoming d r (t.map (oldOf r)) := by
  refine ⟨Tree.valid_map_of (oldOf r) _ _ _ ht.1 ?_, ?_⟩
  · intro x hx y hy
    have hox := ho x hx; have hoy := ho y hy
    cases x <;> cases y <;> simp [isOld] at hox hoy
    rfl
  · rw [Tree.root_map, Tree.mass_map]
    have hroot := ho t.root t.root_mem
    cases hr : t.root <;> simp [hr,isOld] at hroot
    simpa [hr,oldOf,dExt] using ht.2

theorem project_forest [DecidableEq L] (d : O → O → Nat) (r : O)
    (hpos : ∀ x, x ≠ r → 0 < d x r ∧ 0 < d r x) (hrr : d r r = 0)
    (hcap : ∀ x, d x r ≤ 3) (gs : List (Tree (Sum O L)))
    (hlegal : ∀ t ∈ gs, incoming (dExt d r) (.inl r) t)
    (hnr : ∀ x ∈ cover gs, x ≠ Sum.inl r) :
    ∃ hs : List (Tree O), cover hs = (cover gs).filterMap old? ∧ ∀ t ∈ hs, incoming d r t := by
  induction gs with
  | nil => exact ⟨[],rfl,by simp⟩
  | cons g gs ih =>
    obtain ⟨hs,hcover,hleg⟩ := ih (fun t ht => hlegal t (by simp [ht])) (fun x hx => hnr x (by simp [hx]))
    have hg := hlegal g (by simp)
    have hmass : g.mass ≤ 3 := by
      rw [← hg.2]
      cases h : g.root with
      | inl a => exact hcap a
      | inr b => simp [dExt,hrr]
    rcases root_group_old_or_single d r hpos hrr g hg hmass (fun x hx => hnr x (by simp [hx])) with ho | ⟨l,hl⟩
    · refine ⟨g.map (oldOf r)::hs, ?_, ?_⟩
      · rw [cover_cons,cover_cons,List.filterMap_append,Tree.labels_map,← filterMap_old_eq_map r g.labels ho,hcover]
      · intro t ht; simp only [List.mem_cons] at ht
        rcases ht with rfl | ht
        · exact old_tree_project d r g hg ho
        · exact hleg t ht
    · refine ⟨hs, ?_, hleg⟩
      rw [hl,cover_cons,hcover]
      rfl

theorem filterMap_old_lists (vs : List O) (ls : List L) :
    ((vs.map Sum.inl : List (Sum O L)) ++ ls.map Sum.inr).filterMap old? = vs := by
  have h1 : (vs.map Sum.inl : List (Sum O L)).filterMap old? = vs := by
    induction vs with
    | nil => rfl
    | cons x xs ih => rw [List.map_cons,List.filterMap_cons]; exact congrArg (List.cons x) ih
  have h2 : (ls.map Sum.inr : List (Sum O L)).filterMap old? = [] := by
    induction ls with
    | nil => rfl
    | cons x xs ih => rw [List.map_cons,List.filterMap_cons]; exact ih
  rw [List.filterMap_append,h1,h2,List.append_nil]

-- Exact preservation at the old target. This statement has arbitrary finite
-- lists of old non-target labels and private leaf labels.
theorem root_preservation [DecidableEq L] (d : O → O → Nat) (r : O)
    (hpos : ∀ x, x ≠ r → 0 < d x r ∧ 0 < d r x) (hrr : d r r = 0)
    (hcap : ∀ x, d x r ≤ 3) (vs : List O) (ls : List L) (hnr : r ∉ vs) :
    Stackable (dExt d r) (.inl r) ((vs.map Sum.inl : List (Sum O L)) ++ ls.map Sum.inr) ↔
    Stackable d r vs := by
  constructor
  · rintro ⟨gs,hperm,hlegal⟩
    have hn : ∀ x ∈ cover gs, x ≠ Sum.inl r := by
      intro x hx he; subst x
      have hm := hperm.mem_iff.mp hx
      simp [hnr] at hm
    obtain ⟨hs,hc,hl⟩ := project_forest d r hpos hrr hcap gs hlegal hn
    refine ⟨hs,?_,hl⟩
    rw [hc,← filterMap_old_lists vs ls]
    exact hperm.filterMap old?
  · rintro ⟨hs,hperm,hlegal⟩
    let gs : List (Tree (Sum O L)) := hs.map (Tree.map Sum.inl) ++ (ls.map Sum.inr).map Tree.leaf
    refine ⟨gs, ?_, ?_⟩
    · dsimp [gs]
      rw [cover_append,cover_map,cover_leaves]
      exact (hperm.map Sum.inl).append_right _
    · intro t ht
      simp only [gs,List.mem_append,List.mem_map] at ht
      rcases ht with ⟨s,hs',rfl⟩ | ⟨a,⟨l,hl,rfl⟩,rfl⟩
      · have hv := hlegal s hs'
        exact ⟨Tree.valid_map_of Sum.inl d (dExt d r) s hv.1 (by intros; rfl), by simpa [dExt] using hv.2⟩
      · exact ⟨trivial,by simp [dExt,Tree.root,hrr]⟩

def oldCount (xs : List (Sum O L)) : Nat := xs.countP isOld
def newCount (xs : List (Sum O L)) : Nat := xs.countP isNew

theorem count_sum (xs : List (Sum O L)) : oldCount xs + newCount xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [oldCount,newCount,List.countP_cons,isNew,isOld] at ih ⊢ <;> omega

theorem target_not_root_has_old [DecidableEq L] (d : O → O → Nat) (r : O)
    (hpos : ∀ x, x ≠ r → 0 < d r x) (t : Sum O L) (ht : t ≠ .inl r)
    (g : Tree (Sum O L)) (hg : incoming (dExt d r) t g) : 0 < oldCount g.labels := by
  by_cases hn : 0 < oldCount g.labels
  · exact hn
  exfalso
  have hc : oldCount g.labels = 0 := by omega
  have hall : ∀ x ∈ g.labels, isOld x = false := by
    intro x hx
    have h := List.countP_eq_zero.mp hc x hx
    cases x <;> simp [isOld] at h ⊢
  have hm := new_only_leaf d r g hg.1 hall
  have hr := hall g.root g.root_mem
  have hfinal := hg.2
  rw [hm] at hfinal
  cases hroot : g.root <;> simp [hroot,isOld] at hr
  cases t with
  | inl a =>
    have hp := hpos a (by intro h; exact ht (congrArg Sum.inl h))
    simp [hroot,dExt] at hfinal
    omega
  | inr l => simp [hroot,dExt] at hfinal; split at hfinal <;> omega

theorem global_bound [DecidableEq L] (d : O → O → Nat) (r : O)
    (hpos : ∀ x, x ≠ r → 0 < d r x) (hcap : ∀ x y, dExt (L:=L) d r x y ≤ 6)
    (t : Sum O L) (ht : t ≠ .inl r) (gs : List (Tree (Sum O L)))
    (hlegal : ∀ g ∈ gs, incoming (dExt d r) t g) :
    newCount (cover gs) ≤ 5 * oldCount (cover gs) := by
  induction gs with
  | nil => simp [oldCount,newCount]
  | cons g gs ih =>
    have hrest := ih (fun x hx => hlegal x (by simp [hx]))
    have hg := hlegal g (by simp)
    have h1 := target_not_root_has_old d r hpos t ht g hg
    have h2 := hcap g.root t
    rw [hg.2] at h2
    have hc := count_sum g.labels
    have h3 : newCount g.labels ≤ 5 * oldCount g.labels := by
      change g.labels.length ≤ 6 at h2
      omega
    simp only [cover_cons,oldCount,newCount,List.countP_append] at hrest h3 ⊢
    omega

theorem erase_count_lower [BEq V] (p : V → Bool) (x : V) (xs : List V) :
    xs.countP p ≤ (xs.erase x).countP p + 1 := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    rw [List.erase_cons]
    split <;> simp only [List.countP_cons] <;> cases p y <;> simp_all <;> omega

theorem count_lists (vs : List O) (ls : List L) :
    oldCount ((vs.map Sum.inl : List (Sum O L)) ++ ls.map Sum.inr) = vs.length ∧
    newCount ((vs.map Sum.inl : List (Sum O L)) ++ ls.map Sum.inr) = ls.length := by
  have h1 : oldCount (vs.map Sum.inl : List (Sum O L)) = vs.length := by induction vs <;> simp [oldCount,List.countP_cons,isOld, *]
  have h2 : oldCount (ls.map Sum.inr : List (Sum O L)) = 0 := by induction ls <;> simp [oldCount,isOld, *]
  have h3 : newCount (vs.map Sum.inl : List (Sum O L)) = 0 := by induction vs <;> simp [newCount,isNew,isOld, *]
  have h4 : newCount (ls.map Sum.inr : List (Sum O L)) = ls.length := by induction ls <;> simp [newCount,isNew,isOld, *]
  simp only [oldCount,newCount,List.countP_append] at h1 h2 h3 h4 ⊢
  omega

theorem private_leaf_selector [DecidableEq O] [DecidableEq L]
    (d : O → O → Nat) (r : O)
    (hpos : ∀ x, x ≠ r → 0 < d x r ∧ 0 < d r x) (hrr : d r r = 0)
    (hrcap : ∀ x, d x r ≤ 3) (hcap : ∀ x y, dExt (L:=L) d r x y ≤ 6)
    (vs : List O) (ls : List L) (hnr : r ∉ vs) (hlarge : 5 * (vs.length+1) + 2 ≤ ls.length) :
    let all : List (Sum O L) := ((r::vs).map Sum.inl) ++ ls.map Sum.inr
    (∀ t, Stackable (dExt d r) t (all.erase t) → t = .inl r) ∧
    ((∃ t ∈ all, Stackable (dExt d r) t (all.erase t)) ↔ Stackable d r vs) := by
  intro all
  have hc := count_lists (r::vs) ls
  have ho : oldCount all = vs.length+1 := hc.1
  have hn : newCount all = ls.length := hc.2
  have only : ∀ t, Stackable (dExt d r) t (all.erase t) → t = .inl r := by
    intro t hstack
    by_cases hne : t = .inl r
    · exact hne
    exfalso
    obtain ⟨gs,hperm,hlegal⟩ := hstack
    have hbound := global_bound d r (fun x hx => (hpos x hx).2) hcap t hne gs hlegal
    have hpo : oldCount (cover gs) = oldCount (all.erase t) := hperm.countP_eq isOld
    have hpn : newCount (cover gs) = newCount (all.erase t) := hperm.countP_eq isNew
    have hsub : oldCount (all.erase t) ≤ oldCount all := List.erase_sublist.countP_le
    have hlow : newCount all ≤ newCount (all.erase t) + 1 := erase_count_lower isNew t all
    omega
  have hrErase : all.erase (.inl r) = (vs.map Sum.inl : List (Sum O L)) ++ ls.map Sum.inr := by simp [all]
  refine ⟨only,?_⟩
  constructor
  · rintro ⟨t,ht,hs⟩
    have h := only t hs
    subst t
    rw [hrErase] at hs
    exact (root_preservation d r hpos hrr hrcap vs ls hnr).mp hs
  · intro hs
    refine ⟨.inl r, by simp [all], ?_⟩
    rw [hrErase]
    exact (root_preservation d r hpos hrr hrcap vs ls hnr).mpr hs

#print axioms root_group_old_or_single
#print axioms root_preservation
#print axioms global_bound
#print axioms private_leaf_selector


-- Sequential game: each list entry is one occupied stack (its root is the
-- current position and its mass the cup count). Reordering does not move cups.
-- The legal merge is exactly the source's full-stack transfer. For a graph
-- metric d x x = 0, the positive mass equality forces different endpoints.
inductive Play (d : V → V → Nat) : List (Tree V) → List (Tree V) → Prop where
  | refl (a) : Play d a a
  | reorder {a b} : a.Perm b → Play d a b
  | merge (a b : Tree V) (rest : List (Tree V)) :
      d a.root b.root = a.mass → Play d (a::b::rest) (.join a b::rest)
  | trans {a b c} : Play d a b → Play d b c → Play d a c

theorem cover_perm {a b : List (Tree V)} (h : a.Perm b) : (cover a).Perm (cover b) := by
  induction h with
  | nil => exact List.Perm.refl _
  | cons x _ ih => exact ih.append_left x.labels
  | swap x y l =>
    simpa [List.append_assoc] using (List.perm_append_comm (l₁:=y.labels) (l₂:=x.labels)).append_right (cover l)
  | trans _ _ i j => exact i.trans j

theorem play_preserves_labels {d : V → V → Nat} {a b} (h : Play d a b) : (cover a).Perm (cover b) := by
  induction h with
  | refl a => exact List.Perm.refl _
  | reorder hp => exact cover_perm hp
  | merge a b rest _ => simp [Tree.labels,List.append_assoc]
  | trans _ _ i j => exact i.trans j

theorem play_preserves_valid {d : V → V → Nat} {a b} (h : Play d a b)
    (hv : ∀ t ∈ a, t.valid d) : ∀ t ∈ b, t.valid d := by
  induction h with
  | refl a => exact hv
  | reorder hp => exact fun t ht => hv t (hp.mem_iff.mpr ht)
  | merge a b rest hm =>
    intro t ht
    simp only [List.mem_cons] at ht
    rcases ht with rfl | ht
    · exact ⟨hv a (by simp),hv b (by simp),hm⟩
    · exact hv t (by simp [ht])
  | trans _ _ i j => exact j (i hv)

theorem play_append {d : V → V → Nat} {a b} (h : Play d a b) (rest : List (Tree V)) :
    Play d (a++rest) (b++rest) := by
  induction h with
  | refl a => exact .refl _
  | reorder hp => exact .reorder (hp.append_right rest)
  | merge a b tail hm => exact .merge a b (tail++rest) hm
  | trans _ _ i j => exact .trans i j

theorem build_tree (d : V → V → Nat) (t : Tree V) (hv : t.valid d) :
    Play d (t.labels.map Tree.leaf) [t] := by
  induction t with
  | leaf x => exact .refl _
  | join a b ia ib =>
    rcases hv with ⟨ha,hb,hm⟩
    simp only [Tree.labels,List.map_append]
    have h1 := play_append (ia ha) (b.labels.map Tree.leaf)
    have h2 : Play d ([a]++b.labels.map Tree.leaf) (b.labels.map Tree.leaf++[a]) := .reorder List.perm_append_comm
    have h3 := play_append (ib hb) [a]
    have h4 : Play d [b,a] [a,b] := .reorder (.swap a b [])
    exact .trans h1 (.trans h2 (.trans h3 (.trans h4 (.merge a b [] hm))))

def Tree.branches : Tree V → List (Tree V)
  | .leaf _ => []
  | .join a b => a :: b.branches

theorem branches_labels (t : Tree V) : cover t.branches ++ [t.root] = t.labels := by
  induction t <;> simp [Tree.branches,Tree.labels,Tree.root,List.append_assoc, *]

theorem branches_legal (d : V → V → Nat) (t : Tree V) (hv : t.valid d) :
    ∀ g ∈ t.branches, incoming d t.root g := by
  induction t with
  | leaf x => simp [Tree.branches]
  | join a b ia ib =>
    rcases hv with ⟨ha,hb,hm⟩
    intro g hg
    simp only [Tree.branches,List.mem_cons] at hg
    rcases hg with rfl | hg
    · exact ⟨ha,hm⟩
    · exact ib hb g hg

def assemble (r : V) : List (Tree V) → Tree V
  | [] => .leaf r
  | g::gs => .join g (assemble r gs)

@[simp] theorem assemble_root (r : V) (gs : List (Tree V)) : (assemble r gs).root = r := by
  induction gs <;> simp [assemble,Tree.root, *]
@[simp] theorem assemble_labels (r : V) (gs : List (Tree V)) : (assemble r gs).labels = cover gs ++ [r] := by
  induction gs <;> simp [assemble,Tree.labels,List.append_assoc, *]

theorem assemble_valid (d : V → V → Nat) (r : V) (gs : List (Tree V))
    (hv : ∀ g ∈ gs, incoming d r g) : (assemble r gs).valid d := by
  induction gs with
  | nil => trivial
  | cons g gs ih =>
    have hg := hv g (by simp)
    refine ⟨hg.1, ih (fun t ht => hv t (by simp [ht])), ?_⟩
    simpa using hg.2

-- Exact equivalence between the incoming-cover definition and sequential
-- full-stack merges from one cup per listed vertex. With a nodup vertex
-- enumeration, label conservation ensures distinct occupied positions.
theorem stackable_iff_play (d : V → V → Nat) (r : V) (vs : List V) :
    Stackable d r vs ↔ ∃ t : Tree V, t.root = r ∧ Play d ((r::vs).map Tree.leaf) [t] := by
  constructor
  · rintro ⟨gs,hp,hv⟩
    let t := assemble r gs
    refine ⟨t,assemble_root r gs,?_⟩
    have hh : t.labels.Perm (r::vs) := by
      rw [assemble_labels]
      exact (List.perm_append_singleton r (cover gs)).trans (hp.cons r)
    exact .trans (.reorder (hh.symm.map Tree.leaf)) (build_tree d t (assemble_valid d r gs hv))
  · rintro ⟨t,hr,play⟩
    have hlabels := play_preserves_labels play
    rw [cover_leaves,cover_cons,cover_nil,List.append_nil] at hlabels
    have hv := play_preserves_valid play (fun g hg => by
      obtain ⟨x,_,rfl⟩ := List.mem_map.mp hg; trivial) t (by simp)
    refine ⟨t.branches,?_,?_⟩
    · have hp := hlabels.symm
      rw [← branches_labels,hr] at hp
      exact ((List.perm_append_singleton r (cover t.branches)).symm.trans hp).cons_inv
    · simpa [hr] using branches_legal d t hv

#print axioms stackable_iff_play


def Winning (d : V → V → Nat) (r : V) (all : List V) : Prop :=
  ∃ t : Tree V, t.root = r ∧ Play d (all.map Tree.leaf) [t]

theorem winning_iff_cover [BEq V] [LawfulBEq V] (d : V → V → Nat) (r : V) (all : List V)
    (hr : r ∈ all) : Winning d r all ↔ Stackable d r (all.erase r) := by
  have hp := (List.perm_cons_erase hr).map Tree.leaf
  rw [stackable_iff_play]
  constructor <;> rintro ⟨t,ht,hs⟩
  · exact ⟨t,ht,.trans (.reorder hp.symm) hs⟩
  · exact ⟨t,ht,.trans (.reorder hp) hs⟩

-- Literal some-target equivalence in the sequential game.
theorem private_leaf_selector_game [DecidableEq O] [DecidableEq L]
    (d : O → O → Nat) (r : O)
    (hpos : ∀ x, x ≠ r → 0 < d x r ∧ 0 < d r x) (hrr : d r r = 0)
    (hrcap : ∀ x, d x r ≤ 3) (hcap : ∀ x y, dExt (L:=L) d r x y ≤ 6)
    (vs : List O) (ls : List L) (hnr : r ∉ vs) (hlarge : 5 * (vs.length+1) + 2 ≤ ls.length) :
    let all : List (Sum O L) := ((r::vs).map Sum.inl) ++ ls.map Sum.inr
    (∀ t ∈ all, Winning (dExt d r) t all → t = .inl r) ∧
    ((∃ t ∈ all, Winning (dExt d r) t all) ↔ Winning d r (r::vs)) := by
  intro all
  obtain ⟨ho,he⟩ := private_leaf_selector d r hpos hrr hrcap hcap vs ls hnr hlarge
  refine ⟨fun t ht h => ho t ((winning_iff_cover (dExt d r) t all ht).mp h), ?_⟩
  change (∃ t ∈ all, Winning (dExt d r) t all) ↔ (∃ t : Tree O, t.root = r ∧ Play d ((r::vs).map Tree.leaf) [t])
  rw [← stackable_iff_play]
  constructor
  · rintro ⟨t,ht,hwin⟩
    exact he.mp ⟨t,ht,(winning_iff_cover (dExt d r) t all ht).mp hwin⟩
  · intro hstack
    obtain ⟨t,ht,hs⟩ := he.mpr hstack
    exact ⟨t,ht,(winning_iff_cover (dExt d r) t all ht).mpr hs⟩

#print axioms private_leaf_selector_game

end LeafTarget20
