import Std

namespace SpineRigidity30
abbrev Word := List Bool
abbrev Code := List Word

def countLetter (c : Bool) : Word → Nat
  | [] => 0
  | d :: w => (if d = c then 1 else 0) + countLetter c w

def mixed (w : Word) : Prop := 0 < countLetter false w ∧ 0 < countLetter true w

def weight (w : Word) : Nat := 2^(countLetter false w)

def aSpine (i : Nat) : Word := List.replicate i false ++ [true]
def bSpine (i : Nat) : Word := List.replicate i true ++ [false]

def spines (C : Code) (A B : Nat) : Prop :=
  (∀ i, 1 ≤ i → i ≤ A → aSpine i ∈ C) ∧
  (∀ i, 1 ≤ i → i ≤ B → bSpine i ∈ C)

def factors (C : Code) (xs : List Word) : Prop := ∀ w ∈ xs, w ∈ C

def UD (C : Code) : Prop := ∀ xs ys : List Word,
  factors C xs → factors C ys → xs.flatten = ys.flatten → xs = ys

theorem factors_nil (C : Code) : factors C [] := by simp [factors]
theorem factors_cons (C : Code) (w : Word) (xs : List Word)
    (hw : w ∈ C) (hx : factors C xs) : factors C (w::xs) := by
  intro u hu
  simp at hu
  rcases hu with e|h
  · simpa [e] using hw
  · exact hx u h

theorem cnt_append (c : Bool) (x y : Word) :
    countLetter c (x++y) = countLetter c x + countLetter c y := by
  induction x with
  | nil => simp [countLetter]
  | cons a x ih => simp [countLetter, ih, Nat.add_assoc]

theorem cnt_replicate (c : Bool) (n : Nat) : countLetter c (List.replicate n c) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, countLetter, ih, Nat.add_comm]

theorem cnt_replicate_other (c d : Bool) (n : Nat) (h : c ≠ d) :
    countLetter c (List.replicate n d) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, countLetter, ih, Ne.symm h]

theorem cnt_le_len (c : Bool) (w : Word) : countLetter c w ≤ w.length := by
  induction w with
  | nil => simp [countLetter]
  | cons a w ih => by_cases h : a=c <;> simp [countLetter,h] <;> omega

theorem cnt_sum_len (w : Word) : countLetter false w + countLetter true w = w.length := by
  induction w with
  | nil => rfl
  | cons a w ih => cases a <;> simp [countLetter] <;> omega

theorem cnt_suffix_le (c : Bool) (x y : Word) : countLetter c y ≤ countLetter c (x++y) := by
  rw [cnt_append]
  exact Nat.le_add_left _ _

theorem aSpine_len (i : Nat) : (aSpine i).length = i+1 := by simp [aSpine]
theorem bSpine_len (i : Nat) : (bSpine i).length = i+1 := by simp [bSpine]
theorem aSpine_weight (i : Nat) : weight (aSpine i) = 2^i := by
  simp [weight, aSpine, cnt_append, cnt_replicate, countLetter]
theorem bSpine_weight (i : Nat) : weight (bSpine i) = 2 := by
  simp [weight, bSpine, cnt_append, cnt_replicate_other, countLetter]

-- Exact initial-run decomposition, with the opposite symbol or end of word.
theorem split_run (c : Bool) (w : Word) :
    ∃ i t, w = List.replicate i c ++ t ∧ (t=[] ∨ ∃ u, t=(!c)::u) := by
  induction w with
  | nil => exact ⟨0,[],rfl,Or.inl rfl⟩
  | cons d w ih =>
    by_cases h : d=c
    · obtain ⟨i,t,heq,ht⟩ := ih
      exact ⟨i+1,t,by simp [List.replicate_succ, h,heq],ht⟩
    · have hd : d = !c := by cases c <;> cases d <;> simp_all
      exact ⟨0,d::w,by simp,Or.inr ⟨w,by simp [hd]⟩⟩

theorem split_nonempty_run (c : Bool) (w : Word) :
    ∃ i t, 1 ≤ i ∧ c::w = List.replicate i c ++ t ∧
      (t=[] ∨ ∃ u, t=(!c)::u) := by
  obtain ⟨i,t,heq,ht⟩ := split_run c w
  exact ⟨i+1,t,by omega,by simp [List.replicate_succ,heq],ht⟩

