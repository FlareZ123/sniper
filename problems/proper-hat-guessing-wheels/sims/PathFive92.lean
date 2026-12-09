import PathUpper9

namespace PathFive92
open PathUpper9

abbrev C := Fin 8

-- The literal arbitrary-list four-path obstruction, not a symmetry restriction.
theorem initial8 (F : End 8) (hF : ∀ b, (F b).length ≤ 2) (b : C) :
    (init F b).Nodup ∧ 5 ≤ (init F b).length := by
  refine ⟨List.Pairwise.filter _ (List.nodup_finRange _), ?_⟩
  have sub : List.finRange 8 ⊆ [b] ++ F b ++ init F b := by
    intro a ha
    by_cases h : a = b
    · simp [h]
    by_cases hf : a ∈ F b
    · simp [hf]
    simp [init,h,hf,List.mem_finRange]
  have hc := (List.nodup_finRange 8).length_le_of_subset sub
  simp only [List.length_finRange,List.length_append,List.length_cons,List.length_nil] at hc
  have hh := hF b
  omega

theorem atMostThree (F : End 8) (G : Rule 8)
    (hF : ∀ b, (F b).length ≤ 2) (hG : ∀ a c, (G a c).length ≤ 2) (c : C) :
    (bad (init F) G c).length ≤ 3 := by
  have hc := double_count (bad (init F) G c) (init F) (fun a => G a c)
    (List.Pairwise.filter _ (List.nodup_finRange _))
    (fun b => (initial8 F hF b).1) (fun b _ => (initial8 F hF b).2)
    (fun a => hG a c) (by
      intro b hb a ha
      have hh : b ≠ c ∧ ∀ a, a ∈ init F b → b ∈ G a c := by
        simpa [bad,List.mem_finRange] using hb
      exact hh.2 a ha)
  omega

def propPairs : List (C × C) :=
  (List.finRange 8).flatMap (fun c => ((List.finRange 8).filter (fun b => decide (b ≠ c))).map (fun b => (b,c)))

theorem propPairs_facts : propPairs.Nodup ∧ propPairs.length = 56 := by decide

def leftPairs (F : End 8) (G : Rule 8) : List (C × C) :=
  (List.finRange 8).flatMap (fun c => (bad (init F) G c).map (fun b => (b,c)))

def rightPairs (L : End 8) (H : Rule 8) : List (C × C) :=
  (List.finRange 8).flatMap (fun b => (bad (init L) (fun d a => H a d) b).map (fun c => (b,c)))

theorem path4_losing (F L : End 8) (G H : Rule 8)
    (hF : ∀ b, (F b).length ≤ 2) (hL : ∀ c, (L c).length ≤ 2)
    (hG : ∀ a c, (G a c).length ≤ 2) (hH : ∀ b d, (H b d).length ≤ 2) :
    ∃ a b c d : C, a ≠ b ∧ b ≠ c ∧ c ≠ d ∧
      a ∉ F b ∧ b ∉ G a c ∧ c ∉ H b d ∧ d ∉ L c := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : propPairs ⊆ leftPairs F G ++ rightPairs L H := by
    intro p hp
    obtain ⟨c,_,hb⟩ := List.mem_flatMap.mp hp
    obtain ⟨b,hb',rfl⟩ := List.mem_map.mp hb
    have hbc : b ≠ c := by simpa [List.mem_finRange] using hb'
    by_cases hl : ∀ a : C, a ∈ init F b → b ∈ G a c
    · have hbl : b ∈ bad (init F) G c := by
        simp [bad,List.mem_finRange,hbc]
        exact hl
      apply List.mem_append.mpr
      exact Or.inl (List.mem_flatMap.mpr ⟨c,List.mem_finRange c,List.mem_map.mpr ⟨b,hbl,rfl⟩⟩)
    · have hr : ∀ d : C, d ∈ init L c → c ∈ H b d := by
        apply Classical.byContradiction
        intro hr
        obtain ⟨a,ha0⟩ := Classical.not_forall.mp hl
        obtain ⟨d,hd0⟩ := Classical.not_forall.mp hr
        obtain ⟨ha,hag⟩ := Classical.not_imp.mp ha0
        obtain ⟨hd,hdh⟩ := Classical.not_imp.mp hd0
        have ha' : a ≠ b ∧ a ∉ F b := by simpa [init,List.mem_finRange] using ha
        have hd' : d ≠ c ∧ d ∉ L c := by simpa [init,List.mem_finRange] using hd
        exact hn ⟨a,b,c,d,ha'.1,hbc,Ne.symm hd'.1,ha'.2,hag,hdh,hd'.2⟩
      have hbr : c ∈ bad (init L) (fun d a => H a d) b := by
        simp [bad,List.mem_finRange,Ne.symm hbc]
        exact hr
      apply List.mem_append.mpr
      exact Or.inr (List.mem_flatMap.mpr ⟨b,List.mem_finRange b,List.mem_map.mpr ⟨c,hbr,rfl⟩⟩)
  have low := propPairs_facts.1.length_le_of_subset sub
  rw [propPairs_facts.2,List.length_append] at low
  have hl := flat_upper (List.finRange 8) (fun c => (bad (init F) G c).map (fun b => (b,c))) 3
    (fun c _ => by simpa using atMostThree F G hF hG c)
  have hr := flat_upper (List.finRange 8) (fun b => (bad (init L) (fun d a => H a d) b).map (fun c => (b,c))) 3
    (fun b _ => by simpa using atMostThree L (fun d a => H a d) hL (fun d a => hH a d) b)
  simp only [List.length_finRange] at hl hr
  change (leftPairs F G).length ≤ 24 at hl
  change (rightPairs L H).length ≤ 24 at hr
  omega

