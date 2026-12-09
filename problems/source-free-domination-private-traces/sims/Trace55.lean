import Std

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

namespace Trace55

abbrev F (n : Nat) := Fin n → Prop

def incl {n : Nat} (a b : F n) := ∀ v, a v → b v
def disj {n : Nat} (a b : F n) := ∀ v, a v → ¬ b v
def un {n : Nat} (a b : F n) : F n := fun v => a v ∨ b v
def cap {n : Nat} (a b : F n) : F n := fun v => a v ∧ b v
def diff {n : Nat} (a b : F n) : F n := fun v => a v ∧ ¬ b v
def cmp {n : Nat} (a : F n) : F n := fun v => ¬ a v
def one {n : Nat} (x : Fin n) : F n := fun v => v = x
def img {n : Nat} (a : F n) (f : Fin n → Fin n) : F n := fun v => ∃ x, a x ∧ f x = v

noncomputable def cut {α : Type} (l : List α) (a : α → Prop) : List α := by
  classical
  exact l.filter (fun v => decide (a v))

noncomputable def elems {n : Nat} (a : F n) : List (Fin n) := cut (List.finRange n) a
noncomputable def card {n : Nat} (a : F n) : Nat := (elems a).length

theorem mem_cut {α : Type} {l : List α} {a : α → Prop} {v : α} : v ∈ cut l a ↔ v ∈ l ∧ a v := by
  classical
  simp [cut]

theorem mem_elems {n : Nat} {a : F n} {v : Fin n} : v ∈ elems a ↔ a v := by
  rw [elems, mem_cut]
  simp [List.mem_finRange]

theorem nd_elems {n : Nat} (a : F n) : (elems a).Nodup := by
  classical
  unfold elems cut
  exact List.Nodup.sublist List.filter_sublist (List.nodup_finRange n)

theorem card_mono {n : Nat} {a b : F n} (h : incl a b) : card a ≤ card b := by
  exact (nd_elems a).length_le_of_subset (fun x hx => mem_elems.mpr (h x (mem_elems.mp hx)))

theorem card_congr {n : Nat} {a b : F n} (h : ∀ v, a v ↔ b v) : card a = card b := by
  exact Nat.le_antisymm (card_mono (fun v => (h v).mp)) (card_mono (fun v => (h v).mpr))

theorem cut_union {α : Type} (l : List α) (a b : α → Prop)
    (h : ∀ v, a v → ¬ b v) :
    (cut l (fun v => a v ∨ b v)).length = (cut l a).length + (cut l b).length := by
  classical
  induction l with
  | nil => simp [cut]
  | cons v l ih =>
    by_cases ha : a v
    · have hb := h v ha
      simp [cut, ha, hb] at ih ⊢
      omega
    · by_cases hb : b v
      · simp [cut, ha, hb] at ih ⊢
        omega
      · simp [cut, ha, hb] at ih ⊢
        omega

theorem card_union {n : Nat} {a b : F n} (h : disj a b) : card (un a b) = card a + card b := by
  exact cut_union (List.finRange n) a b h

theorem card_split {n : Nat} (a b : F n) : card (cap a b) + card (diff a b) = card a := by
  classical
  have hd : disj (cap a b) (diff a b) := fun v h1 h2 => h2.2 h1.2
  have hu := card_union hd
  have he : card (un (cap a b) (diff a b)) = card a := by
    apply card_congr
    intro v
    simp only [un,cap,diff]
    by_cases h : b v <;> simp [h]
  omega

theorem card_diff {n : Nat} {a b : F n} (h : incl b a) : card (diff a b) + card b = card a := by
  have hs := card_split a b
  have he : card (cap a b) = card b := card_congr (fun v => ⟨fun hv => hv.2, fun hv => ⟨h v hv,hv⟩⟩)
  omega

