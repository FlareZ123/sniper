import BaseCost49

/-! Independent strengthened fixed-base regular-set theorem.
    Uses the pinned small-motion saturation theorem of BaseCost49. -/
namespace BaseCost42
open BaseCost49
universe u
variable {X : Type u}

noncomputable def sel {α : Type u} (l : List α) (P : α → Prop) : List α := by
  classical
  exact l.filter (fun x => decide (P x))

@[simp] theorem mem_sel {α : Type u} {l : List α} {P : α → Prop} {x : α} :
    x ∈ sel l P ↔ x ∈ l ∧ P x := by
  classical
  simp [sel]

theorem sel_nodup {α : Type u} {l : List α} (h : l.Nodup) (P : α → Prop) : (sel l P).Nodup := by
  classical
  exact h.sublist (List.filter_sublist ..)

theorem sel_le {α : Type u} (l : List α) (P : α → Prop) : (sel l P).length ≤ l.length := by
  classical
  exact List.length_filter_le ..

theorem sel_empty {α : Type u} {l : List α} {P : α → Prop} (h : ∀ x ∈ l, ¬ P x) : sel l P = [] := by
  cases he : sel l P with
  | nil => rfl
  | cons x xs =>
    have hm : x ∈ sel l P := by rw [he]; simp
    exact False.elim (h x (mem_sel.mp hm).1 (mem_sel.mp hm).2)

theorem list_eq_length {α : Type u} {l r : List α} (hl : l.Nodup) (hr : r.Nodup)
    (he : ∀ x, x ∈ l ↔ x ∈ r) : l.length = r.length := by
  exact ((List.perm_ext_iff_of_nodup hl hr).mpr he).length_eq

theorem map_length_bound {α β : Type u} (l : List α) (r : List β) (f : α → β)
    (hn : l.Nodup) (hi : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b)
    (hs : ∀ a ∈ l, f a ∈ r) : l.length ≤ r.length := by
  have hnd := nodup_map_on (f := f) hn hi
  have hsub : l.map f ⊆ r := by
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    exact hs a ha
  simpa using hnd.length_le_of_subset hsub

theorem sum_map_bound {α : Type u} (l : List α) (f : α → Nat) (M : Nat)
    (h : ∀ x ∈ l, f x ≤ M) : (l.map f).sum ≤ l.length * M := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul]
    omega

theorem sum_map_eq {α : Type u} (l : List α) (f : α → Nat) (M : Nat)
    (h : ∀ x ∈ l, f x = M) : (l.map f).sum = l.length * M := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [hx,ht,Nat.succ_mul,Nat.add_comm]

structure Action (X : Type u) where
  pts : List X
  pts_nd : pts.Nodup
  pts_all : ∀ x, x ∈ pts
  elts : List (Perm X)
  elts_nd : elts.Nodup
  hid : id ∈ elts
  hmul : ∀ f g, f ∈ elts → g ∈ elts → f ∘ g ∈ elts
  hinv : ∀ f, f ∈ elts → ∃ q, q ∈ elts ∧ (∀ x, f (q x) = x) ∧ (∀ x, q (f x) = x)

variable (G : Action X)

theorem Action.inj {f : Perm X} (hf : f ∈ G.elts) : IsInj f := by
  obtain ⟨q,_,_,hq⟩ := G.hinv f hf
  intro x y he
  have hh := congrArg q he
  simpa [hq] using hh

def Setwise (f : Perm X) (A : List X) : Prop := ∀ x, x ∈ A ↔ f x ∈ A

def Regular (A : List X) : Prop := ∀ f ∈ G.elts, Setwise f A → f = id

def IsBase (B : List X) : Prop := Base (fun f => f ∈ G.elts) B

noncomputable def Action.orbit (x : X) : List X := sel G.pts (fun y => ∃ f ∈ G.elts, f x = y)

@[simp] theorem mem_orbit {x y : X} : y ∈ G.orbit x ↔ ∃ f ∈ G.elts, f x = y := by
  simp [Action.orbit,G.pts_all]

theorem orbit_nd (x : X) : (G.orbit x).Nodup := sel_nodup G.pts_nd _

theorem orbit_self (x : X) : x ∈ G.orbit x := (mem_orbit G).mpr ⟨id,G.hid,rfl⟩

theorem orbit_pos (x : X) : 0 < (G.orbit x).length := by
  have hx := orbit_self G x
  cases h : G.orbit x with
  | nil => simp [h] at hx
  | cons y ys => simp

theorem orbit_closed {x y : X} (hy : y ∈ G.orbit x) {f : Perm X} (hf : f ∈ G.elts) : f y ∈ G.orbit x := by
  obtain ⟨g,hg,rfl⟩ := (mem_orbit G).mp hy
  exact (mem_orbit G).mpr ⟨f ∘ g, G.hmul f g hf hg, rfl⟩

noncomputable def Action.fiber (x y : X) : List (Perm X) := sel G.elts (fun g => g x = y)

@[simp] theorem mem_fiber {x y : X} {g : Perm X} : g ∈ G.fiber x y ↔ g ∈ G.elts ∧ g x = y := by
  simp [Action.fiber]

theorem fiber_nd (x y : X) : (G.fiber x y).Nodup := sel_nodup G.elts_nd _

theorem fiber_pos (x : X) : 0 < (G.fiber x x).length := by
  have hx : id ∈ G.fiber x x := (mem_fiber G).mpr ⟨G.hid,rfl⟩
  cases h : G.fiber x x with
  | nil => simp [h] at hx
  | cons f fs => simp

