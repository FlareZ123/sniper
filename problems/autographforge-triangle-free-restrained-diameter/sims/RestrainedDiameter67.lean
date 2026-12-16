import ColorPattern67

namespace RestrainedDiameter67
open Pattern67

-- A walk's list contains both endpoints (including a singleton for length 0).
inductive Walk {V : Type} (adj : Graph V) : V → V → List V → Prop where
  | nil (x : V) : Walk adj x x [x]
  | cons {x y z : V} {l : List V} : adj x y → Walk adj y z l → Walk adj x z (x::l)

abbrev Near {V : Type} (adj : Graph V) (m : Nat) (x y : V) : Prop :=
  ∃ l, Walk adj x y l ∧ l.length ≤ m+1

abbrev Connected {V : Type} (adj : Graph V) : Prop := ∀ x y, ∃ m, Near adj m x y

theorem walk_pos {V : Type} {adj : Graph V} {x y : V} {l : List V} (w : Walk adj x y l) : 0 < l.length := by
  cases w <;> simp

theorem walk_start {V : Type} {adj : Graph V} {x y : V} {l : List V} (w : Walk adj x y l) : x ∈ l := by
  cases w <;> simp

theorem walk_end {V : Type} {adj : Graph V} {x y : V} {l : List V} (w : Walk adj x y l) : y ∈ l := by
  induction w <;> simp_all

theorem walk_head {V : Type} {adj : Graph V} {x y : V} {l : List V} (w : Walk adj x y l) : l.head? = some x := by
  cases w <;> rfl

theorem walk_concat {V : Type} {adj : Graph V} {x y z : V} {l r : List V}
    (w : Walk adj x y l) (v : Walk adj y z r) :
    ∃ t, Walk adj x z t ∧ t.length + 1 = l.length + r.length := by
  induction w with
  | nil a => exact ⟨r,v,by simp [Nat.add_comm]⟩
  | cons e w ih =>
    obtain ⟨t,ht,hl⟩ := ih v
    exact ⟨_::t,Walk.cons e ht,by simp; omega⟩

theorem near_refl {V : Type} (adj : Graph V) (x : V) (m : Nat) : Near adj m x x :=
  ⟨[x],Walk.nil x,by simp⟩

theorem near_edge {V : Type} {adj : Graph V} {x y : V} (e : adj x y) : Near adj 1 x y :=
  ⟨[x,y],Walk.cons e (Walk.nil y),by simp⟩

theorem near_mono {V : Type} {adj : Graph V} {x y : V} {m n : Nat} (h : m ≤ n) : Near adj m x y → Near adj n x y := by
  rintro ⟨l,w,hl⟩; exact ⟨l,w,by omega⟩

