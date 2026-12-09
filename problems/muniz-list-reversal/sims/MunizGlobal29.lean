import MunizSharp29

namespace MunizGlobal29
open MunizSharp29
abbrev W := List Nat

def put (P T S : W) := P ++ T ++ S

theorem valid_perm {n F L M} (h : L.Perm M) (v : Valid n F L) : Valid n F M := by
  exact ⟨h.nodup_iff.mp v.1, fun x hx => v.2 x (h.mem_iff.mpr hx)⟩

theorem Move.symm' {L M : W} (h : Move L M) : Move M L := by
  cases h with
  | merge P S a b => exact .split P S a b
  | split P S a b => exact .merge P S a b

theorem Step.symm' {n F L M} (h : Step n F L M) : Step n F M L :=
  ⟨h.2.1,h.1,Move.symm' h.2.2⟩

theorem Reach.trans' {n F L M T} (h : Reach n F L M) (g : Reach n F M T) : Reach n F L T := by
  induction h with
  | refl _ _ => exact g
  | cons s _ ih => exact .cons s (ih g)

theorem Reach.valid_right' {n F L M} (h : Reach n F L M) : Valid n F M := by
  induction h with
  | refl _ h => exact h
  | cons _ _ ih => exact ih

theorem Reach.symm' {n F L M} (h : Reach n F L M) : Reach n F M L := by
  induction h with
  | refl L h => exact .refl L h
  | cons s _ ih => exact Reach.trans' ih (.cons (Step.symm' s) (.refl _ s.1))

