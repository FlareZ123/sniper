import Std

namespace Muniz29

abbrev ListN := List Nat

def Valid (n : Nat) (F L : ListN) : Prop :=
  L.Nodup ∧ ∀ x ∈ L, 0 < x ∧ x ≤ n ∧ x ∉ F

inductive Move : ListN → ListN → Prop where
  | split (P S : ListN) (a b : Nat) :
      Move (P ++ [a+b] ++ S) (P ++ [a,b] ++ S)
  | merge (P S : ListN) (a b : Nat) :
      Move (P ++ [a,b] ++ S) (P ++ [a+b] ++ S)

def Step (n : Nat) (F L M : ListN) : Prop :=
  Valid n F L ∧ Valid n F M ∧ Move L M

inductive Reach (n : Nat) (F : ListN) : ListN → ListN → Prop where
  | refl (L) (h : Valid n F L) : Reach n F L L
  | cons {L M N} : Step n F L M → Reach n F M N → Reach n F L N

theorem Move.symm {L M : ListN} (h : Move L M) : Move M L := by
  cases h with
  | split P S a b => exact .merge P S a b
  | merge P S a b => exact .split P S a b

theorem Step.symm {n F L M} (h : Step n F L M) : Step n F M L :=
  ⟨h.2.1,h.1,h.2.2.symm⟩

theorem Reach.trans {n F L M N} (h : Reach n F L M) (g : Reach n F M N) : Reach n F L N := by
  induction h with
  | refl => exact g
  | cons s _ ih => exact .cons s (ih g)

theorem Reach.symm {n F L M} (h : Reach n F L M) : Reach n F M L := by
  induction h with
  | refl _ hv => exact .refl _ hv
  | cons s _ ih => exact ih.trans (.cons s.symm (.refl _ s.1))

theorem Move.embed {L M : ListN} (h : Move L M) (P S : ListN) :
    Move (P ++ L ++ S) (P ++ M ++ S) := by
  cases h with
  | split Q R a b =>
    simpa only [List.append_assoc] using Move.split (P++Q) (R++S) a b
  | merge Q R a b =>
    simpa only [List.append_assoc] using Move.merge (P++Q) (R++S) a b


theorem Valid.embed {n : Nat} {P S L : ListN} (h : Valid n (P++S) L)
    (hc : Valid n [] (P++S)) : Valid n [] (P++L++S) := by
  rcases h with ⟨hl, hv⟩
  rcases hc with ⟨hc, hcv⟩
  rcases List.nodup_append.mp hc with ⟨hp, hs, hd⟩
  constructor
  · apply List.nodup_append.mpr
    refine ⟨List.nodup_append.mpr ⟨hp, hl, ?_⟩, hs, ?_⟩
    · intro a ha b hb he
      subst b
      exact (hv a hb).2.2 (List.mem_append.mpr (Or.inl ha))
    · intro a ha b hb
      rcases List.mem_append.mp ha with ha | ha
      · exact hd a ha b hb
      · intro he
        subst b
        exact (hv a ha).2.2 (List.mem_append.mpr (Or.inr hb))
  · intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · rcases List.mem_append.mp hx with hx | hx
      · exact hcv x (List.mem_append.mpr (Or.inl hx))
      · exact ⟨(hv x hx).1, (hv x hx).2.1, by simp⟩
    · exact hcv x (List.mem_append.mpr (Or.inr hx))

theorem Reach.embed {n : Nat} {P S L M : ListN}
    (h : Reach n (P++S) L M) (hc : Valid n [] (P++S)) :
    Reach n [] (P++L++S) (P++M++S) := by
  induction h with
  | refl _ hv => exact .refl _ (hv.embed hc)
  | cons st _ ih => exact .cons ⟨st.1.embed hc, st.2.1.embed hc, st.2.2.embed P S⟩ ih

theorem splitStep {n F P S a b} (h₁ : Valid n F (P++[a+b]++S))
    (h₂ : Valid n F (P++[a,b]++S)) :
    Step n F (P++[a+b]++S) (P++[a,b]++S) := ⟨h₁,h₂,.split P S a b⟩