theorem near_trans {V : Type} {adj : Graph V} {x y z : V} {m n : Nat}
    (h : Near adj m x y) (h' : Near adj n y z) : Near adj (m+n) x z := by
  obtain ⟨l,w,hl⟩ := h
  obtain ⟨r,v,hr⟩ := h'
  obtain ⟨t,tv,ht⟩ := walk_concat w v
  exact ⟨t,tv,by omega⟩

theorem walk_snoc {V : Type} {adj : Graph V} {x y z : V} {l : List V}
    (w : Walk adj x y l) (e : adj y z) : Walk adj x z (l++[z]) := by
  induction w with
  | nil a => exact Walk.cons e (Walk.nil z)
  | cons h w ih => exact Walk.cons h (ih e)

theorem walk_reverse {V : Type} {adj : Graph V} {x y : V} {l : List V}
    (symm : ∀ a b, adj a b → adj b a) (w : Walk adj x y l) : Walk adj y x l.reverse := by
  induction w with
  | nil a => exact Walk.nil a
  | cons e w ih =>
    simp only [List.reverse_cons]
    exact walk_snoc ih (symm _ _ e)

theorem near_symm {V : Type} {adj : Graph V} {x y : V} {m : Nat}
    (symm : ∀ a b, adj a b → adj b a) (h : Near adj m x y) : Near adj m y x := by
  obtain ⟨l,w,hl⟩ := h
  exact ⟨l.reverse,walk_reverse symm w,by simpa using hl⟩

-- A suffix starting at any named member of a walk.
theorem walk_suffix {V : Type} {adj : Graph V} {x y a : V} {l : List V}
    (w : Walk adj x y l) (ha : a ∈ l) : ∃ t, Walk adj a y t ∧ t.length ≤ l.length ∧
      (a ≠ x → t.length < l.length) := by
  induction w with
  | nil x =>
    have he : a=x := by simpa using ha
    subst a
    exact ⟨[x],Walk.nil x,by simp,by simp⟩
  | @cons x z y l e w ih =>
    by_cases h : a=x
    · subst a
      exact ⟨x::l,Walk.cons e w,Nat.le_refl _,by simp⟩
    · have ha' : a ∈ l := by simpa [h] using ha
      obtain ⟨t,ht,hle,_⟩ := ih ha'
      exact ⟨t,ht,by simp; omega,fun _ => by simp; omega⟩

-- Erase repetitions without changing endpoints.
theorem simple_walk {V : Type} {adj : Graph V} {x y : V} {l : List V} (w : Walk adj x y l) :
    ∃ t, Walk adj x y t ∧ t.Nodup ∧ t.length ≤ l.length := by
  induction w with
  | nil x => exact ⟨[x],Walk.nil x,by simp,by simp⟩
  | @cons x z y l e w ih =>
    obtain ⟨t,ht,nd,hle⟩ := ih
    by_cases hm : x ∈ t
    · -- Select the suffix of the already simple walk.
      have aux : ∀ {p q : V} {r : List V}, Walk adj p q r → r.Nodup → x ∈ r →
          ∃ s, Walk adj x q s ∧ s.Nodup ∧ s.length ≤ r.length := by
        intro p q r wr nr hx
        induction wr with
        | nil p =>
          have he : x=p := by simpa using hx
          exact ⟨[p],he.symm ▸ Walk.nil p,by simp,by simp⟩
        | @cons p a q r he wr ih' =>
          by_cases h : x=p
          · exact ⟨p::r,h.symm ▸ Walk.cons he wr,nr,Nat.le_refl _⟩
          · have hm : x ∈ r := by simpa [h] using hx
            obtain ⟨s,hs,ns,hl⟩ := ih' (List.nodup_cons.mp nr).2 hm
            exact ⟨s,hs,ns,by simp; omega⟩
      obtain ⟨s,hs,ns,hl⟩ := aux ht nd hm
      exact ⟨s,hs,ns,by simp; omega⟩
    · exact ⟨x::t,Walk.cons e ht,List.nodup_cons.mpr ⟨hm,nd⟩,by simp; omega⟩

-- A shortest walk between sets contains no other member of either set.
theorem closest_walk {V : Type} {adj : Graph V}
    (symm : ∀ a b, adj a b → adj b a) (conn : Connected adj)
    (A B : V → Prop) (hA : ∃ a,A a) (hB : ∃ b,B b) :
    ∃ a b l, A a ∧ B b ∧ Walk adj a b l ∧ l.Nodup ∧
      (∀ x, x ∈ l → A x → x=a) ∧ (∀ x, x ∈ l → B x → x=b) := by
  classical
  obtain ⟨a,ha⟩ := hA
  obtain ⟨b,hb⟩ := hB
  obtain ⟨m,l,w,_⟩ := conn a b
  let p := fun n => ∃ a b l, A a ∧ B b ∧ Walk adj a b l ∧ l.length=n
  obtain ⟨n,hn,hmin⟩ := min_exists p l.length ⟨a,b,l,ha,hb,w,rfl⟩
  obtain ⟨a,b,l,ha,hb,w,hl⟩ := hn
  obtain ⟨t,wt,nd,ht⟩ := simple_walk w
  have hlen : t.length = n := by
    have h := hmin t.length ⟨a,b,t,ha,hb,wt,rfl⟩
    omega
  refine ⟨a,b,t,ha,hb,wt,nd,?_,?_⟩
  · intro x hx hax
    apply Classical.byContradiction
    intro hne
    obtain ⟨s,ws,_,hs⟩ := walk_suffix wt hx
    have hh := hmin s.length ⟨x,b,s,hax,hb,ws,rfl⟩
    have := hs hne
    omega
  · intro x hx hbx
    apply Classical.byContradiction
    intro hne
    have wr := walk_reverse symm wt
    have hx' : x ∈ t.reverse := by simpa using hx
    obtain ⟨s,ws,_,hs⟩ := walk_suffix wr hx'
    have hh := hmin s.reverse.length ⟨a,x,s.reverse,ha,hbx,walk_reverse symm ws,rfl⟩
    simp at hh
    have hlt := hs hne
    simp at hlt
    omega

-- Number of edges of a quotient walk, multiplied by the per-edge bound.
theorem lift_walk {V W : Type} {adj : Graph V} {q : Graph W} (f : W → V) (c : Nat)
    (he : ∀ a b, q a b → Near adj c (f a) (f b)) {a b : W} {l : List W}
    (w : Walk q a b l) : Near adj (c*(l.length-1)) (f a) (f b) := by
  induction w with
  | nil a => simpa using near_refl adj (f a) 0
  | @cons x y z l e w ih =>
    have hp := walk_pos w
    have h := near_trans (he _ _ e) ih
    apply near_mono _ h
    simp only [List.length_cons, Nat.add_sub_cancel]
    have hlen : l.length = (l.length-1)+1 := by omega
    calc
      c + c * (l.length-1) = c * ((l.length-1)+1) := by rw [Nat.mul_add,Nat.mul_one,Nat.add_comm]
      _ ≤ c*l.length := by rw [←hlen]; exact Nat.le_refl _

-- A dominating set yields a connected graph on its anchors at radius three.
def QuotientAdj {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V) : Graph (Fin k) :=
  fun i j => Near adj 3 (d i) (d j)

theorem quotient_connected {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ a b, adj a b → adj b a) (conn : Connected adj)
    (dinj : Function.Injective d) (dom : ∀ v, Outside d v → ∃ i,adj v (d i)) :
    Connected (QuotientAdj adj d) := by
  classical
  have ex : ∀ v, ∃ i, Near adj 1 v (d i) ∧ (∀ j, d j=v → i=j) := by
    intro v
    by_cases h : ∃ j,d j=v
    · obtain ⟨j,hj⟩ := h
      exact ⟨j,hj.symm ▸ near_refl adj v 1,fun i hi => dinj (hj.trans hi.symm)⟩
    · obtain ⟨i,hi⟩ := dom v (fun j hj => h ⟨j,hj⟩)
      exact ⟨i,near_edge hi,fun j hj => False.elim (h ⟨j,hj⟩)⟩
  let r := fun v => Classical.choose (ex v)
  have hr : ∀ v, Near adj 1 v (d (r v)) ∧ ∀ j,d j=v → r v=j := fun v => Classical.choose_spec (ex v)
  have hmap : ∀ a b, adj a b → QuotientAdj adj d (r a) (r b) := by
    intro a b e
    exact near_trans (near_symm symm (hr a).1) (near_trans (near_edge e) (hr b).1)
  have mapWalk : ∀ {a b l}, Walk adj a b l → Walk (QuotientAdj adj d) (r a) (r b) (l.map r) := by
    intro a b l w
    induction w with
    | nil a => exact Walk.nil _
    | cons e w ih => exact Walk.cons (hmap _ _ e) ih
  intro i j
  obtain ⟨m,l,w,hl⟩ := conn (d i) (d j)
  have h := mapWalk w
  rw [(hr (d i)).2 i rfl,(hr (d j)).2 j rfl] at h
  exact ⟨m,l.map r,h,by simpa using hl⟩

-- An outside vertex has two distinct anchors at distance at most two.
theorem outside_two {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ a b, adj a b → adj b a)
    (tri : ∀ a b c, adj a b → adj a c → adj b c → False)
    (hr : Restrained adj d) {x : V} (hx : Outside d x) :
    ∃ i j, i ≠ j ∧ Near adj 1 x (d i) ∧ Near adj 2 x (d j) := by
  obtain ⟨_,dom,rest⟩ := hr
  obtain ⟨i,hi⟩ := dom x hx
  obtain ⟨w,hw,hwo⟩ := rest x hx
  obtain ⟨j,hj⟩ := dom w hwo
  exact ⟨i,j,fun h => tri x w (d i) hw hi (h.symm ▸ hj),near_edge hi,
    near_trans (near_edge hw) (near_edge hj)⟩

-- A shortest anchor walk avoids unused endpoints, allowing a sharper count.
theorem nodup_length {k : Nat} (l : List (Fin k)) (h : l.Nodup) : l.length ≤ k := by
  have h' := h.length_le_of_subset (l₂:=List.finRange k) (fun v _ => List.mem_finRange v)
  simpa using h'

theorem count_one_extra {k : Nat} (l : List (Fin k)) (h : l.Nodup) (x : Fin k) (hx : x ∉ l) :
    l.length+1 ≤ k := by simpa using nodup_length (x::l) (List.nodup_cons.mpr ⟨hx,h⟩)

theorem count_two_extra {k : Nat} (l : List (Fin k)) (h : l.Nodup) (x y : Fin k)
    (hx : x ∉ l) (hy : y ∉ l) (hne : x ≠ y) : l.length+2 ≤ k := by
  have nd : (x::y::l).Nodup := by simp [hx,hy,hne,h]
  simpa [Nat.add_assoc] using nodup_length (x::y::l) nd

-- Distances between two anchors are at most 3(k-1).
theorem anchor_distance {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ a b, adj a b → adj b a) (conn : Connected (QuotientAdj adj d)) (i j : Fin k) :
    Near adj (3*(k-1)) (d i) (d j) := by
  obtain ⟨m,l,w,_⟩ := conn i j
  obtain ⟨t,wt,nd,ht⟩ := simple_walk w
  have hn := nodup_length t nd
  exact near_mono (Nat.mul_le_mul_left 3 (by omega)) (lift_walk d 3 (fun _ _ h => h) wt)

-- One anchor and one outside vertex: strict improvement for k>=2.
theorem anchor_outside_distance {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ a b, adj a b → adj b a) (conn : Connected (QuotientAdj adj d))
    (i j j' : Fin k) (hne : j≠j') {y : V} (h1 : Near adj 2 y (d j)) (h2 : Near adj 2 y (d j')) :
    Near adj (3*(k-2)+2) (d i) y := by
  classical
  by_cases hc : i=j ∨ i=j'
  · rcases hc with h|h <;> subst i
    · exact near_mono (by omega) (near_symm symm h1)
    · exact near_mono (by omega) (near_symm symm h2)
  · obtain ⟨a,b,l,ha,hb,w,nd,_,onlyB⟩ := closest_walk
      (fun a b h => near_symm symm h) conn (fun a => a=i) (fun b => b=j ∨ b=j')
      ⟨i,rfl⟩ ⟨j,Or.inl rfl⟩
    subst a
    have hcount : l.length+1 ≤ k := by
      rcases hb with h|h
      · have ho : j' ∉ l := fun hm => hne (h.symm.trans (onlyB j' hm (Or.inr rfl)).symm)
        exact count_one_extra l nd j' ho
      · have ho : j ∉ l := fun hm => hne ((onlyB j hm (Or.inl rfl)).trans h)
        exact count_one_extra l nd j ho
    have hdist : Near adj 2 y (d b) := by rcases hb with h|h <;> subst b <;> assumption
    exact near_mono (by have := walk_pos w; omega)
      (near_trans (lift_walk d 3 (fun _ _ h => h) w) (near_symm symm hdist))

-- Two outside vertices: at most max(4,3k-5), in particular strictly below
-- 3(k-1) when k>=3.
theorem outside_outside_distance {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ a b, adj a b → adj b a) (conn : Connected (QuotientAdj adj d))
    (i i' j j' : Fin k) (hi : i≠i') (hj : j≠j') {x y : V}
    (hx : Near adj 2 x (d i)) (hx' : Near adj 2 x (d i'))
    (hy : Near adj 2 y (d j)) (hy' : Near adj 2 y (d j')) :
    Near adj (max 4 (3*(k-3)+4)) x y := by
  classical
  let A := fun a => a=i ∨ a=i'
  let B := fun a => a=j ∨ a=j'
  have ha : ∀ a,A a → Near adj 2 x (d a) := by
    intro a h; rcases h with h|h <;> subst a <;> assumption
  have hb : ∀ a,B a → Near adj 2 y (d a) := by
    intro a h; rcases h with h|h <;> subst a <;> assumption
  by_cases hc : ∃ a,A a ∧ B a
  · obtain ⟨a,h1,h2⟩ := hc
    exact near_mono (Nat.le_max_left _ _) (near_trans (ha a h1) (near_symm symm (hb a h2)))
  · obtain ⟨a,b,l,hA,hB,w,nd,onlyA,onlyB⟩ := closest_walk
      (fun a b h => near_symm symm h) conn A B ⟨i,Or.inl rfl⟩ ⟨j,Or.inl rfl⟩
    have extraA : ∃ u,A u ∧ u ∉ l := by
      rcases hA with h|h
      · exact ⟨i',Or.inr rfl,fun hm => hi (h.symm.trans (onlyA i' hm (Or.inr rfl)).symm)⟩
      · exact ⟨i,Or.inl rfl,fun hm => hi ((onlyA i hm (Or.inl rfl)).trans h)⟩
    have extraB : ∃ u,B u ∧ u ∉ l := by
      rcases hB with h|h
      · exact ⟨j',Or.inr rfl,fun hm => hj (h.symm.trans (onlyB j' hm (Or.inr rfl)).symm)⟩
      · exact ⟨j,Or.inl rfl,fun hm => hj ((onlyB j hm (Or.inl rfl)).trans h)⟩
    obtain ⟨u,hu,hul⟩ := extraA
    obtain ⟨v,hv,hvl⟩ := extraB
    have huv : u≠v := fun h => hc ⟨u,hu,h.symm ▸ hv⟩
    have hcount := count_two_extra l nd u v hul hvl huv
    have h := near_trans (ha a hA) (near_trans (lift_walk d 3 (fun _ _ h => h) w) (near_symm symm (hb b hB)))
    apply near_mono _ h
    have hp := walk_pos w
    have hl : 3*(l.length-1)+4 ≤ 3*(k-3)+4 := by omega
    omega

