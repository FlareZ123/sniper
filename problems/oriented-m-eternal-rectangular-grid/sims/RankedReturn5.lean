import Std

namespace RankedReturn5
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

variable {V : Type} [DecidableEq V]

-- A simultaneous move is a bijection of occupied sets, each guard staying
-- or using one directed edge. Pair lists are the explicit matching witness.
def MultiMove (arc : V → V → Prop) (G H : List V) : Prop :=
  ∃ P : List (V × V), (P.map Prod.fst).Nodup ∧ (P.map Prod.snd).Nodup ∧
    (∀ v, v ∈ P.map Prod.fst ↔ v ∈ G) ∧
    (∀ v, v ∈ P.map Prod.snd ↔ v ∈ H) ∧
    ∀ z ∈ P, z.1 = z.2 ∨ arc z.1 z.2

def Wins (arc : V → V → Prop) (active : V → Prop) (g : Nat) : Prop :=
  ∃ W : List V → Prop, (∃ G, W G) ∧
    ∀ G, W G → G.Nodup ∧ G.length = g ∧ (∀ v ∈ G, active v) ∧
      ∀ u, active u → u ∉ G → ∃ H, MultiMove arc G H ∧ u ∈ H ∧ W H

-- A directed path from a through the listed tail to u.
def PathTo (arc : V → V → Prop) (a : V) : List V → V → Prop
  | [], u => arc a u
  | b::bs, u => arc a b ∧ PathTo arc b bs u

def route (a : V) : List V → V → List (V × V)
  | [], u => [(a,u)]
  | b::bs, u => (a,b) :: route b bs u

theorem route_src (a : V) (L : List V) (u : V) : (route a L u).map Prod.fst = a :: L := by
  induction L generalizing a with
  | nil => rfl
  | cons b L ih => simp [route, ih]

theorem route_dst (a : V) (L : List V) (u : V) : (route a L u).map Prod.snd = L ++ [u] := by
  induction L generalizing a with
  | nil => rfl
  | cons b L ih => simp [route, ih]

theorem route_legal (arc : V → V → Prop) (a : V) (L : List V) (u : V)
    (h : PathTo arc a L u) : ∀ z ∈ route a L u, arc z.1 z.2 := by
  induction L generalizing a with
  | nil =>
    intro z hz
    simp [route] at hz
    subst z
    exact h
  | cons b L ih =>
    intro z hz
    rcases List.mem_cons.mp hz with rfl | hz
    · exact h.1
    · exact ih b h.2 z hz

-- Count lemmas for the rank-prefix invariant.
def pref (rank : V → Nat) (X : List V) (i : Nat) := X.countP (fun v => decide (rank v ≤ i))

theorem count_mono {p q : V → Bool} (L : List V)
    (h : ∀ x ∈ L, p x = true → q x = true) : L.countP p ≤ L.countP q := by
  induction L with
  | nil => simp
  | cons x L ih =>
    have ht := ih (fun v hv => h v (by simp [hv]))
    have hx := h x (by simp)
    cases hp : p x <;> cases hq : q x <;> simp [List.countP_cons,hp,hq] at * <;> omega

theorem count_erase (p : V → Bool) (L : List V) (a : V) (ha : a ∈ L) :
    L.countP p = (L.erase a).countP p + (if p a then 1 else 0) := by
  induction L with
  | nil => simp at ha
  | cons x L ih =>
    by_cases h : x = a
    · subst x
      simp [List.countP_cons]
    · have hL : a ∈ L := (List.mem_cons.mp ha).resolve_left (Ne.symm h)
      have hh := ih hL
      have he : ¬ (x == a) = true := by simpa using h
      rw [List.erase_cons_tail he]
      simp only [List.countP_cons]
      omega

theorem count_strict {p q : V → Bool} (L : List V)
    (h : ∀ x ∈ L, p x = true → q x = true) (a : V) (ha : a ∈ L)
    (hp : p a = false) (hq : q a = true) : L.countP p + 1 ≤ L.countP q := by
  have hm := count_mono (p:=p) (q:=q) (L.erase a) (fun x hx => h x (List.mem_of_mem_erase hx))
  have he := count_erase p L a ha
  have hf := count_erase q L a ha
  simp [hp,hq] at he hf
  omega

