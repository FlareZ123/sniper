import PeriodicCore4

/-! Agent 4: block transposition for literal binary codes with one long a-run.
`true` is a, `false` is b. A row is either nonterminal, with a b
immediately following its long run, or terminal, with no trailing b.
The existing rectangle theorem is imported, not assumed as an axiom. -/
namespace PartialRunPacking4
open PeriodicCore4 (pref comp pref_nil comp_cancel comp_head comp_cons comp_symm sep packed packing rectangle_packing)

abbrev W := List Bool
abbrev Code := W → Prop

def aa (n : Nat) : W := List.replicate n true
def ff (n : Nat) : W := aa n ++ [false]
def ex (u : List Nat) : W := u.flatMap ff
def free (r : Nat) (u : List Nat) : Prop := ∀ n ∈ u, n < r
def ext (r : Nat) (w : W) : Prop := ∃ u s, free r u ∧ s < r ∧ w = ex u ++ aa s

def Good (C : Code) (xs : List W) := ∀ w ∈ xs, C w
def UD (C : Code) := ∀ xs ys : List W, Good C xs → Good C ys → xs.flatten = ys.flatten → xs = ys

@[simp] theorem aa_zero : aa 0 = [] := rfl
@[simp] theorem aa_succ (n : Nat) : aa (n+1) = true :: aa n := rfl
@[simp] theorem ff_zero : ff 0 = [false] := rfl
@[simp] theorem ff_succ (n : Nat) : ff (n+1) = true :: ff n := rfl
@[simp] theorem aa_add (m n : Nat) : aa m ++ aa n = aa (m+n) := by simp [aa]
@[simp] theorem ff_add (m n : Nat) : aa m ++ ff n = ff (m+n) := by simp [ff,←List.append_assoc]
@[simp] theorem ex_nil : ex [] = [] := rfl
@[simp] theorem ex_cons (n : Nat) (u : List Nat) : ex (n::u) = ff n ++ ex u := rfl
@[simp] theorem ex_append (u v : List Nat) : ex (u++v) = ex u ++ ex v := List.flatMap_append
@[simp] theorem aa_len (n : Nat) : (aa n).length = n := by simp [aa]
@[simp] theorem ff_len (n : Nat) : (ff n).length = n+1 := by simp [ff]
@[simp] theorem aa_ac (n : Nat) : (aa n).count true = n := by simp [aa]
@[simp] theorem ff_ac (n : Nat) : (ff n).count true = n := by simp [ff]
@[simp] theorem aa_bc (n : Nat) : (aa n).count false = 0 := by rw [aa,List.count_replicate]; rfl
@[simp] theorem ff_bc (n : Nat) : (ff n).count false = 1 := by simp [ff]

theorem ff_comp {i j : Nat} {u v : W} (h : comp (ff i ++ u) (ff j ++ v)) : i = j := by
  induction i generalizing j with
  | zero =>
    cases j with
    | zero => rfl
    | succ j => simp at h; have bad := comp_head h; contradiction
  | succ i ih =>
    cases j with
    | zero => simp at h; have bad := comp_head h; contradiction
    | succ j =>
      simp only [ff_succ,List.cons_append] at h
      exact congrArg Nat.succ (ih (comp_cons.mp h))

theorem ff_vs_aa {i j : Nat} {u : W} (hij : i < j) : ¬ comp (ff i ++ u) (aa j) := by
  induction i generalizing j with
  | zero =>
    cases j with
    | zero => omega
    | succ j => intro h; simp at h; have bad := comp_head h; contradiction
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j =>
      intro h; simp only [ff_succ,aa_succ,List.cons_append] at h
      exact ih (by omega) (comp_cons.mp h)

theorem ex_pref {u v : List Nat} (h : pref (ex u) (ex v)) : pref u v := by
  induction u generalizing v with
  | nil => exact pref_nil _
  | cons i u ih =>
    cases v with
    | nil => obtain ⟨t,ht⟩ := h; have hh := congrArg List.length ht; simp at hh; omega
    | cons j v =>
      simp only [ex_cons] at h
      have hij := ff_comp (Or.inl h)
      subst j
      obtain ⟨t,ht⟩ := ih (PeriodicCore4.pref_cancel h)
      exact ⟨t,by simp [ht]⟩

theorem ex_comp {u v : List Nat} (h : comp (ex u) (ex v)) : comp u v :=
  h.elim (fun h => Or.inl (ex_pref h)) (fun h => Or.inr (ex_pref h))

theorem comp_prepend {A : Type} (p : List A) {u v : List A} (h : comp u v) : comp (p++u) (p++v) := by
  rcases h with ⟨t,ht⟩ | ⟨t,ht⟩
  · exact Or.inl ⟨t,by simp [ht,List.append_assoc]⟩
  · exact Or.inr ⟨t,by simp [ht,List.append_assoc]⟩

theorem ex_reverse_count (u : List Nat) (b : Bool) : (ex u.reverse).count b = (ex u).count b := by
  induction u with
  | nil => rfl
  | cons n u ih => simp [List.reverse_cons,List.count_append,ih,Nat.add_comm]

theorem ex_reverse_len (u : List Nat) : (ex u.reverse).length = (ex u).length := by
  induction u with
  | nil => rfl
  | cons n u ih => simp [List.reverse_cons,ih,Nat.add_comm]

theorem free_nil (r : Nat) : free r [] := by simp [free]
theorem free_cons {r n : Nat} {u : List Nat} (hn : n<r) (hu : free r u) : free r (n::u) := by
  intro i hi; rcases List.mem_cons.mp hi with h|h
  · simpa [h] using hn
  · exact hu i h

