import Std

namespace WedgeDeck55

structure MarkedCard (A : Type) where
  marked : Option A
  unmarked : List A
  deriving Repr

def hasFixed {A : Type} (card : MarkedCard A) (x : A) : Prop :=
  List.Mem x card.unmarked

def stripOne {A : Type} [BEq A] [LawfulBEq A]
    (card : MarkedCard A) (x : A) : MarkedCard A :=
  { marked := card.marked, unmarked := card.unmarked.erase x }

def stripTwo {A : Type} [BEq A] [LawfulBEq A]
    (card : MarkedCard A) (x y : A) : MarkedCard A :=
  { marked := card.marked, unmarked := (card.unmarked.erase x).erase y }

/-- The unmarked child bag of an inner-component card always contains the
    fixed satellite branch, independently of the moving inner branch. -/
theorem inner_signal {A : Type} {c x : A} (card : MarkedCard A)
    (h : card.unmarked.Perm [c, x]) : hasFixed card c := by
  exact h.mem_iff.mpr (List.Mem.head [x])

/-- If the satellite branch is distinct from both cycle arms, it never
    occurs among the two fixed unmarked arms of a satellite-component card. -/
theorem satellite_no_signal {A : Type} {a b c : A} (card : MarkedCard A)
    (h : card.unmarked.Perm [a, b]) (hca : Not (c = a)) (hcb : Not (c = b)) :
    Not (hasFixed card c) := by
  intro hc
  have hc' : List.Mem c [a, b] := h.mem_iff.mp hc
  cases hc' with
  | head _ => exact hca rfl
  | tail _ htail =>
    cases htail with
    | head _ => exact hcb rfl
    | tail _ h => cases h

/-- Removing the fixed satellite branch from an inner card recovers the
    other unmarked child, up to permutation. -/
theorem strip_inner {A : Type} [BEq A] [LawfulBEq A] {c x : A}
    (card : MarkedCard A) (h : card.unmarked.Perm [c, x]) :
    (stripOne card c).unmarked.Perm [x] := by
  have hp := List.Perm.erase c h
  simpa [stripOne] using hp

/-- Removing the two fixed cycle arms from a satellite card leaves no
    unmarked child, since the satellite component meets the cut vertex by
    a single bridge. -/
theorem strip_satellite {A : Type} [BEq A] [LawfulBEq A] {a b : A}
    (card : MarkedCard A) (h : card.unmarked.Perm [a, b]) :
    (stripTwo card a b).unmarked.Perm [] := by
  have hp := List.Perm.erase a h
  have hq := List.Perm.erase b hp
  simpa [stripTwo] using hq

/-- The local outer card retains its marked branch and removes exactly one
    occurrence of the fixed satellite branch. -/
theorem strip_inner_marked {A : Type} [BEq A] [LawfulBEq A] {c x : A}
    (card : MarkedCard A) (h : card.unmarked.Perm [c, x]) :
    (stripOne card c).marked = card.marked /\
    (stripOne card c).unmarked.Perm [x] := by
  exact ⟨rfl, strip_inner card h⟩

/-- The local satellite card retains its marked branch and removes exactly
    the two fixed cycle arms. -/
theorem strip_satellite_marked {A : Type} [BEq A] [LawfulBEq A] {a b : A}
    (card : MarkedCard A) (h : card.unmarked.Perm [a, b]) :
    (stripTwo card a b).marked = card.marked /\
    (stripTwo card a b).unmarked.Perm [] := by
  exact ⟨rfl, strip_satellite card h⟩

/-- Erasing the distinguished satellite branch from the p-card leaves the
    two p-cycle arms, up to permutation. -/
theorem erase_last_perm {A : Type} [BEq A] [LawfulBEq A] (a b c : A) :
    ([a, b, c].erase c).Perm [a, b] := by
  by_cases hca : c = a
  · subst a
    simpa using (List.Perm.swap c b [])
  · have hne1 : Not ((a == c) = true) := by
      intro h
      have heq : a = c := LawfulBEq.eq_of_beq h
      exact hca heq.symm
    by_cases hcb : c = b
    · subst b
      rw [List.erase_cons_tail hne1]
      simp
    · have hne2 : Not ((b == c) = true) := by
        intro h
        have heq : b = c := LawfulBEq.eq_of_beq h
        exact hcb heq.symm
      rw [List.erase_cons_tail hne1]
      rw [List.erase_cons_tail hne2]
      simp

/-- Erasing the two cycle arms from the p-card leaves the satellite branch. -/
theorem erase_first_two {A : Type} [BEq A] [LawfulBEq A] (a b c : A) :
    (([a, b, c].erase a).erase b).Perm [c] := by
  have h1 : [a, b, c].erase a = [b, c] := List.erase_cons_head a [b, c]
  rw [h1]
  have h2 : [b, c].erase b = [c] := List.erase_cons_head b [c]
  rw [h2]