-- A pair of distinct indices exhausts an anchor set of size at most two.
theorem two_exhaust {k : Nat} (hk : k≤2) (i j a : Fin k) (hne : i≠j) : a=i ∨ a=j := by
  have hn : i.val ≠ j.val := fun h => hne (Fin.ext h)
  by_cases h : a=i
  · exact Or.inl h
  · apply Or.inr
    have hni : a.val ≠ i.val := fun h' => h (Fin.ext h')
    apply Fin.ext
    have hi := i.isLt
    have hj := j.isLt
    have ha := a.isLt
    omega

-- The literal graph-distance theorem, for every restrained dominating set.
theorem restrained_distance {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ a b, adj a b → adj b a)
    (tri : ∀ a b c, adj a b → adj a c → adj b c → False)
    (conn : Connected adj) (hr : Restrained adj d) (x y : V) : Near adj (3*(k-1)) x y := by
  classical
  have qc := quotient_connected adj d symm conn hr.1 hr.2.1
  by_cases hx : Outside d x <;> by_cases hy : Outside d y
  · obtain ⟨i,i',hi,hx1,hx2⟩ := outside_two adj d symm tri hr hx
    obtain ⟨j,j',hj,hy1,hy2⟩ := outside_two adj d symm tri hr hy
    by_cases hk : 3≤k
    · exact near_mono (by omega) (outside_outside_distance adj d symm qc i i' j j' hi hj
        (near_mono (by decide : 1≤2) hx1) hx2 (near_mono (by decide : 1≤2) hy1) hy2)
    · have hsize : 2≤k := by
        have ha := i.isLt; have hb := i'.isLt
        have hne : i.val ≠ i'.val := fun h => hi (Fin.ext h)
        omega
      have hyi : Near adj 2 y (d i) := by
        rcases two_exhaust (by omega) j j' i hj with h|h
        · rw [h]; exact near_mono (by decide : 1≤2) hy1
        · rwa [h]
      exact near_mono (by omega) (near_trans hx1 (near_symm symm hyi))
  · have hy' : ∃ j,d j=y := by simpa [Outside] using hy
    obtain ⟨j,hj⟩ := hy'
    obtain ⟨i,i',hi,hx1,hx2⟩ := outside_two adj d symm tri hr hx
    have hk : 2≤k := by
      have ha := i.isLt; have hb := i'.isLt
      have hne : i.val ≠ i'.val := fun h => hi (Fin.ext h)
      omega
    rw [←hj]
    exact near_mono (by omega) (near_symm symm (anchor_outside_distance adj d symm qc j i i' hi
        (near_mono (by decide : 1≤2) hx1) hx2))
  · have hx' : ∃ i,d i=x := by simpa [Outside] using hx
    obtain ⟨i,hi⟩ := hx'
    obtain ⟨j,j',hj,hy1,hy2⟩ := outside_two adj d symm tri hr hy
    have hk : 2≤k := by
      have ha := j.isLt; have hb := j'.isLt
      have hne : j.val ≠ j'.val := fun h => hj (Fin.ext h)
      omega
    rw [←hi]
    exact near_mono (by omega) (anchor_outside_distance adj d symm qc i j j' hj
        (near_mono (by decide : 1≤2) hy1) hy2)
  · have hx' : ∃ i,d i=x := by simpa [Outside] using hx
    have hy' : ∃ j,d j=y := by simpa [Outside] using hy
    obtain ⟨i,hi⟩ := hx'; obtain ⟨j,hj⟩ := hy'
    rw [←hi,←hj]
    exact anchor_distance adj d symm qc i j

