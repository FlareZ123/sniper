import Horizon80

namespace Frozen80.SeedCube

abbrev State (q : Nat) := List (Fin q) × List (Fin q)

def word (s : State q) : List (Fin q) := s.1 ++ s.2

def diff (s : State q) (c : Fin q) : Int := (s.1.count c : Int) - s.2.count c

def Balanced (base : Fin q → Int) (s : State q) : Prop :=
  ∀ c, base c ≤ diff s c ∧ diff s c ≤ base c + 1

def step (base : Fin q → Int) (s : State q) (x : Fin q) : State q :=
  if diff s x = base x then (s.1 ++ [x], s.2) else (s.1, x :: s.2)

def signature (base : Fin q → Int) (s : State q) : List Bool :=
  List.ofFn fun c : Fin q => decide (diff s c = base c)

def masks : Nat → List (List Bool)
  | 0 => [[]]
  | k+1 => (masks k).map (false :: ·) ++ (masks k).map (true :: ·)

theorem masks_length (q : Nat) : (masks q).length = 2^q := by
  induction q with
  | zero => rfl
  | succ q ih => simp [masks, ih, Nat.pow_succ]; omega

theorem mem_masks (l : List Bool) : l ∈ masks l.length := by
  induction l with
  | nil => simp [masks]
  | cons c l ih => cases c <;> simp [masks, ih]

theorem signature_mem (base : Fin q → Int) (s : State q) : signature base s ∈ masks q := by
  have h := mem_masks (signature base s)
  simpa [signature] using h