theorem fiber_len {x y : X} (hy : y ∈ G.orbit x) : (G.fiber x y).length = (G.fiber x x).length := by
  obtain ⟨f,hf,he⟩ := (mem_orbit G).mp hy
  obtain ⟨q,hq,hfq,hqf⟩ := G.hinv f hf
  apply Nat.le_antisymm
  · apply map_length_bound _ _ (fun g => q ∘ g) (fiber_nd G x y)
    · intro a ha b hb hh
      funext z
      have hh' := congrFun hh z
      exact G.inj hq hh'
    · intro g hg
      obtain ⟨hg',hgy⟩ := (mem_fiber G).mp hg
      apply (mem_fiber G).mpr
      refine ⟨G.hmul q g hq hg', ?_⟩
      change q (g x) = x
      rw [hgy,← he,hqf]
  · apply map_length_bound _ _ (fun g => f ∘ g) (fiber_nd G x x)
    · intro a ha b hb hh
      funext z
      exact G.inj hf (congrFun hh z)
    · intro g hg
      obtain ⟨hg',hgy⟩ := (mem_fiber G).mp hg
      apply (mem_fiber G).mpr
      refine ⟨G.hmul f g hf hg', ?_⟩
      change f (g x) = y
      rw [hgy,he]

theorem fiber_partition_nd (x : X) (ys : List X) (hy : ys.Nodup) :
    (ys.flatMap (G.fiber x)).Nodup := by
  induction ys with
  | nil => simp
  | cons y ys ih =>
    simp only [List.nodup_cons] at hy
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨fiber_nd G x y,ih hy.2,?_⟩
    intro f hf g hg he
    subst g
    obtain ⟨z,hz,hfz⟩ := List.mem_flatMap.mp hg
    have e1 := (mem_fiber G).mp hf
    have e2 := (mem_fiber G).mp hfz
    exact hy.1 (by rwa [← e1.2,e2.2])

theorem orbit_fiber_count (x : X) : G.elts.length = (G.orbit x).length * (G.fiber x x).length := by
  let l := (G.orbit x).flatMap (G.fiber x)
  have he : G.elts.length = l.length := by
    apply list_eq_length G.elts_nd (fiber_partition_nd G x _ (orbit_nd G x))
    intro f
    constructor
    · intro hf
      exact List.mem_flatMap.mpr ⟨f x,(mem_orbit G).mpr ⟨f,hf,rfl⟩,(mem_fiber G).mpr ⟨hf,rfl⟩⟩
    · intro hf
      obtain ⟨y,hy,hfy⟩ := List.mem_flatMap.mp hf
      exact ((mem_fiber G).mp hfy).1
  rw [he]
  unfold l
  rw [List.length_flatMap]
  exact sum_map_eq _ _ _ (fun y hy => fiber_len G hy)

theorem bad_image_count (x : X) (D : List X) :
    (sel G.elts (fun g => g x ∈ D)).length ≤ D.length * (G.fiber x x).length := by
  let ys := sel (G.orbit x) (fun y => y ∈ D)
  let fs := ys.flatMap (G.fiber x)
  have hsub : sel G.elts (fun g => g x ∈ D) ⊆ fs := by
    intro g hg
    obtain ⟨hg',hD⟩ := mem_sel.mp hg
    exact List.mem_flatMap.mpr ⟨g x,mem_sel.mpr ⟨(mem_orbit G).mpr ⟨g,hg',rfl⟩,hD⟩,(mem_fiber G).mpr ⟨hg',rfl⟩⟩
  have h1 := (sel_nodup G.elts_nd _).length_le_of_subset hsub
  have h2 : fs.length = ys.length * (G.fiber x x).length := by
    unfold fs
    rw [List.length_flatMap]
    exact sum_map_eq _ _ _ (fun y hy => fiber_len G (mem_sel.mp hy).1)
  have h3 : ys.length ≤ D.length := (sel_nodup (orbit_nd G x) _).length_le_of_subset (fun y hy => (mem_sel.mp hy).2)
  rw [h2] at h1
  exact Nat.le_trans h1 (Nat.mul_le_mul_right _ h3)

theorem sum_mul_map {α : Type u} (l : List α) (f : α → Nat) (b : Nat) :
    b * (l.map f).sum = (l.map (fun x => b*f x)).sum := by
  induction l with
  | nil => simp
  | cons x l ih => simp [Nat.mul_add,ih]

theorem translate_avoid (B D : List X) (b : Nat) (hb : 0 < b) (hlen : B.length ≤ b)
    (hl : ∀ x ∈ B, b * D.length < (G.orbit x).length) :
    ∃ g ∈ G.elts, ∀ x ∈ B, g x ∉ D := by
  classical
  apply Classical.byContradiction
  intro hn
  have hn' : ∀ g ∈ G.elts, ∃ x ∈ B, g x ∈ D := by
    intro g hg
    apply Classical.byContradiction
    intro hno
    apply hn
    refine ⟨g,hg,?_⟩
    intro x hx hmem
    exact hno ⟨x,hx,hmem⟩
  let bad := fun x => sel G.elts (fun g => g x ∈ D)
  have hs : G.elts ⊆ B.flatMap bad := by
    intro g hg
    obtain ⟨x,hx,hgx⟩ := hn' g hg
    exact List.mem_flatMap.mpr ⟨x,hx,mem_sel.mpr ⟨hg,hgx⟩⟩
  have hcount := G.elts_nd.length_le_of_subset hs
  have hbad : ∀ x ∈ B, b * (bad x).length ≤ G.elts.length - 1 := by
    intro x hx
    have h1 := Nat.mul_le_mul_left b (bad_image_count G x D)
    have h2 := Nat.mul_lt_mul_of_pos_right (hl x hx) (fiber_pos G x)
    have h3 := orbit_fiber_count G x
    rw [← h3] at h2
    rw [← Nat.mul_assoc] at h1
    change b * (bad x).length ≤ _ at h1
    omega
  have hsum := sum_mul_map B (fun x => (bad x).length) b
  rw [List.length_flatMap] at hcount
  have h4 := Nat.mul_le_mul_left b hcount
  rw [hsum] at h4
  have h5 := sum_map_bound B (fun x => b*(bad x).length) (G.elts.length-1) hbad
  have h6 := Nat.mul_le_mul_right (G.elts.length-1) hlen
  have hpos : 0 < G.elts.length := by
    have hh := G.hid
    cases he : G.elts with
    | nil => simp [he] at hh
    | cons f fs => simp
  have hlt : b * (G.elts.length-1) < b*G.elts.length :=
    Nat.mul_lt_mul_of_pos_left (by omega) hb
  omega