-- If k>=3, every pair involving an outside vertex has strictly smaller
-- distance than the sharp diameter bound.
theorem outside_strict {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ a b, adj a b → adj b a)
    (tri : ∀ a b c, adj a b → adj a c → adj b c → False)
    (conn : Connected adj) (hr : Restrained adj d) (hk : 3≤k)
    (x y : V) (hx : Outside d x) : Near adj (3*(k-1)-1) x y := by
  classical
  have qc := quotient_connected adj d symm conn hr.1 hr.2.1
  obtain ⟨i,i',hi,hx1,hx2⟩ := outside_two adj d symm tri hr hx
  by_cases hy : Outside d y
  · obtain ⟨j,j',hj,hy1,hy2⟩ := outside_two adj d symm tri hr hy
    exact near_mono (by omega) (outside_outside_distance adj d symm qc i i' j j' hi hj
        (near_mono (by decide : 1≤2) hx1) hx2 (near_mono (by decide : 1≤2) hy1) hy2)
  · have hy' : ∃ j,d j=y := by simpa [Outside] using hy
    obtain ⟨j,hj⟩ := hy'
    rw [←hj]
    exact near_mono (by omega) (near_symm symm (anchor_outside_distance adj d symm qc j i i' hi
        (near_mono (by decide : 1≤2) hx1) hx2))