theorem signature_count (base : Fin q → Int) (s t : State q) (hs : Balanced base s)
    (ht : Balanced base t) (he : signature base s = signature base t) (c : Fin q) :
    diff s c = diff t c := by
  have hh := congrArg (fun l : List Bool => l[c.val]?) he
  have hc : (diff s c = base c) ↔ (diff t c = base c) := by
    simpa [signature, List.getElem?_ofFn, c.isLt] using hh
  have hsc := hs c
  have htc := ht c
  by_cases h : diff s c = base c
  · have h' := hc.mp h
    omega
  · have h' : diff t c ≠ base c := fun ht' => h (hc.mpr ht')
    omega

theorem step_word (base : Fin q → Int) (s : State q) (x : Fin q) :
    word (step base s x) = s.1 ++ x :: s.2 := by
  by_cases h : diff s x = base x <;> simp [step, word, h, List.append_assoc]

theorem step_balanced (base : Fin q → Int) (s : State q) (x : Fin q)
    (hs : Balanced base s) : Balanced base (step base s x) := by
  intro c
  have hb := hs c
  by_cases e : x = c
  · subst c
    by_cases h : diff s x = base x
    · rw [step, ite_eq_left h]
      simp [diff, List.count_append] at h hb ⊢
      omega
    · rw [step, ite_eq_right h]
      simp [diff] at h hb ⊢
      omega
  · by_cases h : diff s x = base x
    · rw [step, ite_eq_left h]
      simpa [diff, List.count_append, List.count_cons, e] using hb
    · rw [step, ite_eq_right h]
      simpa [diff, List.count_cons, e] using hb

-- A strict predecessor need not have occurred chronologically. It can be
-- any shorter pair of an initial left prefix and an initial right suffix.
def Past (s t : State q) : Prop :=
  ∃ a b, t.1 = s.1 ++ a ∧ t.2 = b ++ s.2 ∧ 0 < a.length + b.length

theorem past_trans {s t u : State q} (hst : Past s t) (htu : Past t u) : Past s u := by
  obtain ⟨a,b,ha,hb,hp⟩ := hst
  obtain ⟨c,d,hc,hd,hq⟩ := htu
  refine ⟨a++c,d++b,?_,?_,?_⟩
  · simp [hc,ha,List.append_assoc]
  · simp [hd,hb,List.append_assoc]
  · simp; omega

theorem step_past (base : Fin q → Int) (s : State q) (x : Fin q) : Past s (step base s x) := by
  by_cases h : diff s x = base x
  · exact ⟨[x],[],by simp [step,h],by simp [step,h],by simp⟩
  · exact ⟨[],[x],by simp [step,h],by simp [step,h],by simp⟩

theorem past_equal_square (base : Fin q → Int) {s t : State q}
    (hs : Balanced base s) (ht : Balanced base t) (hp : Past s t)
    (he : signature base s = signature base t) : Square (word t) := by
  obtain ⟨a,b,ha,hb,hlen⟩ := hp
  have hperm : a.Perm b := by
    apply List.perm_iff_count.mpr
    intro c
    have hc := signature_count base s t hs ht he c
    simp [diff,ha,hb,List.count_append] at hc
    omega
  have hne : a ≠ [] := by
    intro h
    have hv := hperm.length_eq
    simp [h] at hv hlen
    omega
  exact ⟨s.1,a,b,s.2,hne,hperm,by simp [word,ha,hb,List.append_assoc]⟩

theorem current_not_past (base : Fin q → Int) (s : State q) (past : List (State q))
    (hs : Balanced base s) (hp : ∀ t ∈ past, Past t s ∧ Balanced base t)
    (hsafe : Safe (word s)) : signature base s ∉ past.map (signature base) := by
  intro hm
  obtain ⟨t,ht,he⟩ := List.mem_map.mp hm
  exact hsafe (past_equal_square base (hp t ht).2 hs (hp t ht).1 he)

-- Full game-level bound: every additional move consumes another signature.
-- The initial list of exclusions may contain arbitrary virtual predecessors.
theorem survive_bound (base : Fin q → Int) (s : State q) (past : List (State q))
    (hs : Balanced base s) (hp : ∀ t ∈ past, Past t s ∧ Balanced base t)
    (hn : (past.map (signature base)).Nodup) (h : Nat)
    (hv : Survive (fun _ : Fin q => True) h (word s)) :
    past.length + 1 + h ≤ 2^q := by
  induction h generalizing s past with
  | zero =>
    have hsafe := survive_safe hv
    have hnew : ((s::past).map (signature base)).Nodup := by
      exact List.nodup_cons.mpr ⟨current_not_past base s past hs hp hsafe,hn⟩
    have hsub : (s::past).map (signature base) ⊆ masks q := by
      intro l hl
      obtain ⟨t,_,rfl⟩ := List.mem_map.mp hl
      exact signature_mem base t
    have hlen := hnew.length_le_of_subset hsub
    simpa [masks_length,Nat.add_comm] using hlen
  | succ h ih =>
    have hsafe := survive_safe hv
    have hnew : ((s::past).map (signature base)).Nodup := by
      exact List.nodup_cons.mpr ⟨current_not_past base s past hs hp hsafe,hn⟩
    obtain ⟨x,_,hx⟩ := hv.2 s.1 s.2 rfl
    let t := step base s x
    have hpt : Past s t := step_past base s x
    have hbt : Balanced base t := step_balanced base s x hs
    have hpp : ∀ u ∈ s::past, Past u t ∧ Balanced base u := by
      intro u hu
      rcases List.mem_cons.mp hu with rfl | hu
      · exact ⟨hpt,hs⟩
      · exact ⟨past_trans (hp u hu).1 hpt,(hp u hu).2⟩
    have ht : Survive (fun _ : Fin q => True) h (word t) := by
      simpa [t,step_word] using hx
    have hb := ih t (s::past) hbt hpp hnew ht
    simp at hb
    omega

-- Explicit virtual predecessors for four distinct letters.
def past4 (a b c d : Fin q) : List (State q) :=
  [([],[]), ([],[d]), ([],[c,d]), ([a],[]), ([a],[d]),
   ([a],[c,d]), ([a,b],[]), ([a,b],[d])]

def base4 (c d x : Fin q) : Int := if x=c ∨ x=d then -1 else 0

-- Unused simp inputs in the finite case analysis do not affect kernel trust.
set_option linter.unusedSimpArgs false in
theorem four_seed {a b c d : Fin q} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) (h : Nat)
    (hv : Survive (fun _ : Fin q => True) h [a,b,c,d]) : 9+h ≤ 2^q := by
  let s : State q := ([a,b],[c,d])
  let base := base4 c d
  let p := past4 a b c d
  have hs : Balanced base s := by
    intro x
    by_cases hxa : x=a <;> by_cases hxb : x=b <;> by_cases hxc : x=c <;> by_cases hxd : x=d <;>
      simp_all [base,s,base4,diff,List.count_cons,Ne.symm] <;> omega
  have hp : ∀ t ∈ p, Past t s ∧ Balanced base t := by
    intro t ht
    simp only [p,past4,List.mem_cons,List.not_mem_nil,or_false] at ht
    rcases ht with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    all_goals constructor
    all_goals first
      | exact ⟨[a,b],[c,d],rfl,rfl,by simp⟩
      | exact ⟨[a,b],[c],rfl,rfl,by simp⟩
      | exact ⟨[a,b],[],rfl,rfl,by simp⟩
      | exact ⟨[b],[c,d],rfl,rfl,by simp⟩
      | exact ⟨[b],[c],rfl,rfl,by simp⟩
      | exact ⟨[b],[],rfl,rfl,by simp⟩
      | exact ⟨[],[c,d],rfl,rfl,by simp⟩
      | exact ⟨[],[c],rfl,rfl,by simp⟩
      | (intro x; by_cases hxa : x=a <;> by_cases hxb : x=b <;> by_cases hxc : x=c <;> by_cases hxd : x=d <;>
          simp_all [base,base4,diff,List.count_cons,Ne.symm] <;> omega)
  have hn : (p.map (signature base)).Nodup := by
    simp only [p,past4,List.map_cons,List.map_nil,List.nodup_cons,List.mem_cons,List.not_mem_nil,or_false,not_or,not_false_eq_true,and_true]
    repeat' constructor
    all_goals intro he
    all_goals first
      | (have hh := congrArg (fun l : List Bool => l[a.val]?) he; simp [signature,List.getElem?_ofFn,a.isLt,base,base4,diff,List.count_cons,hab,hac,had,hbc,hbd,hcd,Ne.symm] at hh; done)
      | (have hh := congrArg (fun l : List Bool => l[b.val]?) he; simp [signature,List.getElem?_ofFn,b.isLt,base,base4,diff,List.count_cons,hab,hac,had,hbc,hbd,hcd,Ne.symm] at hh; done)
      | (have hh := congrArg (fun l : List Bool => l[c.val]?) he; simp [signature,List.getElem?_ofFn,c.isLt,base,base4,diff,List.count_cons,hab,hac,had,hbc,hbd,hcd,Ne.symm] at hh; done)
      | (have hh := congrArg (fun l : List Bool => l[d.val]?) he; simp [signature,List.getElem?_ofFn,d.isLt,base,base4,diff,List.count_cons,hab,hac,had,hbc,hbd,hcd,Ne.symm] at hh; done)
  have ht := survive_bound base s p hs hp hn h (by simpa [word,s] using hv)
  simpa [p,past4] using ht