theorem mergeStep {n F P S a b} (h₁ : Valid n F (P++[a,b]++S))
    (h₂ : Valid n F (P++[a+b]++S)) :
    Step n F (P++[a,b]++S) (P++[a+b]++S) := ⟨h₁,h₂,.merge P S a b⟩

theorem swapSix (n : Nat) (F : ListN) (a x y : Nat)
    (h₀ : Valid n F [a,x+y])
    (h₁ : Valid n F [a,x,y])
    (h₂ : Valid n F [a+x,y])
    (h₃ : Valid n F [x,a,y])
    (h₄ : Valid n F [x,a+y])
    (h₅ : Valid n F [x,y,a])
    (h₆ : Valid n F [x+y,a]) : Reach n F [a,x+y] [x+y,a] := by
  have s₁ : Step n F [a,x+y] [a,x,y] := splitStep (P:=[a]) (S:=[]) h₀ h₁
  have s₂ : Step n F [a,x,y] [a+x,y] := mergeStep (P:=[]) (S:=[y]) h₁ h₂
  have s₃ : Step n F [a+x,y] [x,a,y] := by
    rw [Nat.add_comm a x]
    exact splitStep (P:=[]) (S:=[y]) (a:=x) (b:=a) (by rw [← Nat.add_comm a x]; exact h₂) h₃
  have s₄ : Step n F [x,a,y] [x,a+y] := mergeStep (P:=[x]) (S:=[]) h₃ h₄
  have s₅ : Step n F [x,a+y] [x,y,a] := by
    rw [Nat.add_comm a y]
    exact splitStep (P:=[x]) (S:=[]) (a:=y) (b:=a) (by rw [← Nat.add_comm a y]; exact h₄) h₅
  have s₆ : Step n F [x,y,a] [x+y,a] := mergeStep (P:=[]) (S:=[a]) h₅ h₆
  exact .cons s₁ (.cons s₂ (.cons s₃ (.cons s₄ (.cons s₅ (.cons s₆ (.refl _ h₆))))))

/-- Pigeonhole lemma for an interval of L consecutive naturals. -/
theorem exists_avoid_interval (lo len : Nat) (bad : ListN)
    (h : bad.length < len) : ∃ x, lo ≤ x ∧ x < lo+len ∧ x ∉ bad := by
  apply Classical.byContradiction
  intro hn
  have sub : List.range' lo len ⊆ bad := by
    intro x hx
    rcases List.mem_range'.mp hx with ⟨i, hi, he⟩
    simp at he
    apply Classical.byContradiction
    intro hm
    exact hn ⟨x, by omega, by omega, hm⟩
  have le := (List.nodup_range' (s:=lo) (n:=len) 1).length_le_of_subset sub
  simp at le
  omega

def Allowed (n : Nat) (F : ListN) (x : Nat) : Prop := 0 < x ∧ x ≤ n ∧ x ∉ F

theorem valid2 {n F x y} (hx : Allowed n F x) (hy : Allowed n F y)
    (hne : x ≠ y) : Valid n F [x,y] := by
  simp [Valid, List.nodup_cons, hne]
  exact ⟨hx,hy⟩

theorem valid3 {n F x y z} (hx : Allowed n F x) (hy : Allowed n F y) (hz : Allowed n F z)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) : Valid n F [x,y,z] := by
  simp [Valid, List.nodup_cons, hxy, hxz, hyz]
  exact ⟨hx,hy,hz⟩

theorem valid4 {n F w x y z} (hw : Allowed n F w) (hx : Allowed n F x)
    (hy : Allowed n F y) (hz : Allowed n F z)
    (hwx : w ≠ x) (hwy : w ≠ y) (hwz : w ≠ z)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) : Valid n F [w,x,y,z] := by
  simp [Valid, List.nodup_cons, hwx, hwy, hwz, hxy, hxz, hyz]
  exact ⟨hw,hx,hy,hz⟩

/-- Small-first-entry swap with exact interval count. The forbidden list may
    contain repetitions; its length is an upper bound on distinct blockers. -/
