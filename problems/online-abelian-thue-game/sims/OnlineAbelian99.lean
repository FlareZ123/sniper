import Std.Tactic

set_option warningAsError true

namespace OnlineAbelian99

abbrev State (q : Nat) := List (Fin q) × List (Fin q)

def word (s : State q) : List (Fin q) := s.1 ++ s.2

def abelianSquare (w : List (Fin q)) : Prop :=
  ∃ a u v b : List (Fin q), w = a ++ u ++ v ++ b ∧ u ≠ [] ∧ u.Perm v

-- The current insertion gap is between the two lists. On seeing x,
-- choose the next gap after x if its counts were equal, before x otherwise.
def step (s : State q) (x : Fin q) : State q :=
  if s.1.count x = s.2.count x then (s.1 ++ [x], s.2)
  else (s.1, x :: s.2)

def balanced (s : State q) : Prop :=
  ∀ c : Fin q, s.2.count c ≤ s.1.count c ∧ s.1.count c ≤ s.2.count c + 1

def signature (s : State q) : List Bool :=
  List.ofFn (fun c : Fin q => decide (s.1.count c = s.2.count c))

theorem step_is_insertion (s : State q) (x : Fin q) :
    word (step s x) = s.1 ++ [x] ++ s.2 := by
  by_cases h : s.1.count x = s.2.count x <;> simp [step, word, h, List.append_assoc]