theorem card_one {n : Nat} (x : Fin n) : card (one x) = 1 := by
  have h1 : (elems (one x)).length ≤ ([x] : List (Fin n)).length := by
    apply (nd_elems _).length_le_of_subset
    intro v hv
    have he := mem_elems.mp hv
    exact List.mem_singleton.mpr he
  have h2 : ([x] : List (Fin n)).length ≤ (elems (one x)).length := by
    apply (by simp : ([x] : List (Fin n)).Nodup).length_le_of_subset
    intro v hv
    exact mem_elems.mpr (List.mem_singleton.mp hv)
  simp only [List.length_cons,List.length_nil] at h1 h2
  exact Nat.le_antisymm h1 h2

theorem card_pos {n : Nat} {a : F n} {v : Fin n} (h : a v) : 0 < card a :=
  List.length_pos_of_mem (mem_elems.mpr h)

theorem card_le_n {n : Nat} (a : F n) : card a ≤ n := by
  classical
  unfold card elems cut
  simpa using List.length_filter_le (fun v : Fin n => decide (a v)) (List.finRange n)

theorem card_inj {n : Nat} {a b : F n} (f : Fin n → Fin n)
    (hf : ∀ x, a x → b (f x))
    (hi : ∀ x y, a x → a y → f x = f y → x = y) : card a ≤ card b := by
  have hnd : ((elems a).map f).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem (p := nd_elems a)
    intro x y hx hy hn he
    exact hn (hi x y (mem_elems.mp hx) (mem_elems.mp hy) he)
  have hs : (elems a).map f ⊆ elems b := by
    intro v hv
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hv
    exact mem_elems.mpr (hf x (mem_elems.mp hx))
  have h := hnd.length_le_of_subset hs
  simpa [card] using h

theorem card_img_le {n : Nat} (a : F n) (f : Fin n → Fin n) : card (img a f) ≤ card a := by
  have hs : elems (img a f) ⊆ (elems a).map f := by
    intro v hv
    obtain ⟨x,hx,he⟩ := mem_elems.mp hv
    exact List.mem_map.mpr ⟨x,mem_elems.mpr hx,he⟩
  have h := (nd_elems _).length_le_of_subset hs
  simpa [card] using h

theorem card_img_eq {n : Nat} (a : F n) (f : Fin n → Fin n)
    (hi : ∀ x y, a x → a y → f x = f y → x = y) : card (img a f) = card a := by
  exact Nat.le_antisymm (card_img_le a f) (card_inj f (fun x hx => ⟨x,hx,rfl⟩) hi)

theorem nat_min (P : Nat → Prop) (h : ∃ k, P k) : ∃ k, P k ∧ ∀ j, P j → k ≤ j := by
  classical
  obtain ⟨k,hk⟩ := h
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases hm : ∀ j, P j → k ≤ j
    · exact ⟨k,hk,hm⟩
    · have hsmall : ∃ j, P j ∧ j < k := by
        by_cases he : ∃ j, P j ∧ j < k
        · exact he
        · exact False.elim (hm (fun j hj => by
            by_cases hle : k ≤ j
            · exact hle
            · exact False.elim (he ⟨j,hj,by omega⟩)))
      obtain ⟨j,hj,hjk⟩ := hsmall
      exact ih j hjk hj

theorem nat_max (P : Nat → Prop) (N : Nat) (hb : ∀ k, P k → k ≤ N)
    (h : ∃ k, P k) : ∃ k, P k ∧ ∀ j, P j → j ≤ k := by
  let Q : Nat → Prop := fun k => ∃ j, P j ∧ k = N-j
  obtain ⟨k,⟨j,hj,he⟩,hm⟩ := nat_min Q (by obtain ⟨j,hj⟩ := h; exact ⟨N-j,j,hj,rfl⟩)
  refine ⟨j,hj,?_⟩
  intro t ht
  have h1 := hm (N-t) ⟨t,ht,rfl⟩
  have h2 := hb j hj
  have h3 := hb t ht
  omega

variable {n : Nat} (arc : Fin n → Fin n → Prop)