theorem valid_ctx (P L S F : W) (n : Nat) :
    Valid n F (put P L S) ↔ Valid n F (P ++ S) ∧ Valid n (P ++ S ++ F) L := by
  simp only [Valid, put, List.nodup_append, List.mem_append, Allowed]
  constructor
  · rintro ⟨⟨⟨hp, hl, hpl⟩, hs, hpls⟩, h⟩
    refine ⟨⟨⟨hp, hs, ?_⟩, ?_⟩, hl, ?_⟩
    · intro a ha b hb; exact hpls a (.inl ha) b hb
    · intro x hx; exact h x (hx.elim (fun h => .inl (.inl h)) Or.inr)
    · intro x hx
      obtain ⟨hpos, hn, hf⟩ := h x (.inl (.inr hx))
      refine ⟨hpos, hn, ?_⟩
      rintro ((hp' | hs') | hf')
      · exact hpl x hp' x hx rfl
      · exact hpls x (.inr hx) x hs' rfl
      · exact hf hf'
  · rintro ⟨⟨⟨hp, hs, hps⟩, hctx⟩, hl, hlocal⟩
    refine ⟨⟨⟨hp, hl, ?_⟩, hs, ?_⟩, ?_⟩
    · intro a ha b hb eq
      exact (hlocal b hb).2.2 (.inl (.inl (eq ▸ ha)))
    · intro a ha b hb eq
      rcases ha with ha | ha
      · exact hps a ha b hb eq
      · exact (hlocal a ha).2.2 (.inl (.inr (eq.symm ▸ hb)))
    · intro x hx
      rcases hx with (hp' | hl') | hs'
      · exact hctx x (.inl hp')
      · obtain ⟨hpos, hn, hF⟩ := hlocal x hl'
        exact ⟨hpos, hn, fun h => hF (.inr h)⟩
      · exact hctx x (.inr hs')

theorem Move.embed' (P S : W) {L M : W} (h : Move L M) : Move (put P L S) (put P M S) := by
  cases h with
  | merge Q T a b => simpa [put,List.append_assoc] using Move.merge (P++Q) (T++S) a b
  | split Q T a b => simpa [put,List.append_assoc] using Move.split (P++Q) (T++S) a b

theorem Reach.embed' {n F L M} (P S : W) (hc : Valid n F (P++S))
    (h : Reach n (P++S++F) L M) : Reach n F (put P L S) (put P M S) := by
  induction h with
  | refl L h => exact .refl _ ((valid_ctx P L S F n).mpr ⟨hc,h⟩)
  | @cons L M T s h ih =>
    exact .cons ⟨(valid_ctx P L S F n).mpr ⟨hc,s.1⟩,
      (valid_ctx P M S F n).mpr ⟨hc,s.2.1⟩,Move.embed' P S s.2.2⟩ ih

theorem Reach.congrForbid' {n F G L M} (h : Reach n F L M) (eq : ∀ x, x ∈ F ↔ x ∈ G) : Reach n G L M := by
  have v : ∀ l, Valid n F l → Valid n G l := by
    intro l hl; exact ⟨hl.1, fun x hx => let ⟨a,b,c⟩ := hl.2 x hx; ⟨a,b,fun t => c ((eq x).mpr t)⟩⟩
  induction h with
  | refl L hv => exact .refl L (v L hv)
  | @cons L M T s h ih => exact .cons ⟨v L s.1,v M s.2.1,s.2.2⟩ ih

theorem Move.reverse' {L M : W} (h : Move L M) : Move L.reverse M.reverse := by
  cases h with
  | merge P S a b => simpa [List.reverse_append,List.append_assoc,Nat.add_comm] using Move.merge S.reverse P.reverse b a
  | split P S a b => simpa [List.reverse_append,List.append_assoc,Nat.add_comm] using Move.split S.reverse P.reverse b a

theorem Reach.reverse' {n F L M} (h : Reach n F L M) : Reach n F L.reverse M.reverse := by
  induction h with
  | refl L hv => exact .refl _ (valid_perm (List.reverse_perm L).symm hv)
  | @cons L M T s h ih => exact .cons ⟨valid_perm (List.reverse_perm L).symm s.1,
      valid_perm (List.reverse_perm M).symm s.2.1,Move.reverse' s.2.2⟩ ih

theorem swap_pair_perm (P S : W) (a b : Nat) : (put P [a,b] S).Perm (put P [b,a] S) :=
  ((List.Perm.swap b a []).append_left P).append_right S

theorem swap_merge {n : Nat} {F : W} {a b : Nat}
    (h : Valid n F [a,b]) (v : Valid n F [a+b]) : Reach n F [a,b] [b,a] := by
  have h' := valid_perm (List.Perm.swap b a []) h
  have s1 : Step n F [a,b] [a+b] := mergeStep (P:=[]) (S:=[]) h v
  have s2 : Step n F [a+b] [b,a] := by
    rw [Nat.add_comm]; exact splitStep (P:=[]) (S:=[]) (by rwa [← Nat.add_comm]) h'
  exact .cons s1 (.cons s2 (.refl _ h'))

theorem open_in_context {n a b : Nat} {P S : W} (hc : a+b≤n)
    (ho : a+b∉P++S) (v : Valid n [] (put P [a,b] S)) :
    Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  have vc := (valid_ctx P [a,b] S [] n).mp v
  have ha := (vc.2.2 a (by simp)).1
  have vs : Valid n (P++S++[]) [a+b] := by
    simp [Valid,Allowed]; exact ⟨by omega,hc,by simpa using ho⟩
  exact Reach.embed' P S vc.1 (swap_merge vc.2 vs)

-- A buffer transformation on the left of the protected target swap.
theorem swap_buffer_left {n a b : Nat} {F U B B' V X : W}
    (hc : a+b≤n) (hopen : a+b ∉ U++B'++V++X++F)
    (v : Valid n F (U++B++V++[a,b]++X))
    (hbuf : Reach n (U++V++[a,b]++X++F) B B') :
    Reach n F (U++B++V++[a,b]++X) (U++B++V++[b,a]++X) := by
  have vctx := (valid_ctx U B (V++[a,b]++X) F n).mp (by simpa [put,List.append_assoc] using v)
  have h₁ := Reach.embed' U (V++[a,b]++X) vctx.1 (Reach.congrForbid' hbuf (G:=U++(V++[a,b]++X)++F) (fun x => by simp [List.append_assoc]))
  have v₁ : Valid n F (put (U++B'++V) [a,b] X) := by simpa [put,List.append_assoc] using Reach.valid_right' h₁
  have vc := (valid_ctx (U++B'++V) [a,b] X F n).mp v₁
  have vs : Valid n ((U++B'++V)++X++F) [a+b] := by
    have ha := (vc.2.2 a (by simp)).1
    simp [Valid,Allowed]
    exact ⟨by omega,hc,by simpa [List.append_assoc] using hopen⟩
  have h₂ := Reach.embed' (U++B'++V) X vc.1 (swap_merge vc.2 vs)
  have vctx' : Valid n F (U++(V++[b,a]++X)) := by
    apply valid_perm (L:=U++(V++[a,b]++X)) _ vctx.1
    simpa [List.append_assoc] using (((List.Perm.swap b a []).append_right X).append_left (U++V))
  have hf : ∀ x, x ∈ U++V++[a,b]++X++F ↔ x ∈ U++(V++[b,a]++X)++F := by
    intro x; simp [List.mem_append, or_left_comm, or_comm]
  have h₃ := Reach.embed' U (V++[b,a]++X) vctx' (Reach.congrForbid' (Reach.symm' hbuf) hf)
  have h₁' : Reach n F (U++B++V++[a,b]++X) (U++B'++V++[a,b]++X) := by simpa [put,List.append_assoc] using h₁
  have h₂' : Reach n F (U++B'++V++[a,b]++X) (U++B'++V++[b,a]++X) := by simpa [put,List.append_assoc] using h₂
  have h₃' : Reach n F (U++B'++V++[b,a]++X) (U++B++V++[b,a]++X) := by simpa [put,List.append_assoc] using h₃
  exact Reach.trans' h₁' (Reach.trans' h₂' h₃')

theorem choose_outside (lo count : Nat) (bad : W) (h : bad.length<count) :
    ∃ d ∈ List.range' lo count, d ∉ bad := by
  apply Classical.byContradiction
  intro hno
  have hs : List.range' lo count ⊆ bad := by
    intro d hd
    apply Classical.byContradiction
    intro hh
    exact hno ⟨d,hd,hh⟩
  have hl := List.Nodup.length_le_of_subset (List.nodup_range' (s:=lo) (n:=count)) hs
  rw [List.length_range'] at hl
  omega

def Blocked (c : Nat) (F : W) : Prop := ∀ x, 0<x → x<c-x → x∈F ∨ c-x∈F

def smallBad (c : Nat) (F : W) : W := F.map (fun f => min f (c-f))

theorem blocked_count {c : Nat} {F : W} (h : Blocked c F) : (c-1)/2 ≤ F.length := by
  have hs : List.range' 1 ((c-1)/2) ⊆ smallBad c F := by
    intro x hx
    obtain ⟨i,hi,he⟩ := List.mem_range'.mp hx
    have hxpos : 0<x := by omega
    have hxy : x<c-x := by omega
    rcases h x hxpos hxy with hf|hf
    · exact List.mem_map.mpr ⟨x,hf,by omega⟩
    · exact List.mem_map.mpr ⟨c-x,hf,by omega⟩
  have hl := List.Nodup.length_le_of_subset (List.nodup_range' (s:=1) (n:=(c-1)/2)) hs
  simpa [smallBad] using hl

theorem split_if_unblocked {n c : Nat} {F : W} (h : ¬Blocked c F)
    (v : Valid n F [c]) : ∃ x y, x+y=c ∧ Valid n F [x,y] ∧ c∉[x,y] := by
  have hx : ∃ x, 0<x ∧ x<c-x ∧ x∉F ∧ c-x∉F := by
    apply Classical.byContradiction
    intro hno
    apply h
    intro x hpos hlt
    apply Classical.byContradiction
    intro hn
    exact hno ⟨x,hpos,hlt,fun hm => hn (.inl hm),fun hm => hn (.inr hm)⟩
  obtain ⟨x,hpos,hlt,hxf,hyf⟩ := hx
  have hcn := (v.2 c (by simp)).2.1
  refine ⟨x,c-x,by omega,?_,?_⟩
  · exact valid2 ⟨hpos,by omega,hxf⟩ ⟨by omega,by omega,hyf⟩ (by omega)
  · simp; omega

def low (c : Nat) (F : W) : W := F.filter (fun f => f<c)

theorem blocked_low_count {a b : Nat} {F : W}
    (ha : 0<a) (hb : 0<b) (hne : a≠b) (ham : a∈F) (hbm : b∈F)
    (h : Blocked (a+b) F) : (a+b-1)/2+1 ≤ (low (a+b) F).length := by
  let c := a+b
  let G := low c F
  have hag : a∈G := by simp [G,low,c,ham]; omega
  have hbg : b∈G := by simp [G,low,c,hbm]; omega
  have hblock : Blocked c (G.erase a) := by
    intro x hx hxy
    have hxc : x<c := by omega
    have hyc : c-x<c := by omega
    rcases h x hx hxy with hf|hf
    · by_cases he : x=a
      · have hb' : c-x=b := by omega
        right; rw [hb']; exact (List.mem_erase_of_ne hne.symm).mpr hbg
      · left; exact (List.mem_erase_of_ne he).mpr (by simp [G,low,hf,hxc])
    · change c-x∈F at hf
      by_cases he : c-x=a
      · have hb' : x=b := by omega
        left; rw [hb']; exact (List.mem_erase_of_ne hne.symm).mpr hbg
      · right; exact (List.mem_erase_of_ne he).mpr (by simp [G,low,hf,hyc])
  have hlen := blocked_count hblock
  rw [List.length_erase_of_mem hag] at hlen
  have hpos : 0<G.length := List.length_pos_of_mem hag
  change (c-1)/2+1 ≤ G.length
  omega

-- At n>=4k-2 the catalyst is ANY neighbor d with c+d>n, not necessarily n.
def generalBad (d c : Nat) (F : W) : W :=
  [c,d-c,d/2,(d-c)/2] ++ F.flatMap (fun f => if f<c then [f,d-f] else [f,d-f,f-c])

theorem generalBad_count (d c : Nat) (F : W) :
    (generalBad d c F).length + (low c F).length = 4+3*F.length := by
  have h : (F.flatMap (fun f => if f<c then [f,d-f] else [f,d-f,f-c])).length + (low c F).length = 3*F.length := by
    induction F with
    | nil => simp [low]
    | cons f F ih => by_cases hf : f<c <;> simp [low,List.flatMap_cons,hf] at * <;> omega
  unfold generalBad
  simp only [List.length_append,List.length_cons,List.length_nil]
  omega

theorem general_transfer_count {n k a b d : Nat} {F : W}
    (hn : 4*k-2≤n) (hk : 2≤k) (hc : a+b<n)
    (ha : 0<a) (hb : 0<b) (hne : a≠b) (ham : a∈F) (hbm : b∈F)
    (hf : F.length≤k-2) (h : Blocked (a+b) F) :
    (generalBad d (a+b) F).length < n-(a+b) := by
  have hL := blocked_low_count ha hb hne ham hbm h
  have hT := generalBad_count d (a+b) F
  have hlen : (low (a+b) F).length ≤ F.length := List.length_filter_le _ _
  omega

theorem general_transfer_open {n c d : Nat} {F : W}
    (hc : c<n) (hs : n<c+d) (hlen : (generalBad d c F).length < n-c)
    (v : Valid n F [c,d]) : ∃ t, Reach n F [c,d] [c+t,d-t] ∧ c∉[c+t,d-t] := by
  obtain ⟨t,ht,hbad⟩ := choose_outside 1 (n-c) (generalBad d c F) hlen
  obtain ⟨i,hi,he⟩ := List.mem_range'.mp ht
  have hpos : 0<t := by omega
  have hcap : c+t≤n := by omega
  have htd : t<d := by omega
  have hdn := (v.2 d (by simp)).2.1
  have hneq₁ : t≠c := by intro h; exact hbad (by simp [generalBad,h])
  have hneq₂ : d-t≠c := by
    intro h; have h' : t=d-c := by omega
    exact hbad (by simp [generalBad,h'])
  have hneq₃ : t≠d-t := by
    intro h; have h' : t=d/2 := by omega
    exact hbad (by simp [generalBad,h'])
  have hneq₄ : c+t≠d-t := by
    intro h; have h' : t=(d-c)/2 := by omega
    exact hbad (by simp [generalBad,h'])
  have htf : t∉F := by
    intro hm; apply hbad
    exact List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨t,hm,by split <;> simp⟩))
  have hdtf : d-t∉F := by
    intro hm; apply hbad
    exact List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨d-t,hm,by split <;> simp <;> omega⟩))
  have hctf : c+t∉F := by
    intro hm; apply hbad
    have hh : ¬c+t<c := by omega
    exact List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨c+t,hm,by simp [hh]⟩))
  have vc := v.2 c (by simp)
  have v₁ : Valid n F [c,t,d-t] := valid3 vc ⟨hpos,by omega,htf⟩ ⟨by omega,by omega,hdtf⟩ (by omega) (by omega) hneq₃
  have v₂ : Valid n F [c+t,d-t] := valid2 ⟨by omega,hcap,hctf⟩ ⟨by omega,by omega,hdtf⟩ hneq₄
  have hsum : t+(d-t)=d := by omega
  have e₁ : Step n F [c,d] [c,t,d-t] := by
    have e : Step n F [c,t+(d-t)] [c,t,d-t] := splitStep (P:=[c]) (S:=[]) (by change Valid n F [c,t+(d-t)]; rw [hsum]; exact v) v₁
    exact ⟨v,v₁,by have he := e.2.2; rw [hsum] at he; exact he⟩
  have e₂ : Step n F [c,t,d-t] [c+t,d-t] := mergeStep (P:=[]) (S:=[d-t]) v₁ v₂
  exact ⟨t,.cons e₁ (.cons e₂ (.refl _ v₂)),by simp; omega⟩

-- A blocked sum is small and cannot have a high-sum interaction with either
-- member of its own target pair at the 4k-2 cap.
theorem blocked_small {k a b : Nat} {F : W}
    (ha : 0<a) (hb : 0<b) (hne : a≠b) (ham : a∈F) (hbm : b∈F)
    (hf : F.length≤k-1) (h : Blocked (a+b) F) : a+b≤2*k-2 := by
  have hL := blocked_low_count ha hb hne ham hbm h
  have hlen : (low (a+b) F).length ≤ F.length := List.length_filter_le _ _
  omega

-- The induction hypothesis is only for a strictly larger LOW sum.
def Higher (n k c : Nat) : Prop := ∀ P S x y,
  Valid n [] (put P [x,y] S) → (put P [x,y] S).length≤k → c<x+y → x+y≤n →
  Reach n [] (put P [x,y] S) (put P [y,x] S)

theorem slide_over {n k c : Nat} (H : Higher n k c) (P U S : W)
    (v : Valid n [] (P++[c]++U++S)) (hlen : (P++[c]++U++S).length≤k)
    (hcap : ∀ x∈U, c+x≤n) : Reach n [] (P++[c]++U++S) (P++U++[c]++S) := by
  induction U generalizing P with
  | nil => simpa using Reach.refl _ v
  | cons x U ih =>
    have hx : 0<x := (v.2 x (by simp)).1
    have vv : Valid n [] (put P [c,x] (U++S)) := by simpa [put,List.append_assoc] using v
    have he := H P (U++S) c x vv (by simpa [put,List.append_assoc] using hlen) (by omega) (hcap x (by simp))
    have he' : Reach n [] (P++[c]++(x::U)++S) ((P++[x])++[c]++U++S) := by
      simpa [put,List.append_assoc] using he
    have hl : ((P++[x])++[c]++U++S).length≤k := by simp at hlen ⊢; omega
    have hg := ih (P++[x]) (Reach.valid_right' he') hl (fun z hz => hcap z (by simp [hz]))
    simpa [List.append_assoc] using Reach.trans' he' hg

-- A distinguished marker is the whole adjacent target pair. Sliding the
-- obstruction through that marker means two strictly larger low swaps.
abbrev Marks := List (Option Nat)
def block (a b : Nat) : Option Nat → W
  | none => [a,b]
  | some z => [z]
def fl (a b : Nat) (U : Marks) : W := U.flatMap (block a b)
@[simp] theorem fl_nil (a b : Nat) : fl a b [] = [] := rfl
@[simp] theorem fl_cons (a b : Nat) (x : Option Nat) (U : Marks) :
  fl a b (x::U)=block a b x ++ fl a b U := rfl
@[simp] theorem fl_append (a b : Nat) (U V : Marks) : fl a b (U++V)=fl a b U++fl a b V := by
  simp [fl,List.flatMap_append]
@[simp] theorem block_some (a b z : Nat) : block a b (some z)=[z] := rfl
@[simp] theorem block_none (a b : Nat) : block a b none=[a,b] := rfl

theorem fl_flip_perm (a b : Nat) (U : Marks) : (fl a b U).Perm (fl b a U) := by
  induction U with
  | nil => exact .nil
  | cons x U ih =>
    simp only [fl_cons]
    cases x with
    | none => exact (List.Perm.swap b a []).append ih
    | some z => simpa using List.Perm.cons z ih

theorem fl_no_none (a b : Nat) (U : Marks) (h : none∉U) : fl a b U=fl b a U := by
  induction U with
  | nil => rfl
  | cons x U ih =>
    cases x with
    | none => simp at h
    | some z => simp [ih (fun hu => h (by simp [hu]))]

theorem fl_some_mem {a b d : Nat} {U : Marks} (h : some d∈U) : d∈fl a b U := by
  induction U with
  | nil => simp at h
  | cons x U ih =>
    rcases List.mem_cons.mp h with he|hu
    · subst x; simp
    · simp [ih hu]

theorem fl_marker_mem {a b : Nat} {U : Marks} (h : none∈U) : a∈fl a b U ∧ b∈fl a b U := by
  induction U with
  | nil => simp at h
  | cons x U ih =>
    rcases List.mem_cons.mp h with he|hu
    · subst x; simp
    · obtain ⟨ha,hb⟩ := ih hu; simp [ha,hb]

theorem fl_reverse (a b : Nat) (U : Marks) : (fl a b U).reverse=fl b a U.reverse := by
  induction U with
  | nil => rfl
  | cons x U ih =>
    cases x <;> simp [List.reverse_cons,List.reverse_append,ih]

theorem fl_map_some (a b : Nat) (U : W) : fl a b (U.map some)=U := by
  induction U with
  | nil => rfl
  | cons x U ih => simp [ih]

theorem fl_length_flip (a b : Nat) (U : Marks) : (fl a b U).length=(fl b a U).length := (fl_flip_perm a b U).length_eq

def Terminal (n c d : Nat) (R : W) : Prop := n<c+d ∨ c+d∉R

-- The buffer can be merged if its sum is unoccupied, or transferred if its
-- sum exceeds the cap. The target a,b is in the frozen exterior F.
theorem terminal_buffer {n k a b d : Nat} {F : W} (hn : 4*k-2≤n) (hk : 2≤k)
    (hc : a+b≤2*k-2) (ha : 0<a) (hb : 0<b) (hne : a≠b)
    (ham : a∈F) (hbm : b∈F) (hf : F.length≤k-2)
    (hblock : Blocked (a+b) (d::F)) (v : Valid n F [a+b,d])
    (ht : Terminal n (a+b) d F) : ∃ B, Reach n F [a+b,d] B ∧ a+b∉B := by
  by_cases hs : n<a+b+d
  · have hd : a+b<d := by omega
    have hblock' : Blocked (a+b) F := by
      intro x hx hxy
      rcases hblock x hx hxy with hh|hh
      · left; rcases List.mem_cons.mp hh with he|he <;> first | omega | exact he
      · right; rcases List.mem_cons.mp hh with he|he <;> first | omega | exact he
    have hlen := general_transfer_count (d:=d) hn hk (by omega) ha hb hne ham hbm hf hblock'
    obtain ⟨t,hr,hnot⟩ := general_transfer_open (by omega) hs hlen v
    exact ⟨[a+b+t,d-t],hr,hnot⟩
  · have ho : a+b+d∉F := ht.resolve_left hs
    have vd := v.2 d (by simp)
    have hdpos := vd.1
    have vs : Valid n F [a+b+d] := by simp [Valid,Allowed]; exact ⟨by omega,by omega,ho⟩
    exact ⟨[a+b+d],.cons (mergeStep (P:=[]) (S:=[]) v vs) (.refl _ vs),by simp; omega⟩

-- If the left buffer lies on either side of the unique target marker, open
-- it, swap the target literally, and undo the buffer transformation.
theorem marker_buffer {n a b : Nat} {U V : Marks} {B B' : W}
    (hc : a+b≤n) (hv : Valid n [] (fl a b U++B++fl a b V))
    (hm : (U++V).count none=1)
    (hbuf : Reach n (fl a b U++fl a b V) B B') (hnot : a+b∉B')
    (hno : a+b∉fl a b U++fl a b V) :
    Reach n [] (fl a b U++B++fl a b V) (fl b a U++B++fl b a V) := by
  by_cases hU : none∈U
  · obtain ⟨A,C,hUeq⟩ := List.append_of_mem hU
    subst U
    have hcounts : A.count none+C.count none+V.count none=0 := by simp at hm; omega
    have hA : none∉A := by simpa [List.count_eq_zero] using (show A.count none=0 by omega)
    have hC : none∉C := by simpa [List.count_eq_zero] using (show C.count none=0 by omega)
    have hV : none∉V := by simpa [List.count_eq_zero] using (show V.count none=0 by omega)
    let X := fl a b A; let Y := fl a b C; let Z := fl a b V
    have vv : Valid n [] (Z.reverse++B.reverse++Y.reverse++[b,a]++X.reverse) := by
      have hh := valid_perm (List.reverse_perm _).symm hv
      simpa [X,Y,Z,List.reverse_append,List.append_assoc] using hh
    have hr : Reach n (Z.reverse++Y.reverse++[b,a]++X.reverse++[]) B.reverse B'.reverse :=
      Reach.congrForbid' (Reach.reverse' hbuf) (fun x => by simp [X,Y,Z,List.mem_append]; grind)
    have ho : b+a∉Z.reverse++B'.reverse++Y.reverse++X.reverse++[] := by
      simp [X,Y,Z,List.mem_append,Nat.add_comm b a] at hno hnot ⊢; grind
    have h := swap_buffer_left (by omega : b+a≤n) ho vv hr
    have hh := Reach.reverse' h
    simpa [X,Y,Z,List.reverse_append,List.append_assoc,← fl_no_none a b A hA,← fl_no_none a b C hC,← fl_no_none a b V hV] using hh
  · have hV : none∈V := by
      have hz : U.count none=0 := List.count_eq_zero.mpr hU
      have hvcount : V.count none=1 := by simp [hz] at hm; omega
      exact List.count_pos_iff.mp (by omega : 0<V.count none)
    obtain ⟨A,C,hVeq⟩ := List.append_of_mem hV
    subst V
    have hcounts : U.count none+A.count none+C.count none=0 := by simp at hm; omega
    have hA : none∉A := by simpa [List.count_eq_zero] using (show A.count none=0 by omega)
    have hC : none∉C := by simpa [List.count_eq_zero] using (show C.count none=0 by omega)
    let X := fl a b U; let Y := fl a b A; let Z := fl a b C
    have vv : Valid n [] (X++B++Y++[a,b]++Z) := by simpa [X,Y,Z,List.append_assoc] using hv
    have hr : Reach n (X++Y++[a,b]++Z++[]) B B' := Reach.congrForbid' hbuf (fun x => by simp [X,Y,Z,List.mem_append])
    have ho : a+b∉X++B'++Y++Z++[] := by simp [X,Y,Z,List.mem_append] at hno hnot ⊢; grind
    have h := swap_buffer_left hc ho vv hr
    simpa [X,Y,Z,List.append_assoc,← fl_no_none a b U hU,← fl_no_none a b A hA,← fl_no_none a b C hC] using h

#print axioms terminal_buffer
#print axioms marker_buffer

-- Walk to a terminal on the right, holding the target pair as a marker.
-- The induction is on the number of blocks still to the right of c.
theorem right_scan {n k a b : Nat} (hn : 4*k-2≤n) (hk : 2≤k)
    (ha : 0<a) (hb : 0<b) (hne : a≠b) (hc : a+b≤2*k-2)
    (H : Higher n k (a+b)) (U V : Marks)
    (hm : (U++V).count none=1)
    (hblock : Blocked (a+b) (fl a b (U++V)))
    (v : Valid n [] (fl a b U++[a+b]++fl a b V))
    (hlen : (fl a b U++[a+b]++fl a b V).length≤k)
    (ht : ∃ d, some d∈V ∧ Terminal n (a+b) d (fl a b (U++V))) :
    Reach n [] (fl a b U++[a+b]++fl a b V) (fl b a U++[a+b]++fl b a V) := by
  induction V generalizing U with
  | nil => simp at ht
  | cons x V ih =>
    by_cases hterm : ∃ d, x=some d ∧ Terminal n (a+b) d (fl a b (U++x::V))
    · obtain ⟨d,rfl,hd⟩ := hterm
      let F := fl a b U++fl a b V
      have vv : Valid n [] (put (fl a b U) [a+b,d] (fl a b V)) := by
        simpa [put,List.append_assoc] using v
      have vf : Valid n F [a+b,d] := by
        simpa [F] using ((valid_ctx (fl a b U) [a+b,d] (fl a b V) [] n).mp vv).2
      have hm' : (U++V).count none=1 := by simpa using hm
      have habF := fl_marker_mem (a:=a) (b:=b) (U:=U++V)
        (List.count_pos_iff.mp (by omega : 0<(U++V).count none))
      have haF : a∈F := by simpa [F] using habF.1
      have hbF : b∈F := by simpa [F] using habF.2
      have hflen : F.length≤k-2 := by simp [F] at hlen ⊢; omega
      have hblocked : Blocked (a+b) (d::F) := by
        intro z hz hzz
        rcases hblock z hz hzz with h|h <;> simp [F,List.mem_append] at h ⊢ <;> grind
      have hterminal : Terminal n (a+b) d F := by
        rcases hd with h|h
        · exact .inl h
        · right; intro he; apply h; simp [F,List.mem_append] at he ⊢; grind
      obtain ⟨B,hbuf,hnot⟩ := terminal_buffer hn hk hc ha hb hne haF hbF hflen hblocked vf hterminal
      have hno : a+b∉F := (vf.2 (a+b) (by simp)).2.2
      have h := marker_buffer (by omega : a+b≤n) (U:=U) (V:=V) (B:=[a+b,d])
        (by simpa [put] using vv) hm' hbuf hnot hno
      simpa [List.append_assoc] using h
    · have hcap : ∀ z∈block a b x, a+b+z≤n := by
        cases x with
        | none => intro z hz; simp at hz; rcases hz with h|h <;> omega
        | some d =>
          intro z hz; simp at hz; subst z
          apply Classical.byContradiction; intro h; exact hterm ⟨d,rfl,.inl (by omega)⟩
      have hcap' : ∀ z∈block b a x, a+b+z≤n := by
        intro z hz; apply hcap z
        cases x <;> simp at hz ⊢ <;> grind
      have htail : ∃ d, some d∈V ∧ Terminal n (a+b) d (fl a b ((U++[x])++V)) := by
        obtain ⟨d,hd,hh⟩ := ht
        rcases List.mem_cons.mp hd with he|he
        · exact False.elim (hterm ⟨d,he.symm,hh⟩)
        · exact ⟨d,he,by simpa [List.append_assoc] using hh⟩
      have hslide : Reach n [] (fl a b U++[a+b]++fl a b (x::V))
          (fl a b (U++[x])++[a+b]++fl a b V) := by
        simpa [List.append_assoc] using slide_over H (fl a b U) (block a b x) (fl a b V)
          (by simpa [List.append_assoc] using v) (by simpa [List.append_assoc] using hlen) hcap
      have hl' : (fl a b (U++[x])++[a+b]++fl a b V).length≤k := by
        simp [List.append_assoc] at hlen ⊢; omega
      have hnext := ih (U++[x]) (by simpa [List.append_assoc] using hm)
        (by simpa [List.append_assoc] using hblock) (Reach.valid_right' hslide) hl' htail
      have vp : Valid n [] (fl b a U++[a+b]++fl b a (x::V)) :=
        valid_perm (((fl_flip_perm a b U).append (List.Perm.refl [a+b])).append (fl_flip_perm a b (x::V))) v
      have hlp : (fl b a U++[a+b]++fl b a (x::V)).length≤k := by
        have hu := fl_length_flip a b U
        have hv := fl_length_flip a b (x::V)
        simp only [List.length_append,List.length_cons,List.length_nil] at hlen ⊢
        omega
      have hback : Reach n [] (fl b a U++[a+b]++fl b a (x::V))
          (fl b a (U++[x])++[a+b]++fl b a V) := by
        simpa [List.append_assoc] using slide_over H (fl b a U) (block b a x) (fl b a V)
          (by simpa [List.append_assoc] using vp) (by simpa [List.append_assoc] using hlp) hcap'
      exact Reach.trans' hslide (Reach.trans' hnext (Reach.symm' hback))

#print axioms right_scan

theorem scan_both {n k a b : Nat} (hn : 4*k-2≤n) (hk : 2≤k)
    (ha : 0<a) (hb : 0<b) (hne : a≠b) (hc : a+b≤2*k-2)
    (H : Higher n k (a+b)) (U V : Marks)
    (hm : (U++V).count none=1)
    (hblock : Blocked (a+b) (fl a b (U++V)))
    (v : Valid n [] (fl a b U++[a+b]++fl a b V))
    (hlen : (fl a b U++[a+b]++fl a b V).length≤k)
    (ht : ∃ d, some d∈U++V ∧ Terminal n (a+b) d (fl a b (U++V))) :
    Reach n [] (fl a b U++[a+b]++fl a b V) (fl b a U++[a+b]++fl b a V) := by
  obtain ⟨d,hd,hterm⟩ := ht
  rcases List.mem_append.mp hd with hu|hv
  · have H' : Higher n k (b+a) := by simpa [Nat.add_comm] using H
    have hm' : (V.reverse++U.reverse).count none=1 := by
      simpa [List.reverse_append] using (show (U++V).reverse.count none=1 by simpa [Nat.add_comm] using hm)
    have he : fl b a (V.reverse++U.reverse)=(fl a b (U++V)).reverse := by
      rw [fl_reverse,List.reverse_append]
    have hblock' : Blocked (b+a) (fl b a (V.reverse++U.reverse)) := by
      rw [he,Nat.add_comm b a]
      intro x hx hxx; simpa [or_comm,or_left_comm,or_assoc] using hblock x hx hxx
    have vr : Valid n [] (fl b a V.reverse++[b+a]++fl b a U.reverse) := by
      simpa [fl_reverse,List.reverse_append,List.append_assoc,Nat.add_comm b a] using
        valid_perm (List.reverse_perm _).symm v
    have hlr : (fl b a V.reverse++[b+a]++fl b a U.reverse).length≤k := by
      simp only [← fl_reverse,List.length_append,List.length_reverse,List.length_cons,List.length_nil] at hlen ⊢; omega
    have htr : Terminal n (b+a) d (fl b a (V.reverse++U.reverse)) := by
      rw [he]; simpa [Terminal,Nat.add_comm b a,and_comm] using hterm
    have hr := right_scan hn hk hb ha hne.symm (by omega : b+a≤2*k-2) H' V.reverse U.reverse hm' hblock' vr hlr
      ⟨d,by simpa using hu,htr⟩
    simpa [List.reverse_append,List.append_assoc,fl_reverse,Nat.add_comm b a] using Reach.reverse' hr
  · exact right_scan hn hk ha hb hne hc H U V hm hblock v hlen ⟨d,hv,hterm⟩

#print axioms scan_both

-- If the entire list is the target and its obstructing sum, merge to the
-- total (which fits the cap), then split back in the opposite order.
theorem triple_low {n a b : Nat} (ha : 0<a) (hb : 0<b) (hne : a≠b)
    (hc : 2*(a+b)≤n) : Reach n [] [a+b,a,b] [a+b,b,a] := by
  have v0 : Valid n [] [a+b,a,b] := valid3 ⟨by omega,by omega,by simp⟩
    ⟨ha,by omega,by simp⟩ ⟨hb,by omega,by simp⟩ (by omega) (by omega) hne
  have v1 : Valid n [] [a+b+a,b] := valid2 ⟨by omega,by omega,by simp⟩ ⟨hb,by omega,by simp⟩ (by omega)
  have v2 : Valid n [] [a+b+a+b] := by simp [Valid,Allowed]; omega
  have v3 : Valid n [] [a+b+b,a] := valid2 ⟨by omega,by omega,by simp⟩ ⟨ha,by omega,by simp⟩ (by omega)
  have v4 : Valid n [] [a+b,b,a] := valid3 ⟨by omega,by omega,by simp⟩
    ⟨hb,by omega,by simp⟩ ⟨ha,by omega,by simp⟩ (by omega) (by omega) hne.symm
  have h1 : Step n [] [a+b,a,b] [a+b+a,b] := mergeStep (P:=[]) (S:=[b]) v0 v1
  have h2 : Step n [] [a+b+a,b] [a+b+a+b] := mergeStep (P:=[]) (S:=[]) v1 v2
  have e : a+b+a+b=a+b+b+a := by omega
  have h3 : Step n [] [a+b+a+b] [a+b+b,a] := by
    rw [e]; exact splitStep (P:=[]) (S:=[]) (by rwa [← e]) v3
  have h4 : Step n [] [a+b+b,a] [a+b,b,a] := splitStep (P:=[]) (S:=[a]) v3 v4
  exact .cons h1 (.cons h2 (.cons h3 (.cons h4 (.refl _ v4))))

-- Resolve a blocked target whose obstruction is somewhere to the left.
theorem low_left {n k a b : Nat} (hn : 4*k-2≤n) (hk : 2≤k) (hc : a+b≤n)
    (H : Higher n k (a+b)) (U V S : W)
    (v : Valid n [] (U++[a+b]++V++[a,b]++S))
    (hlen : (U++[a+b]++V++[a,b]++S).length≤k) :
    Reach n [] (U++[a+b]++V++[a,b]++S) (U++[a+b]++V++[b,a]++S) := by
  let P : Marks := U.map some
  let Q : Marks := V.map some++[none]++S.map some
  let F := U++V++[a,b]++S
  have hp : fl a b P=U := fl_map_some a b U
  have hq : fl a b Q=V++[a,b]++S := by simp [Q,fl_map_some,List.append_assoc]
  have hp' : fl b a P=U := fl_map_some b a U
  have hq' : fl b a Q=V++[b,a]++S := by simp [Q,fl_map_some,List.append_assoc]
  have hF : fl a b P++fl a b Q=F := by simp [hp,hq,F,List.append_assoc]
  have hm : (P++Q).count none=1 := by
    have hU : (U.map some).count none=0 := List.count_eq_zero.mpr (by simp)
    have hV : (V.map some).count none=0 := List.count_eq_zero.mpr (by simp)
    have hS : (S.map some).count none=0 := List.count_eq_zero.mpr (by simp)
    simp [P,Q,hU,hV,hS]
  have vc := (valid_ctx U [a+b] (V++[a,b]++S) [] n).mp (by simpa [put,List.append_assoc] using v)
  have vl : Valid n F [a+b] := by simpa [F,List.append_assoc] using vc.2
  have ha := (v.2 a (by simp)).1
  have hb := (v.2 b (by simp)).1
  have vp := (valid_ctx (U++[a+b]++V) [a,b] S [] n).mp (by simpa [put,List.append_assoc] using v)
  have hne : a≠b := by simpa using vp.2.1
  have hno : a+b∉F := (vl.2 (a+b) (by simp)).2.2
  have hmV : Valid n [] (fl a b P++[a+b]++fl a b Q) := by simpa [hp,hq,List.append_assoc] using v
  have hmL : (fl a b P++[a+b]++fl a b Q).length≤k := by simpa [hp,hq,List.append_assoc] using hlen
  by_cases hblock : Blocked (a+b) F
  · have hf : F.length≤k-1 := by simp [F] at hlen ⊢; omega
    have hsmall := blocked_small ha hb hne (by simp [F]) (by simp [F]) hf hblock
    by_cases hnil : U++V++S=[]
    · have hnil' := List.append_eq_nil_iff.mp hnil
      obtain ⟨hU,hV⟩ := List.append_eq_nil_iff.mp hnil'.1
      have hS := hnil'.2
      simpa [hU,hV,hS] using triple_low ha hb hne (by omega : 2*(a+b)≤n)
    · cases hmax : (U++V++S).max? with
      | none => exact False.elim (hnil (List.max?_eq_none_iff.mp hmax))
      | some d =>
        obtain ⟨hd,hbound⟩ := List.max?_eq_some_iff.mp hmax
        have hdpos : 0<d := by
          apply (v.2 d ?_).1
          simp [List.mem_append] at hd ⊢; grind
        have hdmark : some d∈P++Q := by simp [P,Q,List.mem_append] at hd ⊢; grind
        have hterm : Terminal n (a+b) d (fl a b (P++Q)) := by
          right
          intro h
          have hh : a+b+d∈F := by simpa [hF] using h
          simp [F,List.mem_append] at hh
          have hbnd : a+b+d∈U++V++S := by simp [List.mem_append]; grind
          have hle := hbound _ hbnd
          omega
        have hblock' : Blocked (a+b) (fl a b (P++Q)) := by simpa [hF] using hblock
        have hh := scan_both hn hk ha hb hne hsmall H P Q hm hblock' hmV hmL ⟨d,hdmark,hterm⟩
        simpa [hp,hq,hp',hq',List.append_assoc] using hh
  · obtain ⟨x,y,hxy,vxy,hnot⟩ := split_if_unblocked hblock vl
    have hsplit : Reach n F [a+b] [x,y] := by
      rw [← hxy] at vl ⊢
      exact .cons (splitStep (P:=[]) (S:=[]) vl vxy) (.refl _ vxy)
    have hh := marker_buffer hc hmV hm (by simpa [hF] using hsplit) hnot (by simpa [hF] using hno)
    simpa [hp,hq,hp',hq',List.append_assoc] using hh

-- The one-step descending induction, with no hypothesis about high sums
-- or the attainment of the cap in the list.
theorem low_step {n k a b : Nat} {P S : W} (hn : 4*k-2≤n) (hk : 2≤k)
    (hc : a+b≤n) (H : Higher n k (a+b))
    (v : Valid n [] (put P [a,b] S)) (hlen : (put P [a,b] S).length≤k) :
    Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  by_cases h : a+b∈P++S
  · rcases List.mem_append.mp h with hp|hs
    · obtain ⟨U,V,hp⟩ := List.append_of_mem hp
      subst P
      have hh := low_left hn hk hc H U V S (by simpa [put,List.append_assoc] using v)
        (by simpa [put,List.append_assoc] using hlen)
      simpa [put,List.append_assoc] using hh
    · have H' : Higher n k (b+a) := by simpa [Nat.add_comm] using H
      obtain ⟨U,V,hS⟩ := List.append_of_mem hs
      subst S
      have vr : Valid n [] (V.reverse++[b+a]++U.reverse++[b,a]++P.reverse) := by
        simpa [put,List.reverse_append,List.append_assoc,Nat.add_comm b a] using valid_perm (List.reverse_perm _).symm v
      have hl : (V.reverse++[b+a]++U.reverse++[b,a]++P.reverse).length≤k := by simp [put] at hlen ⊢; omega
      have hh := low_left hn hk (by omega : b+a≤n) H' V.reverse U.reverse P.reverse vr hl
      simpa [put,List.reverse_append,List.append_assoc,Nat.add_comm b a] using Reach.reverse' hh
  · exact open_in_context hc h v

-- MAIN LOW-SUM THEOREM: every adjacent low-sum pair can be swapped at
-- n>=4k-2 in every valid word of length <=k, even if n is absent.
theorem low_swap {n k a b : Nat} {P S : W} (hn : 4*k-2≤n) (hk : 2≤k)
    (hc : a+b≤n) (v : Valid n [] (put P [a,b] S)) (hlen : (put P [a,b] S).length≤k) :
    Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  have all : ∀ t : Nat, ∀ P S : W, ∀ a b : Nat, n-(a+b)=t → a+b≤n →
      Valid n [] (put P [a,b] S) → (put P [a,b] S).length≤k →
      Reach n [] (put P [a,b] S) (put P [b,a] S) := by
    intro t
    induction t using Nat.strongRecOn with
    | ind t ih =>
      intro P S a b ht hc v hl
      apply low_step hn hk hc _ v hl
      intro X Y x y vv hll hgt hcap
      exact ih (n-(x+y)) (by omega) X Y x y rfl hcap vv hll
  exact all (n-(a+b)) P S a b rfl hc v hlen

#print axioms triple_low
#print axioms low_left
#print axioms low_step
#print axioms low_swap

-- A large entry admits a reasonably balanced legal split. The m rightmost
-- lower indices are distinct candidates, and fewer than m labels forbid them.
theorem balanced_split {n m z : Nat} {F : W} (hn : 4*m≤n) (hm : 0<m)
    (hz : n/2<z) (hv : Valid n F [z]) (hf : F.length<m) :
    ∃ p q, p+q=z ∧ Valid n F [p,q] ∧ p≤n/2 ∧ q≤z/2+m := by
  let H := (z-1)/2
  have hH : m≤H := by dsimp [H]; omega
  have hlen : (smallBad z F).length<m := by simpa [smallBad] using hf
  obtain ⟨p,hp,hbad⟩ := choose_outside (H+1-m) m (smallBad z F) hlen
  obtain ⟨i,hi,he⟩ := List.mem_range'.mp hp
  have hp0 : 0<p := by omega
  have hpH : p≤H := by omega
  have hpq : p<z-p := by dsimp [H] at hpH; omega
  have hpF : p∉F := by
    intro h; apply hbad
    exact List.mem_map.mpr ⟨p,h,by omega⟩
  have hqF : z-p∉F := by
    intro h; apply hbad
    exact List.mem_map.mpr ⟨z-p,h,by omega⟩
  have hzn := (hv.2 z (by simp)).2.1
  refine ⟨p,z-p,by omega,valid2 ⟨hp0,by omega,hpF⟩ ⟨by omega,by omega,hqF⟩ (by omega),by omega,?_⟩
  dsimp [H] at *; omega

-- At most t splits suffice if the initial excess above 2m is < 2^t.
-- The budget F.length+1+t<=m accounts for every added entry.
theorem refine_local {n m : Nat} (hn : 4*m≤n) (hm : 0<m) (t : Nat) (z : Nat) (F : W)
    (hbudget : F.length+1+t≤m) (hexcess : z-2*m<2^t)
    (v : Valid n F [z]) : ∃ U, Reach n F [z] U ∧ U.length≤t+1 ∧ ∀ x∈U, x≤n/2 := by
  induction t generalizing z F with
  | zero =>
    refine ⟨[z],.refl _ v,by simp,?_⟩
    intro x hx; simp at hx; subst x; simp at hexcess; omega
  | succ t ih =>
    by_cases hz : z≤n/2
    · exact ⟨[z],.refl _ v,by simp,by simpa using hz⟩
    · obtain ⟨p,q,hpq,vpq,hp,hq⟩ := balanced_split hn hm (by omega) v (by omega)
      have hp0 := (vpq.2 p (by simp)).1
      have hq0 := (vpq.2 q (by simp)).1
      have hsplit : Reach n F [z] [p,q] := by
        rw [← hpq] at v ⊢
        exact .cons (splitStep (P:=[]) (S:=[]) v vpq) (.refl _ vpq)
      have vctx := (valid_ctx [p] [q] [] F n).mp (by simpa [put] using vpq)
      have hbudget' : ([p]++F).length+1+t≤m := by simp; omega
      have hex' : q-2*m<2^t := by
        rw [Nat.pow_succ] at hexcess
        omega
      obtain ⟨U,hr,hU,hsmall⟩ := ih q ([p]++F) hbudget' hex' (by simpa using vctx.2)
      have he := Reach.embed' [p] [] vctx.1 (by simpa using hr)
      have he' : Reach n F [p,q] (p::U) := by simpa [put] using he
      refine ⟨p::U,Reach.trans' hsplit he',by simp; omega,?_⟩
      intro x hx; rcases List.mem_cons.mp hx with he|he
      · omega
      · exact hsmall x he

-- Exchange two blocks of small entries, preserving internal order.
theorem block_swap {n m : Nat} (hn : 4*m-2≤n) (hm : 2≤m) (P U V S : W)
    (v : Valid n [] (P++U++V++S)) (hlen : (P++U++V++S).length≤m)
    (hU : ∀ x∈U, x≤n/2) (hV : ∀ x∈V, x≤n/2) :
    Reach n [] (P++U++V++S) (P++V++U++S) := by
  induction U generalizing P with
  | nil => simpa using Reach.refl _ v
  | cons x U ih =>
    have hs : Reach n [] ((P++[x])++U++V++S) ((P++[x])++V++U++S) :=
      ih (P++[x]) (by simpa [List.append_assoc] using v) (by simpa [List.append_assoc] using hlen)
        (fun z hz => hU z (by simp [hz]))
    have H : Higher n m x := by
      intro X Y a b vv hl _ hc; exact low_swap hn hm hc vv hl
    have hl : (P++[x]++V++(U++S)).length≤m := by simp at hlen ⊢; omega
    have hh := slide_over H P V (U++S) (by simpa [List.append_assoc] using Reach.valid_right' hs) hl
      (fun z hz => by have hx := hU x (by simp); have hz' := hV z hz; omega)
    exact Reach.trans' (by simpa [List.append_assoc] using hs) (by simpa [List.append_assoc] using hh)

-- Full adjacent swap, allowing both target entries to be temporarily
-- refined.  The cap and length budget are quantified, not asymptotic.
theorem all_swap {n k t a b : Nat} {P S : W} (hk : 2≤k)
    (hn : 4*(k+2*t)≤n) (hexcess : n-2*(k+2*t)<2^t)
    (v : Valid n [] (put P [a,b] S)) (hlen : (put P [a,b] S).length≤k) :
    Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  let m := k+2*t
  have hm : 2≤m := by dsimp [m]; omega
  have v0 : Valid n [] (put P [a] (b::S)) := by simpa [put,List.append_assoc] using v
  have vc := (valid_ctx P [a] (b::S) [] n).mp v0
  let F := P++b::S
  have hF : F.length+1+t≤m := by simp [F,put,m] at hlen ⊢; omega
  have ha := (v.2 a (by simp [put])).2.1
  have hexa : a-2*m<2^t := by dsimp [m] at *; omega
  obtain ⟨U,hA,hU,hsmallU⟩ := refine_local (m:=m) hn (by omega) t a F hF hexa (by simpa [F] using vc.2)
  have he := Reach.embed' P (b::S) vc.1 (by simpa [F] using hA)
  have heA : Reach n [] (put P [a,b] S) (P++U++[b]++S) := by simpa [put,List.append_assoc] using he
  have v1 : Valid n [] (put (P++U) [b] S) := by simpa [put] using Reach.valid_right' heA
  have vc1 := (valid_ctx (P++U) [b] S [] n).mp v1
  let G := P++U++S
  have hG : G.length+1+t≤m := by simp [G,put,m] at hlen ⊢; omega
  have hb := (v.2 b (by simp [put])).2.1
  have hexb : b-2*m<2^t := by dsimp [m] at *; omega
  obtain ⟨V,hB,hV,hsmallV⟩ := refine_local (m:=m) hn (by omega) t b G hG hexb (by simpa [G] using vc1.2)
  have heB : Reach n [] (P++U++[b]++S) (P++U++V++S) := by
    change Reach n [] (put (P++U) [b] S) (put (P++U) V S)
    exact Reach.embed' (P++U) S vc1.1 (by simpa [G] using hB)
  have hl : (P++U++V++S).length≤m := by simp [put,m] at hlen ⊢; omega
  have hcross := block_swap (m:=m) (by omega) hm P U V S (Reach.valid_right' heB) hl hsmallU hsmallV
  -- Undo B's refinement first. Its exterior consists of exactly the same
  -- entries as before, now with U to its right instead of its left.
  have v2 : Valid n [] (put P V (U++S)) := by simpa [put,List.append_assoc] using Reach.valid_right' hcross
  have vc2 := (valid_ctx P V (U++S) [] n).mp v2
  have hrB : Reach n (P++(U++S)++[]) V [b] := Reach.congrForbid' (Reach.symm' hB) (fun x => by simp [G,List.mem_append])
  have hundoB : Reach n [] (P++V++U++S) (P++[b]++U++S) := by
    simpa [put,List.append_assoc] using Reach.embed' P (U++S) vc2.1 hrB
  have v3 : Valid n [] (put (P++[b]) U S) := by simpa [put] using Reach.valid_right' hundoB
  have vc3 := (valid_ctx (P++[b]) U S [] n).mp v3
  have hrA : Reach n ((P++[b])++S++[]) U [a] := Reach.congrForbid' (Reach.symm' hA) (fun x => by simp [F,List.mem_append])
  have hundoA : Reach n [] (P++[b]++U++S) (put P [b,a] S) := by
    simpa [put,List.append_assoc] using Reach.embed' (P++[b]) S vc3.1 hrA
  exact Reach.trans' heA (Reach.trans' heB (Reach.trans' hcross (Reach.trans' hundoB hundoA)))

-- Adjacent transpositions generate all permutations. This theorem checks
-- the original reversal question, and strengthens it to arbitrary order.
theorem all_permutations {n k t : Nat} {L M : W} (hk : 2≤k)
    (hn : 4*(k+2*t)≤n) (hexcess : n-2*(k+2*t)<2^t)
    (hp : L.Perm M) (v : Valid n [] L) (hlen : L.length≤k) : Reach n [] L M := by
  have hctx : ∀ P S : W, Valid n [] (put P L S) → (put P L S).length≤k →
      Reach n [] (put P L S) (put P M S) := by
    clear v hlen
    induction hp with
    | nil => intro P S hv _; exact .refl _ hv
    | @cons x l₁ l₂ h ih =>
      intro P S hv hl
      have hh := ih (P++[x]) S (by simpa [put,List.append_assoc] using hv) (by simpa [put,List.append_assoc] using hl)
      simpa [put,List.append_assoc] using hh
    | swap x y l =>
      intro P S hv hl
      have hh := all_swap (t:=t) (a:=y) (b:=x) (P:=P) (S:=l++S) hk hn hexcess
        (by simpa [put,List.append_assoc] using hv) (by simpa [put,List.append_assoc] using hl)
      simpa [put,List.append_assoc] using hh
    | @trans l₁ l₂ l₃ h g ih₁ ih₂ =>
      intro P S hv hl
      have h1 := ih₁ P S hv hl
      have hperm := (h.append_left P).append_right S
      have hll : (put P l₂ S).length≤k := by unfold put at hl ⊢; rw [← hperm.length_eq]; exact hl
      exact Reach.trans' h1 (ih₂ P S (Reach.valid_right' h1) hll)
  simpa [put] using hctx [] [] (by simpa [put] using v) (by simpa [put] using hlen)

#print axioms balanced_split
#print axioms refine_local
#print axioms block_swap
#print axioms all_swap
#print axioms all_permutations
end MunizGlobal29