theorem free_append {r : Nat} {u v : List Nat} (hu : free r u) (hv : free r v) : free r (u++v) := by
  intro i hi; exact (List.mem_append.mp hi).elim (hu i) (hv i)

theorem free_rev {r : Nat} {u : List Nat} (h : free r u) : free r u.reverse := fun i hi => h i (List.mem_reverse.mp hi)

theorem ex_tail_free {r : Nat} (u : List Nat) (h : free r u) : ∃ v, free r v ∧ (ex u).tail = ex v := by
  cases u with
  | nil => exact ⟨[],free_nil r,rfl⟩
  | cons n u =>
    have ht : free r u := fun i hi => h i (List.mem_cons_of_mem _ hi)
    cases n with
    | zero => exact ⟨u,ht,rfl⟩
    | succ n =>
      have hn : n<r := by have := h (n+1) (by simp); omega
      exact ⟨n::u,free_cons hn ht,rfl⟩

theorem drop_tail (w : W) (n : Nat) : w.drop (n+1) = w.tail.drop n := by cases w <;> simp

theorem ex_drop_free {r : Nat} (n : Nat) (u : List Nat) (h : free r u) : ∃ v, free r v ∧ (ex u).drop n = ex v := by
  induction n generalizing u with
  | zero => exact ⟨u,h,rfl⟩
  | succ n ih =>
    obtain ⟨v,hv,he⟩ := ex_tail_free u h
    rw [drop_tail,he]
    exact ih v hv

theorem ex_suffix_free {r : Nat} {u : List Nat} (hu : free r u) {p q : W} (h : ex u = p++q) : ∃ v, free r v ∧ q = ex v := by
  obtain ⟨v,hv,he⟩ := ex_drop_free p.length u hu
  rw [h,List.drop_left] at he
  exact ⟨v,hv,he⟩

theorem ext_nil {r : Nat} (hr : 0<r) : ext r [] := ⟨[],0,free_nil r,hr,rfl⟩

theorem ext_complete {r : Nat} {w : W} (h : ext r w) : ∃ u, free r u ∧ w++[false] = ex u := by
  obtain ⟨u,s,hu,hs,rfl⟩ := h
  exact ⟨u++[s],free_append hu (free_cons hs (free_nil r)),by simp [ff,List.append_assoc]⟩

