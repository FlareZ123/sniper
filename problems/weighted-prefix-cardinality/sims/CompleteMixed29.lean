import Std
namespace CompleteMixed29
abbrev Word := List Bool
abbrev Code := Word → Prop
abbrev Factors (C : Code) (fs : List Word) : Prop := ∀ w ∈ fs, C w
abbrev UD (C : Code) : Prop := ∀ fs gs : List Word, Factors C fs → Factors C gs → fs.flatten = gs.flatten → fs = gs
abbrev br (n : Nat) : Word := List.replicate n false
abbrev aa : Word := [true,true]
def one (i j : Nat) : Word := br i ++ [true] ++ br j
def X (i j : Nat) : Word := one i j ++ aa ++ [false]
def Y (i j : Nat) : Word := [false] ++ aa ++ one i j

def Lang (C L R : Code) (w : Word) : Prop :=
  ∃ l fs r, L l ∧ Factors C fs ∧ R r ∧ l ++ fs.flatten ++ r = w

-- The actual local separator properties needed for the collision theorem.
-- They hold for the row-functional aa language with an interior marker.
structure Sep (C L R : Code) : Prop where
  b : C [false]
  pure : C aa
  leftEmpty : L []
  rightEmpty : R []
  rightA : R [true]
  leftSmall : ∀ w, L w → w.count true ≤ 1
  rightSmall : ∀ w, R w → w.count true ≤ 2
  leftNoTerminalA : ∀ n, ¬ L (br n ++ [true])
  noBtoA : ∀ n, ¬ C (br n ++ [true])
  rightShort : ∀ w k, 0 < k → k ≤ 2 → false ∈ w → C (w ++ List.replicate k true) → R w