theorem pref_partition (rank : V → Nat) (X : List V) (i : Nat) :
    pref rank X (i+1) = pref rank X i + X.countP (fun v => decide (rank v = i+1)) := by
  induction X with
  | nil => simp [pref]
  | cons x X ih =>
    simp only [pref,List.countP_cons] at *
    by_cases h : rank x ≤ i
    · have h' : rank x ≤ i+1 := by omega
      have he : rank x ≠ i+1 := by omega
      simp [h,h',he]; omega
    · by_cases he : rank x = i+1
      · have h' : rank x ≤ i+1 := by omega
        have hn : ¬ i+1 ≤ i := by omega
        simp [h,h',he,hn]; omega
      · have h' : ¬rank x ≤ i+1 := by omega
        simp [h,h',he]; omega

theorem rank_exists (rank : V → Nat) (X : List V) (i : Nat)
    (h : pref rank X i < pref rank X (i+1)) : ∃ v ∈ X, rank v = i+1 := by
  classical
  by_cases hex : ∃ v ∈ X, rank v = i+1
  · exact hex
  · have hz : X.countP (fun v => decide (rank v = i+1)) = 0 := by
      rw [List.countP_eq_zero]
      intro a ha
      have hn : rank a ≠ i+1 := fun hh => hex ⟨a,ha,hh⟩
      simp [hn]
    have hh := pref_partition rank X i
    omega

theorem pref_zero (rank : V → Nat) (X : List V) (h : ∀ x ∈ X, 0 < rank x) : pref rank X 0 = 0 := by
  rw [pref,List.countP_eq_zero]
  intro x hx
  simp [Nat.ne_of_gt (h x hx)]

-- Generic nodup helpers.
theorem nodup_map_inj (f : V → V) (X : List V) (hn : X.Nodup)
    (hi : ∀ x ∈ X, ∀ y ∈ X, f x = f y → x = y) : (X.map f).Nodup := by
  induction X with
  | nil => simp
  | cons x X ih =>
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    apply List.nodup_cons.mpr
    constructor
    · intro hmem
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hmem
      have he' := hi y (by simp [hy]) x (by simp) he
      exact hx (he' ▸ hy)
    · exact ih hn' (fun y hy z hz => hi y (by simp [hy]) z (by simp [hz]))

theorem injective_on_of_nodup_map {f : V → Nat} {X : List V} (hn : (X.map f).Nodup) :
    ∀ x ∈ X, ∀ y ∈ X, f x = f y → x = y := by
  induction X with
  | nil => simp
  | cons v X ih =>
    have hnd := List.nodup_cons.mp hn
    intro x hx y hy he
    rcases List.mem_cons.mp hx with hxv | hx
    · rcases List.mem_cons.mp hy with hyv | hy
      · exact hxv.trans hyv.symm
      · exact False.elim (hnd.1 (List.mem_map.mpr ⟨y,hy,he.symm.trans (congrArg f hxv)⟩))
    · rcases List.mem_cons.mp hy with hyv | hy
      · exact False.elim (hnd.1 (List.mem_map.mpr ⟨x,hx,he.trans (congrArg f hyv)⟩))
      · exact ih hnd.2 x hx y hy he

theorem nodup_filter (p : V → Bool) (X : List V) (h : X.Nodup) : (X.filter p).Nodup := by
  induction X with
  | nil => simp
  | cons v X ih =>
    obtain ⟨hv,hn⟩ := List.nodup_cons.mp h
    cases hp : p v
    · simpa [List.filter_cons,hp] using ih hn
    · simp [List.filter_cons,hp,List.nodup_cons,ih hn]
      intro hmem
      exact hv hmem

-- The descent selection uses one mover at *every* occupied rank, not only
-- tight prefix boundaries. Descending selection forces the occupied parent
-- of a selected child to be the next mover, preventing collisions.
def GoodMovers (rank : V → Nat) (parent : V → V) (X : List V)
    (j : Nat) (force : Option V) (M : List V) : Prop :=
  (∀ v ∈ M, v ∈ X ∧ 1 ≤ rank v ∧ rank v ≤ j) ∧
  (M.map rank).Nodup ∧
  (∀ i, 1 ≤ i → i ≤ j → (∃ v ∈ X, rank v = i) → ∃ v ∈ M, rank v = i) ∧
  (∀ v ∈ M, parent v ∈ X → parent v ∈ M) ∧
  (∀ v, force = some v → v ∈ M)

theorem select_movers (rank : V → Nat) (parent : V → V) (X : List V)
    (hpos : ∀ v ∈ X, 1 ≤ rank v)
    (hpar : ∀ v ∈ X, rank (parent v) + 1 = rank v) (j : Nat) :
    ∀ force : Option V, (∀ v, force = some v → v ∈ X ∧ rank v = j) →
      ∃ M, GoodMovers rank parent X j force M := by
  classical
  induction j with
  | zero =>
    intro force hf
    refine ⟨[],?_,by simp,?_,?_,?_⟩
    · simp
    · intro i hi hj; omega
    · simp
    · intro v hv
      have hh := hf v hv
      have hh' := hpos v hh.1
      omega
  | succ j ih =>
    intro force hf
    by_cases hex : ∃ v ∈ X, rank v = j+1
    · have hchoose : ∃ v ∈ X, rank v = j+1 ∧ (∀ w, force = some w → w = v) := by
        cases force with
        | none =>
          obtain ⟨v,hv,hr⟩ := hex
          exact ⟨v,hv,hr,by simp⟩
        | some v =>
          have hh := hf v rfl
          exact ⟨v,hh.1,hh.2,by simp⟩
      obtain ⟨v,hv,hr,hf'⟩ := hchoose
      let force' : Option V := if parent v ∈ X then some (parent v) else none
      have hf2 : ∀ w, force' = some w → w ∈ X ∧ rank w = j := by
        intro w hw
        by_cases hp : parent v ∈ X
        · have he : parent v = w := by simpa [force',hp] using hw
          subst w
          exact ⟨hp,by have := hpar v hv; omega⟩
        · simp [force',hp] at hw
      obtain ⟨M,hm,hnd,hcover,hclosed,hforced⟩ := ih force' hf2
      refine ⟨v::M,?_,?_,?_,?_,?_⟩
      · intro w hw
        rcases List.mem_cons.mp hw with rfl | hw
        · exact ⟨hv,by omega,by omega⟩
        · have hh := hm w hw
          exact ⟨hh.1,hh.2.1,by omega⟩
      · simp only [List.map_cons,List.nodup_cons]
        refine ⟨?_,hnd⟩
        intro hh
        obtain ⟨w,hw,he⟩ := List.mem_map.mp hh
        have hb := (hm w hw).2.2
        omega
      · intro i hi hle hxi
        by_cases he : i = j+1
        · exact ⟨v,by simp,by omega⟩
        · obtain ⟨w,hw,hw'⟩ := hcover i hi (by omega) hxi
          exact ⟨w,by simp [hw],hw'⟩
      · intro w hw hp
        rcases List.mem_cons.mp hw with rfl | hw
        · have he : force' = some (parent w) := by simp [force',hp]
          exact List.mem_cons_of_mem _ (hforced _ he)
        · exact List.mem_cons_of_mem _ (hclosed w hw hp)
      · intro w hw
        have he := hf' w hw
        simp [he]
    · obtain ⟨M,hm,hnd,hcover,hclosed,_⟩ := ih none (by simp)
      refine ⟨M,?_,hnd,?_,hclosed,?_⟩
      · intro v hv
        have hh := hm v hv
        exact ⟨hh.1,hh.2.1,by omega⟩
      · intro i hi hle hxi
        by_cases he : i = j+1
        · subst i
          exact False.elim (hex hxi)
        · exact hcover i hi (by omega) hxi
      · intro v hv
        exact False.elim (hex ⟨v,(hf v hv).1,(hf v hv).2⟩)

-- Exterior configurations: exactly r distinct guards and all prefix quotas.
def Exterior (rank : V → Nat) (r : Nat) (X : List V) : Prop :=
  X.Nodup ∧ X.length = r ∧ (∀ v ∈ X, 1 ≤ rank v ∧ rank v ≤ r) ∧
  ∀ i, i ≤ r → i ≤ pref rank X i

theorem pref_map_mono (rank : V → Nat) (X : List V) (f : V → V) (i : Nat)
    (h : ∀ x ∈ X, rank (f x) ≤ rank x) : pref rank X i ≤ pref rank (X.map f) i := by
  unfold pref
  rw [List.countP_map]
  apply count_mono
  intro x hx hp
  simp only [Function.comp_apply,decide_eq_true_eq] at *
  exact Nat.le_trans (h x hx) hp

theorem pref_map_strict (rank : V → Nat) (X : List V) (f : V → V) (i : Nat)
    (h : ∀ x ∈ X, rank (f x) ≤ rank x) (v : V) (hv : v ∈ X)
    (hb : i < rank v) (ha : rank (f v) ≤ i) :
    pref rank X i + 1 ≤ pref rank (X.map f) i := by
  unfold pref
  rw [List.countP_map]
  refine count_strict X ?_ v hv ?_ ?_
  · intro x hx hp
    simp only [Function.comp_apply,decide_eq_true_eq] at *
    exact Nat.le_trans (h x hx) hp
  · simp [Nat.not_le_of_lt hb]
  · simp [ha]

def moveOut (parent : V → V) (M : List V) (v : V) : V := if v ∈ M then parent v else v

theorem moveOut_inj (rank : V → Nat) (parent : V → V) (X M : List V)
    (hm : ∀ v ∈ M, v ∈ X) (hnd : (M.map rank).Nodup)
    (hpar : ∀ v ∈ X, rank (parent v)+1 = rank v)
    (hclosed : ∀ v ∈ M, parent v ∈ X → parent v ∈ M) :
    ∀ x ∈ X, ∀ y ∈ X, moveOut parent M x = moveOut parent M y → x = y := by
  intro x hx y hy he
  by_cases hxm : x ∈ M <;> by_cases hym : y ∈ M
  · have he' : parent x = parent y := by simpa [moveOut,hxm,hym] using he
    have hpx := hpar x hx; have hpy := hpar y hy
    have hh := congrArg rank he'
    exact injective_on_of_nodup_map hnd x hxm y hym (by omega)
  · have he' : parent x = y := by simpa [moveOut,hxm,hym] using he
    exact False.elim (hym (he' ▸ hclosed x hxm (he'.symm ▸ hy)))
  · have he' : x = parent y := by simpa [moveOut,hxm,hym] using he
    exact False.elim (hxm (he'.symm ▸ hclosed y hym (he' ▸ hx)))
  · simpa [moveOut,hxm,hym] using he

-- The exact result of moving a single representative of each occupied rank.
-- There is one returning guard at rank zero and all other images are exterior.
theorem descent (rank : V → Nat) (parent : V → V) (r : Nat) (X : List V)
    (hr : 0 < r) (hX : Exterior rank r X)
    (hpar : ∀ v ∈ X, rank (parent v)+1 = rank v) :
    ∃ f : V → V, ∃ a : V, ∃ Y : List V,
      (X.map f).Nodup ∧ rank a = 0 ∧ Y.Nodup ∧ Y.length+1=r ∧
      (∀ y ∈ Y, 1 ≤ rank y ∧ rank y ≤ r) ∧
      (∀ i, i < r → i ≤ pref rank Y i) ∧
      (∀ v, v ∈ X.map f ↔ v = a ∨ v ∈ Y) ∧
      ∀ v ∈ X, f v = v ∨ f v = parent v := by
  classical
  obtain ⟨hnd,hlen,hb,hpref⟩ := hX
  obtain ⟨M,hm,hMnd,hcover,hclosed,_⟩ := select_movers rank parent X
    (fun v hv => (hb v hv).1) hpar r none (by simp)
  let f := moveOut parent M
  have hfi : ∀ x ∈ X, ∀ y ∈ X, f x = f y → x = y :=
    moveOut_inj rank parent X M (fun v hv => (hm v hv).1) hMnd hpar hclosed
  have hmap := nodup_map_inj f X hnd hfi
  have hfdesc : ∀ v ∈ X, rank (f v) ≤ rank v := by
    intro v hv
    by_cases h : v ∈ M
    · have hp := hpar v hv
      simp [f,moveOut,h]; omega
    · simp [f,moveOut,h]
  have hfmove : ∀ v ∈ X, f v = v ∨ f v = parent v := by
    intro v hv
    by_cases h : v ∈ M <;> simp [f,moveOut,h]
  have hp0 := pref_zero rank X (fun v hv => (hb v hv).1)
  have hp1 := hpref 1 (by omega)
  have hlt : pref rank X 0 < pref rank X (0+1) := by
    change pref rank X 0 < pref rank X 1
    omega
  obtain ⟨w,hw,hwr⟩ := hcover 1 (by omega) (by omega) (rank_exists rank X 0 hlt)
  let a := f w
  have ha0 : rank a = 0 := by
    have hp := hpar w (hm w hw).1
    simp [a,f,moveOut,hw]; omega
  have ha : a ∈ X.map f := List.mem_map.mpr ⟨w,(hm w hw).1,rfl⟩
  have hzero : ∀ v ∈ X.map f, rank v = 0 → v = a := by
    intro v hv hz
    obtain ⟨z,hzX,he⟩ := List.mem_map.mp hv
    have he' : rank (f z) = 0 := by rw [he,hz]
    by_cases hzm : z ∈ M
    · have hp := hpar z hzX
      have hh : rank (parent z) = 0 := by simpa [f,moveOut,hzm] using he'
      have hz1 : rank z = 1 := by omega
      have hzw := injective_on_of_nodup_map hMnd z hzm w hw (by omega)
      simpa [hzw,a] using he.symm
    · have hh : rank z = 0 := by simpa [f,moveOut,hzm] using he'
      have := (hb z hzX).1
      omega
  let Y := (X.map f).erase a
  have hYnd : Y.Nodup := hmap.erase a
  have hYlen : Y.length+1=r := by
    have hh := List.length_erase_of_mem ha
    simp only [List.length_map,hlen] at hh
    change ((X.map f).erase a).length+1=r
    omega
  have hYb : ∀ y ∈ Y, 1 ≤ rank y ∧ rank y ≤ r := by
    intro y hy
    have hy' := (hmap.mem_erase_iff.mp hy)
    have hp : rank y ≠ 0 := fun hh => hy'.1 (hzero y hy'.2 hh)
    obtain ⟨v,hv,he⟩ := List.mem_map.mp hy'.2
    have hh := hfdesc v hv
    rw [he] at hh
    have hb' := (hb v hv).2
    omega
  have hYmem : ∀ v, v ∈ X.map f ↔ v = a ∨ v ∈ Y := by
    intro v
    constructor
    · intro hv
      by_cases he : v = a
      · exact Or.inl he
      · exact Or.inr (hmap.mem_erase_iff.mpr ⟨he,hv⟩)
    · intro hv
      rcases hv with rfl | hv
      · exact ha
      · exact List.mem_of_mem_erase hv
  refine ⟨f,a,Y,hmap,ha0,hYnd,hYlen,hYb,?_,hYmem,hfmove⟩
  intro i hi
  have he := count_erase (fun v => decide (rank v ≤ i)) (X.map f) a ha
  have hle : rank a ≤ i := by omega
  simp only [hle,decide_true,ite_true] at he
  have hEq : pref rank (X.map f) i = pref rank Y i + 1 := he
  by_cases ht : pref rank X i = i
  · have hpi := hpref (i+1) (by omega)
    obtain ⟨v,hv,hvr⟩ := hcover (i+1) (by omega) (by omega) (rank_exists rank X i (by omega))
    have hvX := (hm v hv).1
    have hp := hpar v hvX
    have hfa : rank (f v) ≤ i := by simp [f,moveOut,hv]; omega
    have hh := pref_map_strict rank X f i hfdesc v hvX (by omega) hfa
    omega
  · have hh := pref_map_mono rank X f i hfdesc
    have hpi := hpref i (by omega)
    omega

def pairMoves (X : List V) (f : V → V) : List (V × V) := X.map (fun v => (v,f v))

theorem pair_src (X : List V) (f : V → V) : (pairMoves X f).map Prod.fst = X := by
  simp [pairMoves,List.map_map,Function.comp_def]

theorem pair_dst (X : List V) (f : V → V) : (pairMoves X f).map Prod.snd = X.map f := by
  simp [pairMoves,List.map_map,Function.comp_def]

theorem pair_legal (arc : V → V → Prop) (X : List V) (f : V → V)
    (h : ∀ v ∈ X, v=f v ∨ arc v (f v)) :
    ∀ z ∈ pairMoves X f, z.1=z.2 ∨ arc z.1 z.2 := by
  intro z hz
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hz
  exact h v hv

theorem nodup_two (A B : List V) (hA : A.Nodup) (hB : B.Nodup)
    (h : ∀ v ∈ A, v ∉ B) : (A++B).Nodup := by
  refine List.nodup_append.mpr ⟨hA,hB,?_⟩
  intro x hx y hy he
  exact h x hx (he.symm ▸ hy)

theorem nodup_three (A B C : List V) (hA : A.Nodup) (hB : B.Nodup) (hC : C.Nodup)
    (hAB : ∀ v ∈ A, v ∉ B) (hAC : ∀ v ∈ A, v ∉ C) (hBC : ∀ v ∈ B, v ∉ C) :
    ((A++B)++C).Nodup := by
  refine nodup_two _ _ (nodup_two _ _ hA hB hAB) hC ?_
  intro v hv
  rcases List.mem_append.mp hv with hv | hv
  · exact hAC v hv
  · exact hBC v hv

-- The core is occupied before and after the simultaneous shift. Exactly one
-- outside guard returns at a, the core path leads to u, and all other images
-- are exterior. This constructs the actual matching, not a teleportation.
theorem relay_move (arc : V → V → Prop) (C X Y : List V) (a u : V) (L : List V) (f : V → V)
    (hC : C.Nodup) (hX : X.Nodup) (hCX : ∀ v ∈ X, v ∉ C)
    (hCY : ∀ v ∈ Y, v ∉ C) (huC : u ∉ C) (huY : u ∉ Y)
    (hpath : (a::L).Nodup) (hsub : ∀ v ∈ a::L, v ∈ C)
    (harc : PathTo arc a L u)
    (hmap : (X.map f).Nodup)
    (hmem : ∀ v, v ∈ X.map f ↔ v=a ∨ v∈Y)
    (hf : ∀ v ∈ X, v=f v ∨ arc v (f v)) :
    MultiMove arc (C++X) (C++u::Y) := by
  let R := C.filter (fun v => decide (v ∉ a::L))
  have hR : ∀ v, v∈R ↔ v∈C ∧ v∉a::L := by
    intro v; simp [R,List.mem_filter]
  have hRnd : R.Nodup := nodup_filter _ _ hC
  have haC : a∈C := hsub _ (by simp)
  have hLC : ∀ v∈L, v∈C := fun v hv => hsub v (by simp [hv])
  have haL : a∉L := (List.nodup_cons.mp hpath).1
  have hLnd : L.Nodup := (List.nodup_cons.mp hpath).2
  let P := (route a L u ++ pairMoves R id) ++ pairMoves X f
  have hs : P.map Prod.fst = ((a::L)++R)++X := by
    simp [P,List.map_append,route_src,pair_src]
  have ht : P.map Prod.snd = ((L++[u])++R)++X.map f := by
    simp [P,List.map_append,route_dst,pair_dst]
  refine ⟨P,?_,?_,?_,?_,?_⟩
  · rw [hs]
    refine nodup_three _ _ _ hpath hRnd hX ?_ ?_ ?_
    · intro v hv hvr
      exact (hR v).mp hvr |>.2 hv
    · intro v hv hvx
      exact hCX v hvx (hsub v hv)
    · intro v hv hvx
      exact hCX v hvx ((hR v).mp hv).1
  · rw [ht]
    have hLu : (L++[u]).Nodup := nodup_two _ _ hLnd (by simp) (by
      intro v hv h
      have he : v=u := by simpa using h
      exact huC (he ▸ hLC v hv))
    refine nodup_three _ _ _ hLu hRnd hmap ?_ ?_ ?_
    · intro v hv hvr
      rcases List.mem_append.mp hv with hv | hv
      · exact (hR v).mp hvr |>.2 (by simp [hv])
      · have he : v=u := by simpa using hv
        exact huC (he ▸ ((hR v).mp hvr).1)
    · intro v hv hvm
      rcases List.mem_append.mp hv with hv | hv
      · rcases (hmem v).mp hvm with he | hy
        · exact haL (he ▸ hv)
        · exact hCY v hy (hLC v hv)
      · have he : v=u := by simpa using hv
        subst v
        rcases (hmem u).mp hvm with h | h
        · exact huC (h.symm ▸ haC)
        · exact huY h
    · intro v hv hvm
      rcases (hmem v).mp hvm with he | hy
      · exact (hR v).mp hv |>.2 (by simp [he])
      · exact hCY v hy ((hR v).mp hv).1
  · intro v
    rw [hs]
    simp only [List.mem_append]
    constructor
    · intro h
      rcases h with (hp|hr)|hx
      · exact Or.inl (hsub v hp)
      · exact Or.inl ((hR v).mp hr).1
      · exact Or.inr hx
    · intro h
      rcases h with hc|hx
      · by_cases hp : v∈a::L
        · exact Or.inl (Or.inl hp)
        · exact Or.inl (Or.inr ((hR v).mpr ⟨hc,hp⟩))
      · exact Or.inr hx
  · intro v
    rw [ht]
    simp only [List.mem_append,List.mem_singleton,List.mem_cons,List.not_mem_nil,or_false,hmem]
    constructor
    · intro h
      rcases h with ((hl|hu)|hR')|(ha|hy)
      · exact Or.inl (hLC v hl)
      · exact Or.inr (Or.inl hu)
      · exact Or.inl ((hR v).mp hR').1
      · exact Or.inl (ha.symm ▸ haC)
      · exact Or.inr (Or.inr hy)
    · intro h
      rcases h with hc|(hu|hy)
      · by_cases he : v=a
        · exact Or.inr (Or.inl he)
        · by_cases hl : v∈L
          · exact Or.inl (Or.inl (Or.inl hl))
          · exact Or.inl (Or.inr ((hR v).mpr ⟨hc,by simp [he,hl]⟩))
      · exact Or.inl (Or.inl (Or.inr hu))
      · exact Or.inr (Or.inr hy)
  · intro z hz
    rcases List.mem_append.mp hz with hz | hz
    · rcases List.mem_append.mp hz with hz | hz
      · exact Or.inr (route_legal arc a L u harc z hz)
      · exact pair_legal arc R id (by intro v _; exact Or.inl rfl) z hz
    · exact pair_legal arc X f hf z hz

-- Simple exterior replacement, when an existing exterior guard can move
-- directly to the attacked vertex by its parent arc.
theorem parent_move (arc : V → V → Prop) (rank : V → Nat) (r : Nat) (C X : List V) (x u : V)
    (hC : C.Nodup) (hCX : ∀ v∈X, v∉C) (hX : Exterior rank r X)
    (hx : x∈X) (hu : u∉X) (huC : u∉C)
    (hur : 1≤rank u ∧ rank u≤r) (hdown : rank u≤rank x) (harc : arc x u) :
    ∃ Z, Exterior rank r Z ∧ u∈Z ∧ MultiMove arc (C++X) (C++Z) := by
  let f : V → V := fun v => if v=x then u else v
  let Z := X.map f
  obtain ⟨hXnd,hXlen,hXb,hXpref⟩ := hX
  have hfi : ∀ v∈X, ∀ w∈X, f v=f w → v=w := by
    intro v hv w hw he
    by_cases h1 : v=x <;> by_cases h2 : w=x
    · exact h1.trans h2.symm
    · have h : u=w := by simpa [f,h1,h2] using he
      exact False.elim (hu (h.symm ▸ hw))
    · have h : v=u := by simpa [f,h1,h2] using he
      exact False.elim (hu (h ▸ hv))
    · simpa [f,h1,h2] using he
  have hZnd : Z.Nodup := nodup_map_inj f X hXnd hfi
  have hZb : ∀ v∈Z, 1≤rank v ∧ rank v≤r := by
    intro v hv
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hv
    by_cases h : w=x
    · simpa [f,h] using hur
    · simpa [f,h] using hXb w hw
  have hZpref : ∀ i, i≤r → i≤pref rank Z i := by
    intro i hi
    have h := pref_map_mono rank X f i (by
      intro v hv
      by_cases h : v=x
      · subst v; simpa [f] using hdown
      · simp [f,h])
    exact Nat.le_trans (hXpref i hi) h
  have huZ : u∈Z := List.mem_map.mpr ⟨x,hx,by simp [f]⟩
  refine ⟨Z,⟨hZnd,by simp [Z,hXlen],hZb,hZpref⟩,huZ,?_⟩
  let P := pairMoves C id ++ pairMoves X f
  have hs : P.map Prod.fst = C++X := by simp [P,List.map_append,pair_src]
  have ht : P.map Prod.snd = C++Z := by simp [P,List.map_append,pair_dst,Z]
  refine ⟨P,?_,?_,by intro v; rw [hs],by intro v; rw [ht],?_⟩
  · rw [hs]
    exact nodup_two _ _ hC hXnd (by intro v hv h; exact hCX v h hv)
  · rw [ht]
    refine nodup_two _ _ hC hZnd ?_
    intro v hv hz
    obtain ⟨w,hw,he⟩ := List.mem_map.mp hz
    by_cases h : w=x
    · have h' : u=v := by simpa [f,h] using he
      exact huC (h'.symm ▸ hv)
    · have h' : w=v := by simpa [f,h] using he
      exact hCX w hw (h'.symm ▸ hv)
  · intro z hz
    rcases List.mem_append.mp hz with hz | hz
    · exact pair_legal arc C id (by intro v _; exact Or.inl rfl) z hz
    · refine pair_legal arc X f ?_ z hz
      intro v hv
      by_cases h : v=x
      · subst v; exact Or.inr (by simpa [f] using harc)
      · exact Or.inl (by simp [f,h])

-- Full ranked-return upper bound for the actual simultaneous-move game.
-- The initial list can be taken from a maximal-rank parent path.
theorem ranked_return (arc : V → V → Prop) (C : List V) (rank : V → Nat) (parent : V → V) (r : Nat)
    (hC : C.Nodup) (hcore : ∀ v, v∈C ↔ rank v=0) (hbound : ∀ v, rank v≤r)
    (hparent : ∀ v, 0<rank v → arc v (parent v) ∧ rank (parent v)+1=rank v)
    (hroute : ∀ a u, a∈C → u∉C → ∃ L, (a::L).Nodup ∧ (∀ v∈a::L, v∈C) ∧ PathTo arc a L u)
    (hinit : ∃ X, Exterior rank r X) : Wins arc (fun _ => True) (C.length+r) := by
  classical
  let W : List V → Prop := fun G => ∃ X, Exterior rank r X ∧ G=C++X
  obtain ⟨X0,hX0⟩ := hinit
  refine ⟨W,⟨C++X0,X0,hX0,rfl⟩,?_⟩
  intro G hG
  obtain ⟨X,hX,rfl⟩ := hG
  have hCX : ∀ v∈X, v∉C := by
    intro v hv hc
    have hh := (hX.2.2.1 v hv).1
    have hz := (hcore v).mp hc
    omega
  refine ⟨nodup_two _ _ hC hX.1 (by intro v hv h; exact hCX v h hv),?_,by simp,?_⟩
  · simp [hX.2.1]
  · intro u _ hu
    have huC : u∉C := fun hc => hu (List.mem_append.mpr (Or.inl hc))
    have huX : u∉X := fun hx => hu (List.mem_append.mpr (Or.inr hx))
    have hur0 : rank u ≠ 0 := fun h => huC ((hcore u).mpr h)
    have hur : 1≤rank u ∧ rank u≤r := ⟨by omega,hbound u⟩
    have hr : 0<r := by omega
    by_cases hdirect : ∃ x∈X, parent x=u
    · obtain ⟨x,hx,he⟩ := hdirect
      have hp := hparent x (by have := (hX.2.2.1 x hx).1; omega)
      rw [he] at hp
      obtain ⟨Z,hZ,huZ,hmove⟩ := parent_move arc rank r C X x u hC hCX hX hx huX huC hur (by omega) hp.1
      exact ⟨C++Z,hmove,List.mem_append.mpr (Or.inr huZ),Z,hZ,rfl⟩
    · obtain ⟨f,a,Y,hmap,ha0,hYnd,hYlen,hYb,hYpref,hmem,hf⟩ := descent rank parent r X hr hX (by
        intro v hv; exact (hparent v (by have := (hX.2.2.1 v hv).1; omega)).2)
      have huMap : u∉X.map f := by
        intro hm
        obtain ⟨v,hv,he⟩ := List.mem_map.mp hm
        rcases hf v hv with hh|hh
        · exact huX (hh.symm.trans he ▸ hv)
        · exact hdirect ⟨v,hv,hh.symm.trans he⟩
      have huY : u∉Y := fun hy => huMap ((hmem u).mpr (Or.inr hy))
      have hCY : ∀ v∈Y, v∉C := by
        intro v hv hc
        have hh := (hYb v hv).1
        have hz := (hcore v).mp hc
        omega
      have haC := (hcore a).mpr ha0
      obtain ⟨L,hL,hsub,hpath⟩ := hroute a u haC huC
      have hmove := relay_move arc C X Y a u L f hC hX.1 hCX hCY huC huY hL hsub hpath hmap hmem (by
        intro v hv
        rcases hf v hv with he | he
        · exact Or.inl he.symm
        · right; rw [he]; exact (hparent v (by have := (hX.2.2.1 v hv).1; omega)).1)
      have hZ : Exterior rank r (u::Y) := by
        refine ⟨List.nodup_cons.mpr ⟨huY,hYnd⟩,by simp; omega,?_,?_⟩
        · intro v hv
          rcases List.mem_cons.mp hv with rfl | hv
          · exact hur
          · exact hYb v hv
        · intro i hi
          by_cases h : i=r
          · subst i
            unfold pref
            rw [List.countP_eq_length.mpr]
            · simp; omega
            · intro v hv
              simp [hbound v]
          · have hh := hYpref i (by omega)
            unfold pref at *
            simp only [List.countP_cons]
            omega
      exact ⟨C++u::Y,hmove,by simp,u::Y,hZ,rfl⟩

#print axioms select_movers
#print axioms descent
#print axioms relay_move
#print axioms ranked_return

end RankedReturn5