-- The usual diameter is the least uniform bound on the lengths of shortest walks.
def DiamAtMost {V : Type} (adj : Graph V) (m : Nat) : Prop := ∀ x y, Near adj m x y

theorem touch92 {n : Nat} (adj : Graph (Fin n))
    (symm : ∀ a b, adj a b → adj b a)
    (irrefl : ∀ a, ¬ adj a a)
    (tri : ∀ a b c, adj a b → adj a c → adj b c → False)
    (conn : Connected adj) :
    ∃ gamma delta, IsMin (RestrainedSize adj) gamma ∧ IsMin (DiamAtMost adj) delta ∧ delta ≤ 3*gamma-3 := by
  obtain ⟨gamma,hg⟩ := restrained_min adj
  obtain ⟨d,hd⟩ := hg.1
  have hbound : DiamAtMost adj (3*gamma-3) := by
    intro x y
    apply near_mono _ (restrained_distance adj d symm tri conn hd x y)
    omega
  obtain ⟨delta,hdelta⟩ := min_exists (DiamAtMost adj) (3*gamma-3) hbound
  exact ⟨gamma,delta,hg,hdelta,hdelta.2 _ hbound⟩

-- Sharpness on paths of order 3k-2, with every third vertex an anchor.
def PathAdj {n : Nat} (a b : Fin n) : Prop := a.val+1=b.val ∨ b.val+1=a.val