def Dom (s : F n) := ∀ v, s v ∨ ∃ u, s u ∧ arc u v
def MinDom (s : F n) := Dom arc s ∧ ∀ t, Dom arc t → card s ≤ card t
def Cover (h w : F n) := ∀ v, w v → ∃ u, h u ∧ arc u v
def External (s : F n) (x : Fin n) := ∃ v, ¬ s v ∧ arc x v ∧ ∀ u, s u → arc u v → u = x
def Inner (s : F n) (x : Fin n) := ∃ u, s u ∧ arc u x
def Private (s : F n) : F n := fun x => s x ∧ External arc s x
def Inners (s : F n) : F n := fun x => s x ∧ Inner arc s x

theorem min_exists : ∃ s : F n, MinDom arc s := by
  let P (k : Nat) := ∃ s : F n, Dom arc s ∧ card s = k
  obtain ⟨k,⟨s,hs,he⟩,hm⟩ := nat_min P ⟨card (fun _ : Fin n => True),fun _ => True,fun _ => Or.inl True.intro,rfl⟩
  exact ⟨s,hs,fun t ht => he ▸ hm (card t) ⟨t,ht,rfl⟩⟩

theorem min_same {s t : F n} (hs : MinDom arc s) (ht : MinDom arc t) : card s = card t :=
  Nat.le_antisymm (hs.2 t ht.1) (ht.2 s hs.1)

theorem min_replace {s t : F n} (hs : MinDom arc s) (ht : Dom arc t) (he : card s = card t) : MinDom arc t :=
  ⟨ht,fun u hu => he ▸ hs.2 u hu⟩

theorem cover_old {s : F n} {x : Fin n} (hs : Dom arc s) (hx : ¬ External arc s x) :
    Cover arc (diff s (one x)) (cmp s) := by
  classical
  intro v hv
  obtain ⟨u,hu,huv⟩ := (hs v).resolve_left hv
  by_cases he : u = x
  · subst u
    by_cases hn : ∃ w, diff s (one x) w ∧ arc w v
    · exact hn
    · exact False.elim (hx ⟨v,hv,huv,fun w hw hwv => by
        by_cases he : w = x
        · exact he
        · exact False.elim (hn ⟨w,⟨hw,he⟩,hwv⟩)⟩)
  · exact ⟨u,⟨hu,he⟩,huv⟩

theorem inner_private {s : F n} (hs : MinDom arc s) (ll : ∀ v, ¬ arc v v) :
    incl (Inners arc s) (Private arc s) := by
  classical
  intro x hx
  refine ⟨hx.1,?_⟩
  by_cases hn : External arc s x
  · exact hn
  · exfalso
    let t := diff s (one x)
    obtain ⟨u,hu,hux⟩ := hx.2
    have hne : u ≠ x := fun he => ll x (he ▸ hux)
    have hdom : Dom arc t := by
      intro v
      by_cases hv : s v
      · by_cases he : v = x
        · subst v; exact Or.inr ⟨u,⟨hu,hne⟩,hux⟩
        · exact Or.inl ⟨hv,he⟩
      · exact Or.inr (cover_old arc hs.1 hn v hv)
    have h1 := hs.2 t hdom
    have h2 := card_diff (a:=s) (b:=one x) (fun v (hv : v = x) => hv.symm ▸ hx.1)
    have h3 := card_one x
    change card s ≤ card (diff s (one x)) at h1
    omega

