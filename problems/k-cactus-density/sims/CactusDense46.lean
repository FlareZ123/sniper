import CactusHalf46

namespace CactusDense46
open CactusHalf46
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

variable {α β γ : Type} [BEq α] [LawfulBEq α]

-- Finite lists are the actual vertex and path families; all counts below are
-- list lengths with independently proved duplicate-freeness.
theorem filter_nodup (f : α → Bool) (xs : List α) (h : xs.Nodup) :
    (xs.filter f).Nodup := List.Sublist.nodup List.filter_sublist h

theorem map_nodup {xs : List β} {f : β → γ} (hn : xs.Nodup)
    (hi : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx,ht⟩ := List.nodup_cons.mp hn
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
      have hyx := hi y (by simp [hy]) x (by simp) he
      exact hx (hyx ▸ hy)
    · exact ih ht (fun a ha b hb => hi a (by simp [ha]) b (by simp [hb]))

theorem tagged_nodup (xs : List β) (f : β → List γ) (hn : xs.Nodup)
    (hf : ∀ x ∈ xs, (f x).Nodup) :
    (xs.flatMap fun x => (f x).map fun y => (x,y)).Nodup := by
  change List.Pairwise (· ≠ ·) _
  rw [List.pairwise_flatMap]
  constructor
  · intro x hx
    exact map_nodup (hf x hx) (fun a _ b _ he => (Prod.mk.inj he).2)
  · exact hn.imp (by
      intro x y hxy a ha b hb he
      obtain ⟨a',_,rfl⟩ := List.mem_map.mp ha
      obtain ⟨b',_,rfl⟩ := List.mem_map.mp hb
      exact hxy (Prod.mk.inj he).1)

def tagged (xs : List β) (f : β → List γ) : List (β × γ) :=
  xs.flatMap fun x => (f x).map fun y => (x,y)

theorem mem_tagged {xs : List β} {f : β → List γ} {x : β} {y : γ} :
    (x,y) ∈ tagged xs f ↔ x ∈ xs ∧ y ∈ f x := by
  simp [tagged, List.mem_flatMap, List.mem_map, Prod.mk.injEq, and_assoc]

theorem tagged_lower (xs : List β) (f : β → List γ) (b c : Nat)
    (h : ∀ x ∈ xs, b ≤ c*(f x).length) : b*xs.length ≤ c*(tagged xs f).length := by
  induction xs with
  | nil => simp [tagged]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [tagged, List.flatMap_cons, List.length_append, List.length_map,
      List.length_cons, Nat.mul_add, Nat.mul_one] at ht ⊢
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

-- Degree retained in a subset: losing at most its complement size.
theorem retain (f : α → Bool) (U B : List α) (hB : B.Nodup) (hs : B ⊆ U) :
    (U.filter f).length+B.length ≤ U.length+(B.filter f).length := by
  have h := (filter_nodup (fun x => !f x) B hB).length_le_of_subset
    (filter_subset (fun x => !f x) hs)
  have hU := filter_partition U f
  have hBB := filter_partition B f
  omega

def outside (U p : List α) : List α := U.filter fun v => ! p.contains v

theorem mem_outside {U p : List α} {v : α} : v ∈ outside U p ↔ v ∈ U ∧ v ∉ p := by
  simp [outside, List.contains_iff_mem]

theorem outside_nodup {U p : List α} (h : U.Nodup) : (outside U p).Nodup :=
  filter_nodup _ _ h

theorem outside_len (U p : List α) (hU : U.Nodup) (hp : p.Nodup) (hsub : p ⊆ U) :
    (outside U p).length+p.length=U.length := by
  let B := U.filter (fun x => p.contains x)
  have h1 : B ⊆ p := by intro x hx; exact List.contains_iff_mem.mp (List.mem_filter.mp hx).2
  have h2 : p ⊆ B := by intro x hx; exact List.mem_filter.mpr ⟨hsub hx,List.contains_iff_mem.mpr hx⟩
  have he : B.length=p.length := Nat.le_antisymm
    ((filter_nodup _ _ hU).length_le_of_subset h1) (hp.length_le_of_subset h2)
  have h := filter_partition U (fun x => p.contains x)
  change B.length+(outside U p).length=U.length at h
  omega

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
    simp only [outside, List.filter_filter]; congr 1; funext x; exact Bool.and_comm _ _
  rw [he] at h
  change B.length ≤ (p.filter f).length at hb
  change B.length+((outside U p).filter f).length=(U.filter f).length at h
  omega

-- All ordered words, then filter to literal rooted simple paths of exact length.
def words (U : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => U.flatMap (fun x => (words U n).map (List.cons x))

theorem words_spec (U : List α) (n : Nat) (p : List α) :
    p ∈ words U n ↔ p.length=n ∧ p ⊆ U := by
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

def family (U : List α) (g : α → α → Bool) (root : α) (j : Nat) : List (List α) :=
  (words U (j+1)).filter (fun p => (p.head? == some root) && nodupb p && walkb g p)

theorem family_spec (U : List α) (g : α → α → Bool) (root : α) (j : Nat) (p : List α) :
    p ∈ family U g root j ↔ p.length=j+1 ∧ p ⊆ U ∧ p.Nodup ∧
      Walk (fun a b => g a b=true) p ∧ p.head?=some root := by
  simp only [family,List.mem_filter,words_spec,Bool.and_eq_true,beq_iff_eq,nodupb_spec,walkb_spec]
  constructor
  · rintro ⟨⟨hl,hs⟩,⟨hr,hn⟩,hw⟩; exact ⟨hl,hs,hn,hw,hr⟩
  · rintro ⟨hl,hs,hn,hw,hr⟩; exact ⟨⟨hl,hs⟩,⟨hr,hn⟩,hw⟩

theorem family_nodup (U : List α) (g : α → α → Bool) (root : α) (j : Nat) (hU : U.Nodup) :
    (family U g root j).Nodup := filter_nodup _ _ (words_nodup U _ hU)

-- Total access with a fixed default; all uses of atV in rotations are in range.
def atV (p : List α) (root : α) (i : Nat) : α := p[i]?.getD root

def lastV (p : List α) (root : α) : α := p.getLast?.getD root

theorem atV_eq (p : List α) (root : α) (i : Nat) (hi : i<p.length) :
    atV p root i=p[i] := by simp [atV,List.getElem?_eq_getElem hi]

theorem atV_mem (p : List α) (root : α) (i : Nat) (hi : i<p.length) :
    atV p root i ∈ p := by rw [atV_eq p root i hi]; exact List.getElem_mem hi

theorem lastV_at (p : List α) (root : α) : lastV p root=atV p root (p.length-1) := by
  simp [lastV,atV,List.getLast?_eq_getElem?]

theorem lastV_some (p : List α) (root : α) (hp : 0<p.length) :
    p.getLast?=some (lastV p root) := by
  rw [lastV_at,List.getLast?_eq_getElem?]
  have hi : p.length-1<p.length := by omega
  simp [atV,List.getElem?_eq_getElem hi]

theorem lastV_mem (p : List α) (root : α) (hp : 0<p.length) : lastV p root∈p := by
  rw [lastV_at]; exact atV_mem p root _ (by omega)

theorem range_vertices (p : List α) (root : α) :
    (List.range p.length).map (atV p root) = p := by
  apply List.ext_getElem
  · simp
  · intro i h1 h2
    rw [List.getElem_map,List.getElem_range,atV_eq p root i h2]

def directChoices (U : List α) (g : α → α → Bool) (root : α) (p : List α) : List α :=
  (outside U p).filter (g (lastV p root))

def rotIndices (g : α → α → Bool) (root : α) (p : List α) : List Nat :=
  (List.range p.length).filter (fun i => g (lastV p root) (atV p root i))

def rotEnds (g : α → α → Bool) (root : α) (p : List α) : List α :=
  (rotIndices g root p).map (fun i => atV p root (i+1))

theorem rotIndices_len (g : α → α → Bool) (root : α) (p : List α) :
    (rotIndices g root p).length=(p.filter (g (lastV p root))).length := by
  have h := congrArg (List.filter (g (lastV p root))) (range_vertices p root)
  rw [List.filter_map] at h
  have hh := congrArg List.length h
  simp only [List.length_map] at hh
  exact hh

theorem rotIndex_bounds (g : α → α → Bool) (loop : ∀ x, g x x=false)
    (root : α) (p : List α) (i : Nat) (hi : i∈rotIndices g root p) :
    i+1<p.length ∧ g (lastV p root) (atV p root i)=true := by
  obtain ⟨hir,hg⟩ := List.mem_filter.mp hi
  have hil := List.mem_range.mp hir
  refine ⟨?_,hg⟩
  by_cases hn : i+1<p.length
  · exact hn
  · have he : i=p.length-1 := by omega
    rw [he,←lastV_at,loop] at hg
    contradiction

theorem rotEnds_nodup (g : α → α → Bool) (loop : ∀ x, g x x=false)
    (root : α) (p : List α) (hp : p.Nodup) : (rotEnds g root p).Nodup := by
  apply map_nodup (filter_nodup _ _ List.nodup_range)
  intro i hi j hj he
  have h1 := (rotIndex_bounds g loop root p i hi).1
  have h2 := (rotIndex_bounds g loop root p j hj).1
  rw [atV_eq p root (i+1) h1,atV_eq p root (j+1) h2] at he
  have h3 := hp.getElem_inj.mp he
  omega

theorem rotEnds_subset (g : α → α → Bool) (loop : ∀ x, g x x=false)
    (root : α) (p : List α) : rotEnds g root p ⊆ p := by
  intro v hv
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hv
  exact atV_mem p root (i+1) (rotIndex_bounds g loop root p i hi).1


theorem append_fresh (g : α → α → Bool) (root : α) (p : List α) (w : α)
    (hl : 0<p.length) (hn : p.Nodup) (hw : w∉p)
    (hwalk : Walk (fun a b => g a b=true) p) (he : g (lastV p root) w=true) :
    (p++[w]).Nodup ∧ Walk (fun a b => g a b=true) (p++[w]) := by
  constructor
  · rw [List.nodup_append]
    refine ⟨hn,by simp,?_⟩
    intro a ha b hb hab
    simp at hb; subst b; subst a; exact hw ha
  · apply (walk_append _ _ _).mpr
    refine ⟨hwalk,by simp [Walk],?_⟩
    intro a b ha hb
    simp at hb; subst b
    rw [lastV_some p root hl] at ha
    simp at ha; subst a; exact he

theorem direct_valid (U : List α) (g : α → α → Bool) (root : α) (j : Nat)
    (p : List α) (w : α) (hp : p∈family U g root j)
    (hw : w∈directChoices U g root p) : p++[w]∈family U g root (j+1) := by
  obtain ⟨hl,hs,hn,hwalk,hr⟩ := (family_spec U g root j p).mp hp
  obtain ⟨hw1,hw2⟩ := List.mem_filter.mp hw
  obtain ⟨hwU,hwP⟩ := mem_outside.mp hw1
  obtain ⟨hn',hw'⟩ := append_fresh g root p w (by omega) hn hwP hwalk hw2
  apply (family_spec U g root (j+1) _).mpr
  refine ⟨by simp [hl],?_,hn',hw',?_⟩
  · intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact hs hx
    · simp at hx; subst x; exact hwU
  · simp [List.head?_append,hr]

def rotPairs (U : List α) (g : α → α → Bool) (root : α) (p : List α) : List (α × Nat) :=
  tagged (outside U p) (fun w => (rotIndices g root p).filter (fun i => g w (atV p root (i+1))))

theorem rotPairs_nodup (U : List α) (g : α → α → Bool) (root : α) (p : List α)
    (hU : U.Nodup) : (rotPairs U g root p).Nodup := by
  apply tagged_nodup _ _ (outside_nodup hU)
  intro w _
  exact filter_nodup _ _ (filter_nodup _ _ List.nodup_range)

theorem rotPairs_lower (U : List α) (g : α → α → Bool) (root : α)
    (loop : ∀ x, g x x=false) (δ M : Nat) (p : List α)
    (hU : U.Nodup) (hn : p.Nodup) (hs : p ⊆ U) (hl : 0<p.length)
    (hdeg : ∀ v∈U, δ≤(U.filter (g v)).length)
    (hM : M+U.length≤2*δ) (hbad : 2*(directChoices U g root p).length<M) :
    M*(outside U p).length≤2*(rotPairs U g root p).length := by
  have h1 := hdeg (lastV p root) (hs (lastV_mem p root hl))
  have h2 := inside_outside (g (lastV p root)) U p hU
  rw [←rotIndices_len g root p] at h2
  change (U.filter (g (lastV p root))).length ≤ (rotIndices g root p).length + (directChoices U g root p).length at h2
  let E := rotEnds g root p
  have hE : E.length=(rotIndices g root p).length := by simp [E,rotEnds]
  have heN : E.Nodup := rotEnds_nodup g loop root p hn
  have heS : E ⊆ U := fun _ h => hs (rotEnds_subset g loop root p h)
  apply tagged_lower _ _ M 2
  intro w hw
  have hd := hdeg w (mem_outside.mp hw).1
  have hr := retain (g w) U E heN heS
  have hm : (E.filter (g w)).length=((rotIndices g root p).filter (fun i => g w (atV p root (i+1)))).length := by
    simp [E,rotEnds,List.filter_map,Function.comp_def]
  rw [hm,hE] at hr
  omega

theorem rot_last (p : List α) (r : Nat) (hr : r<p.length) :
    (rot p r).getLast?=p[r]? := by
  rw [rot,List.getLast?_append,List.getLast?_reverse,List.head?_drop,List.getElem?_eq_getElem hr]
  rfl

theorem rotation_walk (g : α → α → Bool) (root : α) (p : List α) (i : Nat)
    (loop : ∀ x, g x x=false) (sym : ∀ x y, g x y=g y x)
    (hw : Walk (fun a b => g a b=true) p) (hi : i∈rotIndices g root p) :
    Walk (fun a b => g a b=true) (rot p (i+1)) := by
  obtain ⟨hbound,hchord⟩ := rotIndex_bounds g loop root p i hi
  have hw0 : Walk (fun a b => g a b=true) (p.take (i+1) ++ p.drop (i+1)) := by simpa using hw
  obtain ⟨hpre,hsuf,_⟩ := (walk_append _ _ _).mp hw0
  apply (walk_append _ _ _).mpr
  refine ⟨hpre,walk_reverse _ (fun x y h => (sym y x).trans h) _ hsuf,?_⟩
  intro x y hx hy
  rw [List.getLast?_take] at hx
  simp only [Nat.succ_ne_zero,ite_false,Nat.add_sub_cancel] at hx
  have hidx : i<p.length := by omega
  rw [List.getElem?_eq_getElem hidx] at hx
  simp at hx
  rw [List.head?_reverse,List.getLast?_drop] at hy
  simp only [show ¬p.length≤i+1 by omega,ite_false] at hy
  rw [lastV_some p root (by omega)] at hy
  simp at hy
  subst x; subst y
  rw [sym]
  simpa [atV_eq p root i hidx] using hchord

theorem rot_valid (U : List α) (g : α → α → Bool) (root : α) (j : Nat)
    (loop : ∀ x, g x x=false) (sym : ∀ x y, g x y=g y x)
    (p : List α) (w : α) (i : Nat) (hp : p∈family U g root j)
    (hwi : (w,i)∈rotPairs U g root p) :
    rot p (i+1)++[w]∈family U g root (j+1) := by
  obtain ⟨hl,hs,hn,hwalk,hr⟩ := (family_spec U g root j p).mp hp
  obtain ⟨hw0,hi0⟩ := mem_tagged.mp hwi
  obtain ⟨hi,he⟩ := List.mem_filter.mp hi0
  obtain ⟨hwU,hwP⟩ := mem_outside.mp hw0
  have hbound := (rotIndex_bounds g loop root p i hi).1
  let q := rot p (i+1)
  have hqL : q.length=p.length := rot_len _ _
  have hqP : q.Perm p := rot_perm _ _
  have hqN := hqP.nodup_iff.mpr hn
  have hqW : Walk (fun a b => g a b=true) q := rotation_walk g root p i loop sym hwalk hi
  have hqLast : lastV q root=atV p root (i+1) := by
    unfold lastV atV
    rw [rot_last p (i+1) hbound]
  have he' : g (lastV q root) w=true := by rw [hqLast,sym]; exact he
  obtain ⟨hqN',hqW'⟩ := append_fresh g root q w (by omega) hqN (fun h => hwP (hqP.mem_iff.mp h)) hqW he'
  apply (family_spec U g root (j+1) _).mpr
  change (q++[w]).length=j+1+1 ∧ (q++[w])⊆U ∧ (q++[w]).Nodup ∧ Walk (fun a b => g a b=true) (q++[w]) ∧ (q++[w]).head?=some root
  refine ⟨by simp [hqL,hl],?_,hqN',hqW',?_⟩
  · intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact hs (hqP.mem_iff.mp hx)
    · simp at hx; subst x; exact hwU
  · have hh : q.head?=some root := by
      simp [q,rot,List.head?_append,List.head?_take,hr]
    simp [List.head?_append,hh]

theorem direct_inj (p q : List α) (v w : α) (h : p++[v]=q++[w]) : p=q ∧ v=w := by
  have h1 := congrArg List.dropLast h
  have h2 := congrArg List.getLast? h
  simp [List.getLast?_append] at h2
  simp at h1
  exact ⟨h1,h2⟩

theorem rotated_inj (p q : List α) (v w : α) (i : Nat)
    (hp : i+1≤p.length) (hq : i+1≤q.length)
    (h : rot p (i+1)++[v]=rot q (i+1)++[w]) : p=q ∧ v=w := by
  obtain ⟨h1,h2⟩ := direct_inj _ _ _ _ h
  have h3 := congrArg (fun z=>rot z (i+1)) h1
  rw [rot_inv p (i+1) hp,rot_inv q (i+1) hq] at h3
  exact ⟨h3,h2⟩

-- All direct extensions inject into the next literal path family.
theorem direct_family_bound (U : List α) (g : α → α → Bool) (root : α) (j : Nat)
    (D : List (List α)) (hU : U.Nodup) (hD : D.Nodup)
    (hsub : D⊆family U g root j) (M : Nat)
    (hgood : ∀ p∈D, M≤2*(directChoices U g root p).length) :
    M*D.length≤2*(family U g root (j+1)).length := by
  let Z := tagged D (directChoices U g root)
  let f : List α × α → List α := fun z=>z.1++[z.2]
  have hZ : Z.Nodup := tagged_nodup _ _ hD (fun p _=>filter_nodup _ _ (outside_nodup hU))
  have hf : (Z.map f).Nodup := map_nodup hZ (by
    intro a _ b _ he
    obtain ⟨hp,hw⟩ := direct_inj _ _ _ _ he
    exact Prod.ext hp hw)
  have hs : Z.map f⊆family U g root (j+1) := by
    intro q hq
    obtain ⟨⟨p,w⟩,hp,rfl⟩ := List.mem_map.mp hq
    obtain ⟨hpD,hw⟩ := mem_tagged.mp hp
    exact direct_valid U g root j p w (hsub hpD) hw
  have hcard := hf.length_le_of_subset hs
  simp only [List.length_map] at hcard
  exact Nat.le_trans (tagged_lower D _ M 2 hgood) (Nat.mul_le_mul_left 2 hcard)

-- Each rotated extension, marked by its cut index, injects into a product
-- of the next rooted path family and the finite vertex-index range.
theorem rotated_family_bound (U : List α) (g : α → α → Bool) (root : α) (j : Nat)
    (loop : ∀ x,g x x=false) (sym : ∀ x y,g x y=g y x)
    (R : List (List α)) (hU : U.Nodup) (hR : R.Nodup)
    (hsub : R⊆family U g root j) (M K : Nat)
    (hgood : ∀ p∈R, M*K≤2*(rotPairs U g root p).length) (hsize : j+1≤U.length) :
    M*K*R.length≤2*U.length*(family U g root (j+1)).length := by
  let Z := tagged R (rotPairs U g root)
  let f : List α × (α × Nat) → List α × Nat := fun z=>(rot z.1 (z.2.2+1)++[z.2.1],z.2.2)
  let Y := tagged (family U g root (j+1)) (fun _=>List.range U.length)
  have hZ : Z.Nodup := tagged_nodup _ _ hR (fun p _=>rotPairs_nodup U g root p hU)
  have hf : (Z.map f).Nodup := map_nodup hZ (by
    rintro ⟨p,v,i⟩ hp ⟨q,w,i'⟩ hq he
    have hi : i=i' := congrArg Prod.snd he
    subst i'
    have hp1 := (List.mem_filter.mp (mem_tagged.mp (mem_tagged.mp hp).2).2).1
    have hq1 := (List.mem_filter.mp (mem_tagged.mp (mem_tagged.mp hq).2).2).1
    have hb1 := (rotIndex_bounds g loop root p i hp1).1
    have hb2 := (rotIndex_bounds g loop root q i hq1).1
    obtain ⟨he1,he2⟩ := rotated_inj p q v w i (by omega) (by omega) (congrArg Prod.fst he)
    subst q; subst w; rfl)
  have hs : Z.map f⊆Y := by
    intro a ha
    obtain ⟨⟨p,w,i⟩,hp,rfl⟩ := List.mem_map.mp ha
    obtain ⟨hpR,hwi⟩ := mem_tagged.mp hp
    apply mem_tagged.mpr
    refine ⟨rot_valid U g root j loop sym p w i (hsub hpR) hwi,?_⟩
    have hi := (List.mem_filter.mp (mem_tagged.mp hwi).2).1
    have hb := (rotIndex_bounds g loop root p i hi).1
    have hl := ((family_spec U g root j p).mp (hsub hpR)).1
    apply List.mem_range.mpr
    change i<U.length
    omega
  have hcard := hf.length_le_of_subset hs
  simp only [List.length_map,Y,tagged_const_len,List.length_range] at hcard
  have hh := Nat.le_trans (tagged_lower R _ (M*K) 2 hgood) (Nat.mul_le_mul_left 2 hcard)
  simpa only [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hh

-- Main finite step: at every length below spanning, K fresh vertices and
-- positive degree excess M=2delta-|U| force at least K*M/(4|U|) growth.
theorem dense_step (U : List α) (g : α → α → Bool) (root : α) (j δ M : Nat)
    (hU : U.Nodup) (loop : ∀ x,g x x=false) (sym : ∀ x y,g x y=g y x)
    (hdeg : ∀ v∈U, δ≤(U.filter (g v)).length)
    (hM : M+U.length≤2*δ) (hj : j+1≤U.length) :
    M*(U.length-(j+1))*(family U g root j).length≤4*U.length*(family U g root (j+1)).length := by
  let F := family U g root j
  let good := fun p : List α => decide (M≤2*(directChoices U g root p).length)
  let D := F.filter good
  let R := F.filter (fun p=>!good p)
  let K := U.length-(j+1)
  let Q := (family U g root (j+1)).length
  have hn := family_nodup U g root j hU
  have hd := direct_family_bound U g root j D hU (filter_nodup _ _ hn)
    (fun p h=>(List.mem_filter.mp h).1) M (by
      intro p hp
      exact of_decide_eq_true (List.mem_filter.mp hp).2)
  have hr := rotated_family_bound U g root j loop sym R hU (filter_nodup _ _ hn)
    (fun p h=>(List.mem_filter.mp h).1) M K (by
      intro p hp
      obtain ⟨hpF,hbad⟩ := List.mem_filter.mp hp
      obtain ⟨hl,hs,hnp,_,_⟩ := (family_spec U g root j p).mp hpF
      have hb : 2*(directChoices U g root p).length<M := by
        simpa [good,Nat.not_le] using hbad
      have hc := rotPairs_lower U g root loop δ M p hU hnp hs (by omega) hdeg hM hb
      have hk := outside_len U p hU hnp hs
      have hk' : (outside U p).length=K := by simp only [K]; omega
      rwa [hk'] at hc) hj
  have hp := filter_partition F good
  change D.length+R.length=F.length at hp
  change M*D.length≤2*Q at hd
  change M*K*R.length≤2*U.length*Q at hr
  have hk : K≤U.length := Nat.sub_le _ _
  have hd' : M*K*D.length≤2*U.length*Q := calc
    M*K*D.length=K*(M*D.length) := by ac_rfl
    _≤K*(2*Q) := Nat.mul_le_mul_left K hd
    _≤U.length*(2*Q) := Nat.mul_le_mul_right (2*Q) hk
    _=2*U.length*Q := by ac_rfl
  change M*K*F.length≤4*U.length*Q
  rw [←hp,Nat.mul_add]
  have he : 4*U.length*Q=2*U.length*Q+2*U.length*Q := by
    rw [←Nat.add_mul,←Nat.add_mul]
  omega


def falling (n : Nat) : Nat → Nat
  | 0 => 1
  | j+1 => falling n j * (n-j)

theorem singleton_mem (U : List α) (g : α → α → Bool) (root : α) (hr : root∈U) :
    [root] ∈ family U g root 0 := by
  apply (family_spec U g root 0 [root]).mpr
  refine ⟨by simp,?_,by simp,by simp [Walk],by simp⟩
  intro x hx
  simp at hx; subst x; exact hr

theorem dense_path_count (U : List α) (g : α → α → Bool) (root : α) (δ M : Nat)
    (hU : U.Nodup) (hr : root∈U) (loop : ∀ x,g x x=false) (sym : ∀ x y,g x y=g y x)
    (hdeg : ∀ v∈U, δ≤(U.filter (g v)).length)
    (hM : M+U.length≤2*δ) (j : Nat) (hj : j+1≤U.length) :
    M^j * falling (U.length-1) j ≤ (4*U.length)^j*(family U g root j).length := by
  induction j with
  | zero =>
    have h := List.length_pos_of_mem (singleton_mem U g root hr)
    simp [falling]
    omega
  | succ j ih =>
    have hj' : j+1≤U.length := by omega
    have h1 := ih hj'
    have h2 := dense_step U g root j δ M hU loop sym hdeg hM hj'
    have hk : U.length-(j+1)=U.length-1-j := by omega
    let k := U.length-1-j
    have h3 := Nat.mul_le_mul_left (M*k) h1
    have h4 := Nat.mul_le_mul_left ((4*U.length)^j) h2
    rw [hk] at h4
    calc
      M^(j+1)*falling (U.length-1) (j+1) = (M*k)*(M^j*falling (U.length-1) j) := by
        simp only [Nat.pow_succ,falling,k]; ac_rfl
      _ ≤ (M*k)*((4*U.length)^j*(family U g root j).length) := h3
      _ = (4*U.length)^j*(M*k*(family U g root j).length) := by ac_rfl
      _ ≤ (4*U.length)^j*(4*U.length*(family U g root (j+1)).length) := h4
      _ = (4*U.length)^(j+1)*(family U g root (j+1)).length := by rw [Nat.pow_succ]; ac_rfl

-- A Hamilton path is exactly a rooted simple path with |U| vertices.
theorem dense_hamilton_count (U : List α) (g : α → α → Bool) (root : α) (δ M : Nat)
    (hU : U.Nodup) (hr : root∈U) (loop : ∀ x,g x x=false) (sym : ∀ x y,g x y=g y x)
    (hdeg : ∀ v∈U, δ≤(U.filter (g v)).length)
    (hM : M+U.length≤2*δ) :
    M^(U.length-1)*falling (U.length-1) (U.length-1) ≤
      (4*U.length)^(U.length-1)*(family U g root (U.length-1)).length := by
  have h := List.length_pos_of_mem hr
  exact dense_path_count U g root δ M hU hr loop sym hdeg hM _ (by omega)

theorem hamilton_spans (U : List α) (g : α → α → Bool) (root : α)
    (hU : U.Nodup) (p : List α) (hp : p∈family U g root (U.length-1)) :
    U ⊆ p := by
  obtain ⟨hl,hs,hn,_,_⟩ := (family_spec U g root _ p).mp hp
  have hpos : 0<U.length := by
    have hle := hn.length_le_of_subset hs
    omega
  have h := outside_len U p hU hn hs
  have hzero : (outside U p).length=0 := by omega
  have he := List.length_eq_zero_iff.mp hzero
  intro x hx
  by_cases hm : x∈p
  · exact hm
  · have hh : x∈outside U p := mem_outside.mpr ⟨hx,hm⟩
    rw [he] at hh
    contradiction

#print axioms family_spec
#print axioms family_nodup
#print axioms rotPairs_lower
#print axioms direct_family_bound
#print axioms rotated_family_bound
#print axioms dense_step
#print axioms dense_path_count
#print axioms dense_hamilton_count
#print axioms hamilton_spans
end CactusDense46