-- Explicit virtual predecessors for the repeated seed [a,b,c,d,c].
def past5 (a b c d : Fin q) : List (State q) :=
  [([a,b,c],[c]), ([a,b],[d,c]), ([a,b],[c]), ([a],[d,c]),
   ([a],[c]), ([a],[]), ([],[d,c]), ([],[c]), ([],[])]

def base5 (a b c d x : Fin q) : Int := diff ([a,b,c],[d,c]) x - (if x=d then 0 else 1)

-- Unused simp inputs in the finite case analysis do not affect kernel trust.
set_option linter.unusedSimpArgs false in
theorem five_seed {a b c d : Fin q} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) (h : Nat)
    (hv : Survive (fun _ : Fin q => True) h [a,b,c,d,c]) : 10+h ≤ 2^q := by
  let s : State q := ([a,b,c],[d,c])
  let base := base5 a b c d
  let p := past5 a b c d
  have hs : Balanced base s := by
    intro x
    by_cases hxa : x=a <;> by_cases hxb : x=b <;> by_cases hxc : x=c <;> by_cases hxd : x=d <;>
      simp_all [base,s,base5,diff,List.count_cons,Ne.symm] <;> omega
  have hp : ∀ t ∈ p, Past t s ∧ Balanced base t := by
    intro t ht
    simp only [p,past5,List.mem_cons,List.not_mem_nil,or_false] at ht
    rcases ht with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    all_goals constructor
    all_goals first
      | exact ⟨[],[d],rfl,rfl,by simp⟩
      | exact ⟨[c],[],rfl,rfl,by simp⟩
      | exact ⟨[c],[d],rfl,rfl,by simp⟩
      | exact ⟨[b,c],[],rfl,rfl,by simp⟩
      | exact ⟨[b,c],[d],rfl,rfl,by simp⟩
      | exact ⟨[b,c],[d,c],rfl,rfl,by simp⟩
      | exact ⟨[a,b,c],[],rfl,rfl,by simp⟩
      | exact ⟨[a,b,c],[d],rfl,rfl,by simp⟩
      | exact ⟨[a,b,c],[d,c],rfl,rfl,by simp⟩
      | (intro x; by_cases hxa : x=a <;> by_cases hxb : x=b <;> by_cases hxc : x=c <;> by_cases hxd : x=d <;>
          simp_all [base,base5,diff,List.count_cons,Ne.symm] <;> omega)
  have hn : (p.map (signature base)).Nodup := by
    simp only [p,past5,List.map_cons,List.map_nil,List.nodup_cons,List.mem_cons,List.not_mem_nil,or_false,not_or,not_false_eq_true,and_true]
    repeat' constructor
    all_goals intro he
    all_goals first
      | (have hh := congrArg (fun l : List Bool => l[a.val]?) he; simp [signature,List.getElem?_ofFn,a.isLt,base,base5,diff,List.count_cons,hab,hac,had,hbc,hbd,hcd,Ne.symm] at hh; done)
      | (have hh := congrArg (fun l : List Bool => l[b.val]?) he; simp [signature,List.getElem?_ofFn,b.isLt,base,base5,diff,List.count_cons,hab,hac,had,hbc,hbd,hcd,Ne.symm] at hh; done)
      | (have hh := congrArg (fun l : List Bool => l[c.val]?) he; simp [signature,List.getElem?_ofFn,c.isLt,base,base5,diff,List.count_cons,hab,hac,had,hbc,hbd,hcd,Ne.symm] at hh; done)
      | (have hh := congrArg (fun l : List Bool => l[d.val]?) he; simp [signature,List.getElem?_ofFn,d.isLt,base,base5,diff,List.count_cons,hab,hac,had,hbc,hbd,hcd,Ne.symm] at hh; done)
  have ht := survive_bound base s p hs hp hn h (by simpa [word,s] using hv)
  simpa [p,past5] using ht

