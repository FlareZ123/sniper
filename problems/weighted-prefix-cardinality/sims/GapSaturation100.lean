import Std

namespace GapSaturation100
abbrev Word := List Bool
abbrev Code := Word → Prop

def UD (D : Code) : Prop :=
  ∀ xs ys : List Word, (∀ w ∈ xs, D w) → (∀ w ∈ ys, D w) →
    xs.flatten = ys.flatten → xs = ys

def aa (n : Nat) : Word := List.replicate n true
def bb : Word := [false]
def bay (l r : Nat) : Word := aa l ++ bb ++ aa r

def ac : Word → Nat
  | [] => 0
  | true :: w => 1 + ac w
  | false :: w => ac w

def bc : Word → Nat
  | [] => 0
  | true :: w => bc w
  | false :: w => 1 + bc w

def runsFrom : Nat → Word → List Nat
  | n, [] => [n]
  | n, true :: w => runsFrom (n+1) w
  | n, false :: w => n :: runsFrom 0 w

def gapWord : List Nat → Word
  | [] => bb
  | g :: gs => bb ++ aa g ++ gapWord gs

theorem aa_add (m n : Nat) : aa (m+n) = aa m ++ aa n := by
  induction m with
  | zero => simp [aa]
  | succ m ih => rw [Nat.succ_add]; simp [aa, List.replicate_succ] at ih ⊢

theorem runs_word (n : Nat) (w : Word) :
    gapWord (runsFrom n w) = bb ++ aa n ++ w ++ bb := by
  induction w generalizing n with
  | nil => simp [runsFrom, gapWord, bb]
  | cons x w ih =>
    cases x
    · simp [runsFrom, gapWord, ih, aa, bb, List.append_assoc]
    · rw [runsFrom, ih, aa_add]
      simp [aa, List.append_assoc]

theorem runs_sum (n : Nat) (w : Word) : (runsFrom n w).sum = n + ac w := by
  induction w generalizing n with
  | nil => simp [runsFrom, ac]
  | cons x w ih => cases x <;> simp [runsFrom, ac, ih] <;> omega

theorem runs_length (n : Nat) (w : Word) : (runsFrom n w).length = bc w + 1 := by
  induction w generalizing n with
  | nil => simp [runsFrom, bc]
  | cons x w ih => cases x <;> simp [runsFrom, bc, ih] <;> omega

def splitGaps (ss : List (Nat × Nat)) : List Nat := ss.map (fun p => p.1 + p.2)

