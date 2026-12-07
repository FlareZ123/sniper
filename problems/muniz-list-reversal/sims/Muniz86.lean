import Std

/-! Literal fixed-cap list reversal. No assumption on intermediate length or exact maximum. -/
namespace Muniz86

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

theorem Reach.valid_left (h : Reach n F L M) : Valid n F L := by induction h <;> assumption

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

-- A swap based on merging the pair itself.
theorem swap_merge {n : Nat} {F : List Nat} {a b : Nat}
    (h : Valid n F [a,b]) (v : Valid n F [a+b]) : Reach n F [a,b] [b,a] := by
  have h' := valid_perm (List.Perm.swap b a []) h
  exact (Move.merge [] [] a b h v).reach.trans (by
    simpa [put,Nat.add_comm] using (Move.split (n:=n) (F:=F) [] [] b a (by simpa [put,Nat.add_comm] using v) h').reach)

-- Six actual moves; importantly, both temporary sums must fit the cap.
theorem swap_six {n : Nat} {F : List Nat} {p x y : Nat}
    (v : Valid n F [p,x+y])
    (v₁ : Valid n F [p,x,y])
    (v₂ : Valid n F [p+x,y])
    (v₃ : Valid n F [x,p+y]) : Reach n F [p,x+y] [x+y,p] := by
  have v₄ := valid_perm (List.Perm.swap x p [y]) v₁
  have v₅ := valid_perm ((List.Perm.swap y p []).cons x) v₄
  have v₆ := valid_perm (List.Perm.swap (x+y) p []) v
  have e₁ : Move n F [p,x+y] [p,x,y] := Move.split [p] [] x y v v₁
  have e₂ : Move n F [p,x,y] [p+x,y] := Move.merge [] [y] p x v₁ v₂
  have e₃ : Move n F [p+x,y] [x,p,y] := by
    simpa [put,Nat.add_comm] using Move.split (n:=n) (F:=F) [] [y] x p (by simpa [put,Nat.add_comm] using v₂) v₄
  have e₄ : Move n F [x,p,y] [x,p+y] := Move.merge [x] [] p y v₄ v₃
  have e₅ : Move n F [x,p+y] [x,y,p] := by
    simpa [put,Nat.add_comm] using Move.split (n:=n) (F:=F) [x] [] y p (by simpa [put,Nat.add_comm] using v₃) v₅
  have e₆ : Move n F [x,y,p] [x+y,p] := Move.merge [] [p] x y v₅ v₆
  exact .step (.step (.step (.step (.step e₁.reach e₂) e₃) e₄) e₅) e₆

-- The exact source statement at a fixed cap (cap attained only initially).
def Reversible (n : Nat) (L : List Nat) := Reach n [] L L.reverse

def ExactMax (n : Nat) (L : List Nat) := Valid n [] L ∧ n ∈ L

def AppendixAClaim :=
  ∀ n L, ExactMax n L → ((L.length = 3 ∧ 7 < n) ∨ (L.length = 4 ∧ 8 < n)) → Reversible n L

-- At most two forbidden small split parameters for each exterior blocker.
def blockerBad (p b f : Nat) : List Nat :=
  [min f (b-f), min (f-p) (b-(f-p))]
def badSplit (p b : Nat) (F : List Nat) : List Nat :=
  [min p (b-p), (b-p)/2] ++ F.flatMap (blockerBad p b)

theorem blockerBad_len (p b : Nat) (F : List Nat) :
    (F.flatMap (blockerBad p b)).length = 2*F.length := by
  induction F with
  | nil => simp
  | cons f F ih => simp [blockerBad, List.flatMap_cons, ih]; omega

theorem badSplit_len (p b : Nat) (F : List Nat) :
    (badSplit p b F).length = 2+2*F.length := by
  unfold badSplit
  rw [List.length_append, blockerBad_len]
  rfl

theorem split_avoid (p b x : Nat) (F : List Nat)
    (hx : 0 < x) (hxy : x < b-x) (hp : 0<p) (hbad : x ∉ badSplit p b F) :
    x ≠ p ∧ b-x ≠ p ∧ p+x ≠ b-x ∧
    x ∉ F ∧ b-x ∉ F ∧ p+x ∉ F ∧ p+(b-x) ∉ F := by
  have hmin : x = min p (b-p) → False := by
    intro h; exact hbad (by simp [badSplit,h])
  have hmid : x = (b-p)/2 → False := by
    intro h; exact hbad (by simp [badSplit,h])
  have hb (f : Nat) (hf : f ∈ F) : x ≠ min f (b-f) ∧ x ≠ min (f-p) (b-(f-p)) := by
    constructor <;> intro h <;> apply hbad <;> apply List.mem_append.mpr <;> right <;>
      exact List.mem_flatMap.mpr ⟨f,hf,by simp [blockerBad,h]⟩
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
  · intro h; apply hmin; omega
  · intro h; apply hmin; omega
  · intro h; apply hmid; omega
  · intro h; have h' := (hb x h).1; apply h'; omega
  · intro h; have h' := (hb (b-x) h).1; apply h'; omega
  · intro h; have h' := (hb (p+x) h).2; apply h'; omega
  · intro h; have h' := (hb (p+(b-x)) h).2; apply h'; omega

theorem small_swap {n p b : Nat} {F : List Nat}
    (hn : 120 ≤ n) (hp : 0<p) (hb : b≤n) (hlarge : n<2*b)
    (hsmall : 2*p+24≤n) (hf : F.length≤4) (v : Valid n F [p,b]) :
    Reach n F [p,b] [b,p] := by
  let lo := max 1 (p+b-n)
  have hcount : 2*(lo+11) < b := by dsimp [lo]; omega
  have hex : ∃ x ∈ List.range' lo 12, x ∉ badSplit p b F := by
    apply Classical.byContradiction
    intro h
    have hs : List.range' lo 12 ⊆ badSplit p b F := by
      intro x hx
      apply Classical.byContradiction
      intro hn
      exact h ⟨x,hx,hn⟩
    have hl := List.Nodup.length_le_of_subset (List.nodup_range' (s:=lo) (n:=12)) hs
    rw [List.length_range',badSplit_len] at hl
    omega
  obtain ⟨x,hx,hbad⟩ := hex
  obtain ⟨i,hi,he⟩ := List.mem_range'.mp hx
  have hlo : lo≤x := by omega
  have hhi : x≤lo+11 := by omega
  have hxpos : 0<x := by dsimp [lo] at hlo; omega
  have hxy : x < b-x := by omega
  have hsum : x+(b-x)=b := by omega
  have hcap : p+(b-x)≤n := by dsimp [lo] at hlo; omega
  obtain ⟨hxp,hyp,hs,hxf,hyf,hpxf,hpyf⟩ := split_avoid p b x F hxpos hxy hp hbad
  have v₁ : Valid n F [p,x,b-x] := by
    have vp := v.2 p (by simp)
    simp [Valid,List.nodup_cons] at *
    exact ⟨⟨⟨by omega,by omega⟩,by omega⟩,vp,⟨hxpos,by omega,hxf⟩,by omega,by omega,hyf⟩
  have v₂ : Valid n F [p+x,b-x] := by
    simp [Valid,List.nodup_cons]
    exact ⟨hs,⟨by omega,by omega,hpxf⟩,⟨by omega,by omega,hyf⟩⟩
  have v₃ : Valid n F [x,p+(b-x)] := by
    simp [Valid,List.nodup_cons]
    exact ⟨by omega,⟨hxpos,by omega,hxf⟩,⟨by omega,hcap,hpyf⟩⟩
  simpa only [hsum] using (swap_six (n:=n) (F:=F) (p:=p) (x:=x) (y:=b-x) (by simpa only [hsum] using v) v₁ v₂ v₃)

-- Commuting b across a three-piece refinement of a. Context lists are frozen.
theorem triple_swap {n x y z b : Nat} {F : List Nat}
    (hn : 120≤n) (hb : b≤n) (hlarge : n<2*b) (hf : F.length≤2)
    (hx : 2*x+24≤n) (hy : 2*y+24≤n) (hz : 2*z+24≤n)
    (v : Valid n F [x+(y+z),b]) (v₁ : Valid n F [x,y+z,b])
    (v₂ : Valid n F [x,y,z,b]) : Reach n F [x+(y+z),b] [b,x+(y+z)] := by
  have e₁ : Move n F [x+(y+z),b] [x,y+z,b] := Move.split [] [b] x (y+z) v v₁
  have e₂ : Move n F [x,y+z,b] [x,y,z,b] := Move.split [x] [b] y z v₁ v₂
  have vc := (valid_ctx [x,y] [z,b] [] F n).mp v₂
  have h₃ : Reach n F [x,y,z,b] [x,y,b,z] :=
    (small_swap hn (vc.2.2 z (by simp)).1 hb hlarge hz (by simp; omega) vc.2).embed [x,y] [] vc.1
  have vd := (valid_ctx [x] [y,b] [z] F n).mp h₃.valid_right
  have h₄ : Reach n F [x,y,b,z] [x,b,y,z] :=
    (small_swap hn (vd.2.2 y (by simp)).1 hb hlarge hy (by simp; omega) vd.2).embed [x] [z] vd.1
  have ve := (valid_ctx [] [x,b] [y,z] F n).mp h₄.valid_right
  have h₅ : Reach n F [x,b,y,z] [b,x,y,z] :=
    (small_swap hn (ve.2.2 x (by simp)).1 hb hlarge hx (by simp; omega) ve.2).embed [] [y,z] ve.1
  have v₃ : Valid n F [b,x,y+z] := valid_perm (List.perm_middle (a:=b) (l₁:=[x,y+z]) (l₂:=[])) v₁
  have v₄ : Valid n F [b,x+(y+z)] := valid_perm (List.Perm.swap b (x+(y+z)) []) v
  have e₆ : Move n F [b,x,y,z] [b,x,y+z] := Move.merge [b,x] [] y z h₅.valid_right v₃
  have e₇ : Move n F [b,x,y+z] [b,x+(y+z)] := Move.merge [b] [] x (y+z) v₃ v₄
  exact (((e₁.reach.step e₂).trans h₃).trans h₄).trans ((h₅.step e₆).step e₇)

-- If three candidate footprints are disjoint, two exterior blockers cannot hit all.
def Avoids (T F : List Nat) : Prop := ∀ x ∈ T, x ∉ F

theorem one_of_three {T U V F : List Nat} (h : F.length≤2)
    (hTU : Avoids T U) (hTV : Avoids T V) (hUV : Avoids U V) :
    Avoids T F ∨ Avoids U F ∨ Avoids V F := by
  classical
  by_cases ht : Avoids T F
  · exact .inl ht
  by_cases hu : Avoids U F
  · exact .inr (.inl hu)
  by_cases hv : Avoids V F
  · exact .inr (.inr hv)
  exfalso
  unfold Avoids at ht hu hv
  simp only [Classical.not_forall, Classical.not_not] at ht hu hv
  obtain ⟨t,htT,htF⟩ := ht
  obtain ⟨u,huU,huF⟩ := hu
  obtain ⟨v,hvV,hvF⟩ := hv
  have htu : t≠u := by intro e; exact hTU t htT (e.symm ▸ huU)
  have htv : t≠v := by intro e; exact hTV t htT (e.symm ▸ hvV)
  have huv : u≠v := by intro e; exact hUV u huU (e.symm ▸ hvV)
  have hn : [t,u,v].Nodup := by simp [List.nodup_cons,htu,htv,huv]
  have hs : [t,u,v] ⊆ F := by
    intro x hx
    simp at hx
    rcases hx with rfl | rfl | rfl <;> assumption
  have hlen := hn.length_le_of_subset hs
  simp at hlen
  omega

-- A footprint consists of the three pieces and the sum of the last two.
def footprint (x y z : Nat) : List Nat := [x,y,z,y+z]

-- Numerical hypotheses are the only facts needed to use a footprint.
theorem use_footprint {n a b x y z : Nat} {F : List Nat}
    (hn : 120≤n) (hb : b≤n) (hlarge : n<2*b) (hf : F.length≤2)
    (ha : x+(y+z)=a) (hx : 0<x) (hy : 0<y) (hz : 0<z)
    (hxy : x≠y) (hxz : x≠z) (hyz : y≠z) (hxt : x≠y+z)
    (hxb : x<b) (hyb : y<b) (hzb : z<b) (htb : y+z<b)
    (hsx : 2*x+24≤n) (hsy : 2*y+24≤n) (hsz : 2*z+24≤n)
    (v : Valid n F [a,b]) (hF : Avoids (footprint x y z) F) : Reach n F [a,b] [b,a] := by
  have hxf := hF x (by simp [footprint]); have hyf := hF y (by simp [footprint])
  have hzf := hF z (by simp [footprint]); have htf := hF (y+z) (by simp [footprint])
  have vb := v.2 b (by simp)
  have v₁ : Valid n F [x,y+z,b] := by
    simp [Valid,List.nodup_cons]
    exact ⟨⟨⟨hxt,by omega⟩,by omega⟩,⟨hx,by omega,hxf⟩,⟨by omega,by omega,htf⟩,vb⟩
  have v₂ : Valid n F [x,y,z,b] := by
    simp [Valid,List.nodup_cons]
    exact ⟨⟨⟨hxy,hxz,by omega⟩,⟨hyz,by omega⟩,by omega⟩,
      ⟨hx,by omega,hxf⟩,⟨hy,by omega,hyf⟩,⟨hz,by omega,hzf⟩,vb⟩
  simpa only [ha] using triple_swap hn hb hlarge hf hsx hsy hsz (by simpa only [ha] using v) v₁ v₂

-- A single residue-parametric form of the three disjoint footprints.
theorem high_swap_sorted {n a b : Nat} {F : List Nat}
    (hn : 120≤n) (hab : a<b) (hs : n<a+b) (hf : F.length≤2)
    (v : Valid n F [a,b]) : Reach n F [a,b] [b,a] := by
  have va := v.2 a (by simp)
  have vb := v.2 b (by simp)
  have hlarge : n<2*b := by omega
  by_cases hsmall : 2*a+24≤n
  · exact small_swap hn va.1 vb.2.1 hlarge hsmall (by omega) v
  let m := a/3
  let r := a%3
  have hm : 16≤m := by dsimp [m]; omega
  have hr : r<3 := by dsimp [r]; omega
  have he : a=3*m+r := by dsimp [m,r]; omega
  let T := footprint (m-5) (m+r-1) (m+6)
  let U := footprint (m-4) (m+r) (m+4)
  let V := footprint (m-3) (m+r-2) (m+5)
  have hTU : Avoids T U := by
    simp only [T,U,footprint,Avoids,List.mem_cons,List.not_mem_nil,or_false]
    intro q hq hq'
    rcases hq with h|h|h|h <;> rcases hq' with h'|h'|h'|h' <;> omega
  have hTV : Avoids T V := by
    simp only [T,V,footprint,Avoids,List.mem_cons,List.not_mem_nil,or_false]
    intro q hq hq'
    rcases hq with h|h|h|h <;> rcases hq' with h'|h'|h'|h' <;> omega
  have hUV : Avoids U V := by
    simp only [U,V,footprint,Avoids,List.mem_cons,List.not_mem_nil,or_false]
    intro q hq hq'
    rcases hq with h|h|h|h <;> rcases hq' with h'|h'|h'|h' <;> omega
  rcases one_of_three hf hTU hTV hUV with hT|hU|hV
  · apply use_footprint (x:=m-5) (y:=m+r-1) (z:=m+6) hn vb.2.1 hlarge hf
      (v:=v) (hF:=hT) <;> omega
  · apply use_footprint (x:=m-4) (y:=m+r) (z:=m+4) hn vb.2.1 hlarge hf
      (v:=v) (hF:=hU) <;> omega
  · apply use_footprint (x:=m-3) (y:=m+r-2) (z:=m+5) hn vb.2.1 hlarge hf
      (v:=v) (hF:=hV) <;> omega

theorem high_swap {n a b : Nat} {F : List Nat}
    (hn : 120≤n) (hs : n<a+b) (hf : F.length≤2)
    (v : Valid n F [a,b]) : Reach n F [a,b] [b,a] := by
  by_cases h : a<b
  · exact high_swap_sorted hn h hs hf v
  · have hne : a≠b := by simpa [Valid,List.nodup_cons] using v.1
    have vv := valid_perm (List.Perm.swap b a []) v
    exact (high_swap_sorted hn (by omega) (by omega) hf vv).symm

-- Reversing the entire spatial order preserves every literal move.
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

-- A buffer lying strictly to the left of the target pair can be modified,
-- the now-open pair merged/split, then the buffer modification undone.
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

-- A reusable finite pigeonhole lemma, without any native computation axiom.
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

theorem split_open {n c : Nat} {F : List Nat} (hc : 9≤c) (hf : F.length≤3)
    (v : Valid n F [c]) : ∃ x y, x+y=c ∧ Valid n F [x,y] ∧ c∉[x,y] := by
  let bad := F.map (fun f => min f (c-f))
  have hlen : bad.length<4 := by simp [bad]; omega
  obtain ⟨x,hx,hbad⟩ := choose_outside 1 4 bad hlen
  obtain ⟨i,hi,he⟩ := List.mem_range'.mp hx
  have hxpos : 0<x := by omega
  have hxy : x<c-x := by omega
  have hxf : x∉F := by
    intro h; apply hbad
    exact List.mem_map.mpr ⟨x,h,by omega⟩
  have hyf : c-x∉F := by
    intro h; apply hbad
    exact List.mem_map.mpr ⟨c-x,h,by omega⟩
  have hcn := (v.2 c (by simp)).2.1
  refine ⟨x,c-x,by omega,?_,?_⟩
  · simp [Valid,List.nodup_cons]
    exact ⟨by omega,⟨hxpos,by omega,hxf⟩,by omega,by omega,hyf⟩
  · simp; omega

-- Freeing a large obstructing sum by splitting its unique occurrence.
theorem split_buffer_left {n a b : Nat} {U V W : List Nat}
    (hc : a+b≤n) (hbig : 9≤a+b)
    (v : Valid n [] (U++[a+b]++V++[a,b]++W))
    (hlen : (U++[a+b]++V++[a,b]++W).length≤4) :
    Reach n [] (U++[a+b]++V++[a,b]++W) (U++[a+b]++V++[b,a]++W) := by
  let F := U++V++[a,b]++W
  have vc := (valid_ctx U [a+b] (V++[a,b]++W) [] n).mp (by simpa [put,List.append_assoc] using v)
  have vl : Valid n F [a+b] := by simpa [F,List.append_assoc] using vc.2
  have hf : F.length≤3 := by simp [F] at *; omega
  obtain ⟨x,y,hxy,vxy,hnot⟩ := split_open hbig hf vl
  have hsplit : Reach n F [a+b] [x,y] := by
    rw [← hxy] at vl ⊢
    exact (Move.split [] [] x y vl vxy).reach
  have hnotF := (vl.2 (a+b) (by simp)).2.2
  have ho : a+b ∉ U++[x,y]++V++W++[] := by
    simp [F,List.mem_append] at hnotF
    simp [List.mem_append] at hnot ⊢
    grind
  exact swap_buffer_left (B:=[a+b]) (B':=[x,y]) (F:=[]) hc ho v (by simpa [F] using hsplit)

-- For a small sum c adjacent to the maximum n, transfer a small part of n
-- into c. All four internal collisions and three per blocker are explicit.
def badTransfer (n c : Nat) (F : List Nat) : List Nat :=
  [c,n-c,n/2,(n-c)/2] ++ F.flatMap (fun f => [f,n-f,f-c])

theorem badTransfer_len (n c : Nat) (F : List Nat) :
    (badTransfer n c F).length=4+3*F.length := by
  have h : (F.flatMap (fun f => [f,n-f,f-c])).length=3*F.length := by
    induction F with
    | nil => simp
    | cons x F ih => simp [List.flatMap_cons,ih]; omega
  unfold badTransfer
  rw [List.length_append,h]
  rfl

theorem transfer_open {n c : Nat} {F : List Nat}
    (hn : 24≤n) (hc : c≤8) (hf : F.length≤2)
    (v : Valid n F [c,n]) : ∃ d, Reach n F [c,n] [c+d,n-d] ∧ c∉[c+d,n-d] := by
  have hlen : (badTransfer n c F).length<16 := by rw [badTransfer_len]; omega
  obtain ⟨d,hd,hbad⟩ := choose_outside 1 16 (badTransfer n c F) hlen
  obtain ⟨i,hi,he⟩ := List.mem_range'.mp hd
  have hpos : 0<d := by omega
  have hcap : c+d≤n := by omega
  have hneq₁ : d≠c := by intro h; exact hbad (by simp [badTransfer,h])
  have hneq₂ : n-d≠c := by
    intro h; have h' : d=n-c := by omega
    exact hbad (by simp [badTransfer,h'])
  have hneq₃ : d≠n-d := by
    intro h; have h' : d=n/2 := by omega
    exact hbad (by simp [badTransfer,h'])
  have hneq₄ : c+d≠n-d := by
    intro h; have h' : d=(n-c)/2 := by omega
    exact hbad (by simp [badTransfer,h'])
  have hblock (f : Nat) (h : f∈F) : d≠f ∧ d≠n-f ∧ d≠f-c := by
    constructor
    · intro he; exact hbad (List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨f,h,by simp [he]⟩)))
    · constructor <;> intro he <;> exact hbad (List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨f,h,by simp [he]⟩)))
  have hdf : d∉F := by intro h; exact (hblock d h).1 rfl
  have hndf : n-d∉F := by intro h; have hh := (hblock (n-d) h).2.1; apply hh; omega
  have hcdf : c+d∉F := by intro h; have hh := (hblock (c+d) h).2.2; apply hh; omega
  have v₁ : Valid n F [c,d,n-d] := by
    have vc := v.2 c (by simp)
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

-- All-order high local swap property; can also be supplied by a finite certificate.
def HighLocal (n : Nat) : Prop := ∀ (F : List Nat) (a b : Nat), F.length≤2 → n<a+b →
  Valid n F [a,b] → Reach n F [a,b] [b,a]

theorem high_local_large (hn : 120≤n) : HighLocal n := by
  intro F a b hf hs v
  exact high_swap hn hs hf v

theorem high_in_context {n a b : Nat} {P S : List Nat}
    (H : HighLocal n) (hs : n<a+b) (hlen : (put P [a,b] S).length≤4)
    (v : Valid n [] (put P [a,b] S)) : Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  have vc := (valid_ctx P [a,b] S [] n).mp v
  exact (H (P++S++[]) a b (by simp [put] at *; omega) hs vc.2).embed P S vc.1

theorem open_in_context {n a b : Nat} {P S : List Nat}
    (hc : a+b≤n) (ho : a+b∉P++S)
    (v : Valid n [] (put P [a,b] S)) : Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  have vc := (valid_ctx P [a,b] S [] n).mp v
  have ha := (vc.2.2 a (by simp)).1
  have vs : Valid n (P++S++[]) [a+b] := by simp [Valid]; exact ⟨by omega,hc,by simpa using ho⟩
  exact (swap_merge vc.2 vs).embed P S vc.1

-- The maximum is next to the obstructing sum, with both before the target pair.
theorem catalyst_left {n a b : Nat} (hn : 24≤n) (hc : a+b≤8)
    (v : Valid n [] [a+b,n,a,b]) : Reach n [] [a+b,n,a,b] [a+b,n,b,a] := by
  have vc := (valid_ctx [] [a+b,n] [a,b] [] n).mp v
  obtain ⟨d,h,hno⟩ := transfer_open hn hc (by simp : [a,b].length≤2) vc.2
  exact swap_buffer_left (U:=[]) (V:=[]) (W:=[]) (B:=[a+b,n])
    (B':=[a+b+d,n-d]) (F:=[]) (by omega) hno v h

theorem catalyst_left' {n a b : Nat} (hn : 24≤n) (hc : a+b≤8)
    (v : Valid n [] [n,a+b,a,b]) : Reach n [] [n,a+b,a,b] [n,a+b,b,a] := by
  have vc := (valid_ctx [] [n,a+b] [a,b] [] n).mp v
  have vv := valid_perm (List.Perm.swap (a+b) n []) vc.2
  obtain ⟨d,h,hno⟩ := transfer_open hn hc (by simp : [a,b].length≤2) vv
  exact swap_buffer_left (U:=[]) (V:=[]) (W:=[]) (B:=[n,a+b])
    (B':=[n-d,a+b+d]) (F:=[]) (by omega) (by simpa [or_comm] using hno) v h.reverse

-- The only separated case, modulo spatial reversal. Move n across both a,b,
-- use the buffer, and move n back, with every context of length at most four.
theorem catalyst_separated {n a b : Nat} (hn : 24≤n) (H : HighLocal n) (hc : a+b≤8)
    (v : Valid n [] [a+b,a,b,n]) : Reach n [] [a+b,a,b,n] [a+b,b,a,n] := by
  have ha := (v.2 a (by simp)).1
  have hb := (v.2 b (by simp)).1
  have h₁ : Reach n [] [a+b,a,b,n] [a+b,a,n,b] :=
    high_in_context (P:=[a+b,a]) (S:=[]) H (by omega) (by simp [put]) v
  have h₂ : Reach n [] [a+b,a,n,b] [a+b,n,a,b] :=
    high_in_context (P:=[a+b]) (S:=[b]) H (by omega) (by simp [put]) h₁.valid_right
  have h₃ := catalyst_left hn hc h₂.valid_right
  have h₄ : Reach n [] [a+b,n,b,a] [a+b,b,n,a] :=
    high_in_context (P:=[a+b]) (S:=[a]) H (by omega) (by simp [put]) h₃.valid_right
  have h₅ : Reach n [] [a+b,b,n,a] [a+b,b,a,n] :=
    high_in_context (P:=[a+b,b]) (S:=[]) H (by omega) (by simp [put]) h₄.valid_right
  exact h₁.trans (h₂.trans (h₃.trans (h₄.trans h₅)))

-- Classify the at-most-two exterior entries, and all their positions.
theorem small_blocked {n a b : Nat} {P S : List Nat} (hn : 24≤n) (H : HighLocal n)
    (hc : a+b≤8) (hlen : (put P [a,b] S).length≤4)
    (hm : n∈put P [a,b] S) (hblock : a+b∈P++S)
    (v : Valid n [] (put P [a,b] S)) : Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  have ha := (v.2 a (by simp [put])).1
  have hb := (v.2 b (by simp [put])).1
  have hnout : n∈P++S := by
    simp [put,List.mem_append] at hm ⊢
    grind
  have hne : a+b≠n := by omega
  have hext : P.length+S.length≤2 := by simp [put] at hlen; omega
  -- Exactly two external entries c,n, so at most six layouts.
  cases P with
  | nil =>
    cases S with
    | nil => simp at hblock
    | cons s S =>
      cases S with
      | nil => simp at hblock hnout; omega
      | cons t S =>
        have htail : S=[] := by apply List.length_eq_zero_iff.mp; simp only [List.length_nil,List.length_cons,Nat.zero_add] at hext; omega
        subst S
        simp at hblock hnout
        rcases hblock with h|h <;> rcases hnout with h'|h'
        · omega
        · subst s; subst t
          have vr : Valid n [] [n,b+a,b,a] := by
            simpa [put,Nat.add_comm] using valid_perm (List.reverse_perm (put [] [a,b] [a+b,n])).symm v
          simpa [put,Nat.add_comm] using (catalyst_left' hn (a:=b) (b:=a) (by omega) vr).reverse
        · subst s; subst t
          have vr : Valid n [] [b+a,n,b,a] := by
            simpa [put,Nat.add_comm] using valid_perm (List.reverse_perm (put [] [a,b] [n,a+b])).symm v
          simpa [put,Nat.add_comm] using (catalyst_left hn (a:=b) (b:=a) (by omega) vr).reverse
        · omega
  | cons p P =>
    cases P with
    | nil =>
      cases S with
      | nil => simp at hblock hnout; omega
      | cons s S =>
        have htail : S=[] := by apply List.length_eq_zero_iff.mp; simp only [List.length_nil,List.length_cons,Nat.zero_add] at hext; omega
        subst S
        simp at hblock hnout
        rcases hblock with h|h <;> rcases hnout with h'|h'
        · omega
        · subst p; subst s; exact catalyst_separated hn H hc v
        · subst p; subst s
          have vr : Valid n [] [b+a,b,a,n] := by
            simpa [put,Nat.add_comm] using valid_perm (List.reverse_perm (put [n] [a,b] [a+b])).symm v
          simpa [put,Nat.add_comm] using (catalyst_separated hn H (a:=b) (b:=a) (by omega) vr).reverse
        · omega
    | cons q P =>
      have ht : P.length=0 ∧ S.length=0 := by simp only [List.length_cons] at hext; omega
      have hp : P=[] := List.length_eq_zero_iff.mp ht.1
      have hs : S=[] := List.length_eq_zero_iff.mp ht.2
      subst P; subst S
      simp at hblock hnout
      rcases hblock with h|h <;> rcases hnout with h'|h'
      · omega
      · subst p; subst q; exact catalyst_left hn hc v
      · subst p; subst q; exact catalyst_left' hn hc v
      · omega

theorem adjacent_swap {n a b : Nat} {P S : List Nat} (hn : 24≤n) (H : HighLocal n)
    (hlen : (put P [a,b] S).length≤4) (hm : n∈put P [a,b] S)
    (v : Valid n [] (put P [a,b] S)) : Reach n [] (put P [a,b] S) (put P [b,a] S) := by
  by_cases hh : n<a+b
  · exact high_in_context H hh hlen v
  have hc : a+b≤n := by omega
  by_cases ho : a+b∈P++S
  · by_cases hbig : 9≤a+b
    · rcases List.mem_append.mp ho with hp|hs
      · obtain ⟨U,V,he⟩ := List.append_of_mem hp
        subst P
        have vv : Valid n [] (U++[a+b]++V++[a,b]++S) := by simpa [put,List.append_assoc] using v
        have hl : (U++[a+b]++V++[a,b]++S).length≤4 := by simpa [put,List.append_assoc] using hlen
        simpa [put,List.append_assoc] using split_buffer_left hc hbig vv hl
      · obtain ⟨U,V,he⟩ := List.append_of_mem hs
        subst S
        have vv := valid_perm (List.reverse_perm (put P [a,b] (U++(a+b)::V))).symm v
        have vr : Valid n [] (V.reverse++[b+a]++U.reverse++[b,a]++P.reverse) := by
          simpa [put,List.reverse_append,List.append_assoc,Nat.add_comm] using vv
        have hl : (V.reverse++[b+a]++U.reverse++[b,a]++P.reverse).length≤4 := by
          simp [put] at hlen ⊢; omega
        have h := split_buffer_left (a:=b) (b:=a) (by omega) (by omega) vr hl
        simpa [put,List.reverse_append,List.append_assoc,Nat.add_comm] using h.reverse
    · exact small_blocked hn H (by omega) hlen hm ho v
  · exact open_in_context hc ho v

-- Adjacent transpositions generate arbitrary permutations, with the full
-- exact-maximum context retained even in the inductive cons case.
theorem perm_in_context {n : Nat} {L M : List Nat} (hn : 24≤n) (H : HighLocal n)
    (h : L.Perm M) : ∀ P S, Valid n [] (put P L S) → n∈put P L S →
      (put P L S).length≤4 → Reach n [] (put P L S) (put P M S) := by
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
    have hh := adjacent_swap hn H (P:=P) (S:=l++S) (a:=y) (b:=x)
      (by simpa [put,List.append_assoc] using hl) (by simpa [put,List.append_assoc] using hm) vv
    simpa [put,List.append_assoc] using hh
  | trans h g ih₁ ih₂ =>
    intro P S v hm hl
    have h₁ := ih₁ P S v hm hl
    have hp := (h.append_left P).append_right S
    exact h₁.trans (ih₂ P S h₁.valid_right (hp.mem_iff.mp hm) (by unfold put at hl ⊢; rw [←hp.length_eq]; exact hl))

theorem reversible_of_high_local {n : Nat} {L : List Nat} (hn : 24≤n) (H : HighLocal n)
    (v : ExactMax n L) (hl : L.length≤4) : Reversible n L := by
  unfold Reversible
  simpa [put] using perm_in_context hn H (List.reverse_perm L).symm [] [] (by simpa [put] using v.1) (by simpa [put] using v.2) (by simpa [put] using hl)

-- Fully unconditional all-order tail, without any density theorem from the paper.
theorem reversal_large {n : Nat} {L : List Nat} (hn : 120≤n) (v : ExactMax n L)
    (hl : L.length≤4) : Reversible n L :=
  reversible_of_high_local (by omega) (high_local_large hn) v hl

#print axioms reversal_large
#print axioms reversible_of_high_local
#print axioms adjacent_swap
#print axioms transfer_open
#print axioms small_swap
#print axioms triple_swap
#print axioms high_swap
#print axioms valid_ctx
#print axioms Reach.embed
#print axioms swap_merge
#print axioms swap_six
end Muniz86