/-- Exact p-card splitting into the two cycle arms and the satellite branch. -/
theorem split_root_card {A : Type} [BEq A] [LawfulBEq A] {a b c : A}
    (xs : List A) (h : xs.Perm [a, b, c]) :
    (xs.erase c).Perm [a, b] /\ ((xs.erase a).erase b).Perm [c] := by
  constructor
  · have hp := List.Perm.erase c h
    exact hp.trans (erase_last_perm a b c)
  · have hp := List.Perm.erase a h
    have hq := List.Perm.erase b hp
    exact hq.trans (erase_first_two a b c)

/-- An inner-component card is recognized by the fixed satellite branch. -/
theorem inner_pred_true {A : Type} [BEq A] [LawfulBEq A] {c x : A}
    (card : MarkedCard A) (h : card.unmarked.Perm [c, x]) :
    card.unmarked.contains c = true := by
  exact List.contains_iff_mem.mpr (inner_signal card h)

/-- A satellite-component card is not recognized as an inner card, provided
    its two fixed cycle arms are distinct from the satellite branch. -/
theorem satellite_pred_false {A : Type} [BEq A] [LawfulBEq A] {a b c : A}
    (card : MarkedCard A) (h : card.unmarked.Perm [a, b])
    (hca : Not (c = a)) (hcb : Not (c = b)) :
    card.unmarked.contains c = false := by
  cases hv : card.unmarked.contains c with
  | false => rfl
  | true =>
    have hm : hasFixed card c := List.contains_iff_mem.mp hv
    exact False.elim (satellite_no_signal card h hca hcb hm)

/-- Filter partition of any finite deck by the observable fixed-branch signal. -/
theorem filter_partition_perm {A : Type} (p : A -> Bool) :
    forall xs : List A,
      xs.Perm (List.filter p xs ++ List.filter (fun x => !(p x)) xs) := by
  intro xs
  induction xs with
  | nil => simp
  | cons x xs ih =>
    by_cases hx : p x = true
    · simp [hx, ih]
    · have hn : !(p x) = true := by simp [hx]
      have hcons : (x::xs).Perm (x :: (List.filter p xs ++ List.filter (fun y => !(p y)) xs)) :=
        List.Perm.cons x ih
      have hmove :
          (x :: (List.filter p xs ++ List.filter (fun y => !(p y)) xs)).Perm
            (List.filter p xs ++ x :: List.filter (fun y => !(p y)) xs) := by
        simpa [List.append_assoc] using
          (List.Perm.append_right (List.filter (fun y => !(p y)) xs)
            (List.perm_append_comm (l₁ := [x]) (l₂ := List.filter p xs)))
      simpa [hx, hn] using hcons.trans hmove

def innerCards {A : Type} [BEq A] (c : A) (deck : List (MarkedCard A)) :=
  deck.filter (fun card => card.unmarked.contains c)

def satelliteCards {A : Type} [BEq A] (c : A) (deck : List (MarkedCard A)) :=
  deck.filter (fun card => !(card.unmarked.contains c))

/-- Every non-root card belongs to exactly one extracted local deck. -/
theorem split_deck {A : Type} [BEq A] (c : A) (deck : List (MarkedCard A)) :
    deck.Perm (innerCards c deck ++ satelliteCards c deck) := by
  exact filter_partition_perm (fun card => card.unmarked.contains c) deck

/-- The branch-separation hypothesis makes the local-card partition exact:
    inner cards have the fixed satellite branch; satellite cards do not. -/
theorem partition_disjoint {A : Type} [BEq A] [LawfulBEq A] {a b c : A}
    (card : MarkedCard A)
    (hi : card.unmarked.Perm [c] \/ Exists fun x => card.unmarked.Perm [c, x])
    (hs : card.unmarked.Perm [a, b])
    (hca : Not (c = a)) (hcb : Not (c = b)) : False := by
  have h1 := inner_signal_cases card hi
  have h2 := satellite_no_signal card hs hca hcb
  exact h2 h1

#print axioms inner_signal
#print axioms satellite_no_signal
#print axioms strip_inner
#print axioms strip_satellite
#print axioms erase_last_perm
#print axioms erase_first_two
#print axioms split_root_card
#print axioms inner_pred_true
#print axioms satellite_pred_false
#print axioms filter_partition_perm
#print axioms split_deck
#print axioms partition_disjoint
#print axioms strip_inner_marked
#print axioms strip_satellite_marked

end WedgeDeck55