-- A word whose two total letter counts fit the two spine limits is right
-- completable to a product of spine words by appending another product of
-- spine words.  This is a purely literal concatenation statement.
theorem complete (C : Code) (A B : Nat) (hs : spines C A B)
    (hA : 2 ≤ A) (hB : 2 ≤ B) (w : Word)
    (ha : countLetter false w ≤ A) (hb : countLetter true w ≤ B) :
    ∃ xs ys : List Word, factors C xs ∧ factors C ys ∧ w ++ xs.flatten = ys.flatten := by
  cases w with
  | nil => exact ⟨[],[],factors_nil C,factors_nil C,rfl⟩
  | cons c w =>
    obtain ⟨i,t,hi,heq,ht⟩ := split_nonempty_run c w
    cases c with
    | false =>
      have hiA : i ≤ A := by
        rw [heq,cnt_append,cnt_replicate] at ha
        omega
      rcases ht with ht|⟨u,ht⟩
      · -- pure a-run: a^i bba = (a^i b)(ba)
        have h1 := hs.1 i hi hiA
        have h2 := hs.2 2 (by omega) hB
        have h3 := hs.2 1 (by omega) (by omega)
        refine ⟨[bSpine 2],[aSpine i,bSpine 1],factors_cons C _ _ h2 (factors_nil C),
          factors_cons C _ _ h1 (factors_cons C _ _ h3 (factors_nil C)),?_⟩
        simp [heq,ht,aSpine,bSpine,List.replicate_succ,List.append_assoc]
      · have ht' : false::w = aSpine i ++ u := by
          simpa [ht,aSpine,List.append_assoc] using heq
        have ha' : countLetter false u ≤ A := Nat.le_trans (cnt_suffix_le false (aSpine i) u) (ht' ▸ ha)
        have hb' : countLetter true u ≤ B := Nat.le_trans (cnt_suffix_le true (aSpine i) u) (ht' ▸ hb)
        have hlen : u.length < (false::w).length := by
          rw [ht',List.length_append,aSpine_len]
          omega
        obtain ⟨xs,ys,hxs,hys,hxy⟩ := complete C A B hs hA hB u ha' hb'
        exact ⟨xs,aSpine i::ys,hxs,factors_cons C _ _ (hs.1 i hi hiA) hys,
          by simp [ht',List.append_assoc,hxy]⟩
    | true =>
      have hiB : i ≤ B := by
        rw [heq,cnt_append,cnt_replicate] at hb
        omega
      rcases ht with ht|⟨u,ht⟩
      · -- pure b-run: b^i aab = (b^i a)(ab)
        have h1 := hs.2 i hi hiB
        have h2 := hs.1 2 (by omega) hA
        have h3 := hs.1 1 (by omega) (by omega)
        refine ⟨[aSpine 2],[bSpine i,aSpine 1],factors_cons C _ _ h2 (factors_nil C),
          factors_cons C _ _ h1 (factors_cons C _ _ h3 (factors_nil C)),?_⟩
        simp [heq,ht,aSpine,bSpine,List.replicate_succ,List.append_assoc]
      · have ht' : true::w = bSpine i ++ u := by
          simpa [ht,bSpine,List.append_assoc] using heq
        have ha' : countLetter false u ≤ A := Nat.le_trans (cnt_suffix_le false (bSpine i) u) (ht' ▸ ha)
        have hb' : countLetter true u ≤ B := Nat.le_trans (cnt_suffix_le true (bSpine i) u) (ht' ▸ hb)
        have hlen : u.length < (true::w).length := by
          rw [ht',List.length_append,bSpine_len]
          omega
        obtain ⟨xs,ys,hxs,hys,hxy⟩ := complete C A B hs hA hB u ha' hb'
        exact ⟨xs,bSpine i::ys,hxs,factors_cons C _ _ (hs.2 i hi hiB) hys,
          by simp [ht',List.append_assoc,hxy]⟩
termination_by w.length

-- A new codeword cannot consist of an old spine token and a nonempty
-- suffix whose two counts are within the completion limits.
theorem spine_suffix_collision (C : Code) (A B : Nat) (hs : spines C A B)
    (hA : 2 ≤ A) (hB : 2 ≤ B) (hud : UD C)
    (p u : Word) (hp : p ∈ C) (hw : p++u ∈ C) (hu : 0 < u.length)
    (ha : countLetter false u ≤ A) (hb : countLetter true u ≤ B) : False := by
  obtain ⟨xs,ys,hxs,hys,hxy⟩ := complete C A B hs hA hB u ha hb
  have heq : ((p++u)::xs).flatten = (p::ys).flatten := by
    simp [List.append_assoc,hxy]
  have he := hud _ _ (factors_cons C _ _ hw hxs) (factors_cons C _ _ hp hys) heq
  have hp' : p++u=p := (List.cons.inj he).1
  have hl := congrArg List.length hp'
  rw [List.length_append] at hl
  omega

-- The asymmetrical high-rank restriction: when the a-spine has been
-- extended through run length j-2 and the b-spine through B, a mixed
-- length-j word with at most B b's must be the next a-spine word.
theorem high_word_forced (C : Code) (j B : Nat) (hj : 4 ≤ j) (hB : 2 ≤ B) (hBj : B ≤ j-2)
    (hs : spines C (j-2) B) (hud : UD C) (w : Word)
    (hw : w ∈ C) (hl : w.length=j) (hm : mixed w)
    (hb : countLetter true w ≤ B) : w=aSpine (j-1) := by
  cases w with
  | nil => simp at hl; omega
  | cons c w =>
    obtain ⟨i,t,hi,heq,ht⟩ := split_nonempty_run c w
    have htne : t ≠ [] := by
      intro ht0
      unfold mixed at hm
      cases c with
      | false =>
        rw [heq,ht0,List.append_nil,cnt_replicate_other true false i (by decide)] at hm
        exact Nat.not_lt_zero _ hm.2
      | true =>
        rw [heq,ht0,List.append_nil,cnt_replicate_other false true i (by decide)] at hm
        exact Nat.not_lt_zero _ hm.1
    rcases ht with hnil|⟨u,htu⟩
    · exact False.elim (htne hnil)
    cases c with
    | false =>
      have hwu : false::w=aSpine i++u := by
        simpa [htu,aSpine,List.append_assoc] using heq
      have hlen : j=i+1+u.length := by
        rw [← hl,hwu,List.length_append,aSpine_len]
      by_cases hz : u=[]
      · have hieq : i=j-1 := by simp [hz] at hlen; omega
        simpa [hz,hieq] using hwu
      · have hupos : 0 < u.length := List.length_pos_iff.mpr hz
        have hiA : i ≤ j-2 := by omega
        have hua : countLetter false u ≤ j-2 := Nat.le_trans (cnt_le_len false u) (by omega)
        have hub : countLetter true u ≤ B := Nat.le_trans (cnt_suffix_le true (aSpine i) u) (hwu ▸ hb)
        exact False.elim (spine_suffix_collision C (j-2) B hs (by omega) hB hud _ _ (hs.1 i hi hiA) (hwu ▸ hw) hupos hua hub)
    | true =>
      have hwu : true::w=bSpine i++u := by
        simpa [htu,bSpine,List.append_assoc] using heq
      have hiB : i ≤ B := by
        rw [heq,cnt_append,cnt_replicate] at hb
        omega
      have hlen : j=i+1+u.length := by
        rw [← hl,hwu,List.length_append,bSpine_len]
      by_cases hz : u=[]
      · -- A complete b-spine token at this depth would have j-1 b's,
        -- contradicting B<=j-2.
        have hbad : False := by
          simp [hz] at hlen
          omega
        exact False.elim hbad
      · have hupos : 0 < u.length := List.length_pos_iff.mpr hz
        have hua : countLetter false u ≤ j-2 := Nat.le_trans (cnt_le_len false u) (by omega)
        have hub : countLetter true u ≤ B := Nat.le_trans (cnt_suffix_le true (bSpine i) u) (hwu ▸ hb)
        exact False.elim (spine_suffix_collision C (j-2) B hs (by omega) hB hud _ _ (hs.2 i hi hiB) (hwu ▸ hw) hupos hua hub)


-- The balanced version forces both next spine words and nothing else.
theorem balanced_word_forced (C : Code) (j : Nat) (hj : 4 ≤ j)
    (hs : spines C (j-2) (j-2)) (hud : UD C) (w : Word)
    (hw : w ∈ C) (hl : w.length=j) (hm : mixed w) :
    w=aSpine (j-1) ∨ w=bSpine (j-1) := by
  cases w with
  | nil => simp at hl; omega
  | cons c w =>
    obtain ⟨i,t,hi,heq,ht⟩ := split_nonempty_run c w
    have htne : t ≠ [] := by
      intro ht0
      unfold mixed at hm
      cases c with
      | false =>
        rw [heq,ht0,List.append_nil,cnt_replicate_other true false i (by decide)] at hm
        exact Nat.not_lt_zero _ hm.2
      | true =>
        rw [heq,ht0,List.append_nil,cnt_replicate_other false true i (by decide)] at hm
        exact Nat.not_lt_zero _ hm.1
    rcases ht with hnil|⟨u,htu⟩
    · exact False.elim (htne hnil)
    cases c with
    | false =>
      have hwu : false::w=aSpine i++u := by
        simpa [htu,aSpine,List.append_assoc] using heq
      have hlen : j=i+1+u.length := by
        rw [← hl,hwu,List.length_append,aSpine_len]
      by_cases hz : u=[]
      · have hieq : i=j-1 := by simp [hz] at hlen; omega
        exact Or.inl (by simpa [hz,hieq] using hwu)
      · have hupos : 0 < u.length := List.length_pos_iff.mpr hz
        have hiA : i ≤ j-2 := by omega
        have hua : countLetter false u ≤ j-2 := Nat.le_trans (cnt_le_len false u) (by omega)
        have hub : countLetter true u ≤ j-2 := Nat.le_trans (cnt_le_len true u) (by omega)
        exact False.elim (spine_suffix_collision C (j-2) (j-2) hs (by omega) (by omega) hud _ _ (hs.1 i hi hiA) (hwu ▸ hw) hupos hua hub)
    | true =>
      have hwu : true::w=bSpine i++u := by
        simpa [htu,bSpine,List.append_assoc] using heq
      have hlen : j=i+1+u.length := by
        rw [← hl,hwu,List.length_append,bSpine_len]
      by_cases hz : u=[]
      · have hieq : i=j-1 := by simp [hz] at hlen; omega
        exact Or.inr (by simpa [hz,hieq] using hwu)
      · have hupos : 0 < u.length := List.length_pos_iff.mpr hz
        have hiB : i ≤ j-2 := by omega
        have hua : countLetter false u ≤ j-2 := Nat.le_trans (cnt_le_len false u) (by omega)
        have hub : countLetter true u ≤ j-2 := Nat.le_trans (cnt_le_len true u) (by omega)
        exact False.elim (spine_suffix_collision C (j-2) (j-2) hs (by omega) (by omega) hud _ _ (hs.2 i hi hiB) (hwu ▸ hw) hupos hua hub)

-- Exact length-specific weighted histograms of a literal finite code.
def layer (C : Code) (j : Nat) : Code := C.filter fun w => w.length == j
def weightSum (C : Code) : Nat := (C.map weight).sum
def W (C : Code) (j : Nat) : Nat := weightSum (layer C j)

theorem mem_layer {C : Code} {j : Nat} {w : Word} :
    w ∈ layer C j ↔ w ∈ C ∧ w.length=j := by simp [layer]

theorem layer_nodup (C : Code) (j : Nat) (hn : C.Nodup) : (layer C j).Nodup :=
  List.Pairwise.filter _ hn

theorem weightSum_perm {L T : Code} (h : L.Perm T) : weightSum L = weightSum T := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [weightSum] at ih ⊢; rw [ih]
  | swap a b xs => simp [weightSum,Nat.add_left_comm]
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem candidate_filter (L T : Code) (hn : L.Nodup) (ht : T.Nodup)
    (hsub : ∀ w ∈ L, w ∈ T) :
    weightSum L = weightSum (T.filter fun w => decide (w ∈ L)) := by
  apply weightSum_perm
  apply List.perm_iff_count.mpr
  intro a
  have ht' : (T.filter fun w => decide (w ∈ L)).Nodup := List.Pairwise.filter _ ht
  rw [hn.count,ht'.count]
  by_cases ha : a ∈ L
  · simp [ha,hsub a ha]
  · simp [ha]

theorem mixed_len2 (w : Word) (hl : w.length=2) (hm : mixed w) :
    w ∈ [aSpine 1,bSpine 1] := by
  cases w with
  | nil => simp at hl
  | cons a w =>
    cases w with
    | nil => simp at hl
    | cons b w =>
      have hw : w=[] := by
        apply List.length_eq_zero_iff.mp
        change w.length+1+1=2 at hl
        omega
      subst w
      cases a <;> cases b <;> simp_all [mixed,countLetter,aSpine,bSpine]

def aba : Word := [false,true,false]
def bab : Word := [true,false,true]
def aab : Word := aSpine 2
def bba : Word := bSpine 2
def baa : Word := [true,false,false]
def abb : Word := [false,true,true]

theorem mixed_len3 (w : Word) (hl : w.length=3) (hm : mixed w) :
    w ∈ [aab,baa,abb,bba,aba,bab] := by
  cases w with
  | nil => simp at hl
  | cons a w =>
    cases w with
    | nil => simp at hl
    | cons b w =>
      cases w with
      | nil => simp at hl
      | cons c w =>
        have hw : w=[] := by
          apply List.length_eq_zero_iff.mp
          change w.length+1+1+1=3 at hl
          omega
        subst w
        cases a <;> cases b <;> cases c <;> simp_all [mixed,countLetter,aab,baa,abb,bba,aba,bab,aSpine,bSpine]

theorem no_aba (C : Code) (hud : UD C) (hab : aSpine 1 ∈ C) (hba : bSpine 1 ∈ C) : aba ∉ C := by
  intro ha
  have he := hud [aba,bSpine 1] [aSpine 1,aba]
    (by simp [factors,ha,hba]) (by simp [factors,ha,hab]) (by decide)
  exact (by decide : [aba,bSpine 1] ≠ [aSpine 1,aba]) he

theorem no_bab (C : Code) (hud : UD C) (hab : aSpine 1 ∈ C) (hba : bSpine 1 ∈ C) : bab ∉ C := by
  intro ha
  have he := hud [bab,aSpine 1] [bSpine 1,bab]
    (by simp [factors,ha,hab]) (by simp [factors,ha,hba]) (by decide)
  exact (by decide : [bab,aSpine 1] ≠ [bSpine 1,bab]) he

theorem no_aab_abb (C : Code) (hud : UD C) (hab : aSpine 1 ∈ C) (hba : bSpine 1 ∈ C)
    (ha : aab ∈ C) (hb : abb ∈ C) : False := by
  have he := hud [aSpine 1,bSpine 1,aSpine 1] [abb,aab]
    (by simp [factors,hab,hba]) (by simp [factors,ha,hb]) (by decide)
  exact (by decide : [aSpine 1,bSpine 1,aSpine 1] ≠ [abb,aab]) he

theorem no_baa_bba (C : Code) (hud : UD C) (hab : aSpine 1 ∈ C) (hba : bSpine 1 ∈ C)
    (ha : baa ∈ C) (hb : bba ∈ C) : False := by
  have he := hud [bSpine 1,aSpine 1,bSpine 1] [baa,bba]
    (by simp [factors,hab,hba]) (by simp [factors,ha,hb]) (by decide)
  exact (by decide : [bSpine 1,aSpine 1,bSpine 1] ≠ [baa,bba]) he

theorem base_two (C : Code) (hn : C.Nodup) (hm : ∀ w ∈ C, mixed w)
    (hW : W C 2=4) : aSpine 1 ∈ C ∧ bSpine 1 ∈ C := by
  have he := candidate_filter (layer C 2) [aSpine 1,bSpine 1] (layer_nodup C 2 hn) (by decide)
    (by
      intro w hw
      obtain ⟨hc,hl⟩ := mem_layer.mp hw
      exact mixed_len2 w hl (hm w hc))
  unfold W at hW
  rw [he] at hW
  by_cases ha : aSpine 1 ∈ layer C 2 <;> by_cases hb : bSpine 1 ∈ layer C 2
  · exact ⟨(mem_layer.mp ha).1,(mem_layer.mp hb).1⟩
  · simp [ha,hb,weightSum,aSpine_weight] at hW
  · simp [ha,hb,weightSum,bSpine_weight] at hW
  · simp [ha,hb,weightSum] at hW

theorem base_three (C : Code) (hn : C.Nodup) (hm : ∀ w ∈ C, mixed w)
    (hud : UD C) (hab : aSpine 1 ∈ C) (hba : bSpine 1 ∈ C)
    (hW : W C 3=6) : (aab ∈ C ∧ bba ∈ C) ∨ (baa ∈ C ∧ abb ∈ C) := by
  have ha0 := no_aba C hud hab hba
  have hb0 := no_bab C hud hab hba
  have he := candidate_filter (layer C 3) [aab,baa,abb,bba] (layer_nodup C 3 hn) (by decide)
    (by
      intro w hw
      obtain ⟨hc,hl⟩ := mem_layer.mp hw
      have h := mixed_len3 w hl (hm w hc)
      simp at h ⊢
      rcases h with h|h|h|h|h|h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h))
      · exact False.elim (ha0 (h ▸ hc))
      · exact False.elim (hb0 (h ▸ hc)))
  unfold W at hW
  rw [he] at hW
  have wa : weight aab = 4 := by decide
  have wb : weight baa = 4 := by decide
  have wc : weight abb = 2 := by decide
  have wd : weight bba = 2 := by decide
  by_cases ha : aab ∈ layer C 3 <;> by_cases hb : baa ∈ layer C 3 <;>
    by_cases hc : abb ∈ layer C 3 <;> by_cases hd : bba ∈ layer C 3 <;>
    simp [ha,hb,hc,hd,weightSum,wa,wb,wc,wd] at hW
  · exact False.elim (no_aab_abb C hud hab hba (mem_layer.mp ha).1 (mem_layer.mp hc).1)
  · exact Or.inl ⟨(mem_layer.mp ha).1,(mem_layer.mp hd).1⟩
  · exact Or.inr ⟨(mem_layer.mp hb).1,(mem_layer.mp hc).1⟩
  · exact False.elim (no_baa_bba C hud hab hba (mem_layer.mp hb).1 (mem_layer.mp hd).1)

theorem aSpine_ne_bSpine (i : Nat) (hi : 1 ≤ i) : aSpine i ≠ bSpine i := by
  cases i with
  | zero => omega
  | succ i => simp [aSpine,bSpine,List.replicate_succ]

theorem head_step (C : Code) (j : Nat) (hj : 4 ≤ j)
    (hn : C.Nodup) (hm : ∀ w ∈ C, mixed w) (hud : UD C)
    (hs : spines C (j-2) (j-2)) (hW : W C j=2^(j-1)+2) :
    spines C (j-1) (j-1) := by
  have he := candidate_filter (layer C j) [aSpine (j-1),bSpine (j-1)] (layer_nodup C j hn)
    (by simp [aSpine_ne_bSpine (j-1) (by omega)])
    (by
      intro w hw
      obtain ⟨hc,hl⟩ := mem_layer.mp hw
      simpa using balanced_word_forced C j hj hs hud w hc hl (hm w hc))
  unfold W at hW
  rw [he] at hW
  have both : aSpine (j-1) ∈ C ∧ bSpine (j-1) ∈ C := by
    by_cases ha : aSpine (j-1) ∈ layer C j <;> by_cases hb : bSpine (j-1) ∈ layer C j
    · exact ⟨(mem_layer.mp ha).1,(mem_layer.mp hb).1⟩
    · simp [ha,hb,weightSum,aSpine_weight] at hW
    · simp [ha,hb,weightSum,bSpine_weight] at hW
    · simp [ha,hb,weightSum] at hW
  constructor
  · intro i hi hle
    by_cases h : i ≤ j-2
    · exact hs.1 i hi h
    · have hieq : i=j-1 := by omega
      simpa [hieq] using both.1
  · intro i hi hle
    by_cases h : i ≤ j-2
    · exact hs.2 i hi h
    · have hieq : i=j-1 := by omega
      simpa [hieq] using both.2

-- A finite code with the exact saturated head has no freedom after its
-- length-three orientation is fixed.
theorem grow_head (C : Code) (n : Nat)
    (hn : C.Nodup) (hm : ∀ w ∈ C, mixed w) (hud : UD C)
    (hs : spines C 2 2)
    (hW : ∀ j, 4 ≤ j → j ≤ n+3 → W C j=2^(j-1)+2) :
    spines C (n+2) (n+2) := by
  induction n with
  | zero => exact hs
  | succ n ih =>
    have hp := ih (fun j hj hle => hW j hj (by omega))
    have hstep := head_step C (n+4) (by omega) hn hm hud hp (hW (n+4) (by omega) (by omega))
    exact hstep


-- Weighted mass bounds for literal lists; one designated exceptional word
-- may exceed the cap, and distinctness prevents counting it twice.
theorem weightSum_bound (L : Code) (cap : Nat) (hc : ∀ w ∈ L, weight w ≤ cap) :
    weightSum L ≤ L.length * cap := by
  induction L with
  | nil => simp [weightSum]
  | cons w L ih =>
    have hw := hc w (by simp)
    have ht := ih (fun u hu => hc u (by simp [hu]))
    simp [weightSum, Nat.succ_mul] at ht ⊢
    exact Nat.add_le_add hw ht |> (fun h => by simpa [Nat.add_comm] using h)

theorem weightSum_exception (L : Code) (x : Word) (cap : Nat) (hn : L.Nodup)
    (hc : ∀ w ∈ L, w ≠ x → weight w ≤ cap) :
    weightSum L ≤ weight x + L.length*cap := by
  induction L with
  | nil => simp [weightSum]
  | cons w L ih =>
    have hn' := List.nodup_cons.mp hn
    by_cases hw : w=x
    · subst w
      have ht := weightSum_bound L cap (fun u hu => hc u (by simp [hu]) (by
        intro e
        exact hn'.1 (e ▸ hu)))
      have ht' : weightSum L ≤ (L.length+1)*cap :=
        Nat.le_trans ht (Nat.mul_le_mul_right cap (by omega))
      simpa [weightSum] using Nat.add_le_add_left ht' (weight x)
    · have hcap := hc w (by simp) hw
      have ht := ih hn'.2 (fun u hu he => hc u (by simp [hu]) he)
      simp [weightSum, Nat.succ_mul] at ht ⊢
      have h := Nat.add_le_add hcap ht
      simpa [Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using h

theorem heavy_forced (C : Code) (h j : Nat) (hh : 3 ≤ h) (hj : h+1 ≤ j)
    (hm : ∀ w ∈ C, mixed w) (hud : UD C)
    (hs : spines C (j-2) (h-1))
    (hsmall : C.length < 2^(h-1)) (hW : W C j=2^(j-1)) :
    aSpine (j-1) ∈ C := by
  by_cases ha : aSpine (j-1) ∈ C
  · exact ha
  have hcap : ∀ w ∈ layer C j, weight w ≤ 2^(j-h) := by
    intro w hw
    obtain ⟨hc,hl⟩ := mem_layer.mp hw
    have hb : h ≤ countLetter true w := by
      apply Nat.le_of_not_gt
      intro hb
      have he := high_word_forced C j (h-1) (by omega) (by omega) (by omega) hs hud w hc hl (hm w hc) (by omega)
      exact ha (he ▸ hc)
    have hlen := cnt_sum_len w
    rw [hl] at hlen
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have hsum := weightSum_bound (layer C j) (2^(j-h)) hcap
  have hlen : (layer C j).length ≤ C.length := List.length_filter_le _ _
  have hsum' := Nat.le_trans hsum (Nat.mul_le_mul_right (2^(j-h)) hlen)
  have hstrict : C.length * 2^(j-h) < 2^(h-1)*2^(j-h) := Nat.mul_lt_mul_of_pos_right hsmall (Nat.two_pow_pos _)
  have hp : 2^(h-1)*2^(j-h) = 2^(j-1) := by
    rw [← Nat.pow_add]
    congr 1
    omega
  unfold W at hW
  omega

theorem grow_tail (C : Code) (h n : Nat) (hh : 3 ≤ h)
    (hm : ∀ w ∈ C, mixed w) (hud : UD C)
    (hs : spines C (h-1) (h-1))
    (hsmall : C.length < 2^(h-1))
    (hW : ∀ j, h+1 ≤ j → j ≤ h+n → W C j=2^(j-1)) :
    spines C (h+n-1) (h-1) := by
  induction n with
  | zero => simpa using hs
  | succ n ih =>
    have hp := ih (fun j hj hle => hW j hj (by omega))
    have hp' : spines C (h+n+1-2) (h-1) := by
      have he : h+n+1-2=h+n-1 := by omega
      simpa [he] using hp
    have ha := heavy_forced C h (h+n+1) hh (by omega) hm hud hp' hsmall (hW _ (by omega) (by omega))
    constructor
    · intro i hi hle
      by_cases hb : i ≤ h+n-1
      · exact hp.1 i hi hb
      · have he : i=h+n+1-1 := by omega
        simpa [he] using ha
    · exact hp.2

-- Final 3/2 demand cannot be supplied by a small UD source after the
-- oriented saturated head. This theorem checks the unbounded tail proof.
theorem oriented_source_lower (C : Code) (h K : Nat) (hh : 3 ≤ h) (hK : h<K)
    (hn : C.Nodup) (hm : ∀ w ∈ C, mixed w) (hud : UD C)
    (hs : spines C (h-1) (h-1))
    (hW : ∀ j, h<j → j<K → W C j=2^(j-1))
    (hfinal : W C K=3*2^(K-1)) : 2^(h-1) ≤ C.length := by
  apply Nat.le_of_not_gt
  intro hsmall
  have hs' := grow_tail C h (K-h-1) hh hm hud hs hsmall
    (fun j hj hle => hW j (by omega) (by omega))
  have hs'' : spines C (K-2) (h-1) := by
    have he : h+(K-h-1)-1=K-2 := by omega
    simpa [he] using hs'
  have hcap : ∀ w ∈ layer C K, w ≠ aSpine (K-1) → weight w ≤ 2^(K-h) := by
    intro w hw hne
    obtain ⟨hc,hl⟩ := mem_layer.mp hw
    have hb : h ≤ countLetter true w := by
      apply Nat.le_of_not_gt
      intro hb
      exact hne (high_word_forced C K (h-1) (by omega) (by omega) (by omega) hs'' hud w hc hl (hm w hc) (by omega))
    have hlen := cnt_sum_len w
    rw [hl] at hlen
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have hsum := weightSum_exception (layer C K) (aSpine (K-1)) (2^(K-h)) (layer_nodup C K hn) hcap
  rw [aSpine_weight] at hsum
  have hlen : (layer C K).length ≤ C.length := List.length_filter_le _ _
  have hm' := Nat.mul_le_mul_right (2^(K-h)) hlen
  have hstrict : C.length*2^(K-h)<2^(h-1)*2^(K-h) := Nat.mul_lt_mul_of_pos_right hsmall (Nat.two_pow_pos _)
  have hp : 2^(h-1)*2^(K-h)=2^(K-1) := by
    rw [← Nat.pow_add]
    congr 1
    omega
  unfold W at hfinal
  omega

-- Reversal preserves both UD and all weighted layers. This discharges the
-- second length-three orientation without assuming prefix behavior.
def revCode (C : Code) : Code := C.map List.reverse

theorem mem_revCode {C : Code} {w : Word} : w ∈ revCode C ↔ w.reverse ∈ C := by
  constructor
  · intro hw
    obtain ⟨u,hu,he⟩ := List.mem_map.mp hw
    rw [← he,List.reverse_reverse]
    exact hu
  · intro hw
    exact List.mem_map.mpr ⟨w.reverse,hw,List.reverse_reverse _⟩

theorem revCode_nodup (C : Code) (hn : C.Nodup) : (revCode C).Nodup := by
  induction C with
  | nil => simp [revCode]
  | cons w C ih =>
    obtain ⟨hw,ht⟩ := List.nodup_cons.mp hn
    apply List.nodup_cons.mpr
    exact ⟨by simpa [mem_revCode] using hw,ih ht⟩

theorem count_reverse (c : Bool) (w : Word) : countLetter c w.reverse = countLetter c w := by
  induction w with
  | nil => rfl
  | cons d w ih => simp [List.reverse_cons,cnt_append,countLetter,ih,Nat.add_comm]

theorem mixed_revCode (C : Code) (hm : ∀ w ∈ C, mixed w) :
    ∀ w ∈ revCode C, mixed w := by
  intro w hw
  have hc := hm w.reverse (mem_revCode.mp hw)
  simpa [mixed,count_reverse] using hc

theorem factors_revCode (C : Code) (xs : Code) (hf : factors (revCode C) xs) :
    factors C ((xs.map List.reverse).reverse) := by
  intro w hw
  rw [List.mem_reverse] at hw
  obtain ⟨u,hu,he⟩ := List.mem_map.mp hw
  have h := mem_revCode.mp (hf u hu)
  simpa [he] using h

theorem UD_revCode (C : Code) (hud : UD C) : UD (revCode C) := by
  intro xs ys hx hy he
  have he' : ((xs.map List.reverse).reverse).flatten = ((ys.map List.reverse).reverse).flatten := by
    rw [← List.reverse_flatten,← List.reverse_flatten,he]
  have hf := hud _ _ (factors_revCode C xs hx) (factors_revCode C ys hy) he'
  have hf' := congrArg (fun z : Code => z.reverse.map List.reverse) hf
  simpa [List.map_map,Function.comp_def] using hf'

theorem rev_layer (C : Code) (j : Nat) : layer (revCode C) j = revCode (layer C j) := by
  induction C with
  | nil => rfl
  | cons w C ih =>
    by_cases h : w.length=j <;> simp [layer,revCode,h] at ih ⊢ <;> exact ih

theorem weightSum_revCode (C : Code) : weightSum (revCode C) = weightSum C := by
  induction C with
  | nil => rfl
  | cons w C ih => simp [weightSum,revCode,weight,count_reverse] at ih ⊢; rw [ih]

theorem W_revCode (C : Code) (j : Nat) : W (revCode C) j = W C j := by
  unfold W
  rw [rev_layer,weightSum_revCode]

theorem initial_spines (C : Code) (hab : aSpine 1 ∈ C) (hba : bSpine 1 ∈ C)
    (haab : aab ∈ C) (hbba : bba ∈ C) : spines C 2 2 := by
  constructor <;> intro i hi hle
  · have hi' : i=1 ∨ i=2 := by omega
    rcases hi' with h|h <;> subst i
    · exact hab
    · exact haab
  · have hi' : i=1 ∨ i=2 := by omega
    rcases hi' with h|h <;> subst i
    · exact hba
    · exact hbba

-- Full source theorem: no arbitrary-length, finite, literal, UD mixed
-- code of fewer than 2^(h-1) words realizes the scalar obstruction's
-- head, tail, and terminal demands. Both possible orientations covered.
theorem exact_profile_source_lower (C : Code) (h K : Nat) (hh : 3 ≤ h) (hK : h<K)
    (hn : C.Nodup) (hm : ∀ w ∈ C, mixed w) (hud : UD C)
    (hhead : ∀ j, 2 ≤ j → j ≤ h → W C j=2^(j-1)+2)
    (htail : ∀ j, h<j → j<K → W C j=2^(j-1))
    (hfinal : W C K=3*2^(K-1)) : 2^(h-1) ≤ C.length := by
  obtain ⟨hab,hba⟩ := base_two C hn hm (by simpa using hhead 2 (by omega) (by omega))
  have hor := base_three C hn hm hud hab hba (by simpa using hhead 3 (by omega) (by omega))
  have go : ∀ D : Code, D.Nodup → (∀ w ∈ D, mixed w) → UD D → spines D 2 2 →
      (∀ j, W D j = W C j) → 2^(h-1) ≤ D.length := by
    intro D hDn hDm hDu hDs hDW
    have hp := grow_head D (h-3) hDn hDm hDu hDs (by
      intro j hj hle
      rw [hDW]
      exact hhead j (by omega) (by omega))
    have hp' : spines D (h-1) (h-1) := by
      have he : h-3+2=h-1 := by omega
      simpa [he] using hp
    exact oriented_source_lower D h K hh hK hDn hDm hDu hp'
      (by intro j hj hle; rw [hDW]; exact htail j hj hle) (by rw [hDW]; exact hfinal)
  rcases hor with ⟨ha,hb⟩|⟨ha,hb⟩
  · exact go C hn hm hud (initial_spines C hab hba ha hb) (fun _ => rfl)
  · have hs : spines (revCode C) 2 2 := initial_spines _
      (mem_revCode.mpr (by simpa [aSpine,bSpine] using hba))
      (mem_revCode.mpr (by simpa [aSpine,bSpine] using hab))
      (mem_revCode.mpr (by simpa [aab,baa,aSpine] using ha))
      (mem_revCode.mpr (by simpa [bba,abb,bSpine] using hb))
    have h := go (revCode C) (revCode_nodup C hn) (mixed_revCode C hm) (UD_revCode C hud) hs (W_revCode C)
    simpa [revCode] using h


-- Even weighted layers and distinct literal words exclude pure b.
-- Thus the mixed-word hypothesis is automatic for the all-even profile
-- when the source has no pure-a word, as required in #4203.
theorem no_a_pure_b (w : Word) (h : countLetter false w=0) :
    w=List.replicate w.length true := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    cases c with
    | false => simp [countLetter] at h
    | true =>
      have h' : countLetter false w=0 := by simpa [countLetter] using h
      change true::w = List.replicate (w.length+1) true
      rw [List.replicate_succ]
      exact congrArg (List.cons true) (ih h')

theorem weight_even (w : Word) (h : 0 < countLetter false w) : weight w % 2=0 := by
  unfold weight
  obtain ⟨n,hn⟩ : ∃ n, countLetter false w=n+1 := ⟨countLetter false w-1,by omega⟩
  rw [hn,Nat.pow_succ]
  omega

theorem mass_even (L : Code) (h : ∀ w ∈ L, 0 < countLetter false w) : weightSum L % 2=0 := by
  induction L with
  | nil => rfl
  | cons w L ih =>
    have he := weight_even w (h w (by simp))
    have ht := ih (fun u hu => h u (by simp [hu]))
    simp [weightSum] at ht ⊢
    omega

theorem mass_odd_unique (L : Code) (x : Word) (hn : L.Nodup) (hx : x ∈ L)
    (hx0 : countLetter false x=0)
    (hothers : ∀ w ∈ L, w ≠ x → 0 < countLetter false w) : weightSum L % 2=1 := by
  induction L with
  | nil => simp at hx
  | cons w L ih =>
    have hn' := List.nodup_cons.mp hn
    by_cases hw : w=x
    · subst w
      have ht := mass_even L (fun u hu => hothers u (by simp [hu]) (by
        intro e
        exact hn'.1 (e ▸ hu)))
      have he : weight x=1 := by simp [weight,hx0]
      simp [weightSum,he] at ht ⊢
      omega
    · have hxt : x ∈ L := by simpa [Ne.symm hw] using hx
      have ht := ih hn'.2 hxt (fun u hu hne => hothers u (by simp [hu]) hne)
      have he := weight_even w (hothers w (by simp) hw)
      simp [weightSum] at ht ⊢
      omega

theorem even_layers_no_pure_b (C : Code) (hn : C.Nodup)
    (he : ∀ j, W C j % 2=0) : ∀ w ∈ C, 0 < countLetter false w := by
  intro w hw
  apply Nat.pos_of_ne_zero
  intro hw0
  let j := w.length
  have hwL : w ∈ layer C j := mem_layer.mpr ⟨hw,rfl⟩
  have hoth : ∀ u ∈ layer C j, u ≠ w → 0 < countLetter false u := by
    intro u hu hne
    apply Nat.pos_of_ne_zero
    intro hu0
    have hl := (mem_layer.mp hu).2
    exact hne (by rw [no_a_pure_b u hu0,no_a_pure_b w hw0,hl])
  have hodd := mass_odd_unique (layer C j) w (layer_nodup C j hn) hwL hw0 hoth
  have hev := he j
  unfold W at hev
  omega

theorem exact_profile_source_lower_no_pure_a (C : Code) (h K : Nat) (hh : 3 ≤ h) (hK : h<K)
    (hn : C.Nodup) (hna : ∀ w ∈ C, 0 < countLetter true w) (hud : UD C)
    (he : ∀ j, W C j % 2=0)
    (hhead : ∀ j, 2 ≤ j → j ≤ h → W C j=2^(j-1)+2)
    (htail : ∀ j, h<j → j<K → W C j=2^(j-1))
    (hfinal : W C K=3*2^(K-1)) : 2^(h-1) ≤ C.length := by
  exact exact_profile_source_lower C h K hh hK hn
    (fun w hw => ⟨even_layers_no_pure_b C hn he w hw,hna w hw⟩) hud hhead htail hfinal

#print axioms complete
#print axioms spine_suffix_collision
#print axioms high_word_forced
#print axioms balanced_word_forced
#print axioms base_two
#print axioms base_three
#print axioms grow_head
#print axioms grow_tail
#print axioms oriented_source_lower
#print axioms UD_revCode
#print axioms exact_profile_source_lower
#print axioms even_layers_no_pure_b
#print axioms exact_profile_source_lower_no_pure_a
end SpineRigidity30