def factors (l : Nat) : List (Nat × Nat) → List Word
  | [] => [bay l 0]
  | (r,l') :: ss => bay l r :: factors l' ss

theorem factors_word (l : Nat) (ss : List (Nat × Nat)) :
    (factors l ss).flatten = aa l ++ gapWord (splitGaps ss) := by
  induction ss generalizing l with
  | nil => simp [factors, bay, aa, splitGaps, gapWord]
  | cons p ss ih =>
    obtain ⟨r,l'⟩ := p
    simp [factors, ih, splitGaps, gapWord, bay, aa_add, List.append_assoc]

theorem factors_length (l : Nat) (ss : List (Nat × Nat)) :
    (factors l ss).length = ss.length + 1 := by
  induction ss generalizing l with
  | nil => simp [factors]
  | cons p ss ih => obtain ⟨r,l'⟩ := p; simp [factors, ih]

theorem choose_splits (L R : Nat → Prop) (gs : List Nat)
    (h : ∀ g ∈ gs, ∃ l r, L l ∧ R r ∧ l+r=g) :
    ∃ ss : List (Nat × Nat), splitGaps ss = gs ∧
      ∀ p ∈ ss, R p.1 ∧ L p.2 := by
  induction gs with
  | nil => exact ⟨[], rfl, by simp⟩
  | cons g gs ih =>
    obtain ⟨l,r,hl,hr,he⟩ := h g (by simp)
    obtain ⟨ss,hs,hall⟩ := ih (fun x hx => h x (by simp [hx]))
    refine ⟨(r,l)::ss, ?_, ?_⟩
    · change (r+l) :: splitGaps ss = g :: gs
      rw [hs, Nat.add_comm r l, he]
    · intro p hp
      simp only [List.mem_cons] at hp
      rcases hp with rfl | hp
      · exact ⟨hr,hl⟩
      · exact hall p hp

theorem factors_low (D : Code) (L R : Nat → Prop) (m l : Nat)
    (ss : List (Nat × Nat)) (hl : L l) (hr0 : R 0)
    (hss : ∀ p ∈ ss, R p.1 ∧ L p.2)
    (hbudget : l + (splitGaps ss).sum < m)
    (hcover : ∀ i j, L i → R j → i+j < m → D (bay i j)) :
    ∀ w ∈ factors l ss, D w := by
  induction ss generalizing l with
  | nil =>
    intro w hw
    simp [factors] at hw
    subst w
    apply hcover l 0 hl hr0
    simpa [splitGaps] using hbudget
  | cons p ss ih =>
    obtain ⟨r,l'⟩ := p
    have hp := hss (r,l') (by simp)
    have hb : l + (r+l' + (splitGaps ss).sum) < m := by
      simpa [splitGaps] using hbudget
    intro w hw
    simp only [factors, List.mem_cons] at hw
    rcases hw with rfl | hw
    · exact hcover l r hl hp.1 (by omega)
    · exact ih l' hp.2 (fun p h => hss p (by simp [h])) (by omega) w hw

theorem mem_le_sum (gs : List Nat) (g : Nat) (h : g ∈ gs) : g ≤ gs.sum := by
  induction gs with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.mem_cons] at h
    rcases h with rfl | h
    · simp
    · have h' := ih h
      simp; omega

-- Literal mixed-rank saturation, conditional only on the lower bayonet coverage.
theorem mixed_rank_exclusion (D : Code) (L R : Nat → Prop) (m : Nat)
    (hud : UD D) (hb : D bb) (hl0 : L 0) (hr0 : R 0)
    (hsplit : ∀ g < m, ∃ l r, L l ∧ R r ∧ l+r=g)
    (hcover : ∀ i j, L i → R j → i+j < m → D (bay i j))
    (w : Word) (hw : D w) (hmulti : 2 ≤ bc w) : m ≤ ac w := by
  apply Nat.le_of_not_gt
  intro hsmall
  let gs := runsFrom 0 w
  have hsum : gs.sum = ac w := by simpa [gs] using runs_sum 0 w
  have hlen : gs.length = bc w + 1 := runs_length 0 w
  obtain ⟨ss,hss,hall⟩ := choose_splits L R gs (by
    intro g hg
    have hg' := mem_le_sum gs g hg
    exact hsplit g (by omega))
  have hlow := factors_low D L R m 0 ss hl0 hr0 hall (by rw [hss, hsum]; omega) hcover
  have heq : ([bb,w,bb] : List Word).flatten = (factors 0 ss).flatten := by
    rw [factors_word, hss]
    change ([bb,w,bb] : List Word).flatten = aa 0 ++ gapWord (runsFrom 0 w)
    rw [runs_word]
    simp [aa, bb]
  have hs := hud [bb,w,bb] (factors 0 ss) (by
    intro v hv; simp at hv; rcases hv with rfl | rfl | rfl <;> assumption) hlow heq
  have hlen' : ss.length = gs.length := by
    have he := congrArg List.length hss
    simpa [splitGaps] using he
  have hcontra := congrArg List.length hs
  simp [factors_length] at hcontra
  omega

theorem runs_aa (n i : Nat) (w : Word) : runsFrom n (aa i ++ w) = runsFrom (n+i) w := by
  induction i generalizing n with
  | zero => simp [aa]
  | succ i ih =>
    rw [aa, List.replicate_succ, List.cons_append, runsFrom]
    change runsFrom (n+1) (aa i ++ w) = runsFrom (n+(i+1)) w
    rw [ih]; congr 1; omega

theorem bay_runs (i j : Nat) : runsFrom 0 (bay i j) = [i,j] := by
  rw [bay, List.append_assoc, runs_aa]
  simp only [Nat.zero_add, bb, List.cons_append, List.nil_append, runsFrom]
  have he := runs_aa 0 j []
  simpa [List.append_nil, runsFrom] using he

theorem bay_injective {i j i' j' : Nat} (h : bay i j = bay i' j') : i=i' ∧ j=j' := by
  have h' := congrArg (runsFrom 0) h
  simpa [bay_runs] using h'

def LA (D : Code) (i : Nat) : Prop := D (bay i 0)
def RA (D : Code) (j : Nat) : Prop := D (bay 0 j)

theorem axes_unique (D : Code) (hud : UD D) {i j i' j' : Nat}
    (hi : LA D i) (hj : RA D j) (hi' : LA D i') (hj' : RA D j')
    (hs : i+j=i'+j') : i=i' ∧ j=j' := by
  have he : ([bay 0 j,bay i 0] : List Word).flatten = ([bay 0 j',bay i' 0] : List Word).flatten := by
    have he' : aa j ++ aa i = aa j' ++ aa i' := by
      rw [← aa_add, ← aa_add]; congr 1; omega
    simp only [List.flatten_cons,List.flatten_nil,List.append_nil,bay]
    simp only [show aa 0 = [] from rfl, List.nil_append,List.append_nil,List.append_assoc]
    rw [← List.append_assoc (aa j) (aa i), ← List.append_assoc (aa j') (aa i'), he']
  have hl := hud [bay 0 j,bay i 0] [bay 0 j',bay i' 0] (by
    intro w h; simp at h; rcases h with rfl | rfl <;> assumption) (by
    intro w h; simp at h; rcases h with rfl | rfl <;> assumption) he
  have hhead := (List.cons.inj hl).1
  have hjj := (bay_injective hhead).2
  exact ⟨by omega,hjj⟩

-- A16's one-b product induction, reconstructed at the literal word level.
theorem lower_product (D : Code) (hud : UD D) (hb : D bb) (m : Nat)
    (hex : ∀ s < m, ∃ i j, i+j=s ∧ D (bay i j)) (s : Nat) : s ≤ m →
    (∀ i j, i+j=s → D (bay i j) → LA D i ∧ RA D j) ∧
    (s<m → ∀ i j, i+j=s → LA D i → RA D j → D (bay i j)) := by
  induction s using Nat.strongRecOn with
  | ind s ih =>
    intro hsm
    have hz : D (bay 0 0) := by simpa [bay, aa] using hb
    have hprod : ∀ i j, i+j=s → D (bay i j) → LA D i ∧ RA D j := by
      intro i j hsum hw
      by_cases hi : i=0
      · subst i; exact ⟨hz,hw⟩
      by_cases hj : j=0
      · subst j; exact ⟨hw,hz⟩
      obtain ⟨li,ri,he1,hw1⟩ := hex i (by omega)
      obtain ⟨lj,rj,he2,hw2⟩ := hex j (by omega)
      have h1 := (ih i (by omega) (by omega)).1 li ri he1 hw1
      have h2 := (ih j (by omega) (by omega)).1 lj rj he2 hw2
      by_cases hzero : ri+lj=0
      · have e1 : li=i := by omega
        have e2 : rj=j := by omega
        rw [← e1, ← e2]; exact ⟨h1.1,h2.2⟩
      · have hsmall : li+rj < s := by omega
        have hc := (ih (li+rj) hsmall (by omega)).2 (by omega) li rj rfl h1.1 h2.2
        have he : ([bay 0 ri,bay li rj,bay lj 0] : List Word).flatten =
            ([bb,bay i j,bb] : List Word).flatten := by
          have ei : aa ri ++ aa li = aa i := by rw [← aa_add]; congr 1; omega
          have ej : aa rj ++ aa lj = aa j := by rw [← aa_add]; congr 1; omega
          simp only [List.flatten_cons, List.flatten_nil, List.append_nil, bay]
          simp only [show aa 0 = [] from rfl, List.nil_append, List.append_nil, List.append_assoc]
          rw [← List.append_assoc (aa ri) (aa li), ei]
          rw [← List.append_assoc (aa rj) (aa lj), ej]
        have hl := hud [bay 0 ri,bay li rj,bay lj 0] [bb,bay i j,bb] (by
          intro w hw; simp at hw; rcases hw with rfl | rfl | rfl
          · exact h1.2
          · exact hc
          · exact h2.1) (by
          intro w hw; simp at hw; rcases hw with rfl | rfl | rfl <;> assumption) he
        have hh : bay 0 ri = bay 0 0 := by
          rw [show bay 0 0 = bb from rfl]; exact (List.cons.inj hl).1
        have ht : bay lj 0 = bay 0 0 := by
          rw [show bay 0 0 = bb from rfl]; exact (List.cons.inj (List.cons.inj (List.cons.inj hl).2).2).1
        have hri := (bay_injective hh).2
        have hlj := (bay_injective ht).1
        omega
    refine ⟨hprod,?_⟩
    intro hsm i j hsum hi hj
    obtain ⟨i',j',hs',hw'⟩ := hex s hsm
    have hh := hprod i' j' hs' hw'
    obtain ⟨ei,ej⟩ := axes_unique D hud hi hj hh.1 hh.2 (by omega)
    simpa [ei,ej] using hw'

theorem first_deficit_unique (D : Code) (hud : UD D) (hb : D bb) (m : Nat)
    (hex : ∀ s < m, ∃ i j, i+j=s ∧ D (bay i j))
    {i j i' j' : Nat} (hs : i+j=m) (hs' : i'+j'=m)
    (h : D (bay i j)) (h' : D (bay i' j')) : i=i' ∧ j=j' := by
  have p := (lower_product D hud hb m hex m (by omega)).1
  have h1 := p i j hs h
  have h2 := p i' j' hs' h'
  exact axes_unique D hud h1.1 h1.2 h2.1 h2.2 (by omega)

theorem saturation (D : Code) (hud : UD D) (hb : D bb) (m : Nat)
    (hex : ∀ s < m, ∃ i j, i+j=s ∧ D (bay i j))
    (w : Word) (hw : D w) (hmulti : 2 ≤ bc w) : m ≤ ac w := by
  apply mixed_rank_exclusion D (LA D) (RA D) m hud hb
  · simpa [LA,bay,aa] using hb
  · simpa [RA,bay,aa] using hb
  · intro g hg
    obtain ⟨i,j,hs,hw⟩ := hex g hg
    have h := (lower_product D hud hb m hex g (by omega)).1 i j hs hw
    exact ⟨i,j,h.1,h.2,hs⟩
  · intro i j hi hj hs
    exact (lower_product D hud hb m hex (i+j) (by omega)).2 hs i j rfl hi hj
  · exact hw
  · exact hmulti

-- All source words sharing a nontrivial b-trimmed core are unique when b is a codeword.
def bs (n : Nat) : Word := List.replicate n false
def trimPad (n : Nat) (w : Word) (r : Nat) : Word := bs n ++ w ++ bs r

theorem bs_add (m n : Nat) : bs (m+n) = bs m ++ bs n := by
  induction m with
  | zero => simp [bs]
  | succ m ih => rw [Nat.succ_add]; simp [bs,List.replicate_succ] at ih ⊢

theorem flatten_b (n : Nat) : (List.replicate n bb).flatten = bs n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ,bs,bb]

theorem all_pad (D : Code) (hb : D bb) (w : Word) (hw : D w) (n r : Nat) :
    ∀ x ∈ List.replicate n bb ++ [w] ++ List.replicate r bb, D x := by
  intro x hx
  simp only [List.mem_append,List.mem_singleton] at hx
  rcases hx with (h | rfl) | h
  · have he := List.eq_of_mem_replicate h; simpa [he] using hb
  · exact hw
  · have he := List.eq_of_mem_replicate h; simpa [he] using hb

theorem unique_trimmed_core (D : Code) (hud : UD D) (hb : D bb)
    (core : Word) (i j k l : Nat)
    (h1 : D (trimPad i core j)) (h2 : D (trimPad k core l))
    (hn1 : trimPad i core j ≠ bb) (hn2 : trimPad k core l ≠ bb) :
    trimPad i core j = trimPad k core l := by
  let w1 := trimPad i core j
  let w2 := trimPad k core l
  let f1 := List.replicate k bb ++ [w1] ++ List.replicate l bb
  let f2 := List.replicate i bb ++ [w2] ++ List.replicate j bb
  have he : f1.flatten = f2.flatten := by
    simp only [f1,f2,List.flatten_append,List.flatten_cons,List.flatten_nil,List.append_nil,flatten_b,w1,w2,trimPad]
    simp only [List.append_assoc]
    have hki : bs k ++ bs i = bs i ++ bs k := by
      rw [← bs_add, ← bs_add, Nat.add_comm k i]
    have hjl : bs j ++ bs l = bs l ++ bs j := by
      rw [← bs_add, ← bs_add, Nat.add_comm j l]
    rw [← List.append_assoc (bs k) (bs i), ← List.append_assoc (bs i) (bs k), hki, hjl]
  have h := hud f1 f2 (all_pad D hb w1 h1 k l) (all_pad D hb w2 h2 i j) he
  have hf := congrArg (List.filter (fun w : Word => decide (w ≠ bb))) h
  simpa [f1,f2,hn1,hn2,w1,w2] using hf

#print axioms axes_unique
#print axioms lower_product
#print axioms first_deficit_unique
#print axioms saturation
#print axioms unique_trimmed_core
end GapSaturation100