theorem path_symm {n : Nat} : ∀ a b : Fin n, PathAdj a b → PathAdj b a := by
  intro a b h; exact h.symm

theorem path_irrefl {n : Nat} : ∀ a : Fin n, ¬ PathAdj a a := by
  intro a h; unfold PathAdj at h; omega

theorem path_tri {n : Nat} : ∀ a b c : Fin n, PathAdj a b → PathAdj a c → PathAdj b c → False := by
  intro a b c h h' h''; unfold PathAdj at *; omega

theorem path_near_forward {n : Nat} (t : Nat) : ∀ a b : Fin n, b.val=a.val+t → Near PathAdj t a b := by
  induction t with
  | zero =>
    intro a b h
    have he : a=b := Fin.ext (by omega)
    subst b
    exact near_refl PathAdj a 0
  | succ t ih =>
    intro a b h
    let c : Fin n := ⟨a.val+1,by have := b.isLt; omega⟩
    have he : PathAdj a c := Or.inl rfl
    have hcb : b.val=c.val+t := by simp [c]; omega
    exact near_mono (by omega) (near_trans (near_edge he) (ih c b hcb))

theorem path_conn {n : Nat} : Connected (@PathAdj n) := by
  intro a b
  by_cases h : a.val≤b.val
  · exact ⟨b.val-a.val,path_near_forward _ a b (by omega)⟩
  · exact ⟨a.val-b.val,near_symm path_symm (path_near_forward _ b a (by omega))⟩