theorem mono_steps (f : Nat → Nat) (hf : ∀ i, f i < f (i+1)) {i j : Nat} (h : i ≤ j) : f i ≤ f j := by
  induction j with
  | zero =>
    have he : i=0 := by omega
    simpa [he]
  | succ j ih =>
    by_cases he : i=j+1
    · simp [he]
    · have h' : i ≤ j := by omega
      exact Nat.le_trans (ih h') (Nat.le_of_lt (hf j))

theorem gap_exists (v : List Nat) (b : Nat) (hlen : v.length ≤ b)
    (L : Nat → Nat) (hL : ∀ i, L i < L (i+1)) :
    ∃ i : Fin (b+1), ∀ x ∈ v, x ≤ L i.val ∨ L (i.val+1) < x := by
  classical
  apply Classical.byContradiction
  intro h
  have h' : ∀ i : Fin (b+1), ∃ x, x∈v ∧ L i.val < x ∧ x ≤ L (i.val+1) := by
    intro i
    apply Classical.byContradiction
    intro hno
    apply h
    refine ⟨i, ?_⟩
    intro x hx
    by_cases he : x≤L i.val
    · exact Or.inl he
    · apply Or.inr
      have hlt : L i.val < x := by omega
      by_cases hlast : x≤L (i.val+1)
      · exact False.elim (hno ⟨x,hx,hlt,hlast⟩)
      · omega
  let f : Fin (b+1) → Nat := fun i => Classical.choose (h' i)
  have hf : ∀ i : Fin (b+1), f i ∈ v ∧ L i.val < f i ∧ f i ≤ L (i.val+1) := by
    intro i
    exact Classical.choose_spec (h' i)
  have hi : ∀ i j : Fin (b+1), f i=f j → i=j := by
    intro i j he
    apply Fin.ext
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · have h1 := mono_steps L hL (show i.val+1 ≤ j.val by omega)
      have h2 := (hf i).2.2
      have h3 := (hf j).2.1
      omega
    · have h1 := mono_steps L hL (show j.val+1 ≤ i.val by omega)
      have h2 := (hf j).2.2
      have h3 := (hf i).2.1
      omega
  have hc := map_length_bound (List.finRange (b+1)) v f (List.nodup_finRange _) (fun i _ j _ he => hi i j he) (fun i _ => (hf i).1)
  simp only [List.length_finRange] at hc
  omega

theorem base_translate {B : List X} (hB : IsBase G B) {p : Perm X} (hp : p ∈ G.elts) : IsBase G (B.map p) := by
  intro f g hf hg he
  have hh : f ∘ p = g ∘ p := hB _ _ (G.hmul f p hf hp) (G.hmul g p hg hp) (fun x hx => he (p x) (List.mem_map.mpr ⟨x,hx,rfl⟩))
  obtain ⟨q,hq,hpq,hqp⟩ := G.hinv p hp
  funext x
  have he' := congrFun hh (q x)
  simpa [Function.comp_apply,hpq] using he'

theorem split_base {B : List X} (hB : IsBase G B) {S T : List X}
    (hcover : ∀ x ∈ B, x ∈ S ++ T) : IsBase G (S ++ T) := by
  intro f g hf hg he
  exact hB f g hf hg (fun x hx => he x (hcover x hx))

theorem base_image_bound {B U A : List X} (hB : IsBase G B)
    {P : List (Perm X)} (hnd : P.Nodup) (hP : ∀ f ∈ P, f ∈ G.elts)
    (himage : ∀ f ∈ P, ∀ x ∈ B, f x ∈ U ++ A) : P.length ≤ (U.length + A.length) ^ B.length := by
  have h := map_length_bound P (tuples (U++A) B.length) (fun f => B.map f) hnd
    (fun f hf g hg he => hB f g (hP f hf) (hP g hg) (List.map_inj_left.mp he))
    (fun f hf => map_mem_tuples B (U++A) f (himage f hf))
  simpa [tuples_length] using h


theorem setwise_id (A : List X) : Setwise id A := fun _ => Iff.rfl

theorem setwise_mul {f g : Perm X} {A : List X} (hf : Setwise f A) (hg : Setwise g A) :
    Setwise (f ∘ g) A := fun x => (hg x).trans (hf (g x))

theorem setwise_inv {f q : Perm X} {A : List X} (hf : Setwise f A) (hp : ∀ x, f (q x) = x) :
    Setwise q A := by
  intro x
  have h := (hf (q x)).symm
  simpa [hp] using h

noncomputable def Action.stab (A : List X) : Action X where
  pts := G.pts
  pts_nd := G.pts_nd
  pts_all := G.pts_all
  elts := sel G.elts (fun g => Setwise g A)
  elts_nd := sel_nodup G.elts_nd _
  hid := mem_sel.mpr ⟨G.hid,setwise_id A⟩
  hmul := by
    intro f g hf hg
    obtain ⟨hf',hfa⟩ := mem_sel.mp hf
    obtain ⟨hg',hga⟩ := mem_sel.mp hg
    exact mem_sel.mpr ⟨G.hmul f g hf' hg',setwise_mul hfa hga⟩
  hinv := by
    intro f hf
    obtain ⟨hf',hfa⟩ := mem_sel.mp hf
    obtain ⟨q,hq,hfq,hqf⟩ := G.hinv f hf'
    exact ⟨q,mem_sel.mpr ⟨hq,setwise_inv hfa hfq⟩,hfq,hqf⟩

@[simp] theorem mem_stab {A : List X} {f : Perm X} : f ∈ (G.stab A).elts ↔ f ∈ G.elts ∧ Setwise f A := by
  change f ∈ sel G.elts _ ↔ _
  exact mem_sel

theorem regular_of_small_stab {A : List X} (h : (G.stab A).elts.length ≤ 1) : Regular G A := by
  intro f hf hfa
  by_cases he : f=id
  · exact he
  · have hn : ([id,f] : List (Perm X)).Nodup := by simp [Ne.symm he]
    have hs : ([id,f] : List (Perm X)) ⊆ (G.stab A).elts := by
      intro z hz
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at hz
      rcases hz with rfl | rfl
      · exact (G.stab A).hid
      · exact (mem_stab G).mpr ⟨hf,hfa⟩
    have hh := hn.length_le_of_subset hs
    simp at hh
    omega

theorem half_fix (x : X) {g : Perm X} (hg : g ∈ G.elts) (hm : g x ≠ x) :
    2 * (sel G.elts (fun f => f x = x)).length ≤ G.elts.length := by
  let P := sel G.elts (fun f => f x = x)
  let Q := P.map (fun f => g ∘ f)
  have hp : P.Nodup := sel_nodup G.elts_nd _
  have hq : Q.Nodup := nodup_map_on (f := fun f => g ∘ f) hp (by
    intro a ha b hb he
    funext y
    exact G.inj hg (congrFun he y))
  have hn : (P++Q).Nodup := by
    rw [List.nodup_append]
    refine ⟨hp,hq,?_⟩
    intro a ha b hb he
    subst b
    obtain ⟨f,hf,hfa⟩ := List.mem_map.mp hb
    have hfx := (mem_sel.mp hf).2
    have hax := (mem_sel.mp ha).2
    have hx := congrFun hfa x
    change g (f x) = a x at hx
    rw [hfx,hax] at hx
    exact hm hx
  have hs : P++Q ⊆ G.elts := by
    intro f hf
    rcases List.mem_append.mp hf with h | h
    · exact (mem_sel.mp h).1
    · obtain ⟨q,hq,rfl⟩ := List.mem_map.mp h
      exact G.hmul g q hg (mem_sel.mp hq).1
  have hh := hn.length_le_of_subset hs
  simp only [List.length_append,Q,List.length_map] at hh
  change 2*P.length ≤ G.elts.length
  omega

theorem remove_fixed {f : Perm X} {x : X} {A : List X} (hinj : IsInj f)
    (hx : x ∉ A) (hf : f x = x) (h : Setwise f (x::A)) : Setwise f A := by
  intro y
  by_cases hy : y=x
  · subst y
    simp [hf,hx]
  · have hfy : f y ≠ x := by
      intro he
      exact hy (hinj (he.trans hf.symm))
    have hh := h y
    simpa [hy,hfy] using hh

noncomputable def exceptions (A : List X) : List X :=
  sel G.pts (fun x => x ∉ A ∧ ∃ f ∈ G.elts, Setwise f (x::A) ∧ f x ≠ x)

@[simp] theorem mem_exceptions {A : List X} {x : X} : x ∈ exceptions G A ↔
    x ∉ A ∧ ∃ f ∈ G.elts, Setwise f (x::A) ∧ f x ≠ x := by
  simp [exceptions,G.pts_all]

theorem exception_preimage {A : List X} {x : X} {f : Perm X} (hf : f ∈ G.elts)
    (h : Setwise f (x::A)) (hm : f x ≠ x) : ∃ y ∈ A, f y = x := by
  obtain ⟨q,hq,hfq,hqf⟩ := G.hinv f hf
  have he : f (q x) = x := hfq x
  have hy : q x ∈ x::A := (h (q x)).mpr (by rw [he]; simp)
  rcases List.mem_cons.mp hy with hqx | ha
  · rw [hqx] at he
    exact False.elim (hm he)
  · exact ⟨q x,ha,he⟩

structure ImageData (G : Action X) (U C S : List X) (b : Nat) : Prop where
  base : IsBase G (S++C)
  len : (S++C).length = b
  small : ∀ f ∈ G.elts, ∀ x ∈ S, f x ∈ U

theorem partial_image_bound {U C S A : List X} {b : Nat} (h : ImageData G U C S b) :
    (sel G.elts (fun f => ∀ x ∈ C, f x ∈ A)).length ≤ (U.length+A.length)^b := by
  rw [← h.len]
  apply base_image_bound G h.base (sel_nodup G.elts_nd _)
  · intro f hf
    exact (mem_sel.mp hf).1
  · intro f hf x hx
    obtain ⟨hg,hc⟩ := mem_sel.mp hf
    rcases List.mem_append.mp hx with hs | hc'
    · exact List.mem_append_left _ (h.small f hg x hs)
    · exact List.mem_append_right _ (hc x hc')

theorem exceptions_bound {U C1 C2 S1 S2 A : List X} {b : Nat}
    (h1 : ImageData G U C1 S1 b) (h2 : ImageData G U C2 S2 b)
    (hc1 : C1 ⊆ A) (hc2 : C2 ⊆ A) (hd : ∀ x ∈ C1, x ∉ C2) :
    (exceptions G A).length ≤ 2*(U.length+A.length)^b := by
  classical
  let W := exceptions G A
  let P1 := sel G.elts (fun f => ∀ x ∈ C1, f x ∈ A)
  let P2 := sel G.elts (fun f => ∀ x ∈ C2, f x ∈ A)
  have hchoice : ∀ x ∈ W, ∃ f ∈ G.elts, Setwise f (x::A) ∧ f x ≠ x := by
    intro x hx
    exact ((mem_exceptions G).mp hx).2
  let w : X → Perm X := fun x => if h : x ∈ W then Classical.choose (hchoice x h) else id
  have hw : ∀ x ∈ W, w x ∈ G.elts ∧ Setwise (w x) (x::A) ∧ w x x ≠ x := by
    intro x hx
    simp only [w,dite_eq_left hx]
    exact Classical.choose_spec (hchoice x hx)
  have hs : ∀ x ∈ W, w x ∈ P1++P2 := by
    intro x hx
    obtain ⟨hf,hfset,hm⟩ := hw x hx
    obtain ⟨y,hy,hyx⟩ := exception_preimage G hf hfset hm
    have hmaps : ∀ z ∈ A, z ≠ y → w x z ∈ A := by
      intro z hz hzy
      have hz' := (hfset z).mp (List.mem_cons_of_mem _ hz)
      rcases List.mem_cons.mp hz' with he | ha
      · exact False.elim (hzy (G.inj hf (he.trans hyx.symm)))
      · exact ha
    by_cases hcy : y ∈ C1
    · apply List.mem_append_right
      exact mem_sel.mpr ⟨hf,fun z hz => hmaps z (hc2 hz) (by intro he; subst z; exact hd y hcy hz)⟩
    · apply List.mem_append_left
      exact mem_sel.mpr ⟨hf,fun z hz => hmaps z (hc1 hz) (by intro he; subst z; exact hcy hz)⟩
  have hi : ∀ x ∈ W, ∀ y ∈ W, w x = w y → x=y := by
    intro x hx y hy he
    obtain ⟨f,hf,hfx⟩ := exception_preimage G (hw x hx).1 (hw x hx).2.1 (hw x hx).2.2
    have hfy := (hw y hy).2.1 f
    have hm := hfy.mp (List.mem_cons_of_mem _ hf)
    rw [← he,hfx] at hm
    rcases List.mem_cons.mp hm with heq | ha
    · exact heq
    · exact False.elim (((mem_exceptions G).mp hx).1 ha)
  have hn : W.Nodup := sel_nodup G.pts_nd _
  have h := map_length_bound W (P1++P2) w hn hi hs
  have ha := partial_image_bound G (A:=A) h1
  have hb := partial_image_bound G (A:=A) h2
  change P1.length ≤ _ at ha
  change P2.length ≤ _ at hb
  simp only [List.length_append] at h
  change W.length ≤ _
  omega


noncomputable def exterior (F : List X) (f : Perm X) : List X :=
  sel G.pts (fun x => x ∉ F ∧ f x ≠ x)

@[simp] theorem mem_exterior {F : List X} {f : Perm X} {x : X} : x ∈ exterior G F f ↔ x ∉ F ∧ f x ≠ x := by
  simp [exterior,G.pts_all]

-- If the remaining stabilizer is large enough to have a nonidentity member,
-- move a point outside the forbidden set and the exceptional list, and halve it.
theorem extend_regular (K : Action X) {F U C1 C2 S1 S2 : List X} {b a M : Nat}
    (hKG : ∀ f ∈ K.elts, f ∈ G.elts)
    (h1 : ImageData G U C1 S1 b) (h2 : ImageData G U C2 S2 b)
    (hd : ∀ x ∈ C1, x ∉ C2)
    (hM : a + 2*(U.length+a)^b ≤ M)
    (hmotion : ∀ f ∈ K.elts, f ≠ id → M < (exterior G F f).length)
    (n : Nat) (A : List X) (hnd : A.Nodup) (hout : ∀ x ∈ A, x ∉ F)
    (hc1 : C1 ⊆ A) (hc2 : C2 ⊆ A)
    (hlen : A.length+n ≤ a) (hstab : (K.stab A).elts.length ≤ 2^n) :
    ∃ B, B.Nodup ∧ (∀ x ∈ B, x ∉ F) ∧ Regular K B ∧ B.length ≤ a := by
  induction n generalizing A with
  | zero =>
    exact ⟨A,hnd,hout,regular_of_small_stab K (by simpa using hstab),by omega⟩
  | succ n ih =>
    classical
    by_cases hreg : Regular K A
    · exact ⟨A,hnd,hout,hreg,by omega⟩
    · have hnot : ∃ f ∈ (K.stab A).elts, f ≠ id := by
        apply Classical.byContradiction
        intro hn
        apply hreg
        intro f hf hs
        apply Classical.byContradiction
        intro hne
        exact hn ⟨f,(mem_stab K).mpr ⟨hf,hs⟩,hne⟩
      obtain ⟨f,hf,hne⟩ := hnot
      have hfK := ((mem_stab K).mp hf).1
      have hl := hmotion f hfK hne
      have hw := exceptions_bound G h1 h2 hc1 hc2 hd
      have hp := Nat.pow_le_pow_left (show U.length+A.length ≤ U.length+a by omega) b
      have he : ∃ x ∈ exterior G F f, x ∉ A ∧ x ∉ exceptions G A := by
        apply Classical.byContradiction
        intro hn
        have hs : exterior G F f ⊆ A++exceptions G A := by
          intro x hx
          by_cases ha : x ∈ A
          · exact List.mem_append_left _ ha
          · apply List.mem_append_right
            apply Classical.byContradiction
            intro hw
            exact hn ⟨x,hx,ha,hw⟩
        have hle := (sel_nodup G.pts_nd _).length_le_of_subset hs
        change (exterior G F f).length ≤ _ at hle
        simp only [List.length_append] at hle
        omega
      obtain ⟨x,hx,hxa,hxw⟩ := he
      obtain ⟨hxF,hfx⟩ := (mem_exterior G).mp hx
      have hh := half_fix (K.stab A) x hf hfx
      have hs : (K.stab (x::A)).elts ⊆ sel (K.stab A).elts (fun g => g x=x) := by
        intro g hg
        obtain ⟨hgK,hgset⟩ := (mem_stab K).mp hg
        have hgx : g x=x := by
          apply Classical.byContradiction
          intro hn
          exact hxw ((mem_exceptions G).mpr ⟨hxa,g,hKG g hgK,hgset,hn⟩)
        have hgA := remove_fixed (K.inj hgK) hxa hgx hgset
        exact mem_sel.mpr ⟨(mem_stab K).mpr ⟨hgK,hgA⟩,hgx⟩
      have hle := (K.stab (x::A)).elts_nd.length_le_of_subset hs
      have hnew : (K.stab (x::A)).elts.length ≤ 2^n := by
        rw [Nat.pow_succ] at hstab
        omega
      apply ih (x::A) (List.nodup_cons.mpr ⟨hxa,hnd⟩)
      · intro y hy
        rcases List.mem_cons.mp hy with rfl | hy
        · exact hxF
        · exact hout y hy
      · intro y hy
        exact List.mem_cons_of_mem _ (hc1 hy)
      · intro y hy
        exact List.mem_cons_of_mem _ (hc2 hy)
      · simp only [List.length_cons]
        omega
      · exact hnew

-- A finite invariant exceptional region plus the small-motion saturation
-- property forces all remaining nonidentity stabilizers to have large motion.
theorem residual_motion {F R : List X} {M : Nat} (hR : Regular G R)
    (hF : ∀ f ∈ G.elts, ∀ x, x ∈ F ↔ f x ∈ F)
    (hsat : ∀ f ∈ G.elts, ∀ D : List X, D.Nodup → D.length ≤ M →
       (∀ x, x ∈ D ↔ x ∉ F ∧ f x ≠ x) → D = []) :
    ∀ f ∈ (G.stab (sel F (fun x => x ∈ R))).elts, f ≠ id → M < (exterior G F f).length := by
  intro f hf hn
  obtain ⟨hfG,hfR⟩ := (mem_stab G).mp hf
  apply Classical.byContradiction
  intro hbad
  have hle : (exterior G F f).length ≤ M := by omega
  have hd : exterior G F f = [] := hsat f hfG _ (sel_nodup G.pts_nd _) hle (fun x => mem_exterior G)
  apply hn
  apply hR f hfG
  intro x
  by_cases hx : x ∈ F
  · have hx' := (hF f hfG x).mp hx
    have he := hfR x
    simpa [mem_sel,hx,hx'] using he
  · have hfix : f x=x := by
      apply Classical.byContradiction
      intro hne
      have hm := (mem_exterior G).mpr ⟨hx,hne⟩
      simp [hd] at hm
    rw [hfix]

theorem combine_regular {F R A : List X} (hF : ∀ f ∈ G.elts, ∀ x, x ∈ F ↔ f x ∈ F)
    (hout : ∀ x ∈ A, x ∉ F) (hA : Regular (G.stab (sel F (fun x => x ∈ R))) A) :
    Regular G (sel F (fun x => x ∈ R) ++ A) := by
  let E := sel F (fun x => x ∈ R)
  intro f hf hs
  have he : Setwise f E := by
    intro x
    have hh := hs x
    by_cases hx : x ∈ F
    · have hx' := (hF f hf x).mp hx
      have ha : x ∉ A := fun h => hout x h hx
      have ha' : f x ∉ A := fun h => hout (f x) h hx'
      simpa [E,ha,ha'] using hh
    · have hx' : f x ∉ F := fun h => hx ((hF f hf x).mpr h)
      simp [E,hx,hx']
  have ha : Setwise f A := by
    intro x
    have hh := hs x
    by_cases hx : x ∈ F
    · have hx' := (hF f hf x).mp hx
      have hn : x ∉ A := fun h => hout x h hx
      have hn' : f x ∉ A := fun h => hout (f x) h hx'
      simp [hn,hn']
    · have hx' : f x ∉ F := fun h => hx ((hF f hf x).mpr h)
      simpa [mem_sel,hx,hx'] using hh
  exact hA f ((mem_stab G).mpr ⟨hf,he⟩) ha


def budget (b L : Nat) : Nat := b*(b*L+2*b)
def sizeCap (b L : Nat) : Nat := 2*b+budget b L
def motionCap (b L : Nat) : Nat := sizeCap b L+2*(b*L+sizeCap b L)^b
def regionCap (b L : Nat) : Nat := 8*b*b*(motionCap b L)^2
def step (b L : Nat) : Nat := b*(regionCap b L+sizeCap b L+b)+1

def levels (b : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => step b (levels b n)

theorem step_gt {b L : Nat} (hb : 0 < b) : L < step b L := by
  have h1 := Nat.le_mul_of_pos_left L hb
  have h2 := Nat.le_mul_of_pos_left (b*L+2*b) hb
  have h3 := Nat.le_mul_of_pos_left (regionCap b L+sizeCap b L+b) hb
  unfold step sizeCap budget at *
  omega

theorem levels_mono {b : Nat} (hb : 0 < b) (i : Nat) : levels b i < levels b (i+1) := by
  change levels b i < step b (levels b i)
  exact step_gt hb

theorem levels_pos {b : Nat} (hb : 0 < b) (i : Nat) : 0 < levels b i := by
  have h := mono_steps (levels b) (levels_mono hb) (Nat.zero_le i)
  change 1 ≤ levels b i at h
  omega

theorem region_bound (b M : Nat) : (4*b*(2*b*M)-1)*M ≤ 8*b*b*M^2 := by
  have h := Nat.mul_le_mul_right M (Nat.sub_le (4*b*(2*b*M)) 1)
  simpa [Nat.pow_two,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using h

theorem partition_length {B S T : List X} (hB : B.Nodup) (hS : S.Nodup) (hT : T.Nodup)
    (hd : ∀ x ∈ S, x ∉ T) (he : ∀ x, x ∈ B ↔ x ∈ S++T) : S.length+T.length=B.length := by
  have hnd : (S++T).Nodup := by
    rw [List.nodup_append]
    exact ⟨hS,hT,by intro x hx y hy he; subst y; exact hd x hx hy⟩
  have h := list_eq_length hnd hB (fun x => (he x).symm)
  simpa using h

theorem make_image_data {S T U : List X} {b : Nat} (hbase : IsBase G (S++T))
    (hlen : (S++T).length=b) (hU : ∀ x ∈ S, ∀ f ∈ G.elts, f x ∈ U)
    {p : Perm X} (hp : p ∈ G.elts) : ImageData G U (T.map p) (S.map p) b := by
  constructor
  · rw [← List.map_append]
    exact base_translate G hbase hp
  · simpa using hlen
  · intro f hf x hx
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    exact hU y hy (f∘p) (G.hmul f p hf hp)

-- Local theorem at a scale where every base-point orbit is either small
-- or larger than the avoidance budget.  No hypothesis on the other orbits.
theorem at_gap (B R : List X) (hB : IsBase G B) (hnd : B.Nodup) (hb : 0 < B.length)
    (hR : Regular G R) (L : Nat)
    (hgap : ∀ x ∈ B, (G.orbit x).length ≤ L ∨ step B.length L < (G.orbit x).length) :
    ∃ A, A.Nodup ∧ Regular G A ∧ A.length ≤ step B.length L := by
  classical
  let b := B.length
  let a := sizeCap b L
  let M := motionCap b L
  let D := regionCap b L
  let e := budget b L
  have hb' : 0 < b := hb
  have ha : a = 2*b+e := rfl
  have hm : M = a+2*(b*L+a)^b := rfl
  have hstep : step b L = b*(D+a+b)+1 := rfl
  have hMpos : 0 < M := by omega
  have hk : 0 < 2*b*M := Nat.mul_pos (Nat.mul_pos (by decide) hb') hMpos
  obtain ⟨F,hFnd,hFlen,hFinv,hsat,_⟩ := invariant_saturation hB G.hid G.hmul
    (fun f hf => G.inj hf) G.hinv (M:=M) (k:=2*b*M) hb hk (Nat.le_of_lt (Nat.lt_two_pow_self (n:=2*b*M)))
  have hFD : F.length ≤ D := Nat.le_trans hFlen (region_bound b M)
  let S := sel B (fun x => (G.orbit x).length ≤ L)
  let T := sel B (fun x => L < (G.orbit x).length)
  let U := S.flatMap G.orbit
  have hSnd : S.Nodup := sel_nodup hnd _
  have hTnd : T.Nodup := sel_nodup hnd _
  have hSle : S.length ≤ b := sel_le B _
  have hTle : T.length ≤ b := sel_le B _
  have hST : ∀ x, x ∈ B ↔ x ∈ S++T := by
    intro x
    constructor
    · intro hx
      by_cases hl : (G.orbit x).length ≤ L
      · exact List.mem_append_left _ (mem_sel.mpr ⟨hx,hl⟩)
      · exact List.mem_append_right _ (mem_sel.mpr ⟨hx,by omega⟩)
    · intro hx
      rcases List.mem_append.mp hx with hs | ht
      · exact (mem_sel.mp hs).1
      · exact (mem_sel.mp ht).1
  have hlen : (S++T).length = b := by
    rw [List.length_append]
    apply partition_length hnd hSnd hTnd _ hST
    intro x hx ht
    have hl := (mem_sel.mp hx).2
    have hlt := (mem_sel.mp ht).2
    omega
  have hbase : IsBase G (S++T) := split_base G hB (fun x hx => (hST x).mp hx)
  have hUlen : U.length ≤ b*L := by
    have hs : ∀ x ∈ S, (G.orbit x).length ≤ L := fun x hx => (mem_sel.mp hx).2
    have h := sum_map_bound S (fun x => (G.orbit x).length) L hs
    unfold U
    rw [List.length_flatMap]
    exact Nat.le_trans h (Nat.mul_le_mul_right L hSle)
  have hU : ∀ x ∈ S, ∀ f ∈ G.elts, f x ∈ U := by
    intro x hx f hf
    exact List.mem_flatMap.mpr ⟨x,hx,(mem_orbit G).mpr ⟨f,hf,rfl⟩⟩
  have hT : ∀ x ∈ T, step b L < (G.orbit x).length := by
    intro x hx
    obtain ⟨hxB,hxlt⟩ := mem_sel.mp hx
    rcases hgap x hxB with h | h
    · omega
    · exact h
  have hlarge1 : ∀ x ∈ T, b*F.length < (G.orbit x).length := by
    intro x hx
    have h1 := Nat.mul_le_mul_left b (show F.length ≤ D+a+b by omega)
    have h2 := hT x hx
    omega
  obtain ⟨p,hp,hpavoid⟩ := translate_avoid G T F b hb' hTle hlarge1
  let C1 := T.map p
  let S1 := S.map p
  have hC1len : C1.length ≤ b := by simpa [C1] using hTle
  have hC1out : ∀ x ∈ C1, x ∉ F := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    exact hpavoid y hy
  have hlarge2 : ∀ x ∈ T, b*(F++C1).length < (G.orbit x).length := by
    intro x hx
    have h1 := Nat.mul_le_mul_left b (show (F++C1).length ≤ D+a+b by simp only [List.length_append]; omega)
    have h2 := hT x hx
    omega
  obtain ⟨q,hq,hqavoid⟩ := translate_avoid G T (F++C1) b hb' hTle hlarge2
  let C2 := T.map q
  let S2 := S.map q
  have hC2len : C2.length ≤ b := by simpa [C2] using hTle
  have hC2out : ∀ x ∈ C2, x ∉ F := by
    intro x hx hf
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    exact hqavoid y hy (List.mem_append_left _ hf)
  have hd : ∀ x ∈ C1, x ∉ C2 := by
    intro x hx hc
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hc
    exact hqavoid y hy (List.mem_append_right _ hx)
  have h1 : ImageData G U C1 S1 b := make_image_data G hbase hlen hU hp
  have h2 : ImageData G U C2 S2 b := make_image_data G hbase hlen hU hq
  let A0 := C1++C2
  have hA0nd : A0.Nodup := by
    unfold A0
    rw [List.nodup_append]
    refine ⟨nodup_map_on (f:=p) hTnd (fun x _ y _ he => G.inj hp he),
      nodup_map_on (f:=q) hTnd (fun x _ y _ he => G.inj hq he),?_⟩
    intro x hx y hy he
    subst y
    exact hd x hx hy
  have hA0len : A0.length ≤ 2*b := by
    simp only [A0,List.length_append]
    omega
  have hA0out : ∀ x ∈ A0, x ∉ F := by
    intro x hx
    rcases List.mem_append.mp hx with h | h
    · exact hC1out x h
    · exact hC2out x h
  let K := G.stab (sel F (fun x => x ∈ R))
  have hKG : ∀ f ∈ K.elts, f ∈ G.elts := fun f hf => ((mem_stab G).mp hf).1
  have hmotion := residual_motion G hR hFinv (fun f hf D => hsat f D hf)
  have hcount : (K.stab A0).elts.length ≤ (U.length+A0.length)^b := by
    rw [← h1.len]
    apply base_image_bound G h1.base (K.stab A0).elts_nd
    · intro f hf
      exact hKG f ((mem_stab K).mp hf).1
    · intro f hf x hx
      obtain ⟨hfK,hfset⟩ := (mem_stab K).mp hf
      rcases List.mem_append.mp hx with h | h
      · exact List.mem_append_left _ (h1.small f (hKG f hfK) x h)
      · exact List.mem_append_right _ ((hfset x).mp (List.mem_append_left _ h))
  -- The exact base tuple length is b; the number of images is bounded by 2^e.
  have hpow : (U.length+A0.length)^b ≤ 2^e := by
    have h1 := Nat.pow_le_pow_left (show U.length+A0.length ≤ b*L+2*b by omega) b
    have h2 := Nat.pow_le_pow_left (Nat.le_of_lt (Nat.lt_two_pow_self (n:=b*L+2*b))) b
    rw [← Nat.pow_mul] at h2
    have he : (b*L+2*b)*b=e := by simp [e,budget,Nat.mul_comm]
    rw [he] at h2
    exact Nat.le_trans h1 h2
  have hcap : a+2*(U.length+a)^b ≤ M := by
    have h := Nat.pow_le_pow_left (show U.length+a ≤ b*L+a by omega) b
    omega
  obtain ⟨A,hAnd,hAout,hAreg,hAlen⟩ := extend_regular G K hKG h1 h2 hd hcap hmotion e A0
    hA0nd hA0out (fun x hx => List.mem_append_left _ hx) (fun x hx => List.mem_append_right _ hx)
    (by omega) (Nat.le_trans hcount hpow)
  let E := sel F (fun x => x ∈ R)
  have hElen : E.length ≤ D := Nat.le_trans (sel_le F _) hFD
  have hEnd : E.Nodup := sel_nodup hFnd _
  have hnd' : (E++A).Nodup := by
    rw [List.nodup_append]
    refine ⟨hEnd,hAnd,?_⟩
    intro x hx y hy he
    subst y
    exact hAout x hy (mem_sel.mp hx).1
  have hreg : Regular G (E++A) := combine_regular G hFinv hAout hAreg
  have hbound : (E++A).length ≤ step b L := by
    have h := Nat.le_mul_of_pos_left (D+a+b) hb'
    simp only [List.length_append]
    omega
  exact ⟨E++A,hnd',hreg,hbound⟩

-- The full universal finite-action assertion, with a bound depending only on the base size.
theorem fixed_base_regular_bound (B R : List X) (hB : IsBase G B) (hnd : B.Nodup)
    (hb : 0 < B.length) (hR : Regular G R) :
    ∃ A, A.Nodup ∧ Regular G A ∧ A.length ≤ levels B.length (B.length+1) := by
  let b := B.length
  let L := levels b
  obtain ⟨i,hi⟩ := gap_exists (B.map (fun x => (G.orbit x).length)) b (by simp [b]) L (levels_mono hb)
  have hgap : ∀ x ∈ B, (G.orbit x).length ≤ L i.val ∨ step b (L i.val) < (G.orbit x).length := by
    intro x hx
    exact hi _ (List.mem_map.mpr ⟨x,hx,rfl⟩)
  obtain ⟨A,hAnd,hAreg,hAlen⟩ := at_gap G B R hB hnd hb hR (L i.val) hgap
  have him := mono_steps L (levels_mono hb) (show i.val+1 ≤ b+1 by omega)
  exact ⟨A,hAnd,hAreg,Nat.le_trans hAlen him⟩

#print axioms fixed_base_regular_bound

end BaseCost42