theorem private_half_max {s : F n} (hs : MinDom arc s)
    (ll : ∀ v, ¬ arc v v) (sf : ∀ v, ∃ u, arc u v)
    (hm : ∀ t, MinDom arc t → card (Inners arc t) ≤ card (Inners arc s)) :
    card s ≤ 2*card (Private arc s) := by
  classical
  let q := diff s (Private arc s)
  have hw : ∀ x, q x → ∃ v, Inners arc s v ∧ arc x v ∧ ∀ u, s u → arc u v → u = x := by
    intro x hx
    have hnx : ¬ External arc s x := fun h => hx.2 ⟨hx.1,h⟩
    have hni : ¬ Inner arc s x := fun h => hx.2 (inner_private arc hs ll x ⟨hx.1,h⟩)
    obtain ⟨y,hyx⟩ := sf x
    have hy : ¬ s y := fun h => hni ⟨y,h,hyx⟩
    let t := un (one y) (diff s (one x))
    have ht : Dom arc t := by
      intro v
      by_cases hv : s v
      · by_cases he : v = x
        · subst v; exact Or.inr ⟨y,Or.inl rfl,hyx⟩
        · exact Or.inl (Or.inr ⟨hv,he⟩)
      · obtain ⟨u,hu,huv⟩ := cover_old arc hs.1 hnx v hv
        exact Or.inr ⟨u,Or.inr hu,huv⟩
    have hd : disj (one y) (diff s (one x)) := by
      intro v (hv : v = y) hw
      exact hy (hv ▸ hw.1)
    have hc1 := card_union hd
    have hc2 := card_diff (a:=s) (b:=one x) (fun v (hv : v = x) => hv.symm ▸ hx.1)
    have hc3 := card_one x
    have hc4 := card_one y
    have hce : card s = card t := by dsimp [t]; omega
    have hmax := hm t (min_replace arc hs ht hce)
    by_cases hn : ∃ v, Inners arc s v ∧ arc x v ∧ ∀ u, s u → arc u v → u = x
    · exact hn
    · exfalso
      have hsub : incl (un (one y) (Inners arc s)) (Inners arc t) := by
        intro v hv
        rcases hv with he | hv
        · change v = y at he
          subst v
          obtain ⟨u,hu,huy⟩ := cover_old arc hs.1 hnx y hy
          exact ⟨Or.inl rfl,⟨u,Or.inr hu,huy⟩⟩
        · have hvx : v ≠ x := fun he => hni (he ▸ hv.2)
          refine ⟨Or.inr ⟨hv.1,hvx⟩,?_⟩
          obtain ⟨u,hu,huv⟩ := hv.2
          by_cases he : u = x
          · subst u
            by_cases hr : ∃ w, s w ∧ w ≠ x ∧ arc w v
            · obtain ⟨w,hw,hwx,hwv⟩ := hr
              exact ⟨w,Or.inr ⟨hw,hwx⟩,hwv⟩
            · exact False.elim (hn ⟨v,hv,huv,fun w hw hwv => by
                by_cases hne : w = x
                · exact hne
                · exact False.elim (hr ⟨w,hw,hne,hwv⟩)⟩)
          · exact ⟨u,Or.inr ⟨hu,he⟩,huv⟩
      have hu := card_union (a:=one y) (b:=Inners arc s) (by intro v (hv : v = y) hi; exact hy (hv ▸ hi.1))
      have hl := card_mono hsub
      omega
  let f (x : Fin n) := if h : q x then Classical.choose (hw x h) else x
  have hf : ∀ x, q x → Inners arc s (f x) ∧ arc x (f x) ∧ ∀ u, s u → arc u (f x) → u = x := by
    intro x hx
    simp only [f,dite_eq_left hx]
    exact Classical.choose_spec (hw x hx)
  have hq := card_inj (a:=q) (b:=Inners arc s) f (fun x hx => (hf x hx).1) (by
    intro x y hx hy he
    exact (hf y hy).2.2 x hx.1 (he ▸ (hf x hx).2.1))
  have hi := card_mono (inner_private arc hs ll)
  have hp := card_diff (a:=s) (b:=Private arc s) (fun _ h => h.1)
  change card q + card (Private arc s) = card s at hp
  omega

theorem source_free_half (ll : ∀ v, ¬ arc v v) (sf : ∀ v, ∃ u, arc u v) :
    ∃ s : F n, MinDom arc s ∧ card s ≤ 2*card (Private arc s) := by
  obtain ⟨s,hs⟩ := min_exists arc
  let P (k : Nat) := ∃ t : F n, MinDom arc t ∧ card (Inners arc t) = k
  obtain ⟨k,⟨t,ht,he⟩,hm⟩ := nat_max P n (by
    intro j hj; obtain ⟨u,hu,he'⟩ := hj; rw [←he']; exact card_le_n _) ⟨card (Inners arc s),s,hs,rfl⟩
  exact ⟨t,ht,private_half_max arc ht ll sf (fun u hu => he ▸ hm _ ⟨u,hu,rfl⟩)⟩

#print axioms source_free_half
end Trace55