-- Four literal prefix-failure relation matrices. Row a is a bit mask of b.
def rows : Array (Array Nat) := #[
  #[244,205,59,229,203,155,62,118],
  #[228,201,201,54,228,27,54,27],
  #[100,137,25,22,224,70,138,49],
  #[6,9,160,96,192,9,18,20]]

def E (i : Nat) (a b : C) : Bool := (rows[i]![a.val]!).testBit b.val

def first (b : C) : List C := (List.finRange 8).filter (fun a => decide (a ≠ b) && !E 0 a b)
def mid (i : Nat) (a c : C) : List C :=
  (List.finRange 8).filter (fun b => decide (a ≠ b ∧ b ≠ c) && E i a b && !E (i+1) b c)
def last (a : C) : List C := (List.finRange 8).filter (fun b => decide (a ≠ b) && E 3 a b)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem caps : (∀ b : C, (first b).length ≤ 2 ∧ (last b).length ≤ 2) ∧
    (∀ a c : C, (mid 0 a c).length ≤ 2 ∧ (mid 1 a c).length ≤ 2 ∧ (mid 2 a c).length ≤ 2) := by decide

theorem first_step (a b : C) (h : a ≠ b) (miss : a ∉ first b) : E 0 a b = true := by
  by_cases he : E 0 a b = true
  · exact he
  · exfalso; exact miss (by simp [first,List.mem_finRange,h,he])

theorem step (i : Nat) (a b c : C) (hab : a ≠ b) (hbc : b ≠ c)
    (he : E i a b = true) (miss : b ∉ mid i a c) : E (i+1) b c = true := by
  by_cases h : E (i+1) b c = true
  · exact h
  · exfalso; exact miss (by simp [mid,List.mem_finRange,hab,hbc,he,h])

-- All proper eight-colour assignments, exactly the observations of a five-path.
theorem path5_winning (a b c d e : C)
    (proper : a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ e) :
    a ∈ first b ∨ b ∈ mid 0 a c ∨ c ∈ mid 1 b d ∨ d ∈ mid 2 c e ∨ e ∈ last d := by
  classical
  apply Classical.byContradiction
  intro hn
  simp only [not_or] at hn
  obtain ⟨hab,hbc,hcd,hde⟩ := proper
  obtain ⟨h0,h1,h2,h3,h4⟩ := hn
  have p0 := first_step a b hab h0
  have p1 := step 0 a b c hab hbc p0 h1
  have p2 := step 1 b c d hbc hcd p1 h2
  have p3 := step 2 c d e hcd hde p2 h3
  exact h4 (by simp [last,List.mem_finRange,hde,p3])

#print axioms path4_losing
#print axioms caps
#print axioms path5_winning
end PathFive92