-- A five-move adaptive prefix guarantees the stronger bound uniformly.
-- q=3 is deliberately excluded: its exact first-loss horizon is 5.
theorem universal_upper (q : Nat) (hq : 4 ≤ q) :
    ¬ Survive (fun _ : Fin q => True) (2^q-4) [] := by
  intro hv
  have hpow : 16 ≤ 2^q := Nat.pow_le_pow_right (by decide : 0 < 2) hq
  let h := 2^q-9
  have he : h+5 = 2^q-4 := by dsimp [h]; omega
  rw [← he] at hv
  obtain ⟨a,_,h1⟩ := hv.2 [] [] rfl
  obtain ⟨c,_,h2⟩ := h1.2 [a] [] rfl
  obtain ⟨b,_,h3⟩ := h2.2 [a] [c] rfl
  have hac := safe_pair_ne (survive_safe h2)
  have hab := safe_pair_ne (safe_factor (a:=[]) (b:=[c]) (survive_safe h3))
  have hbc := safe_pair_ne (safe_factor (a:=[a]) (b:=[]) (survive_safe h3))
  obtain ⟨x,_,h4⟩ := h3.2 [a] [b,c] rfl
  have hax := safe_pair_ne (safe_factor (a:=[]) (b:=[b,c]) (survive_safe h4))
  have hxb := safe_pair_ne (safe_factor (a:=[a]) (b:=[c]) (survive_safe h4))
  by_cases hxc : x = c
  · subst x
    obtain ⟨y,_,h5⟩ := h4.2 [a] [c,b,c] rfl
    have hay := safe_pair_ne (safe_factor (a:=[]) (b:=[c,b,c]) (survive_safe h5))
    have hyc := safe_pair_ne (safe_factor (a:=[a]) (b:=[b,c]) (survive_safe h5))
    have hyb : y ≠ b := by
      intro hy
      subst y
      exact survive_safe h5 ⟨[a],[b,c],[b,c],[],by simp,List.Perm.refl _,rfl⟩
    have hf := five_seed hay hac hab hyc hyb hbc.symm h h5
    dsimp [h] at hf
    omega
  · have hf := four_seed hax hab hac hxb hxc hbc (h+1) h4
    dsimp [h] at hf
    omega

#print axioms past_equal_square
#print axioms survive_bound
#print axioms four_seed
#print axioms five_seed
#print axioms universal_upper

end Frozen80.SeedCube