theorem small_swap (n a b : Nat) (F : ListN)
    (ha : Allowed n F a) (hb : Allowed n F b) (hab : a < b)
    (hroom : max 1 (a+b-n) + (2*F.length+2) ≤ (b-1)/2) :
    Reach n F [a,b] [b,a] := by
  let lo := max 1 (a+b-n)
  let bad := F.map (fun f => min f (b-f)) ++
             F.map (fun f => min (f-a) (b-(f-a))) ++
             [min a (b-a), (b-a)/2]
  have hlen : bad.length = 2*F.length+2 := by simp [bad]; omega
  obtain ⟨x, hxlo, hxhi, hxbad⟩ := exists_avoid_interval lo (bad.length+1) bad (by omega)
  have hxpos : 0 < x := by dsimp [lo] at hxlo; omega
  have hxle : x ≤ (b-1)/2 := by dsimp [lo] at hxhi; omega
  let y := b-x
  have hxy : x < y := by dsimp [y]; omega
  have hsum : x+y = b := by dsimp [y]; omega
  have hcap : a+y ≤ n := by dsimp [lo] at hxlo; dsimp [y]; omega
  have hcapx : a+x ≤ n := by omega
  have habad : x ≠ min a (b-a) := by
    intro h; apply hxbad; simp [bad,h]
  have hdiff : x ≠ (b-a)/2 := by
    intro h; apply hxbad; simp [bad,h]
  have hax : a ≠ x := by
    intro h; apply habad; omega
  have hay : a ≠ y := by
    intro h; apply habad; omega
  have haxy : a+x ≠ y := by
    intro h; apply hdiff; omega
  have hayx : x ≠ a+y := by omega
  have avoid1 : ∀ f ∈ F, x ≠ min f (b-f) := by
    intro f hf he
    apply hxbad
    apply List.mem_append.mpr
    left
    apply List.mem_append.mpr
    left
    exact List.mem_map.mpr ⟨f,hf,he.symm⟩
  have avoid2 : ∀ f ∈ F, x ≠ min (f-a) (b-(f-a)) := by
    intro f hf he
    apply hxbad
    apply List.mem_append.mpr
    left
    apply List.mem_append.mpr
    right
    exact List.mem_map.mpr ⟨f,hf,he.symm⟩
  have xF : x ∉ F := by
    intro h; apply avoid1 x h; omega
  have yF : y ∉ F := by
    intro h; apply avoid1 y h; omega
  have axF : a+x ∉ F := by
    intro h; apply avoid2 (a+x) h; omega
  have ayF : a+y ∉ F := by
    intro h; apply avoid2 (a+y) h; omega
  have hx : Allowed n F x := ⟨hxpos, by have := hb.2.1; omega, xF⟩
  have hy : Allowed n F y := ⟨by omega, by have := hb.2.1; omega, yF⟩
  have hax' : Allowed n F (a+x) := ⟨by omega, hcapx, axF⟩
  have hay' : Allowed n F (a+y) := ⟨by omega, hcap, ayF⟩
  rw [← hsum]
  exact swapSix n F a x y
    (by rw [hsum]; exact valid2 ha hb (by omega))
    (valid3 ha hx hy hax hay (by omega))
    (valid2 hax' hy haxy)
    (valid3 hx ha hy (by omega) (by omega) hay)
    (valid2 hx hay' hayx)
    (valid3 hx hy ha (by omega) (by omega) (by omega))
    (by rw [hsum]; exact valid2 hb ha (by omega))

/-- A second six-move route using distinct buffers on both entries.
    Starting pair is (x+p, d+q+y); ending pair is (x+(d+p), q+y).
    The hypothesis x+p=q+y makes it a swap. -/
theorem swapBuffers (n : Nat) (F : ListN) (x p d q y : Nat)
    (h₀ : Valid n F [x+p,d+q+y])
    (h₁ : Valid n F [x,p,d+q+y])
    (h₂ : Valid n F [x,p,d+q,y])
    (h₃ : Valid n F [x,d+p+q,y])
    (h₄ : Valid n F [x,d+p,q,y])
    (h₅ : Valid n F [x+(d+p),q,y])
    (h₆ : Valid n F [x+(d+p),q+y]) :
    Reach n F [x+p,d+q+y] [x+(d+p),q+y] := by
  have s₁ : Step n F [x+p,d+q+y] [x,p,d+q+y] := splitStep (P:=[]) (S:=[d+q+y]) h₀ h₁
  have s₂ : Step n F [x,p,d+q+y] [x,p,d+q,y] := splitStep (P:=[x,p]) (S:=[]) h₁ h₂
  have s₃ : Step n F [x,p,d+q,y] [x,d+p+q,y] := by
    have he : p+(d+q)=d+p+q := by omega
    rw [← he]
    exact mergeStep (P:=[x]) (S:=[y]) h₂ (by rw [he]; exact h₃)
  have s₄ : Step n F [x,d+p+q,y] [x,d+p,q,y] := splitStep (P:=[x]) (S:=[y]) h₃ h₄
  have s₅ : Step n F [x,d+p,q,y] [x+(d+p),q,y] := mergeStep (P:=[]) (S:=[q,y]) h₄ h₅
  have s₆ : Step n F [x+(d+p),q,y] [x+(d+p),q+y] := mergeStep (P:=[x+(d+p)]) (S:=[]) h₅ h₆
  exact .cons s₁ (.cons s₂ (.cons s₃ (.cons s₄ (.cons s₅ (.cons s₆ (.refl _ h₆))))))

private def bufferBad (a d : Nat) (F : ListN) : ListN :=
  F.map (fun f => min f (a-f)) ++ F.map (fun f => f-d) ++ [(a-d)/2]

private theorem bufferBad_length (a d : Nat) (F : ListN) :
    (bufferBad a d F).length = 2*F.length+1 := by
  simp [bufferBad]; omega

private theorem buffer_allowed {a d p n : Nat} {F : ListN}
    (hp : 0 < p) (hpa : p ≤ (a-1)/2) (hab : a+d ≤ n)
    (hpb : p ∉ bufferBad a d F) :
    Allowed n F p ∧ Allowed n F (a-p) ∧ Allowed n F (d+p) ∧ a-p ≠ d+p := by
  have h₁ : p ∉ F := by
    intro h
    apply hpb
    have hm : p ∈ F.map (fun f => min f (a-f)) := List.mem_map.mpr ⟨p,h,by omega⟩
    simp [bufferBad,hm]
  have h₂ : a-p ∉ F := by
    intro h
    apply hpb
    have : p ∈ F.map (fun f => min f (a-f)) := List.mem_map.mpr ⟨a-p,h,by omega⟩
    simp [bufferBad,this]
  have h₃ : d+p ∉ F := by
    intro h
    apply hpb
    have : p ∈ F.map (fun f => f-d) := List.mem_map.mpr ⟨d+p,h,by omega⟩
    simp [bufferBad,this]
  have h₄ : a-p ≠ d+p := by
    intro h
    apply hpb
    have he : p=(a-d)/2 := by omega
    simp [bufferBad,he]
  exact ⟨⟨hp,by omega,h₁⟩,⟨by omega,by omega,h₂⟩,⟨by omega,by omega,h₃⟩,h₄⟩

/-- Independent robust large-first-entry theorem: two small buffer choices
    outside explicitly bounded lists of forbidden values suffice. -/
theorem large_swap (n a b : Nat) (F : ListN)
    (ha : Allowed n F a) (hb : Allowed n F b) (hab : a < b)
    (hroom : 3*F.length+7 < (a-1)/2) : Reach n F [a,b] [b,a] := by
  let d := b-a
  let H := (a-1)/2
  let B := bufferBad a d F
  have hB : B.length = 2*F.length+1 := bufferBad_length a d F
  have hd : 0 < d := by dsimp [d]; omega
  have hb' : a+d=b := by dsimp [d]; omega
  have hcap : a+d ≤ n := by rw [hb']; exact hb.2.1
  obtain ⟨p,hp₀,hp₁,hpB⟩ := exists_avoid_interval 1 H B (by dsimp [H]; omega)
  have hp : 0 < p := by omega
  have hpH : p ≤ H := by omega
  obtain ⟨pa,xa,da,hpd⟩ := buffer_allowed hp hpH hcap hpB
  let C := B ++ F.map (fun f => f-d-p) ++
    [p,p-d,p+d,a-p-d,a-d-2*p,(a-d-p)/2]
  have hC : C.length = 3*F.length+7 := by simp [C,hB]; omega
  obtain ⟨q,hq₀,hq₁,hqC⟩ := exists_avoid_interval 1 H C (by dsimp [H]; omega)
  have hq : 0 < q := by omega
  have hqH : q ≤ H := by omega
  have hqB : q ∉ B := by intro h; exact hqC (by simp [C,h])
  obtain ⟨qa,ya,dqa,hqd⟩ := buffer_allowed hq hqH hcap hqB
  have eqs : q ≠ p ∧ q ≠ p-d ∧ q ≠ p+d ∧ q ≠ a-p-d ∧
      q ≠ a-d-2*p ∧ q ≠ (a-d-p)/2 := by
    have hh := hqC
    simp [C] at hh
    exact hh.2.2
  rcases eqs with ⟨e₁,e₂,e₃,e₄,e₅,e₆⟩
  have ta : Allowed n F (d+p+q) := by
    refine ⟨by omega,by dsimp [H] at hpH hqH; omega,?_⟩
    intro hf
    apply hqC
    have hm : q ∈ F.map (fun f => f-d-p) := List.mem_map.mpr ⟨d+p+q,hf,by omega⟩
    simp [C,hm]
  let x := a-p
  let y := a-q
  have hx : x+p=a := by dsimp [x,H] at *; omega
  have hy : q+y=a := by dsimp [y,H] at *; omega
  have hby : d+q+y=b := by omega
  have hbx : x+(d+p)=b := by omega
  have hxp : x ≠ p := by dsimp [x,H] at *; omega
  have hxq : x ≠ q := by dsimp [x,H] at *; omega
  have hxy : x ≠ y := by dsimp [x,y,H] at *; omega
  have hpy : p ≠ y := by dsimp [y,H] at *; omega
  have hqy : q ≠ y := by dsimp [y,H] at *; omega
  have hxdq : x ≠ d+q := by dsimp [x] at *; omega
  have hpdq : p ≠ d+q := by omega
  have hdqy : d+q ≠ y := by omega
  have hxdp : x ≠ d+p := hpd
  have hdpq : d+p ≠ q := by omega
  have hdpy : d+p ≠ y := by dsimp [y] at *; omega
  have hxt : x ≠ d+p+q := by dsimp [x] at *; omega
  have hty : d+p+q ≠ y := by dsimp [y] at *; omega
  have hbRight : Allowed n F (d+q+y) := by rw [hby]; exact hb
  have hbLeft : Allowed n F (x+(d+p)) := by rw [hbx]; exact hb
  have h₀ : Valid n F [x+p,d+q+y] := by rw [hx,hby]; exact valid2 ha hb (by omega)
  have h₁ : Valid n F [x,p,d+q+y] := valid3 xa pa hbRight hxp (by omega) (by omega)
  have h₂ : Valid n F [x,p,d+q,y] := valid4 xa pa dqa ya hxp hxdq hxy hpdq hpy hdqy
  have h₃ : Valid n F [x,d+p+q,y] := valid3 xa ta ya hxt hxy hty
  have h₄ : Valid n F [x,d+p,q,y] := valid4 xa da qa ya hxdp hxq hxy hdpq hdpy hqy
  have h₅ : Valid n F [x+(d+p),q,y] := valid3 hbLeft qa ya (by omega) (by omega) hqy
  have h₆ : Valid n F [x+(d+p),q+y] := by rw [hbx,hy]; exact valid2 hb ha (by omega)
  have hr := swapBuffers n F x p d q y h₀ h₁ h₂ h₃ h₄ h₅ h₆
  rw [hx,hby,hbx,hy] at hr
  exact hr

/-- A source-independent all-order robust high-sum cutoff, improving the
    previous fixed two-blocker analytic threshold 120 to 70. -/
theorem robust_high_swap (n a b : Nat) (F : ListN)
    (ha : Allowed n F a) (hb : Allowed n F b) (hab : a < b)
    (hsum : n < a+b) (hn : 16*F.length+38 ≤ n) : Reach n F [a,b] [b,a] := by
  by_cases h : 3*F.length+7 < (a-1)/2
  · exact large_swap n a b F ha hb hab h
  · apply small_swap n a b F ha hb hab
    have hbc := hb.2.1
    omega

#print axioms exists_avoid_interval
#print axioms small_swap
#print axioms large_swap
#print axioms robust_high_swap
#print axioms Reach.embed
end Muniz29
