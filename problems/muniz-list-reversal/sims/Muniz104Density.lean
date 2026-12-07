import Std

/-! Exact fixed-cap list game. The generic context, reflection and buffer
lemmas below are adapted from Muniz86. The density reduction is all-length. -/
namespace Muniz104Density

def Valid (n : Nat) (F L : List Nat) : Prop :=
  L.Nodup ∧ ∀ x ∈ L, 0 < x ∧ x ≤ n ∧ x ∉ F

def put (P L S : List Nat) := P ++ L ++ S

inductive Move (n : Nat) (F : List Nat) : List Nat → List Nat → Prop where
  | merge (P S : List Nat) (a b : Nat)
      (h₁ : Valid n F (put P [a,b] S))
      (h₂ : Valid n F (put P [a+b] S)) :
      Move n F (put P [a,b] S) (put P [a+b] S)
  | split (P S : List Nat) (a b : Nat)
      (h₁ : Valid n F (put P [a+b] S))
      (h₂ : Valid n F (put P [a,b] S)) :
      Move n F (put P [a+b] S) (put P [a,b] S)

inductive Reach (n : Nat) (F : List Nat) : List Nat → List Nat → Prop where
  | refl (L) (h : Valid n F L) : Reach n F L L
  | step {L M N} : Reach n F L M → Move n F M N → Reach n F L N

theorem Move.symm (h : Move n F L M) : Move n F M L := by
  cases h with
  | merge P S a b h₁ h₂ => exact .split P S a b h₂ h₁
  | split P S a b h₁ h₂ => exact .merge P S a b h₂ h₁

theorem Reach.trans (h : Reach n F L M) (g : Reach n F M N) : Reach n F L N := by
  induction g with
  | refl => exact h
  | step _ e ih => exact .step ih e

theorem Move.valid_left (h : Move n F L M) : Valid n F L := by cases h <;> assumption
theorem Move.valid_right (h : Move n F L M) : Valid n F M := by cases h <;> assumption
theorem Reach.valid_right (h : Reach n F L M) : Valid n F M := by
  cases h with
  | refl h => exact h
  | step _ h => exact h.valid_right

theorem Move.reach (h : Move n F L M) : Reach n F L M := .step (.refl _ h.valid_left) h

theorem Reach.symm (h : Reach n F L M) : Reach n F M L := by
  induction h with
  | refl h => exact .refl _ h
  | step _ e ih => exact e.symm.reach.trans ih

theorem valid_perm (h : L.Perm M) (v : Valid n F L) : Valid n F M := by
  refine ⟨h.nodup_iff.mp v.1, ?_⟩
  intro x hx
  exact v.2 x (h.mem_iff.mpr hx)

theorem valid_ctx (P L S F : List Nat) (n : Nat) :
    Valid n F (put P L S) ↔ Valid n F (P ++ S) ∧ Valid n (P ++ S ++ F) L := by
  simp only [Valid, put, List.nodup_append, List.mem_append]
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

theorem Move.embed (P S : List Nat) (hc : Valid n F (P ++ S))
    (h : Move n (P ++ S ++ F) L M) : Move n F (put P L S) (put P M S) := by
  cases h with
  | merge Q T a b hl hm =>
    have vl := (valid_ctx P _ S F n).mpr ⟨hc,hl⟩
    have vm := (valid_ctx P _ S F n).mpr ⟨hc,hm⟩
    have vl' : Valid n F (put (P++Q) [a,b] (T++S)) := by simpa [put,List.append_assoc] using vl
    have vm' : Valid n F (put (P++Q) [a+b] (T++S)) := by simpa [put,List.append_assoc] using vm
    simpa [put,List.append_assoc] using Move.merge (P++Q) (T++S) a b vl' vm'
  | split Q T a b hl hm =>
    have vl := (valid_ctx P _ S F n).mpr ⟨hc,hl⟩
    have vm := (valid_ctx P _ S F n).mpr ⟨hc,hm⟩
    have vl' : Valid n F (put (P++Q) [a+b] (T++S)) := by simpa [put,List.append_assoc] using vl
    have vm' : Valid n F (put (P++Q) [a,b] (T++S)) := by simpa [put,List.append_assoc] using vm
    simpa [put,List.append_assoc] using Move.split (P++Q) (T++S) a b vl' vm'

theorem Reach.embed (P S : List Nat) (hc : Valid n F (P ++ S))
    (h : Reach n (P ++ S ++ F) L M) : Reach n F (put P L S) (put P M S) := by
  induction h with
  | refl h => exact .refl _ ((valid_ctx P _ S F n).mpr ⟨hc,h⟩)
  | step _ e ih => exact .step ih (e.embed P S hc)