theorem align_right {r : Nat} {u v : W} (hr : 0<r) (hu : ext r u) (hv : ext r v) (hc : comp u v) :
    ∃ p q, free r p ∧ free r q ∧ u++ex p = v++ex q := by
  rcases hc with ⟨t,ht⟩ | ⟨t,ht⟩
  · obtain ⟨w,hw,he⟩ := ext_complete hv
    have he' : ex w = u++(t++[false]) := by rw [←he,ht,List.append_assoc]
    obtain ⟨p,hp,hp'⟩ := ex_suffix_free hw he'
    exact ⟨p,[0],hp,free_cons hr (free_nil r),by rw [←hp',ht]; simp [List.append_assoc]⟩
  · obtain ⟨w,hw,he⟩ := ext_complete hu
    have he' : ex w = v++(t++[false]) := by rw [←he,ht,List.append_assoc]
    obtain ⟨q,hq,hq'⟩ := ex_suffix_free hw he'
    exact ⟨[0],q,free_cons hr (free_nil r),hq,by rw [←hq',ht]; simp [List.append_assoc]⟩

theorem align_left {r : Nat} {u v : List Nat} (hu : free r u) (hv : free r v) (hc : comp (ex u.reverse) (ex v.reverse)) :
    ∃ p q, free r p ∧ free r q ∧ p++u = q++v := by
  rcases ex_comp hc with ⟨t,ht⟩ | ⟨t,ht⟩
  · have he : v = t.reverse ++ u := by simpa using congrArg List.reverse ht
    have ht' : free r t.reverse := fun i hi => hv i (by rw [he]; exact List.mem_append_left _ hi)
    exact ⟨t.reverse,[],ht',free_nil r,by simp [he]⟩
  · have he : u = t.reverse ++ v := by simpa using congrArg List.reverse ht
    have ht' : free r t.reverse := fun i hi => hu i (by rw [he]; exact List.mem_append_left _ hi)
    exact ⟨[],t.reverse,free_nil r,ht',by simp [he]⟩

structure Row where
  u : List Nat
  long : Nat
  tail : Option (List Nat × Nat)

def terminal (w : Row) : Prop := w.tail = none

def left (w : Row) := ex w.u.reverse

def right (w : Row) : W := match w.tail with
  | none => []
  | some (v,s) => ex v ++ aa s

def src (w : Row) : W := match w.tail with
  | none => ex w.u ++ aa w.long
  | some (v,s) => ex w.u ++ ff w.long ++ (ex v ++ aa s)

def valid (r : Nat) (w : Row) : Prop := r ≤ w.long ∧ free r w.u ∧
  match w.tail with
  | none => w.u ≠ []
  | some (v,s) => free r v ∧ s<r

def active (r : Nat) (w : Row) (h : Nat) : Prop := match w.tail with
  | none => w.long ≤ h ∧ h < w.long+r
  | some _ => h = w.long

def complete (w : Row) (h : Nat) : List W := match w.tail with
  | none => [src w,ff (h-w.long)]
  | some _ => [src w]

theorem terminal_dec (w : Row) : terminal w ∨ ¬ terminal w := Classical.em _

theorem right_ext {r : Nat} (hr : 0<r) (w : Row) (hw : valid r w) : ext r (right w) := by
  cases h : w.tail with
  | none => simpa [right,h] using ext_nil hr
  | some v =>
    rcases v with ⟨v,s⟩
    have hv := hw.2.2
    rw [h] at hv
    exact ⟨v,s,hv.1,hv.2,by simp [right,h]⟩

theorem complete_flat {r : Nat} (w : Row) (h : Nat) (ha : active r w h) :
    (complete w h).flatten = ex w.u ++ ff h ++ right w := by
  cases hh : w.tail with
  | none =>
    simp [active,hh] at ha
    simp [complete,src,right,hh,List.append_assoc,Nat.add_sub_of_le ha.1]
  | some v =>
    rcases v with ⟨v,s⟩
    simp [active,hh] at ha
    simp [complete,src,right,hh,ha]

theorem src_count_ge {r : Nat} (w : Row) (hw : valid r w) : r ≤ (src w).count true := by
  cases hh : w.tail with
  | none => simp [src,hh,List.count_append]; have := hw.1; omega
  | some v => rcases v with ⟨v,s⟩; simp [src,hh,List.count_append]; have := hw.1; omega

theorem src_not_free {r n : Nat} (w : Row) (hw : valid r w) (hn : n<r) : src w ≠ ff n := by
  intro he; have hg := src_count_ge w hw; rw [he,ff_ac] at hg; omega

theorem complete_good {r : Nat} {C : Code} (hF : ∀ n<r,C (ff n)) (w : Row) (h : Nat) (ha : active r w h) (hw : C (src w)) : Good C (complete w h) := by
  intro v hv
  cases hh : w.tail with
  | none =>
    simp [complete,hh] at hv
    simp [active,hh] at ha
    rcases hv with he|he
    · simpa [he] using hw
    · rw [he]; exact hF _ (by omega)
  | some x => simp [complete,hh] at hv; simpa [hv] using hw

theorem good_append {C : Code} {xs ys : List W} (hx : Good C xs) (hy : Good C ys) : Good C (xs++ys) := by
  intro w hw; exact (List.mem_append.mp hw).elim (hx w) (hy w)

theorem good_free {r : Nat} {C : Code} (hF : ∀ n<r,C (ff n)) {u : List Nat} (hu : free r u) : Good C (u.map ff) := by
  intro w hw; obtain ⟨i,hi,he⟩ := List.mem_map.mp hw; rw [←he]; exact hF i (hu i hi)

theorem flat_free (u : List Nat) : (u.map ff).flatten = ex u := by
  induction u with
  | nil => rfl
  | cons i u ih => simp [ih]

theorem high_not_padding {r : Nat} (w : Row) (hw : valid r w) (p : List Nat) (hp : free r p) : src w ∉ p.map ff := by
  intro h; obtain ⟨n,hn,he⟩ := List.mem_map.mp h; exact src_not_free w hw (hp n hn) he.symm

theorem own_complete (w : Row) (h : Nat) : src w ∈ complete w h := by cases hh : w.tail <;> simp [complete,hh]

theorem other_complete {r : Nat} (w v : Row) (hw : valid r w) (h : Nat) (ha : active r v h) (hne : src w ≠ src v) : src w ∉ complete v h := by
  cases hh : v.tail with
  | none =>
    simp [active,hh] at ha
    simp [complete,hh,hne,src_not_free w hw (n:=h-v.long) (by omega : h-v.long<r)]
  | some x => simp [complete,hh,hne]

-- Literal UD, not only a phase or histogram assumption.
theorem active_sep {r : Nat} (hr : 0<r) {C : Code} (hud : UD C) (hF : ∀ n<r,C (ff n))
    (w v : Row) (hw : valid r w) (hv : valid r v) (hcw : C (src w)) (hcv : C (src v))
    (hne : src w ≠ src v) (h : Nat) (haw : active r w h) (hav : active r v h) :
    ¬ (comp (left w) (left v) ∧ comp (right w) (right v)) := by
  intro hc
  obtain ⟨p,p',hp,hp',heL⟩ := align_left hw.2.1 hv.2.1 hc.1
  obtain ⟨q,q',hq,hq',heR⟩ := align_right hr (right_ext hr w hw) (right_ext hr v hv) hc.2
  let xs := p.map ff ++ complete w h ++ q.map ff
  let ys := p'.map ff ++ complete v h ++ q'.map ff
  have hx : Good C xs := good_append (good_append (good_free hF hp) (complete_good hF w h haw hcw)) (good_free hF hq)
  have hy : Good C ys := good_append (good_append (good_free hF hp') (complete_good hF v h hav hcv)) (good_free hF hq')
  have hL : ex p ++ ex w.u = ex p' ++ ex v.u := by rw [←ex_append,←ex_append,heL]
  have he : xs.flatten = ys.flatten := by
    simp only [xs,ys,List.flatten_append,flat_free,complete_flat w h haw,complete_flat v h hav]
    simp only [List.append_assoc] at hL ⊢
    rw [←List.append_assoc (ex p) (ex w.u),←List.append_assoc (ex p') (ex v.u),hL]
    simp only [List.append_assoc,heR]
  have hm : src w ∈ xs := by simp [xs,own_complete]
  have hn : src w ∉ ys := by simp [ys,high_not_padding w hw p' hp',high_not_padding w hw q' hq',other_complete w v hw h hav hne]
  exact hn ((hud xs ys hx hy he) ▸ hm)


-- A finite greedy scan suffices; no connected-component computation is
-- needed in the proof. A skipped start is inside a selected full block.
noncomputable def greedyBlocks (r : Nat) (cover : Nat → Prop) (pos : Nat) : Nat → List Nat
  | 0 => []
  | fuel+1 => @ite (List Nat) (∀ t, pos ≤ t → t < pos+r → cover t) (Classical.propDecidable _)
      (pos :: greedyBlocks r cover (pos+r) fuel) (greedyBlocks r cover (pos+1) fuel)

theorem block_min (r : Nat) (cover : Nat → Prop) (pos fuel : Nat) : ∀ b ∈ greedyBlocks r cover pos fuel, pos ≤ b := by
  induction fuel generalizing pos with
  | zero => simp [greedyBlocks]
  | succ k ih =>
    rw [greedyBlocks]
    split
    · intro b hb
      rcases List.mem_cons.mp hb with he|he
      · omega
      · have := ih (pos+r) b he; omega
    · intro b hb; have := ih (pos+1) b hb; omega

theorem block_full (r : Nat) (cover : Nat → Prop) (pos fuel : Nat) :
    ∀ b ∈ greedyBlocks r cover pos fuel, ∀ h, b≤h → h<b+r → cover h := by
  induction fuel generalizing pos with
  | zero => simp [greedyBlocks]
  | succ k ih =>
    rw [greedyBlocks]
    split
    · rename_i hfull
      intro b hb h h1 h2
      rcases List.mem_cons.mp hb with he|he
      · subst b; exact hfull h h1 h2
      · exact ih (pos+r) b he h h1 h2
    · exact ih (pos+1)

theorem block_disjoint (r : Nat) (cover : Nat → Prop) (pos fuel : Nat) :
    ∀ b ∈ greedyBlocks r cover pos fuel, ∀ c ∈ greedyBlocks r cover pos fuel,
      b≠c → b+r≤c ∨ c+r≤b := by
  induction fuel generalizing pos with
  | zero => simp [greedyBlocks]
  | succ k ih =>
    rw [greedyBlocks]
    split
    · intro b hb c hc hne
      rcases List.mem_cons.mp hb with he|he <;> rcases List.mem_cons.mp hc with he'|he'
      · omega
      · subst b; exact Or.inl (block_min r cover (pos+r) k c he')
      · subst c; exact Or.inr (block_min r cover (pos+r) k b he)
      · exact ih (pos+r) b he c he' hne
    · exact ih (pos+1)

theorem block_hits (r : Nat) (hr : 0<r) (cover : Nat → Prop) (pos fuel s : Nat)
    (hlo : pos≤s) (hhi : s<pos+fuel) (hs : ∀ t, s≤t → t<s+r → cover t) :
    ∃ b ∈ greedyBlocks r cover pos fuel, b≤s ∧ s<b+r := by
  induction fuel generalizing pos with
  | zero => omega
  | succ k ih =>
    rw [greedyBlocks]
    split
    · by_cases h : s<pos+r
      · exact ⟨pos,by simp,hlo,h⟩
      · obtain ⟨b,hb,hb1,hb2⟩ := ih (pos+r) (by omega) (by omega)
        exact ⟨b,by simp [hb],hb1,hb2⟩
    · rename_i hfail
      have hne : s≠pos := by intro he; subst s; exact hfail hs
      exact ih (pos+1) (by omega) (by omega)

noncomputable def baseOf (r : Nat) (bs : List Nat) (h : Nat) : Option Nat :=
  @dite (Option Nat) (∃ b ∈ bs, b≤h ∧ h<b+r) (Classical.propDecidable _)
    (fun hx => some (Classical.choose hx)) (fun _ => none)

theorem base_some {r : Nat} {bs : List Nat} {h b : Nat} (he : baseOf r bs h = some b) : b∈bs ∧ b≤h ∧ h<b+r := by
  unfold baseOf at he
  split at he
  · rename_i hx
    have hb := Classical.choose_spec hx
    simp at he; simpa [he] using hb
  · contradiction

theorem base_of_mem {r : Nat} {bs : List Nat} (hd : ∀ b∈bs,∀ c∈bs,b≠c → b+r≤c ∨ c+r≤b)
    {b h : Nat} (hb : b∈bs) (h1 : b≤h) (h2 : h<b+r) : baseOf r bs h = some b := by
  unfold baseOf
  split
  · rename_i hx
    have hc := Classical.choose_spec hx
    have he : Classical.choose hx = b := by
      by_cases hn : Classical.choose hx = b
      · exact hn
      · rcases hd _ hc.1 _ hb hn with h|h <;> omega
    simp [he]
  · rename_i hn; exact False.elim (hn ⟨b,hb,h1,h2⟩)

structure BlockLaw {I : Type} (r : Nat) (rows : I → Row) (base : Nat → Option Nat) : Prop where
  bounds : ∀ h b, base h = some b → r≤b ∧ b≤h ∧ h<b+r
  constant : ∀ h b, base h = some b → ∀ t, b≤t → t<b+r → base t = some b
  covered : ∀ h b, base h = some b → ∃ i, terminal (rows i) ∧ active r (rows i) h
  hit : ∀ i, terminal (rows i) → ∃ b, base (rows i).long = some b

theorem make_blocks {I : Type} (r : Nat) (hr : 0<r) (rows : I → Row) (N : Nat)
    (hv : ∀ i, valid r (rows i)) (hn : ∀ i, (rows i).long<N) :
    ∃ base : Nat → Option Nat, BlockLaw r rows base := by
  classical
  let cover (h : Nat) := ∃ i, terminal (rows i) ∧ active r (rows i) h
  let bs := greedyBlocks r cover r N
  let base := baseOf r bs
  refine ⟨base,⟨?_,?_,?_,?_⟩⟩
  · intro h b he
    have hb := base_some he
    exact ⟨block_min r cover r N b hb.1,hb.2⟩
  · intro h b he t ht ht'
    have hb := base_some he
    exact base_of_mem (block_disjoint r cover r N) hb.1 ht ht'
  · intro h b he
    have hb := base_some he
    exact block_full r cover r N b hb.1 h hb.2.1 hb.2.2
  · intro i hi
    have hs : ∀ t, (rows i).long≤t → t<(rows i).long+r → cover t := by
      intro t ht ht'; exact ⟨i,hi,by simp [active,terminal] at hi ⊢; simp [hi,ht,ht']⟩
    obtain ⟨b,hb,hb1,hb2⟩ := block_hits r hr cover r N (rows i).long (hv i).1 (by have := hn i; omega) hs
    exact ⟨b,base_of_mem (block_disjoint r cover r N) hb hb1 hb2⟩

-- Each selected block is completely covered by terminal intervals. The
-- following lemma makes the nonempty-left assumption a UD consequence.
theorem active_at_own {r : Nat} (hr : 0<r) (w : Row) : active r w w.long := by cases h : w.tail <;> simp [active,h,hr]
theorem terminal_right (w : Row) (h : terminal w) : right w = [] := by simp [terminal,right] at h ⊢; simp [h]
theorem left_nonempty_in_block {I : Type} {r : Nat} (hr : 0<r) (rows : I → Row) (base : Nat → Option Nat)
    (law : BlockLaw r rows base) (hv : ∀ i, valid r (rows i))
    (hsep : ∀ i j, i≠j → ∀ h, active r (rows i) h → active r (rows j) h →
      ¬ (comp (left (rows i)) (left (rows j)) ∧ comp (right (rows i)) (right (rows j))))
    (i : I) (b : Nat) (hb : base (rows i).long = some b) : (rows i).u ≠ [] := by
  intro he
  obtain ⟨j,hj,hja⟩ := law.covered _ _ hb
  have hne : i≠j := by
    intro hij; subst j
    have h := (hv i).2.2
    simp [terminal] at hj
    simp [hj] at h
    exact h he
  apply hsep i j hne _ (active_at_own hr (rows i)) hja
  constructor
  · exact Or.inl (by simp [left,he]; exact pref_nil _)
  · exact Or.inr (by rw [terminal_right _ hj]; exact pref_nil _)

-- Row offset and first free-token index are transposed within a full block.
def idx (w : Row) : Nat := w.u.reverse.headD 0
def rest (w : Row) : W := ex w.u.reverse.tail

theorem left_decomp (w : Row) (hn : w.u ≠ []) : left w = ff (idx w) ++ rest w := by
  have hrev : w.u.reverse ≠ [] := by simpa using hn
  cases h : w.u.reverse with
  | nil => contradiction
  | cons n u => simp [left,idx,rest,h]

theorem idx_lt {r : Nat} (w : Row) (hw : valid r w) (hn : w.u ≠ []) : idx w < r := by
  have hrev : w.u.reverse ≠ [] := by simpa using hn
  have hfree := free_rev hw.2.1
  cases h : w.u.reverse with
  | nil => contradiction
  | cons n u =>
    rw [h] at hfree
    simpa [idx,h] using hfree n (by simp)

def outH (base : Nat → Option Nat) (w : Row) : Nat := match base w.long with
  | none => w.long
  | some b => b+idx w

def outL (base : Nat → Option Nat) (w : Row) : W := match base w.long with
  | none => left w
  | some _ => rest w

def outR (base : Nat → Option Nat) (w : Row) : W := match base w.long with
  | none => right w
  | some b => match w.tail with
    | none => aa (w.long-b)
    | some _ => ff (w.long-b) ++ right w

theorem base_out {I : Type} {r : Nat} {rows : I → Row} {base : Nat → Option Nat}
    (law : BlockLaw r rows base) (hv : ∀ i, valid r (rows i))
    (hn : ∀ i b, base (rows i).long = some b → (rows i).u ≠ []) (i : I) :
    base (outH base (rows i)) = base (rows i).long := by
  cases h : base (rows i).long with
  | none => simp [outH,h]
  | some b =>
    have hi := idx_lt (rows i) (hv i) (hn i b h)
    simp [outH,h]
    exact law.constant _ _ h _ (by omega) (by omega)

theorem outH_ge {I : Type} {r : Nat} {rows : I → Row} {base : Nat → Option Nat}
    (law : BlockLaw r rows base) (hv : ∀ i, valid r (rows i)) (i : I) : r ≤ outH base (rows i) := by
  cases h : base (rows i).long with
  | none => simpa [outH,h] using (hv i).1
  | some b => have := (law.bounds _ _ h).1; simp [outH,h]; omega

theorem outside_terminal_false {I : Type} {r : Nat} {rows : I → Row} {base : Nat → Option Nat}
    (law : BlockLaw r rows base) (i : I) (h : base (rows i).long = none) : ¬ terminal (rows i) := by
  intro ht; obtain ⟨b,hb⟩ := law.hit i ht; rw [h] at hb; contradiction

-- The block-local case distinction is the new mathematical heart:
-- terminal/terminal intervals overlap, and ordinary/terminal pairs either
-- separate by the right offset or have overlapping original intervals.
theorem transposed_sep {r : Nat} (hr : 0<r) {I : Type} (rows : I → Row) (base : Nat → Option Nat)
    (law : BlockLaw r rows base) (hv : ∀ i, valid r (rows i))
    (hsep : ∀ i j, i≠j → ∀ h, active r (rows i) h → active r (rows j) h →
      ¬ (comp (left (rows i)) (left (rows j)) ∧ comp (right (rows i)) (right (rows j))))
    (i j : I) (hne : i≠j) (he : outH base (rows i) = outH base (rows j)) :
    ¬ (comp (outL base (rows i)) (outL base (rows j)) ∧ comp (outR base (rows i)) (outR base (rows j))) := by
  have hn := left_nonempty_in_block hr rows base law hv hsep
  have hb : base (rows i).long = base (rows j).long := by
    rw [←base_out law hv hn i,←base_out law hv hn j,he]
  cases hi : base (rows i).long with
  | none =>
    have hj : base (rows j).long = none := hb.symm.trans hi
    simp only [outH,hi,hj] at he
    intro hc
    simp only [outL,outR,hi,hj] at hc
    exact hsep i j hne _ (active_at_own hr _) (he ▸ active_at_own hr (rows j)) hc
  | some b =>
    have hj : base (rows j).long = some b := hb.symm.trans hi
    have hbi := law.bounds _ _ hi
    have hbj := law.bounds _ _ hj
    have hdi := left_decomp (rows i) (hn i b hi)
    have hdj := left_decomp (rows j) (hn j b hj)
    simp only [outH,hi,hj] at he
    have heidx : idx (rows i) = idx (rows j) := by omega
    intro hc
    have hleft : comp (left (rows i)) (left (rows j)) := by
      rw [hdi,hdj,heidx]
      apply comp_prepend
      simpa only [outL,hi,hj] using hc.1
    have hrcomp := hc.2
    simp only [outR,hi,hj] at hrcomp
    cases hti : (rows i).tail with
    | none =>
      cases htj : (rows j).tail with
      | none =>
        have hai : active r (rows i) (max (rows i).long (rows j).long) := by simp [active,hti]; omega
        have haj : active r (rows j) (max (rows i).long (rows j).long) := by simp [active,htj]; omega
        exact hsep i j hne _ hai haj ⟨hleft,Or.inl (by simp [right,hti,htj]; exact pref_nil _)⟩
      | some v =>
        simp only [hti,htj] at hrcomp
        have hh : (rows i).long ≤ (rows j).long := by
          by_cases hh : (rows i).long ≤ (rows j).long
          · exact hh
          · exact False.elim (ff_vs_aa (by omega : (rows j).long-b < (rows i).long-b) (comp_symm hrcomp))
        have hai : active r (rows i) (rows j).long := by simp [active,hti]; omega
        exact hsep i j hne _ hai (active_at_own hr _) ⟨hleft,Or.inl (by rw [right,hti]; exact pref_nil _)⟩
    | some u =>
      cases htj : (rows j).tail with
      | none =>
        simp only [hti,htj] at hrcomp
        have hh : (rows j).long ≤ (rows i).long := by
          by_cases hh : (rows j).long ≤ (rows i).long
          · exact hh
          · exact False.elim (ff_vs_aa (by omega : (rows i).long-b < (rows j).long-b) hrcomp)
        have haj : active r (rows j) (rows i).long := by simp [active,htj]; omega
        exact hsep i j hne _ (active_at_own hr _) haj ⟨hleft,Or.inr (by rw [right,htj]; exact pref_nil _)⟩
      | some v =>
        simp only [hti,htj] at hrcomp
        have hoff := ff_comp hrcomp
        have heq : (rows i).long = (rows j).long := by omega
        have hr' : comp (right (rows i)) (right (rows j)) := by rw [hoff] at hrcomp; exact comp_cancel hrcomp
        have haj : active r (rows j) (rows i).long := by simp [active,htj,heq]
        exact hsep i j hne _ (active_at_own hr _) haj ⟨hleft,hr'⟩


theorem src_long_le (w : Row) : w.long ≤ (src w).length := by
  cases hh : w.tail with
  | none => simp [src,hh]
  | some v => rcases v with ⟨v,s⟩; simp [src,hh]; omega

theorem count_left_decomp (w : Row) (hn : w.u ≠ []) (z : Bool) :
    (ex w.u).count z = (ff (idx w)).count z + (rest w).count z := by
  rw [←ex_reverse_count w.u z,←left,left_decomp w hn,List.count_append]

theorem len_left_decomp (w : Row) (hn : w.u ≠ []) :
    (ex w.u).length = (ff (idx w)).length + (rest w).length := by
  rw [←ex_reverse_len w.u,←left,left_decomp w hn,List.length_append]

theorem conserve_count {I : Type} {r : Nat} {rows : I → Row} {base : Nat → Option Nat}
    (law : BlockLaw r rows base) (hn : ∀ i b, base (rows i).long = some b → (rows i).u ≠ []) (i : I) (z : Bool) :
    (ff (outH base (rows i)) ++ (outL base (rows i) ++ outR base (rows i))).count z = (src (rows i)).count z := by
  cases hb : base (rows i).long with
  | none =>
    have ht := outside_terminal_false law i hb
    cases hh : (rows i).tail with
    | none => exact False.elim (ht hh)
    | some v =>
      rcases v with ⟨v,s⟩
      simp [outH,outL,outR,hb,src,hh,right,left,List.count_append,ex_reverse_count]
      omega
  | some b =>
    have hd := count_left_decomp (rows i) (hn i b hb) z
    have hl := (law.bounds _ _ hb).2.1
    cases hh : (rows i).tail with
    | none =>
      cases z <;> simp [outH,outL,outR,hb,hh,src,List.count_append] at hd ⊢ <;> omega
    | some v =>
      rcases v with ⟨v,s⟩
      cases z <;> simp [outH,outL,outR,hb,hh,src,right,List.count_append] at hd ⊢ <;> omega

theorem conserve_len {I : Type} {r : Nat} {rows : I → Row} {base : Nat → Option Nat}
    (law : BlockLaw r rows base) (hn : ∀ i b, base (rows i).long = some b → (rows i).u ≠ []) (i : I) :
    (ff (outH base (rows i)) ++ (outL base (rows i) ++ outR base (rows i))).length = (src (rows i)).length := by
  cases hb : base (rows i).long with
  | none =>
    have ht := outside_terminal_false law i hb
    cases hh : (rows i).tail with
    | none => exact False.elim (ht hh)
    | some v =>
      rcases v with ⟨v,s⟩
      simp [outH,outL,outR,hb,src,hh,right,left,ex_reverse_len]
      omega
  | some b =>
    have hd := len_left_decomp (rows i) (hn i b hb)
    have hl := (law.bounds _ _ hb).2.1
    cases hh : (rows i).tail with
    | none => simp [outH,outL,outR,hb,hh,src] at hd ⊢; omega
    | some v => rcases v with ⟨v,s⟩; simp [outH,outL,outR,hb,hh,src,right] at hd ⊢; omega

theorem outH_lt {I : Type} {r m : Nat} {rows : I → Row} {base : Nat → Option Nat}
    (hr : 0<r) (law : BlockLaw r rows base) (hv : ∀ i, valid r (rows i))
    (hn : ∀ i b, base (rows i).long = some b → (rows i).u ≠ [])
    (hm : ∀ i h, active r (rows i) h → h<m) (i : I) : outH base (rows i)<m := by
  cases hh : base (rows i).long with
  | none => simpa [outH,hh] using hm i _ (active_at_own hr _)
  | some b =>
    have hb := (base_out law hv hn i).trans hh
    obtain ⟨j,_,hj⟩ := law.covered _ _ hb
    exact hm j _ hj

-- The exact literal packing theorem. Its finite-family bound is automatic
-- for a finite input code. The returned leading exponents also respect ANY
-- common strict bound on the active completion intervals.
theorem literal_packing {I : Type} {r : Nat} (hr : 0<r) {C : Code}
    (hud : UD C) (hF : ∀ n<r,C (ff n)) (rows : I → Row)
    (hv : ∀ i, valid r (rows i)) (hc : ∀ i,C (src (rows i)))
    (hne : ∀ i j,i≠j → src (rows i) ≠ src (rows j))
    (N : Nat) (hN : ∀ i,(src (rows i)).length≤N) :
    ∃ H : I → Nat, ∃ T : I → W,
      (∀ i, r≤H i) ∧
      (∀ i z, (ff (H i) ++ T i).count z = (src (rows i)).count z) ∧
      (∀ i, (ff (H i) ++ T i).length = (src (rows i)).length) ∧
      (∀ i j,i≠j → ¬ comp (ff (H i) ++ T i) (ff (H j) ++ T j)) ∧
      (∀ i n,n<r → ¬ comp (ff (H i) ++ T i) (ff n)) ∧
      (∀ m,(∀ i h, active r (rows i) h → h<m) → ∀ i, H i<m) := by
  classical
  obtain ⟨base,law⟩ := make_blocks r hr rows (N+1) hv (fun i => by have h := src_long_le (rows i); have h' := hN i; omega)
  have hs : ∀ i j, i≠j → ∀ h, active r (rows i) h → active r (rows j) h →
      ¬ (comp (left (rows i)) (left (rows j)) ∧ comp (right (rows i)) (right (rows j))) := by
    intro i j hij h hi hj
    exact active_sep hr hud hF _ _ (hv i) (hv j) (hc i) (hc j) (hne i j hij) h hi hj
  have hn := left_nonempty_in_block hr rows base law hv hs
  let H (i : I) := outH base (rows i)
  let L (i : I) := outL base (rows i)
  let R (i : I) := outR base (rows i)
  let J (h : Nat) := {i : I // H i=h}
  have hp (h : Nat) : packing (fun i : J h => L i.val) (fun i : J h => R i.val) := by
    apply rectangle_packing Bool N
    · intro i
      have he := conserve_len law hn i.val
      have h := hN i.val
      simp only [List.length_append,ff_len] at he
      change (outL base (rows i.val)).length + (outR base (rows i.val)).length ≤ N
      omega
    · intro i j hij
      exact transposed_sep hr rows base law hv hs i.val j.val (fun he => hij (Subtype.ext he)) (i.property.trans j.property.symm)
  let Q (h : Nat) : J h → W := Classical.choose (hp h)
  have hQ (h : Nat) : packed (fun i : J h => L i.val) (fun i : J h => R i.val) (Q h) := Classical.choose_spec (hp h)
  let T (i : I) := Q (H i) ⟨i,rfl⟩
  have hperm (i : I) : (T i).Perm (L i++R i) := (hQ (H i)).1 ⟨i,rfl⟩
  refine ⟨H,T,?_,?_,?_,?_,?_,?_⟩
  · exact outH_ge law hv
  · intro i z
    have he := conserve_count law hn i z
    have hp := (hperm i).count_eq z
    change (ff (H i) ++ T i).count z = (src (rows i)).count z
    rw [List.count_append,hp,←List.count_append]
    exact he
  · intro i
    have he := conserve_len law hn i
    have hp := (hperm i).length_eq
    change (ff (H i) ++ T i).length = (src (rows i)).length
    rw [List.length_append,hp,←List.length_append]
    exact he
  · have aux (h k : Nat) (i : J h) (j : J k) (hij : i.val ≠ j.val) :
        ¬ comp (ff h ++ Q h i) (ff k ++ Q k j) := by
      intro he
      have hh := ff_comp he
      subst k
      exact (hQ h).2 i j (fun he => hij (congrArg Subtype.val he)) (comp_cancel he)
    intro i j hij
    exact aux (H i) (H j) ⟨i,rfl⟩ ⟨j,rfl⟩ hij
  · intro i n hn' hh
    have he : H i=n := ff_comp (v:=[]) (by simpa using hh)
    have hg := outH_ge law hv i
    change r≤H i at hg
    omega
  · intro m hm i
    exact outH_lt hr law hv hn hm i

theorem ex_has_b {u : List Nat} (hn : u ≠ []) : 0 < (ex u).count false := by
  cases u with
  | nil => contradiction
  | cons n u => simp [List.count_append]; omega

theorem terminal_not_marker (w : Row) (h : terminal w) (hn : w.u ≠ []) (m : Nat) : src w ≠ aa m := by
  intro he
  have hc := congrArg (List.count false) he
  have hb := ex_has_b hn
  simp [terminal] at h
  simp [src,h,List.count_append] at hc
  omega

-- A terminal completion interval cannot reach a retained pure marker
-- longer than its original long run: the completed word would have two
-- distinct literal C-factorizations.
theorem marker_interval_bound {r m : Nat} (hr : 0<r) {C : Code} (hud : UD C)
    (hF : ∀ n<r,C (ff n)) (hM : C (aa m)) (w : Row) (hw : valid r w)
    (hc : C (src w)) (hshort : w.long<m) : ∀ h, active r w h → h<m := by
  intro h ha
  cases hh : w.tail with
  | some v => simp [active,hh] at ha; omega
  | none =>
    simp [active,hh] at ha
    by_cases hlt : h<m
    · exact hlt
    · have hma : active r w m := by simp [active,hh]; omega
      let xs := complete w m
      let ys := w.u.map ff ++ [aa m,ff 0]
      have hx : Good C xs := complete_good hF w m hma hc
      have hy : Good C ys := by
        apply good_append (good_free hF hw.2.1)
        intro v hv; simp at hv; rcases hv with he|he
        · simpa [he] using hM
        · rw [he]; exact hF 0 hr
      have he : xs.flatten = ys.flatten := by
        simp [xs,ys,complete_flat w m hma,flat_free,right,hh,ff]
      have hm : src w ∈ xs := own_complete w m
      have hneM : src w ≠ aa m := terminal_not_marker w hh (by have h := hw.2.2; simpa [hh] using h) m
      have hn0 : src w ≠ [false] := by simpa using src_not_free w hw hr
      have hn : src w ∉ ys := by simp [ys,high_not_padding w hw w.u hw.2.1,hneM,hn0]
      exact False.elim (hn ((hud xs ys hx hy he) ▸ hm))

theorem literal_marker_packing {I : Type} {r m : Nat} (hr : 0<r) {C : Code}
    (hud : UD C) (hF : ∀ n<r,C (ff n)) (hM : C (aa m)) (rows : I → Row)
    (hv : ∀ i, valid r (rows i)) (hc : ∀ i,C (src (rows i)))
    (hne : ∀ i j,i≠j → src (rows i) ≠ src (rows j)) (hs : ∀ i,(rows i).long<m)
    (N : Nat) (hN : ∀ i,(src (rows i)).length≤N) :
    ∃ H : I → Nat, ∃ T : I → W,
      (∀ i, r≤H i ∧ H i<m) ∧
      (∀ i z, (ff (H i) ++ T i).count z = (src (rows i)).count z) ∧
      (∀ i, (ff (H i) ++ T i).length = (src (rows i)).length) ∧
      (∀ i j,i≠j → ¬ comp (ff (H i) ++ T i) (ff (H j) ++ T j)) ∧
      (∀ i n,n<r → ¬ comp (ff (H i) ++ T i) (ff n)) ∧
      (∀ i, ¬ comp (ff (H i) ++ T i) (aa m)) := by
  obtain ⟨H,T,hH,hc',hl,hp,hF',hm⟩ := literal_packing hr hud hF rows hv hc hne N hN
  have hm' : ∀ i,H i<m := hm m (fun i => marker_interval_bound hr hud hF hM (rows i) (hv i) (hc i) (hs i))
  exact ⟨H,T,fun i => ⟨hH i,hm' i⟩,hc',hl,hp,hF',fun i => ff_vs_aa (hm' i)⟩

#print axioms active_sep
#print axioms make_blocks
#print axioms transposed_sep
#print axioms conserve_count
#print axioms conserve_len
#print axioms literal_packing
#print axioms marker_interval_bound
#print axioms literal_marker_packing
end PartialRunPacking4