theorem path_walk_lower {n : Nat} {a b : Fin n} {l : List (Fin n)} (w : Walk PathAdj a b l) :
    b.val+1 ≤ a.val+l.length := by
  induction w with
  | nil a => simp
  | cons h w ih => unfold PathAdj at h; simp; omega

def pathAnchors (k : Nat) : Fin k → Fin (3*k-2) := fun i => ⟨3*i.val,by have := i.isLt; omega⟩

theorem path_anchors_inj (k : Nat) : Function.Injective (pathAnchors k) := by
  intro a b h; have he := congrArg Fin.val h; change 3*a.val=3*b.val at he; apply Fin.ext; omega

theorem path_outside (k : Nat) (v : Fin (3*k-2)) : Outside (pathAnchors k) v ↔ v.val%3≠0 := by
  constructor
  · intro h hz
    let i : Fin k := ⟨v.val/3,by have := v.isLt; omega⟩
    apply h i
    apply Fin.ext
    change 3*(v.val/3)=v.val
    omega
  · intro h i he
    apply h
    have hh := congrArg Fin.val he
    change 3*i.val=v.val at hh
    omega

theorem path_restrained (k : Nat) : Restrained PathAdj (pathAnchors k) := by
  refine ⟨path_anchors_inj k,?_,?_⟩
  · intro v hv
    have hm := (path_outside k v).mp hv
    have hp := v.isLt
    by_cases h : v.val%3=1
    · let i : Fin k := ⟨v.val/3,by omega⟩
      exact ⟨i,Or.inr (by change 3*(v.val/3)+1=v.val; omega)⟩
    · let i : Fin k := ⟨v.val/3+1,by omega⟩
      exact ⟨i,Or.inl (by change v.val+1=3*(v.val/3+1); omega)⟩
  · intro v hv
    have hm := (path_outside k v).mp hv
    have hp := v.isLt
    by_cases h : v.val%3=1
    · let w : Fin (3*k-2) := ⟨v.val+1,by omega⟩
      exact ⟨w,Or.inl rfl,(path_outside k w).mpr (by change (v.val+1)%3≠0; omega)⟩
    · let w : Fin (3*k-2) := ⟨v.val-1,by omega⟩
      exact ⟨w,Or.inr (by change v.val-1+1=v.val; omega),(path_outside k w).mpr (by change (v.val-1)%3≠0; omega)⟩