theorem Reach.congrForbid (h : Reach n F L M) (eq : ∀ x, x ∈ F ↔ x ∈ G) : Reach n G L M := by
  have v : ∀ l, Valid n F l → Valid n G l := by
    intro l hl; exact ⟨hl.1, fun x hx => let ⟨a,b,c⟩ := hl.2 x hx; ⟨a,b,fun t => c ((eq x).mpr t)⟩⟩
  induction h with
  | refl h => exact .refl _ (v _ h)
  | step _ e ih =>
    apply Reach.step ih
    cases e with
    | merge P S a b hl hm => exact .merge P S a b (v _ hl) (v _ hm)
    | split P S a b hl hm => exact .split P S a b (v _ hl) (v _ hm)

theorem swap_merge {n : Nat} {F : List Nat} {a b : Nat}
    (h : Valid n F [a,b]) (v : Valid n F [a+b]) : Reach n F [a,b] [b,a] := by
  have h' := valid_perm (List.Perm.swap b a []) h
  exact (Move.merge [] [] a b h v).reach.trans (by
    simpa [put,Nat.add_comm] using (Move.split (n:=n) (F:=F) [] [] b a (by simpa [put,Nat.add_comm] using v) h').reach)

theorem Move.reverse (h : Move n F L M) : Move n F L.reverse M.reverse := by
  cases h with
  | merge P S a b hl hm =>
    have vl := valid_perm (List.reverse_perm (put P [a,b] S)).symm hl
    have vm := valid_perm (List.reverse_perm (put P [a+b] S)).symm hm
    have vl' : Valid n F (put S.reverse [b,a] P.reverse) := by
      simpa [put,List.reverse_append,List.append_assoc] using vl
    have vm' : Valid n F (put S.reverse [b+a] P.reverse) := by
      simpa [put,List.reverse_append,List.append_assoc,Nat.add_comm] using vm
    simpa [put,List.reverse_append,List.append_assoc,Nat.add_comm] using Move.merge S.reverse P.reverse b a vl' vm'
  | split P S a b hl hm =>
    have vl := valid_perm (List.reverse_perm (put P [a+b] S)).symm hl
    have vm := valid_perm (List.reverse_perm (put P [a,b] S)).symm hm
    have vl' : Valid n F (put S.reverse [b+a] P.reverse) := by
      simpa [put,List.reverse_append,List.append_assoc,Nat.add_comm] using vl
    have vm' : Valid n F (put S.reverse [b,a] P.reverse) := by
      simpa [put,List.reverse_append,List.append_assoc] using vm
    simpa [put,List.reverse_append,List.append_assoc,Nat.add_comm] using Move.split S.reverse P.reverse b a vl' vm'

theorem Reach.reverse (h : Reach n F L M) : Reach n F L.reverse M.reverse := by
  induction h with
  | refl h => exact .refl _ (valid_perm (List.reverse_perm _).symm h)
  | step _ e ih => exact .step ih e.reverse

theorem swap_buffer_left {n a b : Nat} {F U B B' V W : List Nat}
    (hc : a+b≤n) (hopen : a+b ∉ U++B'++V++W++F)
    (v : Valid n F (U++B++V++[a,b]++W))
    (hbuf : Reach n (U++V++[a,b]++W++F) B B') :
    Reach n F (U++B++V++[a,b]++W) (U++B++V++[b,a]++W) := by
  have vctx := (valid_ctx U B (V++[a,b]++W) F n).mp (by simpa [put,List.append_assoc] using v)
  have h₁ := (hbuf.congrForbid (G:=U++(V++[a,b]++W)++F) (fun x => by simp [List.append_assoc])).embed U (V++[a,b]++W) vctx.1
  have v₁ : Valid n F (put (U++B'++V) [a,b] W) := by simpa [put,List.append_assoc] using h₁.valid_right
  have vc := (valid_ctx (U++B'++V) [a,b] W F n).mp v₁
  have vs : Valid n ((U++B'++V)++W++F) [a+b] := by
    have ha := vc.2.2 a (by simp)
    simp [Valid] at *
    exact ⟨by omega,hc,by simpa [List.append_assoc] using hopen⟩
  have h₂ := (swap_merge vc.2 vs).embed (U++B'++V) W vc.1
  have vctx' : Valid n F (U++(V++[b,a]++W)) := by
    apply valid_perm (L:=U++(V++[a,b]++W)) _ vctx.1
    simpa [List.append_assoc] using (((List.Perm.swap b a []).append_right W).append_left (U++V))
  have hf : ∀ x, x ∈ U++V++[a,b]++W++F ↔ x ∈ U++(V++[b,a]++W)++F := by
    intro x; simp [List.mem_append, or_left_comm, or_comm]
  have h₃ := (hbuf.symm.congrForbid hf).embed U (V++[b,a]++W) vctx'
  have h₁' : Reach n F (U++B++V++[a,b]++W) (U++B'++V++[a,b]++W) := by simpa [put,List.append_assoc] using h₁
  have h₂' : Reach n F (U++B'++V++[a,b]++W) (U++B'++V++[b,a]++W) := by simpa [put,List.append_assoc] using h₂
  have h₃' : Reach n F (U++B'++V++[b,a]++W) (U++B++V++[b,a]++W) := by simpa [put,List.append_assoc] using h₃
  exact h₁'.trans (h₂'.trans h₃')

theorem choose_outside (lo count : Nat) (bad : List Nat) (h : bad.length<count) :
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

-- All-length blocked split and exact counting with the duplicated target pair.
def Blocked (c : Nat) (F : List Nat) : Prop :=
  ∀ x, 0<x → x<c-x → x∈F ∨ c-x∈F

def smallBad (c : Nat) (F : List Nat) : List Nat := F.map (fun f => min f (c-f))

theorem blocked_count {c : Nat} {F : List Nat} (h : Blocked c F) :
    (c-1)/2 ≤ F.length := by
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

theorem split_if_unblocked {n c : Nat} {F : List Nat} (h : ¬Blocked c F)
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
  · simp [Valid,List.nodup_cons]
    exact ⟨by omega,⟨hpos,by omega,hxf⟩,by omega,by omega,hyf⟩
  · simp; omega

def low (c : Nat) (F : List Nat) : List Nat := F.filter (fun f => f<c)

theorem blocked_low_count {a b : Nat} {F : List Nat}
    (ha : 0<a) (hb : 0<b) (hne : a≠b) (ham : a∈F) (hbm : b∈F)
    (h : Blocked (a+b) F) :
    (a+b-1)/2+1 ≤ (low (a+b) F).length := by
  let c := a+b
  let G := low c F
  have hag : a∈G := by simp [G,low,c,ham]; omega
  have hbg : b∈G := by simp [G,low,c,hbm]; omega
  have hblock : Blocked c (G.erase a) := by
    intro x hx hxy
    have hxc : x<c := by omega
    have hyc : c-x<c := by omega
    have hsum : x+(c-x)=c := by omega
    rcases h x hx hxy with hf|hf
    · by_cases he : x=a
      · have hb' : c-x=b := by omega
        right
        rw [hb']
        exact (List.mem_erase_of_ne hne.symm).mpr hbg
      · left
        exact (List.mem_erase_of_ne he).mpr (by simp [G,low,hf,hxc])
    · change c-x∈F at hf
      by_cases he : c-x=a
      · have hb' : x=b := by omega
        left
        rw [hb']
        exact (List.mem_erase_of_ne hne.symm).mpr hbg
      · right
        exact (List.mem_erase_of_ne he).mpr (by simp [G,low,hf,hyc])
  have hlen := blocked_count hblock
  rw [List.length_erase_of_mem hag] at hlen
  have hpos : 0<G.length := List.length_pos_of_mem hag
  change (c-1)/2+1 ≤ G.length
  omega

def transferBad (n c : Nat) (F : List Nat) : List Nat :=
  [c,n-c,n/2,(n-c)/2] ++ F.flatMap (fun f => if f<c then [f] else [f,n-f,f-c])

theorem transferBad_count (n c : Nat) (F : List Nat) :
    (transferBad n c F).length + 2*(low c F).length = 4+3*F.length := by
  have h : (F.flatMap (fun f => if f<c then [f] else [f,n-f,f-c])).length + 2*(low c F).length = 3*F.length := by
    induction F with
    | nil => simp [low]
    | cons f F ih =>
      by_cases hf : f<c <;> simp [low,List.flatMap_cons,hf] at * <;> omega
  unfold transferBad
  simp only [List.length_append,List.length_cons,List.length_nil]
  omega

theorem transfer_count {n k a b : Nat} {F : List Nat}
    (hn : 3*k-1≤n) (hk : 2≤k) (hc : a+b<n)
    (ha : 0<a) (hb : 0<b) (hne : a≠b) (ham : a∈F) (hbm : b∈F)
    (hf : F.length≤k-2) (h : Blocked (a+b) F) :
    (transferBad n (a+b) F).length < n-(a+b) := by
  have hL := blocked_low_count ha hb hne ham hbm h
  have hT := transferBad_count n (a+b) F
  omega

theorem transfer_open {n c : Nat} {F : List Nat}
    (hc : c<n) (hlen : (transferBad n c F).length < n-c)
    (v : Valid n F [c,n]) : ∃ d, Reach n F [c,n] [c+d,n-d] ∧ c∉[c+d,n-d] := by
  obtain ⟨d,hd,hbad⟩ := choose_outside 1 (n-c) (transferBad n c F) hlen
  obtain ⟨i,hi,he⟩ := List.mem_range'.mp hd
  have hpos : 0<d := by omega
  have hcap : c+d≤n := by omega
  have hneq₁ : d≠c := by intro h; exact hbad (by simp [transferBad,h])
  have hneq₂ : n-d≠c := by
    intro h; have h' : d=n-c := by omega
    exact hbad (by simp [transferBad,h'])
  have hneq₃ : d≠n-d := by
    intro h; have h' : d=n/2 := by omega
    exact hbad (by simp [transferBad,h'])
  have hneq₄ : c+d≠n-d := by
    intro h; have h' : d=(n-c)/2 := by omega
    exact hbad (by simp [transferBad,h'])
  have hdf : d∉F := by
    intro hm
    apply hbad
    exact List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨d,hm,by split <;> simp⟩))
  have hndf : n-d∉F := by
    intro hm
    have hh : ¬n-d<c := by omega
    apply hbad
    exact List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨n-d,hm,by simp [hh]; omega⟩))
  have hcdf : c+d∉F := by
    intro hm
    have hh : ¬c+d<c := by omega
    apply hbad
    exact List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨c+d,hm,by simp [hh]⟩))
  have vc := v.2 c (by simp)
  have v₁ : Valid n F [c,d,n-d] := by
    simp [Valid,List.nodup_cons]
    exact ⟨⟨⟨by omega,by omega⟩,hneq₃⟩,vc,⟨hpos,by omega,hdf⟩,by omega,hndf⟩
  have v₂ : Valid n F [c+d,n-d] := by
    simp [Valid,List.nodup_cons]
    exact ⟨hneq₄,⟨by omega,hcap,hcdf⟩,by omega,hndf⟩
  have hsum : d+(n-d)=n := by omega
  have e₁ : Move n F [c,n] [c,d,n-d] := by
    have e : Move n F [c,d+(n-d)] [c,d,n-d] := Move.split [c] [] d (n-d) (by change Valid n F [c,d+(n-d)]; rw [hsum]; exact v) v₁
    rw [hsum] at e
    exact e
  have e₂ : Move n F [c,d,n-d] [c+d,n-d] := Move.merge [] [n-d] c d v₁ v₂
  exact ⟨d,e₁.reach.step e₂,by simp; omega⟩

#print axioms blocked_count
#print axioms blocked_low_count
#print axioms transfer_count
#print axioms transfer_open

def HighExact (n k : Nat) : Prop :=
  ∀ P S a b, Valid n [] (put P [a,b] S) → n∈put P [a,b] S →
    (put P [a,b] S).length≤k → n<a+b → Reach n [] (put P [a,b] S) (put P [b,a] S)

def HighLocal (n r : Nat) : Prop := ∀ F a b, F.length≤r → n<a+b →
  Valid n F [a,b] → Reach n F [a,b] [b,a]

def MaxLocal (n r : Nat) : Prop := ∀ F a, F.length≤r →
  Valid n F [a,n] → Reach n F [a,n] [n,a]

theorem Reach.mapValid {m n : Nat} {F G L M : List Nat} (h : Reach m F L M)
    (hv : ∀ X, Valid m F X → Valid n G X) : Reach n G L M := by
  induction h with
  | refl h => exact .refl _ (hv _ h)
  | step _ e ih =>
    apply Reach.step ih
    cases e with
    | merge P S a b v₁ v₂ => exact .merge P S a b (hv _ v₁) (hv _ v₂)
    | split P S a b v₁ v₂ => exact .split P S a b (hv _ v₁) (hv _ v₂)

theorem highExact_of_max_and_local {n k : Nat} (hm : MaxLocal n (k-2))
    (hl : HighLocal (n-1) (k-3)) : HighExact n k := by
  intro P S a b v hn hlen hsum
  let F := P++S++([] : List Nat)
  obtain ⟨ve,vp⟩ := (valid_ctx P [a,b] S [] n).mp v
  have vf : Valid n F [a,b] := vp
  have hfl : F.length≤k-2 := by simp [F,put] at *; omega
  have hab := vf.1
  have hane : a≠b := by simpa using hab
  have han := (vf.2 a (by simp)).2.1
  have hbn := (vf.2 b (by simp)).2.1
  by_cases ha : a=n
  · subst a
    have vv := valid_perm (List.Perm.swap b n []) vf
    exact (hm F b hfl vv).symm.embed P S ve
  by_cases hb : b=n
  · subst b
    exact (hm F a hfl vf).embed P S ve
  have hnf : n∈F := by simp [F,put,List.mem_append] at *; grind
  have hfl' : (F.erase n).length≤k-3 := by
    rw [List.length_erase_of_mem hnf]
    have hp : 0<F.length := List.length_pos_of_mem hnf
    omega
  have vv : Valid (n-1) (F.erase n) [a,b] := by
    refine ⟨vf.1,?_⟩
    intro x hx
    obtain ⟨hp,hc,hno⟩ := vf.2 x hx
    have hne : x≠n := by simp at hx; rcases hx with rfl|rfl <;> assumption
    exact ⟨hp,by omega,fun he => hno ((List.mem_erase_of_ne hne).mp he)⟩
  have h := hl (F.erase n) a b hfl' (by omega) vv
  have hh : Reach n F [a,b] [b,a] := h.mapValid (by
    intro X vX
    refine ⟨vX.1,?_⟩
    intro x hx
    obtain ⟨hp,hc,hno⟩ := vX.2 x hx
    have hne : x≠n := by omega
    exact ⟨hp,by omega,fun he => hno ((List.mem_erase_of_ne hne).mpr he)⟩)
  exact hh.embed P S ve

theorem open_in_context {n a b : Nat} {P S : List Nat} (hc : a+b≤n)
    (ho : a+b∉P++S) (v : Valid n [] (put P [a,b] S)) :
    Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  have vc := (valid_ctx P [a,b] S [] n).mp v
  have ha := (vc.2.2 a (by simp)).1
  have vs : Valid n (P++S++[]) [a+b] := by
    simp [Valid]; exact ⟨by omega,hc,by simpa using ho⟩
  exact (swap_merge vc.2 vs).embed P S vc.1

theorem split_buffer_left {n a b : Nat} {U V W : List Nat}
    (hc : a+b≤n) (v : Valid n [] (U++[a+b]++V++[a,b]++W))
    (hopen : ¬Blocked (a+b) (U++V++[a,b]++W)) :
    Reach n [] (U++[a+b]++V++[a,b]++W) (U++[a+b]++V++[b,a]++W) := by
  let F := U++V++[a,b]++W
  have vc := (valid_ctx U [a+b] (V++[a,b]++W) [] n).mp (by simpa [put,List.append_assoc] using v)
  have vl : Valid n F [a+b] := by simpa [F,List.append_assoc] using vc.2
  obtain ⟨x,y,hxy,vxy,hnot⟩ := split_if_unblocked hopen vl
  have hsplit : Reach n F [a+b] [x,y] := by
    rw [← hxy] at vl ⊢
    exact (Move.split [] [] x y vl vxy).reach
  have hnotF := (vl.2 (a+b) (by simp)).2.2
  have ho : a+b ∉ U++[x,y]++V++W++[] := by
    simp [F,List.mem_append] at hnotF
    simp [List.mem_append] at hnot ⊢
    grind
  exact swap_buffer_left (B:=[a+b]) (B':=[x,y]) (F:=[]) hc ho v (by simpa [F] using hsplit)

theorem catalyst_left {n k a b : Nat} {U V W : List Nat}
    (hn : 3*k-1≤n) (hk : 2≤k) (hc : a+b<n)
    (v : Valid n [] (U++[n,a+b]++V++[a,b]++W))
    (hlen : (U++[n,a+b]++V++[a,b]++W).length≤k) :
    Reach n [] (U++[n,a+b]++V++[a,b]++W) (U++[n,a+b]++V++[b,a]++W) := by
  let F := U++V++[a,b]++W
  have vc := (valid_ctx U [n,a+b] (V++[a,b]++W) [] n).mp (by simpa [put,List.append_assoc] using v)
  have vl : Valid n F [n,a+b] := by simpa [F,List.append_assoc] using vc.2
  have hF : F.length≤k-2 := by simp [F] at *; omega
  have ha := (v.2 a (by simp)).1
  have hb := (v.2 b (by simp)).1
  have vp := (valid_ctx (U++[n,a+b]++V) [a,b] W [] n).mp (by simpa [put,List.append_assoc] using v)
  have hne : a≠b := by simpa using vp.2.1
  by_cases h : Blocked (a+b) F
  · have hlen' := transfer_count hn hk hc ha hb hne (by simp [F]) (by simp [F]) hF h
    have vv := valid_perm (List.Perm.swap (a+b) n []) vl
    obtain ⟨d,hmove,hnot⟩ := transfer_open hc hlen' vv
    have hnotF := (vl.2 (a+b) (by simp)).2.2
    have ho : a+b ∉ U++[n-d,a+b+d]++V++W++[] := by
      simp [F,List.mem_append] at hnotF
      simp [List.mem_append] at hnot ⊢
      grind
    exact swap_buffer_left (B:=[n,a+b]) (B':=[n-d,a+b+d]) (F:=[]) (by omega) ho v
      (by simpa [F] using hmove.reverse)
  · have h' : ¬Blocked (a+b) ((U++[n])++V++[a,b]++W) := by
      intro hh
      apply h
      intro x hx hxy
      rcases hh x hx hxy with hh|hh
      · simp [List.mem_append] at hh
        simp [F,List.mem_append]
        grind
      · simp [List.mem_append] at hh
        simp [F,List.mem_append]
        grind
    have hh := split_buffer_left (n:=n) (a:=a) (b:=b) (U:=U++[n]) (V:=V) (W:=W) (by omega)
      (by simpa [List.append_assoc] using v) h'
    simpa [List.append_assoc] using hh



theorem slide_right {n k : Nat} (H : HighExact n k) (U P S : List Nat)
    (v : Valid n [] (P++[n]++U++S)) (hlen : (P++[n]++U++S).length≤k) :
    Reach n [] (P++[n]++U++S) (P++U++[n]++S) := by
  induction U generalizing P with
  | nil => simpa using Reach.refl _ v
  | cons x U ih =>
    have vx : 0<x := (v.2 x (by simp)).1
    have vv : Valid n [] (put P [n,x] (U++S)) := by simpa [put,List.append_assoc] using v
    have he := H P (U++S) n x vv (by simp [put]) (by simpa [put,List.append_assoc] using hlen) (by omega)
    have he' : Reach n [] (P++[n]++(x::U)++S) ((P++[x])++[n]++U++S) := by
      simpa [put,List.append_assoc] using he
    have hl : ((P++[x])++[n]++U++S).length≤k := by simp at hlen ⊢; omega
    have hg := ih (P++[x]) he'.valid_right hl
    simpa [List.append_assoc] using he'.trans hg

theorem front_max {n k : Nat} (H : HighExact n k) {L : List Nat}
    (v : Valid n [] L) (hm : n∈L) (hlen : L.length≤k) : Reach n [] L (n::L.erase n) := by
  obtain ⟨P,S,h⟩ := List.append_of_mem hm
  subst L
  have hno : n∉P := by
    have hn := v.1
    simp only [List.nodup_append,List.nodup_cons] at hn
    intro hh
    exact hn.2.2 n hh n (by simp) rfl
  have he : (P++n::S).erase n=P++S := by rw [List.erase_append_right _ hno,List.erase_cons_head]
  have v' : Valid n [] (n::(P++S)) := valid_perm List.perm_middle v
  have hl' : (n::(P++S)).length≤k := by simp at hlen ⊢; omega
  have hh := slide_right H P [] S (by simpa using v') (by simpa using hl')
  rw [he]
  simpa [List.append_assoc] using hh.symm

theorem same_erase_reach {n k : Nat} (H : HighExact n k) {L M : List Nat}
    (vL : Valid n [] L) (vM : Valid n [] M) (hL : n∈L) (hM : n∈M)
    (hlL : L.length≤k) (hlM : M.length≤k) (he : L.erase n=M.erase n) : Reach n [] L M := by
  have a := front_max H vL hL hlL
  have b := front_max H vM hM hlM
  rw [he] at a
  exact a.trans b.symm

theorem erase_pair {n a b : Nat} {P S : List Nat}
    (v : Valid n [] (put P [a,b] S)) (ha : a≠n) (hb : b≠n) :
    (put P [a,b] S).erase n = put (P.erase n) [a,b] (S.erase n) := by
  have vc := (valid_ctx P [a,b] S [] n).mp v
  have hp := vc.1.1
  simp only [List.nodup_append] at hp
  by_cases hn : n∈P
  · have hs : n∉S := fun hh => hp.2.2 n hn n hh rfl
    unfold put
    rw [List.erase_append_left S (by simp [hn]),List.erase_append_left [a,b] hn,List.erase_of_not_mem hs]
  · unfold put
    rw [List.erase_of_not_mem hn,List.erase_append_right S (by simp [hn,Ne.symm ha,Ne.symm hb])]



theorem insert_max_reach {n k : Nat} (H : HighExact n k) {L U V : List Nat}
    (v : Valid n [] L) (hm : n∈L) (hlen : L.length≤k) (he : L.erase n=U++V) :
    Reach n [] L (U++[n]++V) := by
  have h := front_max H v hm hlen
  rw [he] at h
  have hl : (n::(U++V)).length≤k := by
    have hl := List.length_erase_of_mem hm
    rw [he] at hl
    have hp := List.length_pos_of_mem hm
    simp at hl ⊢
    omega
  have hh := slide_right H U [] V (by simpa using h.valid_right) (by simpa using hl)
  exact h.trans (by simpa using hh)

theorem swap_pair_perm (P S : List Nat) (a b : Nat) :
    (put P [a,b] S).Perm (put P [b,a] S) := by
  exact ((List.Perm.swap b a []).append_left P).append_right S

theorem small_blocked_left {n k a b : Nat} {P S : List Nat}
    (hn : 3*k-1≤n) (hk : 2≤k) (H : HighExact n k)
    (hc : a+b<n) (hlen : (put P [a,b] S).length≤k)
    (hm : n∈put P [a,b] S) (hblock : a+b∈P)
    (v : Valid n [] (put P [a,b] S)) :
    Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  have ha := (v.2 a (by simp [put])).1
  have hb := (v.2 b (by simp [put])).1
  have ha' : a≠n := by omega
  have hb' : b≠n := by omega
  have he := erase_pair v ha' hb'
  have hc' : a+b≠n := by omega
  have hcP := (List.mem_erase_of_ne hc').mpr hblock
  obtain ⟨U,V,hP⟩ := List.append_of_mem hcP
  let W := S.erase n
  have he' : (put P [a,b] S).erase n=U++((a+b)::V++[a,b]++W) := by
    rw [he,hP]
    simp [put,W,List.append_assoc]
  have h₁ := insert_max_reach H v hm hlen he'
  have h₁' : Reach n [] (put P [a,b] S) (U++[n,a+b]++V++[a,b]++W) := by
    simpa [List.append_assoc] using h₁
  have hl' : (U++[n,a+b]++V++[a,b]++W).length≤k := by
    have hlen' := List.length_erase_of_mem hm
    rw [he'] at hlen'
    have hp := List.length_pos_of_mem hm
    simp at hlen' ⊢
    omega
  have h₂ := catalyst_left hn hk hc h₁'.valid_right hl'
  have hp := swap_pair_perm P S a b
  have vM := valid_perm hp v
  have hmM := hp.mem_iff.mp hm
  have hlM : (put P [b,a] S).length≤k := by rw [←hp.length_eq]; exact hlen
  have heM := erase_pair vM hb' ha'
  have heM' : (put P [b,a] S).erase n=U++((a+b)::V++[b,a]++W) := by
    rw [heM,hP]
    simp [put,W,List.append_assoc]
  have h₃ := insert_max_reach H vM hmM hlM heM'
  exact h₁'.trans (h₂.trans (by simpa [List.append_assoc] using h₃.symm))

theorem max_sum_left {n k a b : Nat} {P S : List Nat}
    (hn : 3*k-1≤n) (hk : 2≤k) (hc : a+b=n)
    (hlen : (put P [a,b] S).length≤k) (hblock : a+b∈P)
    (v : Valid n [] (put P [a,b] S)) :
    Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  obtain ⟨U,V,hP⟩ := List.append_of_mem hblock
  subst P
  have vv : Valid n [] (U++[a+b]++V++[a,b]++S) := by
    simpa [put,List.append_assoc] using v
  have hl : (U++V++[a,b]++S).length≤k-1 := by
    simp [put] at hlen ⊢
    omega
  have hfree : ¬Blocked (a+b) (U++V++[a,b]++S) := by
    intro h
    have hh := blocked_count h
    omega
  have h := split_buffer_left (by omega : a+b≤n) vv hfree
  simpa [put,List.append_assoc] using h

theorem blocked_left {n k a b : Nat} {P S : List Nat}
    (hn : 3*k-1≤n) (hk : 2≤k) (H : HighExact n k)
    (hc : a+b≤n) (hlen : (put P [a,b] S).length≤k)
    (hm : n∈put P [a,b] S) (hblock : a+b∈P)
    (v : Valid n [] (put P [a,b] S)) : Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  by_cases h : a+b=n
  · exact max_sum_left hn hk h hlen hblock v
  · exact small_blocked_left hn hk H (by omega) hlen hm hblock v

theorem adjacent_swap {n k a b : Nat} {P S : List Nat}
    (hn : 3*k-1≤n) (hk : 2≤k) (H : HighExact n k)
    (hlen : (put P [a,b] S).length≤k) (hm : n∈put P [a,b] S)
    (v : Valid n [] (put P [a,b] S)) : Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  by_cases hh : n<a+b
  · exact H P S a b v hm hlen hh
  have hc : a+b≤n := by omega
  by_cases ho : a+b∈P++S
  · rcases List.mem_append.mp ho with hp|hs
    · exact blocked_left hn hk H hc hlen hm hp v
    · have vv := valid_perm (List.reverse_perm (put P [a,b] S)).symm v
      have vr : Valid n [] (put S.reverse [b,a] P.reverse) := by
        simpa [put,List.reverse_append,List.append_assoc] using vv
      have hl : (put S.reverse [b,a] P.reverse).length≤k := by
        simp [put] at hlen ⊢; omega
      have hm' : n∈put S.reverse [b,a] P.reverse := by
        simp [put,List.mem_append] at hm ⊢; grind
      have h := blocked_left hn hk H (a:=b) (b:=a) (by omega) hl hm'
        (by simpa [Nat.add_comm] using hs) vr
      simpa [put,List.reverse_append,List.append_assoc] using h.reverse
  · exact open_in_context hc ho v

theorem perm_in_context {n k : Nat} {L M : List Nat} (hn : 3*k-1≤n)
    (hk : 2≤k) (H : HighExact n k) (h : L.Perm M) :
    ∀ P S, Valid n [] (put P L S) → n∈put P L S →
      (put P L S).length≤k → Reach n [] (put P L S) (put P M S) := by
  induction h with
  | nil => intro P S v _ _; exact .refl _ v
  | @cons x l₁ l₂ h ih =>
    intro P S v hm hl
    have vv : Valid n [] (put (P++[x]) l₁ S) := by simpa [put,List.append_assoc] using v
    have hh := ih (P++[x]) S vv (by simpa [put,List.append_assoc] using hm) (by simpa [put,List.append_assoc] using hl)
    simpa [put,List.append_assoc] using hh
  | swap x y l =>
    intro P S v hm hl
    have vv : Valid n [] (put P [y,x] (l++S)) := by simpa [put,List.append_assoc] using v
    have hh := adjacent_swap hn hk H (P:=P) (S:=l++S) (a:=y) (b:=x)
      (by simpa [put,List.append_assoc] using hl) (by simpa [put,List.append_assoc] using hm) vv
    simpa [put,List.append_assoc] using hh
  | trans h g ih₁ ih₂ =>
    intro P S v hm hl
    have h₁ := ih₁ P S v hm hl
    have hp := (h.append_left P).append_right S
    exact h₁.trans (ih₂ P S h₁.valid_right (hp.mem_iff.mp hm) (by unfold put at hl ⊢; rw [←hp.length_eq]; exact hl))

theorem density_of_max_and_local {n k : Nat} {L M : List Nat}
    (hn : 3*k-1≤n) (hk : 2≤k) (Hmax : MaxLocal n (k-2))
    (Hlocal : HighLocal (n-1) (k-3)) (v : Valid n [] L) (hm : n∈L)
    (hlen : L.length≤k) (hp : L.Perm M) : Reach n [] L M := by
  have H := highExact_of_max_and_local Hmax Hlocal
  simpa [put] using perm_in_context hn hk H hp [] [] (by simpa [put] using v) (by simpa [put] using hm) (by simpa [put] using hlen)

#print axioms highExact_of_max_and_local
#print axioms catalyst_left
#print axioms front_max
#print axioms insert_max_reach
#print axioms adjacent_swap
#print axioms perm_in_context
#print axioms density_of_max_and_local

end Muniz104Density