-- Every distinguished letter lies in a particular token, even in a list
-- allowing empty boundary tokens.
theorem cut_flatten (fs : List Word) (p q : Word) (a : Bool)
    (h : fs.flatten = p ++ a :: q) :
    ∃ pre post l r, fs = pre ++ (l ++ a :: r) :: post ∧
      p = pre.flatten ++ l ∧ q = r ++ post.flatten := by
  induction fs generalizing p with
  | nil => simp at h
  | cons t fs ih =>
    simp only [List.flatten_cons] at h
    rcases List.append_eq_append_iff.mp h with ⟨s,hp,ht⟩ | ⟨s,ht,hq⟩
    · obtain ⟨pre,post,l,r,hfs,hp',hq'⟩ := ih s ht
      exact ⟨t::pre,post,l,r,by simp [hfs],by simp [hp,hp',List.append_assoc],hq'⟩
    · cases s with
      | nil =>
        simp only [List.append_nil] at ht hq
        obtain ⟨pre,post,l,r,hfs,hp',hq'⟩ := ih [] (by simpa using hq.symm)
        exact ⟨t::pre,post,l,r,by simp [hfs],by simp [ht,← hp',List.append_assoc],hq'⟩
      | cons x s =>
        have h' : a = x ∧ q = s ++ fs.flatten := List.cons.inj hq
        obtain ⟨rfl,hq'⟩ := h'
        exact ⟨[],fs,p,s,by simp [ht],by simp,hq'⟩

-- A version identifying the token as left separator, a codeword, or right separator.
theorem cut_language (C L R : Code) (p q : Word) (a : Bool)
    (h : Lang C L R (p ++ a :: q)) :
    (∃ l r, L (l ++ a :: r) ∧ p = l ∧ ∃ fs tail, Factors C fs ∧ R tail ∧ q = r ++ fs.flatten ++ tail) ∨
    (∃ l r left pre post right, L left ∧ Factors C pre ∧ C (l ++ a :: r) ∧ Factors C post ∧ R right ∧
      p = left ++ pre.flatten ++ l ∧ q = r ++ post.flatten ++ right) ∨
    (∃ l r left fs, L left ∧ Factors C fs ∧ R (l ++ a :: r) ∧ p = left ++ fs.flatten ++ l ∧ q = r) := by
  obtain ⟨left,fs,right,hl,hf,hr,he⟩ := h
  have hh : (left :: (fs ++ [right])).flatten = p ++ a :: q := by simpa [List.append_assoc] using he
  obtain ⟨pre,post,l,r,ht,hp,hq⟩ := cut_flatten _ _ _ _ hh
  cases pre with
  | nil =>
    have hp' : left = l ++ a :: r ∧ fs ++ [right] = post := List.cons.inj (by simpa using ht)
    exact Or.inl ⟨l,r,hp'.1 ▸ hl,by simpa using hp,fs,right,hf,hr,by simpa [← hp'.2,List.append_assoc] using hq⟩
  | cons v pre =>
    have h' : left = v ∧ fs ++ [right] = pre ++ (l ++ a :: r) :: post := List.cons.inj (by simpa using ht)
    obtain ⟨rfl,heq⟩ := h'
    rcases List.append_eq_append_iff.mp (show fs ++ [right] = pre ++ ((l ++ a :: r) :: post) from heq) with ⟨s,hpre,hs⟩ | ⟨s,hfs,hs⟩
    · -- selected right token, as the remaining original list is a singleton
      have hs' : s = [] := by
        have hn := congrArg List.length hs
        simp at hn
        exact List.eq_nil_of_length_eq_zero (by omega)
      subst s
      simp at hpre hs
      obtain ⟨heq',hp'⟩ := hs
      subst post
      subst pre
      exact Or.inr (Or.inr ⟨l,r,left,fs,hl,hf,heq' ▸ hr,by simpa [List.append_assoc] using hp,by simpa using hq⟩)
    · cases s with
      | nil =>
        simp at hfs hs
        obtain ⟨heq',hp'⟩ := hs
        subst pre
        subst post
        exact Or.inr (Or.inr ⟨l,r,left,fs,hl,hf,heq' ▸ hr,by simpa [List.append_assoc] using hp,by simpa using hq⟩)
      | cons tok s =>
        have h' := List.cons.inj hs
        obtain ⟨rfl,hpost⟩ := h'
        exact Or.inr (Or.inl ⟨l,r,left,pre,s,right,hl,
          (fun w hw => hf w (by rw [hfs]; simp [hw])),
          hf _ (by rw [hfs]; simp),
          (fun w hw => hf w (by rw [hfs]; simp [hw])),hr,
          by simpa [List.append_assoc] using hp,
          by rw [hpost] at hq; simpa [List.append_assoc] using hq⟩)

-- A pure-b prefix and its suffix consist of pure-b runs.
theorem split_br {p q : Word} {n : Nat} (h : p ++ q = br n) :
    p = br p.length ∧ q = br q.length ∧ p.length + q.length = n := by
  have hb : ∀ x ∈ p ++ q, x = false := by
    intro x hx
    rw [h] at hx
    exact List.eq_of_mem_replicate hx
  exact ⟨List.eq_replicate_of_mem (fun x hx => hb x (List.mem_append_left _ hx)),
         List.eq_replicate_of_mem (fun x hx => hb x (List.mem_append_right _ hx)),
         by simpa using congrArg List.length h⟩

-- Split a prefix of a b-run followed by another word.
theorem prefix_br_or {u v tail : Word} {n : Nat} (h : u ++ v = br n ++ tail) :
    (∃ k, k ≤ n ∧ u = br k ∧ v = br (n-k) ++ tail) ∨
    (∃ t, u = br n ++ t ∧ t ++ v = tail) := by
  rcases List.append_eq_append_iff.mp h with ⟨s,hs,hv⟩ | ⟨s,hu,hv⟩
  · have ⟨hu,hs',hlen⟩ := split_br hs.symm
    exact Or.inl ⟨u.length,by omega,hu,by rw [hv,hs']; congr 2; omega⟩
  · exact Or.inr ⟨s,hu,hv.symm⟩

theorem br_factors (C : Code) (hb : C [false]) (n : Nat) :
    Factors C (List.replicate n [false]) := by
  intro w hw
  have := List.eq_of_mem_replicate hw
  simpa [this] using hb

theorem flatten_br (n : Nat) : (List.replicate n ([false] : Word)).flatten = br n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, ih]

theorem factors_append {C : Code} {xs ys : List Word} (hx : Factors C xs) (hy : Factors C ys) : Factors C (xs ++ ys) := by
  intro w hw
  rcases List.mem_append.mp hw with hx' | hy'
  · exact hx w hx'
  · exact hy w hy'

theorem left_pad {C L R : Code} (h : Sep C L R) (n : Nat) (w : Word)
    (fs : List Word) (r : Word) (hf : Factors C fs) (hr : R r) (he : fs.flatten ++ r = w) : Lang C L R (br n ++ w) := by
  refine ⟨[],List.replicate n [false] ++ fs,r,h.leftEmpty,factors_append (br_factors C h.b n) hf,hr,?_⟩
  simp [List.flatten_append,List.append_assoc,he]

theorem right_pad {C L R : Code} (h : Sep C L R) (n : Nat) (w : Word)
    (l : Word) (fs : List Word) (hl : L l) (hf : Factors C fs) (he : l ++ fs.flatten = w) : Lang C L R (w ++ br n) := by
  refine ⟨l,fs ++ List.replicate n [false],[],hl,factors_append hf (br_factors C h.b n),h.rightEmpty,?_⟩
  simp [List.flatten_append,← List.append_assoc,he]


theorem prefix_ray_cases {r post : Word} {j : Nat}
    (h : r ++ post = br j ++ [true,true,false]) :
    (∃ k, k ≤ j ∧ r = br k) ∨ r = br j ++ [true] ∨ r = br j ++ aa ∨ r = br j ++ [true,true,false] := by
  rcases prefix_br_or h with ⟨k,hk,hr,_⟩ | ⟨t,hr,ht⟩
  · exact Or.inl ⟨k,hk,hr⟩
  · have hlen : t.length ≤ 3 := by
      have hh := congrArg List.length ht
      simp at hh
      omega
    have ht' : t = ([true,true,false] : Word).take t.length := by rw [← ht, List.take_left]
    have hc : t.length = 0 ∨ t.length = 1 ∨ t.length = 2 ∨ t.length = 3 := by omega
    rcases hc with h0 | h1 | h2 | h3
    · exact Or.inl ⟨j,Nat.le_refl j,by rw [hr,ht',h0]; simp⟩
    · exact Or.inr (Or.inl (by rw [hr,ht',h1]; rfl))
    · exact Or.inr (Or.inr (Or.inl (by rw [hr,ht',h2]; rfl)))
    · exact Or.inr (Or.inr (Or.inr (by rw [hr,ht',h3]; rfl)))

theorem count_br (n : Nat) : (br n).count true = 0 := by simp [List.count_replicate]

theorem count_one (i j : Nat) : (one i j).count true = 1 := by simp [one,List.count_append,count_br]

theorem b_mem_br {j : Nat} (hj : 0 < j) : false ∈ br j := by simp [List.mem_replicate]; omega

-- If the missing one-a word has a present right image, the only possible
-- rescue is a genuine three-a codeword starting inside its leading b-run.
theorem right_rescue {C L R : Code} (h : Sep C L R) (i j : Nat) (hj : 0 < j)
    (hm : ¬ Lang C L R (one i j)) (hx : Lang C L R (X i j)) :
    ∃ s, s ≤ i ∧ C (X s j) := by
  have hx' : Lang C L R (br i ++ true :: (br j ++ [true,true,false])) := by
    simpa [X,one,List.append_assoc] using hx
  rcases cut_language C L R _ _ true hx' with ⟨l,r,hl,hp,fs,tail,hf,ht,hq⟩ |
      ⟨l,r,left,pre,post,right,hl,hpre,hc,hpost,hr,hp,hq⟩ | ⟨l,r,left,fs,hl,hf,hr,hp,hq⟩
  · have hsmall := h.leftSmall _ hl
    have hq' : r ++ (fs.flatten ++ tail) = br j ++ [true,true,false] := by simpa [List.append_assoc] using hq.symm
    rcases prefix_ray_cases hq' with ⟨k,hk,hr⟩ | hr | hr | hr
    · exfalso
      apply hm
      have he : l ++ true :: r = one i k := by simp [← hp,hr,one]
      have hn : k+(j-k)=j := by omega
      have hw : one i k ++ br (j-k) = one i j := by
        simp only [one,List.append_assoc,List.replicate_append_replicate,hn]
      rw [← hw]
      apply right_pad h _ _ (l ++ true :: r) [] hl (by simp [Factors])
      simpa using he
    · simp [hr, hp.symm,List.count_append,count_br] at hsmall
    · simp [hr, hp.symm,List.count_append,count_br] at hsmall
    · simp [hr, hp.symm,List.count_append,count_br] at hsmall
  · have hlbr : l = br l.length ∧ l.length ≤ i := by
      have hh : (left ++ pre.flatten) ++ l = br i := hp.symm
      obtain ⟨_,hl',hlen⟩ := split_br hh
      exact ⟨hl',by omega⟩
    have hq' : r ++ (post.flatten ++ right) = br j ++ [true,true,false] := by simpa [List.append_assoc] using hq.symm
    rcases prefix_ray_cases hq' with ⟨k,hk,hr'⟩ | hr' | hr' | hr'
    · exfalso
      apply hm
      have he : left ++ (pre ++ [l ++ true :: r]).flatten = one i k := by
        simp only [List.flatten_append,List.flatten_cons,List.flatten_nil,List.append_nil,hr',one]
        simpa [List.append_assoc] using congrArg (fun w => w ++ true :: br k) hp.symm
      have hn : k+(j-k)=j := by omega
      have hw : one i k ++ br (j-k) = one i j := by simp only [one,List.append_assoc,List.replicate_append_replicate,hn]
      rw [← hw]
      exact right_pad h _ _ left _ hl (factors_append hpre (by simpa [Factors] using hc)) he
    · exfalso
      apply hm
      let w := l ++ true :: br j
      have hb : false ∈ w := by simp [w,b_mem_br hj]
      have hR : R w := h.rightShort w 1 (by decide) (by decide) hb (by simpa [w,hr',List.append_assoc] using hc)
      exact ⟨left,pre,w,hl,hpre,hR,by simpa [w,one,List.append_assoc] using congrArg (fun z => z ++ true :: br j) hp.symm⟩
    · exfalso
      apply hm
      let w := l ++ true :: br j
      have hb : false ∈ w := by simp [w,b_mem_br hj]
      have hR : R w := h.rightShort w 2 (by decide) (by decide) hb (by simpa [w,hr',List.append_assoc] using hc)
      exact ⟨left,pre,w,hl,hpre,hR,by simpa [w,one,List.append_assoc] using congrArg (fun z => z ++ true :: br j) hp.symm⟩
    · exact ⟨l.length,hlbr.2,by simpa [X,one,← hlbr.1,hr',List.append_assoc] using hc⟩
  · have hsmall := h.rightSmall _ hr
    simp [← hq,List.count_append,count_br] at hsmall


theorem suffix_ray_cases {l pre : Word} {i : Nat}
    (h : pre ++ l = [false,true,true] ++ br i) :
    (∃ k, k ≤ i ∧ l = br k) ∨ l = [true] ++ br i ∨ l = aa ++ br i ∨ l = [false,true,true] ++ br i := by
  have hr : l.reverse ++ pre.reverse = br i ++ [true,true,false] := by
    simpa [List.reverse_append, List.reverse_replicate] using congrArg List.reverse h
  rcases prefix_ray_cases hr with ⟨k,hk,hk'⟩ | h' | h' | h'
  · exact Or.inl ⟨k,hk,by simpa [List.reverse_replicate] using congrArg List.reverse hk'⟩
  · exact Or.inr (Or.inl (by simpa [List.reverse_append,List.reverse_replicate] using congrArg List.reverse h'))
  · exact Or.inr (Or.inr (Or.inl (by simpa [List.reverse_append,List.reverse_replicate] using congrArg List.reverse h')))
  · exact Or.inr (Or.inr (Or.inr (by simpa [List.reverse_append,List.reverse_replicate] using congrArg List.reverse h')))

-- A factor prefix immediately before the second a in the left image cannot be ba.
theorem lc_ba_impossible {C L R : Code} (h : Sep C L R) (left : Word) (fs : List Word)
    (hl : L left) (hf : Factors C fs) : left ++ fs.flatten ≠ [false,true] := by
  intro he
  obtain ⟨pre,post,l,r,ht,hp,hq⟩ := cut_flatten (left::fs) [false] [] true (by simpa using he)
  have he' : pre.flatten ++ l = br 1 := hp.symm
  obtain ⟨_,hl',_⟩ := split_br he'
  have hr : r=[] := (List.append_eq_nil_iff.mp hq.symm).1
  cases pre with
  | nil =>
    have heq : left = l ++ [true] := (List.cons.inj (by simpa [hr] using ht)).1
    exact h.leftNoTerminalA l.length (by rwa [← hl',← heq])
  | cons w pre =>
    have heq : fs = pre ++ (l ++ true :: r) :: post := (List.cons.inj (by simpa using ht)).2
    have hc : C (l ++ [true]) := by
      apply hf
      rw [heq,hr]
      simp
    exact h.noBtoA l.length (by rwa [← hl'])

-- If the left image is present the last a belongs to a genuine three-a
-- codeword, with at most one leading b and no more than j trailing b's.
theorem left_rescue {C L R : Code} (h : Sep C L R) (i j : Nat)
    (hm : ¬ Lang C L R (one i j)) (hy : Lang C L R (Y i j)) :
    ∃ d u, d ≤ 1 ∧ u ≤ j ∧ C (br d ++ aa ++ one i u) := by
  have hy' : Lang C L R (([false,true,true] ++ br i) ++ true :: br j) := by
    simpa [Y,one,List.append_assoc] using hy
  rcases cut_language C L R _ _ true hy' with ⟨l,r,hl,hp,fs,tail,hf,ht,hq⟩ |
      ⟨l,r,left,pre,post,right,hl,hpre,hc,hpost,hr,hp,hq⟩ | ⟨l,r,left,fs,hl,hf,hr,hp,hq⟩
  · have hsmall := h.leftSmall _ hl
    simp [← hp,List.count_append,count_br] at hsmall
  · have hr' : r ++ (post.flatten ++ right) = br j := by simpa [List.append_assoc] using hq.symm
    obtain ⟨hbr,_,hlen⟩ := split_br hr'
    have hprefix : (left ++ pre.flatten) ++ l = [false,true,true] ++ br i := hp.symm
    rcases suffix_ray_cases hprefix with ⟨k,hk,hl'⟩ | hl' | hl' | hl'
    · exfalso
      apply hm
      have he : ( (l ++ true :: r) :: post).flatten ++ right = one k j := by
        simp [one,hl',List.append_assoc,hr']
      have hn : i-k+k=i := by omega
      have hw : br (i-k) ++ one k j = one i j := by simp [one,← List.append_assoc,List.replicate_append_replicate,hn]
      rw [← hw]
      exact left_pad h _ _ ((l ++ true :: r) :: post) right (factors_append (xs := [l ++ true :: r]) (by simpa [Factors] using hc) hpost) hr he
    · exfalso
      apply lc_ba_impossible h left pre hl hpre
      rw [hl'] at hprefix
      apply List.append_cancel_right (bs := [true] ++ br i)
      simpa [List.append_assoc] using hprefix
    · exact ⟨0,r.length,by decide,by omega,by rw [hl',hbr] at hc; simpa [one,List.append_assoc] using hc⟩
    · exact ⟨1,r.length,by decide,by omega,by rw [hl',hbr] at hc; simpa [one,List.append_assoc] using hc⟩
  · have hprefix : (left ++ fs.flatten) ++ l = [false,true,true] ++ br i := hp.symm
    rcases suffix_ray_cases hprefix with ⟨k,hk,hl'⟩ | hl' | hl' | hl'
    · exfalso
      apply hm
      have hn : i-k+k=i := by omega
      have hw : br (i-k) ++ one k j = one i j := by simp [one,← List.append_assoc,List.replicate_append_replicate,hn]
      rw [← hw]
      exact left_pad h _ _ [] (l ++ true :: r) (by simp [Factors]) hr (by simp [one,hl',← hq])
    · exfalso
      apply lc_ba_impossible h left fs hl hf
      rw [hl'] at hprefix
      apply List.append_cancel_right (bs := [true] ++ br i)
      simpa [List.append_assoc] using hprefix
    · have hsmall := h.rightSmall _ hr
      simp [hl',List.count_append,count_br] at hsmall
    · have hsmall := h.rightSmall _ hr
      simp [hl',List.count_append,count_br] at hsmall


-- Two hypothetical rescues force a literal ambiguous factorization of C.
theorem rescue_collision {C : Code} (hud : UD C) (hb : C [false]) (haa : C aa)
    (i j d s u : Nat) (hs : s ≤ i) (hu : u ≤ j)
    (hX : C (X s j)) (hY : C (br d ++ aa ++ one i u)) : False := by
  let U := br d ++ aa ++ one i u
  let V := X s j
  let fs : List Word := [U] ++ List.replicate (j-u) [false] ++ [aa,[false]]
  let gs : List Word := List.replicate d [false] ++ [aa] ++ List.replicate (i-s) [false] ++ [V]
  have hf : Factors C fs := by
    apply factors_append
    · apply factors_append
      · simpa [Factors,U] using hY
      · exact br_factors C hb _
    · simp [Factors,haa,hb]
  have hg : Factors C gs := by
    apply factors_append
    · apply factors_append
      · apply factors_append
        · exact br_factors C hb _
        · simpa [Factors] using haa
      · exact br_factors C hb _
    · simpa [Factors,V] using hX
  have hi : i-s+s=i := by omega
  have hj : u+(j-u)=j := by omega
  have he : fs.flatten = gs.flatten := by
    simp only [fs,gs,List.flatten_append,List.flatten_cons,List.flatten_nil,List.append_nil,flatten_br,U,V,X,one,List.append_assoc]
    rw [← List.append_assoc (br (i-s)) (br s), List.replicate_append_replicate,hi]
    rw [← List.append_assoc (br u) (br (j-u)),List.replicate_append_replicate,hj]
  have hEq := hud fs gs hf hg he
  have hcount : U.count true = 3 := by simp [U,one,List.count_append,count_br]
  cases d with
  | zero =>
    have heq : U = aa := List.cons.inj (by simpa [fs,gs] using hEq) |>.1
    rw [heq] at hcount
    contradiction
  | succ d =>
    have heq : U = [false] := List.cons.inj (by simpa [fs,gs,List.replicate_succ] using hEq) |>.1
    rw [heq] at hcount
    contradiction

-- The central missing-row compensation theorem: hypotheses are local separator
-- properties and literal unique decipherability, with no residual-staircase premise.
theorem missing_compensation {C L R : Code} (h : Sep C L R) (hud : UD C)
    (i j : Nat) (hj : 0 < j) (hm : ¬ Lang C L R (one i j)) :
    ¬ Lang C L R (X i j) ∨ ¬ Lang C L R (Y i j) := by
  classical
  by_cases hx : Lang C L R (X i j)
  · right
    intro hy
    obtain ⟨s,hs,hX⟩ := right_rescue h i j hj hm hx
    obtain ⟨d,u,_,hu,hY⟩ := left_rescue h i j hm hy
    exact rescue_collision hud h.b h.pure i j d s u hs hu hX hY
  · exact Or.inl hx

-- Concrete separator definitions and their verified local properties. The
-- row-functional hypothesis needed below is only the stated all-b core restriction.
def actualL (C : Code) (w : Word) : Prop := w = [] ∨ (false ∈ w ∧ C (aa ++ w))
def actualR (C : Code) (w : Word) : Prop :=
  w = [] ∨ w = [true] ∨ ∃ k, 0 < k ∧ k ≤ 2 ∧ false ∈ w ∧ C (w ++ List.replicate k true)

def AllBRestriction (C : Code) : Prop :=
  (∀ n, 0 < n → ¬ C (br n ++ [true])) ∧
  (∀ n, 0 < n → ¬ C (aa ++ br n ++ [true]))

theorem actual_sep {C : Code} (hud : UD C) (hb : C [false]) (haa : C aa)
    (hmax : ∀ w, C w → w.count true ≤ 3) (hrow : AllBRestriction C) : Sep C (actualL C) (actualR C) := by
  refine ⟨hb,haa,Or.inl rfl,Or.inl rfl,Or.inr (Or.inl rfl),?_,?_,?_,?_,?_⟩
  · intro w hw
    rcases hw with rfl | ⟨_,hC⟩
    · decide
    · have h := hmax _ hC
      simp at h
      omega
  · intro w hw
    rcases hw with rfl | rfl | ⟨k,hk,hk2,_,hC⟩
    · decide
    · decide
    · have h := hmax _ hC
      simp [List.count_append] at h
      omega
  · intro n hn
    rcases hn with h | ⟨hm,hc⟩
    · have hlen := congrArg List.length h
      simp at hlen
    · have hn' : 0<n := by
        by_cases h : n=0
        · subst n; simp at hm
        · omega
      exact hrow.2 n hn' hc
  · intro n hc
    cases n with
    | zero =>
      have ha : C [true] := hc
      have he := hud [[true],[true]] [aa] (by simp [Factors,ha]) (by simp [Factors,haa]) (by decide)
      contradiction
    | succ n => exact hrow.1 (n+1) (by omega) hc
  · intro w k hk hk2 hmem hc
    exact Or.inr (Or.inr ⟨k,hk,hk2,hmem,hc⟩)

theorem concrete_missing_compensation {C : Code} (hud : UD C) (hb : C [false]) (haa : C aa)
    (hmax : ∀ w, C w → w.count true ≤ 3) (hrow : AllBRestriction C)
    (i j : Nat) (hj : 0 < j) (hm : ¬ Lang C (actualL C) (actualR C) (one i j)) :
    ¬ Lang C (actualL C) (actualR C) (X i j) ∨ ¬ Lang C (actualL C) (actualR C) (Y i j) :=
  missing_compensation (actual_sep hud hb haa hmax hrow) hud i j hj hm


def initialB (w : Word) : Nat := (w.takeWhile (· == false)).length

theorem initialB_one (i j : Nat) : initialB (one i j) = i := by
  induction i with
  | zero => simp [initialB,one]
  | succ i ih => simp [initialB,one,List.replicate_succ]

theorem one_inj {i j k l : Nat} (h : one i j = one k l) : i=k ∧ j=l := by
  have h1 := congrArg initialB h
  simp only [initialB_one] at h1
  have h2 := congrArg List.length h
  simp [one] at h2
  omega

theorem X_inj {i j k l : Nat} (h : X i j = X k l) : i=k ∧ j=l := by
  apply one_inj
  exact List.append_cancel_right (List.append_cancel_right h)

theorem Y_inj {i j k l : Nat} (h : Y i j = Y k l) : i=k ∧ j=l := by
  apply one_inj
  exact List.append_cancel_left h

def firstAs (w : Word) : Word := (w.dropWhile (· == false)).take 2

theorem firstAs_X (i j : Nat) (hj : 0<j) : firstAs (X i j) = [true,false] := by
  cases j with
  | zero => omega
  | succ j =>
    induction i with
    | zero => simp [firstAs,X,one,List.replicate_succ]
    | succ i ih => simp [firstAs,X,one,List.replicate_succ]

theorem firstAs_Y (i j : Nat) : firstAs (Y i j) = aa := by simp [firstAs,Y]

theorem XY_disjoint {i j k l : Nat} (hj : 0<j) : X i j ≠ Y k l := by
  intro h
  have he := congrArg firstAs h
  rw [firstAs_X _ _ hj,firstAs_Y] at he
  contradiction

noncomputable def chosenImage (C L R : Code) (p : Nat × Nat) : Word := by
  classical
  exact if Lang C L R (X p.1 p.2) then Y p.1 p.2 else X p.1 p.2

theorem chosen_missing {C L R : Code} (h : Sep C L R) (hud : UD C) (p : Nat × Nat)
    (hp : 0<p.2) (hm : ¬ Lang C L R (one p.1 p.2)) : ¬ Lang C L R (chosenImage C L R p) := by
  classical
  by_cases hx : Lang C L R (X p.1 p.2)
  · simp only [chosenImage,hx,ite_eq_left]
    exact (missing_compensation h hud _ _ hp hm).resolve_left (by simpa using hx)
  · simp [chosenImage,hx]

theorem chosen_inj {C L R : Code} {p q : Nat × Nat} (hp : 0<p.2) (hq : 0<q.2)
    (he : chosenImage C L R p = chosenImage C L R q) : p=q := by
  classical
  by_cases hx : Lang C L R (X p.1 p.2) <;> by_cases hy : Lang C L R (X q.1 q.2)
  · have h := Y_inj (by simpa [chosenImage,hx,hy] using he)
    exact Prod.ext h.1 h.2
  · have h : Y p.1 p.2 = X q.1 q.2 := by simpa [chosenImage,hx,hy] using he
    exact False.elim (XY_disjoint hq h.symm)
  · have h : X p.1 p.2 = Y q.1 q.2 := by simpa [chosenImage,hx,hy] using he
    exact False.elim (XY_disjoint hp h)
  · have h := X_inj (by simpa [chosenImage,hx,hy] using he)
    exact Prod.ext h.1 h.2

-- A minimal representative has no leading pair of a's and ends in b.
def Rank3Row (s : Nat) (w : Word) : Prop :=
  w.count true=3 ∧ w.count false=s ∧ w.take 2 ≠ aa ∧ w.getLast? = some false

theorem rank3_X (i j : Nat) (hj : 0<j) : Rank3Row (i+j+1) (X i j) := by
  refine ⟨?_,?_,?_,?_⟩
  · simp [X,one,List.count_append,count_br]
  · simp [X,one,List.count_append]
    omega
  · cases i with
    | zero => cases j with
      | zero => omega
      | succ j => simp [X,one,List.replicate_succ]
    | succ i => cases i <;> simp [X,one,List.replicate_succ]
  · simp [X]

theorem rank3_Y (i j : Nat) (hj : 0<j) : Rank3Row (i+j+1) (Y i j) := by
  refine ⟨?_,?_,?_,?_⟩
  · simp [Y,one,List.count_append,count_br]
  · simp [Y,one,List.count_append]
  · simp [Y]
  · unfold Y one
    simp only [← List.append_assoc]
    rw [List.getLast?_append]
    simp [List.getLast?_replicate, show j ≠ 0 by omega]

theorem chosen_rank3 {C L R : Code} (p : Nat × Nat) (hp : 0<p.2) : Rank3Row (p.1+p.2+1) (chosenImage C L R p) := by
  classical
  by_cases hx : Lang C L R (X p.1 p.2)
  · simpa [chosenImage,hx] using rank3_Y p.1 p.2 hp
  · simpa [chosenImage,hx] using rank3_X p.1 p.2 hp

-- Literal exhaustive word enumerator, used only to define finite cardinalities;
-- the proof of the inequality is symbolic for all s, not finite testing.
def words : Nat → List Word
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

theorem words_spec (n : Nat) (w : Word) : w ∈ words n ↔ w.length=n := by
  induction n generalizing w with
  | zero => simp [words]
  | succ n ih =>
    cases w with
    | nil => simp [words,List.mem_map]
    | cons b w => cases b <;> simp [words,List.mem_map,ih]

theorem count_length (w : Word) : w.count true + w.count false = w.length := by
  induction w with
  | nil => decide
  | cons x w ih => cases x <;> simp <;> omega

theorem nodup_map_on {α β : Type} {xs : List α} (f : α → β) (hn : xs.Nodup)
    (hi : ∀ a∈xs, ∀ b∈xs, f a = f b → a=b) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih hn.2 (fun x hx y hy => hi x (by simp [hx]) y (by simp [hy]))⟩
    intro hm
    obtain ⟨b,hb,hb'⟩ := List.mem_map.mp hm
    have he := hi b (by simp [hb]) a (by simp) hb'
    exact hn.1 (he ▸ hb)

theorem words_nodup (n : Nat) : (words n).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    rw [words,List.nodup_append]
    refine ⟨nodup_map_on _ ih (by simp),nodup_map_on _ ih (by simp),?_⟩
    intro x hx y hy he
    obtain ⟨u,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨v,_,rfl⟩ := List.mem_map.mp hy
    exact Bool.noConfusion (List.cons.inj he).1

noncomputable def oneRows (C L R : Code) (s : Nat) : List (Nat × Nat) := by
  classical
  exact ((List.range s).map (fun i => (i,s-i))).filter (fun p => decide (¬ Lang C L R (one p.1 p.2)))

noncomputable def threeRows (C L R : Code) (s : Nat) : List Word := by
  classical
  exact (words (s+3)).filter (fun w => decide (Rank3Row s w ∧ ¬ Lang C L R w))

theorem oneRows_spec {C L R : Code} {s : Nat} {p : Nat × Nat} (hp : p ∈ oneRows C L R s) :
    p.1+p.2=s ∧ 0<p.2 ∧ ¬ Lang C L R (one p.1 p.2) := by
  classical
  obtain ⟨hm,ha⟩ := List.mem_filter.mp hp
  obtain ⟨i,hi,he⟩ := List.mem_map.mp hm
  have hi' := List.mem_range.mp hi
  subst p
  simp at ha
  exact ⟨by omega,by omega,ha⟩

theorem oneRows_nodup (C L R : Code) (s : Nat) : (oneRows C L R s).Nodup := by
  classical
  unfold oneRows
  apply List.Nodup.sublist List.filter_sublist
  exact nodup_map_on (fun i : Nat => (i,s-i)) List.nodup_range (fun a _ b _ he => congrArg Prod.fst he)

theorem threeRows_spec {C L R : Code} {s : Nat} {w : Word} :
    w ∈ threeRows C L R s ↔ Rank3Row s w ∧ ¬ Lang C L R w := by
  classical
  change w ∈ (words (s+3)).filter _ ↔ _
  rw [List.mem_filter,words_spec]
  simp only [decide_eq_true_eq]
  constructor
  · exact And.right
  · intro h
    have hh := count_length w
    have h1 := h.1.1
    have h2 := h.1.2.1
    exact ⟨by omega,h⟩

-- Fully symbolic, kernel-checked coefficient inequality M3[s+1] >= M1[s].
theorem compensation_count {C L R : Code} (h : Sep C L R) (hud : UD C) (s : Nat) :
    (oneRows C L R s).length ≤ (threeRows C L R (s+1)).length := by
  classical
  let rs := oneRows C L R s
  let f := chosenImage C L R
  have hn : (rs.map f).Nodup := nodup_map_on _ (oneRows_nodup C L R s) (fun a ha b hb he => chosen_inj (oneRows_spec ha).2.1 (oneRows_spec hb).2.1 he)
  have hs : rs.map f ⊆ threeRows C L R (s+1) := by
    intro w hw
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hw
    obtain ⟨hdeg,hpos,hm⟩ := oneRows_spec hp
    apply threeRows_spec.mpr
    refine ⟨?_,chosen_missing h hud p hpos hm⟩
    simpa [f,hdeg] using chosen_rank3 (C:=C) (L:=L) (R:=R) p hpos
  simpa [rs] using hn.length_le_of_subset hs

theorem concrete_compensation_count {C : Code} (hud : UD C) (hb : C [false]) (haa : C aa)
    (hmax : ∀ w, C w → w.count true ≤ 3) (hrow : AllBRestriction C) (s : Nat) :
    (oneRows C (actualL C) (actualR C) s).length ≤
    (threeRows C (actualL C) (actualR C) (s+1)).length :=
  compensation_count (actual_sep hud hb haa hmax hrow) hud s


theorem oneRows_iff {C L R : Code} {s : Nat} {p : Nat × Nat} :
    p ∈ oneRows C L R s ↔ p.1+p.2=s ∧ 0<p.2 ∧ ¬ Lang C L R (one p.1 p.2) := by
  classical
  constructor
  · exact oneRows_spec
  · intro ⟨he,hpos,hm⟩
    apply List.mem_filter.mpr
    refine ⟨List.mem_map.mpr ⟨p.1,List.mem_range.mpr (by omega),?_⟩,by simp [hm]⟩
    exact Prod.ext rfl (by omega)

theorem threeRows_nodup (C L R : Code) (s : Nat) : (threeRows C L R s).Nodup := by
  classical
  unfold threeRows
  exact List.Nodup.sublist List.filter_sublist (words_nodup _)

-- Missing one-a minimal representatives must end in b; when the a is
-- terminal, the literal word is always in the language by R={a,...}.
theorem terminalA_present {C L R : Code} (h : Sep C L R) (i : Nat) : Lang C L R (one i 0) := by
  exact ⟨[],List.replicate i [false],[true],h.leftEmpty,br_factors C h.b _,h.rightA,by simp [one]⟩

-- Exact phase-row uniqueness formulation on lists of codewords with both
-- endpoint factors containing b. Internal pure-aa factors are permitted.
def trimA (w : Word) : Word := ((w.dropWhile (· == true)).reverse.dropWhile (· == true)).reverse
def phase (w : Word) : Nat := (w.takeWhile (· == true)).length % 2
def EndpointsB (fs : List Word) : Prop :=
  ∃ x y, fs.head?=some x ∧ fs.getLast?=some y ∧ false∈x ∧ false∈y

def RowUnique (C : Code) : Prop :=
  ∀ fs gs : List Word, Factors C fs → Factors C gs → EndpointsB fs → EndpointsB gs →
    trimA fs.flatten = trimA gs.flatten → phase fs.flatten = phase gs.flatten → fs=gs

theorem trim_b (n : Nat) : trimA (br n) = br n := by
  simp [trimA,List.reverse_replicate]

theorem phase_b (n : Nat) : phase (br n) = 0 := by
  simp [phase]

theorem trim_b_a (n : Nat) (hn : 0<n) : trimA (br n ++ [true]) = br n := by
  cases n with
  | zero => omega
  | succ n => simp [trimA,List.replicate_succ,List.reverse_append,List.reverse_replicate,List.dropWhile_append]

theorem phase_b_a (n : Nat) (hn : 0<n) : phase (br n ++ [true]) = 0 := by
  cases n with
  | zero => omega
  | succ n => simp [phase,List.replicate_succ]

theorem trim_aa_b_a (n : Nat) (hn : 0<n) : trimA (aa ++ br n ++ [true]) = br n := by
  simpa [trimA,List.append_assoc] using trim_b_a n hn

theorem phase_aa_b_a (n : Nat) (hn : 0<n) : phase (aa ++ br n ++ [true]) = 0 := by
  cases n with
  | zero => omega
  | succ n => simp [phase,List.replicate_succ]

theorem row_forbids {C : Code} (h : RowUnique C) (hb : C [false]) (n : Nat) (hn : 0<n)
    (w : Word) (hc : C w) (hm : false∈w) (ht : trimA w=br n) (hp : phase w=0)
    (ha : 0<w.count true) : False := by
  have he1 : EndpointsB [w] := ⟨w,w,by simp,by simp,hm,hm⟩
  have he2 : EndpointsB (List.replicate n ([false] : Word)) :=
    ⟨[false],[false],by simp [List.head?_replicate,show n≠0 by omega],by simp [List.getLast?_replicate,show n≠0 by omega],by simp,by simp⟩
  have he := h [w] (List.replicate n [false]) (by simpa [Factors] using hc) (br_factors C hb n) he1 he2
    (by simpa [flatten_br,trim_b] using ht) (by simpa [flatten_br,phase_b] using hp)
  have hcnt := congrArg (fun fs : List Word => fs.flatten.count true) he
  simp [count_br] at hcnt
  omega

theorem row_allB {C : Code} (h : RowUnique C) (hb : C [false]) : AllBRestriction C := by
  refine ⟨?_,?_⟩
  · intro n hn hc
    exact row_forbids h hb n hn _ hc (by simp [b_mem_br hn]) (trim_b_a n hn) (phase_b_a n hn) (by simp [List.count_append,count_br])
  · intro n hn hc
    exact row_forbids h hb n hn _ hc (by simp [b_mem_br hn]) (trim_aa_b_a n hn) (phase_aa_b_a n hn) (by simp [List.count_append,count_br])

-- Final literal theorem under exactly the row-functional phase condition.
theorem phase_compensation_count {C : Code} (hud : UD C) (hb : C [false]) (haa : C aa)
    (hmax : ∀ w, C w → w.count true ≤ 3) (hrow : RowUnique C) (s : Nat) :
    (oneRows C (actualL C) (actualR C) s).length ≤
    (threeRows C (actualL C) (actualR C) (s+1)).length :=
  concrete_compensation_count hud hb haa hmax (row_allB hrow hb) s

#print axioms cut_flatten
#print axioms cut_language
#print axioms right_rescue
#print axioms left_rescue
#print axioms rescue_collision
#print axioms missing_compensation
#print axioms actual_sep
#print axioms concrete_missing_compensation
#print axioms compensation_count
#print axioms concrete_compensation_count
#print axioms oneRows_iff
#print axioms threeRows_nodup
#print axioms terminalA_present
#print axioms row_allB
#print axioms phase_compensation_count
end CompleteMixed29