theorem path_diam_lower {k m : Nat} (hk : 0<k) (h : DiamAtMost (@PathAdj (3*k-2)) m) : 3*k-3 ≤ m := by
  let a : Fin (3*k-2) := ⟨0,by omega⟩
  let b : Fin (3*k-2) := ⟨3*k-3,by omega⟩
  obtain ⟨l,w,hl⟩ := h a b
  have hh := path_walk_lower w
  change 3*k-3+1 ≤ 0+l.length at hh
  omega

theorem path_sharp (k : Nat) (hk : 0<k) :
    IsMin (RestrainedSize (@PathAdj (3*k-2))) k ∧ IsMin (DiamAtMost (@PathAdj (3*k-2))) (3*k-3) := by
  have hr := path_restrained k
  have hd : DiamAtMost (@PathAdj (3*k-2)) (3*k-3) := by
    intro x y
    exact near_mono (by omega) (restrained_distance PathAdj (pathAnchors k) path_symm path_tri path_conn hr x y)
  refine ⟨⟨⟨pathAnchors k,hr⟩,?_⟩,⟨hd,fun m hm => path_diam_lower hk hm⟩⟩
  intro j hj
  obtain ⟨d,hr'⟩ := hj
  have hh : DiamAtMost (@PathAdj (3*k-2)) (3*(j-1)) := fun x y => restrained_distance PathAdj d path_symm path_tri path_conn hr' x y
  have hl := path_diam_lower hk hh
  by_cases hzero : j=0
  · subst j
    have := hr'.2.1 ⟨0,by omega⟩ (fun i _ => by have := i.isLt; omega)
    obtain ⟨i,_⟩ := this
    have := i.isLt; omega
  · omega

#print axioms simple_walk
#print axioms closest_walk
#print axioms quotient_connected
#print axioms outside_two
#print axioms anchor_distance
#print axioms anchor_outside_distance
#print axioms outside_outside_distance
#print axioms restrained_distance
#print axioms outside_strict
#print axioms touch92
#print axioms path_restrained
#print axioms path_sharp
end RestrainedDiameter67