theorem step_balanced (s : State q) (x : Fin q) (h : balanced s) :
    balanced (step s x) := by
  intro c
  by_cases e : x = c
  · subst c
    have hb := h x
    by_cases h' : s.1.count x = s.2.count x
    · simp [step, h', List.count_append]
    · simp [step, h']
      omega
  · by_cases h' : s.1.count x = s.2.count x
    · simpa [step, h', List.count_append, List.count_cons, e] using h c
    · simpa [step, h', List.count_cons, e] using h c

theorem fold_balanced (s : State q) (xs : List (Fin q)) (h : balanced s) :
    balanced (xs.foldl step s) := by
  induction xs generalizing s with
  | nil => exact h
  | cons x xs ih => exact ih (step s x) (step_balanced s x h)

theorem fold_extends (s : State q) (xs : List (Fin q)) :
    ∃ u v : List (Fin q), xs.foldl step s = (s.1 ++ u, v ++ s.2) ∧
      u.length + v.length = xs.length := by
  induction xs generalizing s with
  | nil => exact ⟨[], [], by simp, by simp⟩
  | cons x xs ih =>
    obtain ⟨u, v, he, hl⟩ := ih (step s x)
    by_cases h : s.1.count x = s.2.count x
    · refine ⟨x :: u, v, ?_, ?_⟩
      · simpa [List.foldl_cons, step, h, List.append_assoc] using he
      · simp at *; omega
    · refine ⟨u, v ++ [x], ?_, ?_⟩
      · simpa [List.foldl_cons, step, h, List.append_assoc] using he
      · simp at *; omega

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

theorem signature_mem (s : State q) : signature s ∈ masks q := by
  have h := mem_masks (signature s)
  simpa [signature] using h

theorem signature_count (s t : State q) (hs : balanced s) (ht : balanced t)
    (he : signature s = signature t) (c : Fin q) :
    (s.1.count c : Int) - s.2.count c = (t.1.count c : Int) - t.2.count c := by
  have hh := congrArg (fun l : List Bool => l[c.val]?) he
  have hc : (s.1.count c = s.2.count c) ↔ (t.1.count c = t.2.count c) := by
    simpa [signature, List.getElem?_ofFn, c.isLt] using hh
  have hsc := hs c
  have htc := ht c
  by_cases h : s.1.count c = s.2.count c
  · have h' := hc.mp h
    omega
  · have h' : t.1.count c ≠ t.2.count c := fun ht' => h (hc.mpr ht')
    omega

theorem repeat_forces_square (s : State q) (xs : List (Fin q))
    (hs : balanced s) (hne : xs ≠ []) (he : signature s = signature (xs.foldl step s)) :
    abelianSquare (word (xs.foldl step s)) := by
  have ht := fold_balanced s xs hs
  obtain ⟨u, v, huv, hlen⟩ := fold_extends s xs
  have hp : u.Perm v := by
    apply List.perm_iff_count.mpr
    intro c
    have hc := signature_count s (xs.foldl step s) hs ht he c
    rw [huv] at hc
    simp [List.count_append] at hc
    omega
  have hn : u ≠ [] := by
    intro hu
    have hv := hp.length_eq
    subst u
    simp at hv hlen
    have hx : xs.length = 0 := by omega
    exact hne (List.length_eq_zero_iff.mp hx)
  refine ⟨s.1, u, v, s.2, ?_, hn, hp⟩
  simp [word, huv, List.append_assoc]

theorem masks_pigeonhole (q : Nat) (ls : List (List Bool))
    (hmem : ∀ l ∈ ls, l ∈ masks q) (hbig : 2^q < ls.length) :
    ∃ (i j : Nat) (hi : i < ls.length) (hj : j < ls.length), i < j ∧ ls[i] = ls[j] := by
  classical
  apply Classical.byContradiction
  intro hn
  have hnd : ls.Nodup := by
    apply List.pairwise_iff_getElem.mpr
    intro i j hi hj hij he
    exact hn ⟨i, j, hi, hj, hij, he⟩
  have hle := hnd.length_le_of_subset hmem
  rw [masks_length] at hle
  omega

-- Universal over all chronological responses, including adaptive or randomized Alice.
-- At some positive prefix of any play of 2^q insertions the word has a square.
theorem finite_alphabet_loses (q : Nat) (xs : List (Fin q)) (hbig : 2^q ≤ xs.length) :
    ∃ j : Nat, 0 < j ∧ j ≤ xs.length ∧
      abelianSquare (word ((xs.take j).foldl step ([], []))) := by
  let init : State q := ([], [])
  let states := xs.scanl step init
  let ls := states.map signature
  have hlen : ls.length = xs.length + 1 := by simp [ls, states, List.length_scanl]
  have hmem : ∀ l ∈ ls, l ∈ masks q := by
    intro l hl
    simp only [ls, List.mem_map] at hl
    obtain ⟨s, _, rfl⟩ := hl
    exact signature_mem s
  obtain ⟨i, j, hi, hj, hij, he⟩ := masks_pigeonhole q ls hmem (by omega)
  have hi' : i < states.length := by simpa [ls] using hi
  have hj' : j < states.length := by simpa [ls] using hj
  have hsj : signature ((xs.take i).foldl step init) = signature ((xs.take j).foldl step init) := by
    simpa [ls, states, List.getElem_scanl] using he
  let s := (xs.take i).foldl step init
  let seg := (xs.take j).drop i
  have hprefix : xs.take i ++ seg = xs.take j := by
    have hh := List.take_append_drop i (xs.take j)
    simpa [seg, List.take_take, Nat.min_eq_left (Nat.le_of_lt hij)] using hh
  have hfold : seg.foldl step s = (xs.take j).foldl step init := by
    rw [← hprefix, List.foldl_append]
  have hn : seg ≠ [] := by
    intro he
    have hlen' : seg.length = j-i := by
      simp [seg, List.length_take, Nat.min_eq_left (show j ≤ xs.length by omega)]
    simp [he] at hlen'
    omega
  have hbal : balanced s := fold_balanced init (xs.take i) (by intro c; simp [init])
  have hsq := repeat_forces_square s seg hbal hn (by rw [hfold]; exact hsj)
  rw [hfold] at hsq
  exact ⟨j, by omega, by omega, hsq⟩

-- Explicit uniform bound even when the supplied play is longer.
theorem finite_alphabet_loses_by_bound (q : Nat) (xs : List (Fin q))
    (hbig : 2^q ≤ xs.length) :
    ∃ j : Nat, 0 < j ∧ j ≤ 2^q ∧
      abelianSquare (word ((xs.take j).foldl step ([], []))) := by
  have ht : (xs.take (2^q)).length = 2^q := by
    simp [List.length_take, Nat.min_eq_left hbig]
  obtain ⟨j, hjpos, hj, hsq⟩ := finite_alphabet_loses q (xs.take (2^q)) (by omega)
  have hj' : j ≤ 2^q := by omega
  exact ⟨j, hjpos, hj', by simpa [List.take_take, Nat.min_eq_left hj'] using hsq⟩

-- Fixed surrounding letters do not affect the forced contiguous factor.
theorem square_in_context (a b w : List (Fin q)) (h : abelianSquare w) :
    abelianSquare (a ++ w ++ b) := by
  obtain ⟨p, u, v, r, h, hn, hp⟩ := h
  exact ⟨a ++ p, u, v, r ++ b, by simp [h, List.append_assoc], hn, hp⟩

-- Main game theorem: Bob may start at any gap in any surrounding word.
-- Each step inserts the new letter at the previously chosen gap; the choice of
-- the next gap depends only on the present state and the received letter.
theorem arbitrary_start_loses (q : Nat) (a b xs : List (Fin q))
    (hbig : 2^q ≤ xs.length) :
    ∃ j : Nat, 0 < j ∧ j ≤ 2^q ∧
      abelianSquare (a ++ word ((xs.take j).foldl step ([], [])) ++ b) := by
  obtain ⟨j, hp, hb, hs⟩ := finite_alphabet_loses_by_bound q xs hbig
  exact ⟨j, hp, hb, square_in_context a b _ hs⟩

#print axioms step_is_insertion
#print axioms finite_alphabet_loses
#print axioms square_in_context
#print axioms arbitrary_start_loses

end OnlineAbelian99
