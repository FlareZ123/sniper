import Std

namespace AnnulusSplice43

-- The inner edge is identified by its strip owner and offset within that strip.
structure Corner where
  outer : Nat
  owner : Nat
  offset : Nat
  deriving DecidableEq, Repr

def prev (p i : Nat) : Nat := if i = 0 then p - 1 else i - 1

def incoming (p i : Nat) : Corner := ⟨prev p i, i, 0⟩
def outgoing (d : Nat → Nat) (i : Nat) : Corner := ⟨i, i, d i - 1⟩

def valid (p : Nat) (d : Nat → Nat) (c : Corner) : Prop :=
  c.owner < p ∧ 0 < d c.owner ∧ 0 < c.outer ∧ c.outer < p ∧
  (c = incoming p c.owner ∨ c = outgoing d c.owner)

def inner (c : Corner) : Nat × Nat := (c.owner, c.offset)

def disjoint (a b : Corner) : Prop := a.outer ≠ b.outer ∧ inner a ≠ inner b

def triple (p : Nat) (d : Nat → Nat) (a b c : Corner) : Prop :=
  valid p d a ∧ valid p d b ∧ valid p d c ∧
  disjoint a b ∧ disjoint a c ∧ disjoint b c

theorem outgoing_valid (p : Nat) (d : Nat → Nat) (i : Nat)
    (hi : i < p) (hpos : 0 < i) (hd : 0 < d i) : valid p d (outgoing d i) := by
  simp [valid, outgoing, hi, hpos, hd]

theorem incoming_valid (p : Nat) (d : Nat → Nat) (i : Nat)
    (hp : 4 ≤ p) (hi : i < p) (hm : i ≠ 1) (hd : 0 < d i) :
    valid p d (incoming p i) := by
  simp [valid, incoming, hi, hd]
  unfold prev
  split <;> omega

-- Distinct positive nonzero owners give three outgoing corners.
theorem three_unmarked (p : Nat) (d : Nat → Nat) (a b c : Nat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (ha' : a < p) (hb' : b < p) (hc' : c < p)
    (da : 0 < d a) (db : 0 < d b) (dc : 0 < d c)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ x y z, triple p d x y z := by
  refine ⟨outgoing d a, outgoing d b, outgoing d c, ?_⟩
  refine ⟨outgoing_valid p d a ha' ha da, outgoing_valid p d b hb' hb db,
    outgoing_valid p d c hc' hc dc, ?_, ?_, ?_⟩ <;>
    simp [disjoint, inner, outgoing, hab, hac, hbc]

-- Three positives, one at the left endpoint of the marked edge but none at the right:
-- use incoming corners from three different owners.
theorem three_no_right (p : Nat) (d : Nat → Nat) (a b c : Nat)
    (hp : 4 ≤ p) (ha : a < p) (hb : b < p) (hc : c < p)
    (ma : a ≠ 1) (mb : b ≠ 1) (mc : c ≠ 1)
    (da : 0 < d a) (db : 0 < d b) (dc : 0 < d c)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ x y z, triple p d x y z := by
  have inj (i j : Nat) (hi : i < p) (hj : j < p) (h : i ≠ j) : prev p i ≠ prev p j := by
    unfold prev
    split <;> split <;> omega
  refine ⟨incoming p a, incoming p b, incoming p c, ?_⟩
  refine ⟨incoming_valid p d a hp ha ma da, incoming_valid p d b hp hb mb db,
    incoming_valid p d c hp hc mc dc, ?_, ?_, ?_⟩
  · simp [disjoint, inner, incoming, hab, inj a b ha hb hab]
  · simp [disjoint, inner, incoming, hac, inj a c ha hc hac]
  · simp [disjoint, inner, incoming, hbc, inj b c hb hc hbc]

-- Three positives including both ends of the mark; use a different direction
-- for the third owner if it is the predecessor of vertex zero.
theorem three_both_marked (p : Nat) (d : Nat → Nat) (j : Nat)
    (hp : 4 ≤ p) (hj : 2 ≤ j) (hj' : j < p)
    (d0 : 0 < d 0) (d1 : 0 < d 1) (dj : 0 < d j) :
    ∃ x y z, triple p d x y z := by
  by_cases hlast : j = p-1
  · refine ⟨incoming p 0, outgoing d 1, incoming p j, ?_⟩
    refine ⟨incoming_valid p d 0 hp (by omega) (by omega) d0,
      outgoing_valid p d 1 (by omega) (by omega) d1,
      incoming_valid p d j hp hj' (by omega) dj, ?_, ?_, ?_⟩
    all_goals
      simp [disjoint, inner, incoming, outgoing, prev]
      <;> (first | omega | split <;> omega)
  · refine ⟨incoming p 0, outgoing d 1, outgoing d j, ?_⟩
    refine ⟨incoming_valid p d 0 hp (by omega) (by omega) d0,
      outgoing_valid p d 1 (by omega) (by omega) d1,
      outgoing_valid p d j hj' (by omega) dj, ?_, ?_, ?_⟩
    all_goals
      simp [disjoint, inner, incoming, outgoing, prev]
      <;> (first | omega | split <;> omega)

-- Exactly two nonadjacent owners, each having two different inner boundary edges.
theorem two_nonadjacent (p : Nat) (d : Nat → Nat) (a b : Nat)
    (hp : 4 ≤ p) (hab : a + 1 < b) (hb : b < p)
    (hwrap : a ≠ 0 ∨ b ≠ p - 1) (da : 2 ≤ d a) (db : 2 ≤ d b) :
    ∃ x y z, triple p d x y z := by
  by_cases h0 : a = 0
  · subst a
    refine ⟨incoming p 0, incoming p b, outgoing d b, ?_⟩
    refine ⟨incoming_valid p d 0 hp (by omega) (by omega) (by omega),
      incoming_valid p d b hp hb (by omega) (by omega),
      outgoing_valid p d b hb (by omega) (by omega), ?_, ?_, ?_⟩
    all_goals
      simp [disjoint, inner, incoming, outgoing, prev]
      <;> (first | omega | split <;> omega)
  · by_cases h1 : a = 1
    · subst a
      refine ⟨outgoing d 1, incoming p b, outgoing d b, ?_⟩
      refine ⟨outgoing_valid p d 1 (by omega) (by omega) (by omega),
        incoming_valid p d b hp hb (by omega) (by omega),
        outgoing_valid p d b hb (by omega) (by omega), ?_, ?_, ?_⟩
      all_goals
        simp [disjoint, inner, incoming, outgoing, prev]
        <;> (first | omega | split <;> omega)
    · refine ⟨incoming p a, outgoing d a, outgoing d b, ?_⟩
      refine ⟨incoming_valid p d a hp (by omega) h1 (by omega),
        outgoing_valid p d a (by omega) (by omega) (by omega),
        outgoing_valid p d b hb (by omega) (by omega), ?_, ?_, ?_⟩
      all_goals
        simp [disjoint, inner, incoming, outgoing, prev]
        <;> (first | omega | split <;> omega)

-- A boundary edge is on the outer side or the inner side (owner, offset).
def uses (c : Corner) (e : Nat ⊕ (Nat × Nat)) : Prop :=
  e = Sum.inl c.outer ∨ e = Sum.inr (inner c)

theorem disjoint_uses (a b : Corner) (e : Nat ⊕ (Nat × Nat))
    (h : disjoint a b) : ¬ (uses a e ∧ uses b e) := by
  rcases h with ⟨hO, hI⟩
  intro h
  rcases h with ⟨h1|h1,h2|h2⟩ <;> simp_all

-- Two occupied edges cannot hit all three corner splices.
theorem two_ears_survive (a b c : Corner) (e f : Nat ⊕ (Nat × Nat))
    (hab : disjoint a b) (hac : disjoint a c) (hbc : disjoint b c) :
    (¬ uses a e ∧ ¬ uses a f) ∨
    (¬ uses b e ∧ ¬ uses b f) ∨
    (¬ uses c e ∧ ¬ uses c f) := by
  classical
  by_cases ae : uses a e
  · have be : ¬ uses b e := fun h => disjoint_uses a b e hab ⟨ae,h⟩
    have ce : ¬ uses c e := fun h => disjoint_uses a c e hac ⟨ae,h⟩
    by_cases bf : uses b f
    · exact Or.inr (Or.inr ⟨ce, fun cf => disjoint_uses b c f hbc ⟨bf,cf⟩⟩)
    · exact Or.inr (Or.inl ⟨be,bf⟩)
  · by_cases af : uses a f
    · have bf : ¬ uses b f := fun h => disjoint_uses a b f hab ⟨af,h⟩
      have cf : ¬ uses c f := fun h => disjoint_uses a c f hac ⟨af,h⟩
      by_cases be : uses b e
      · exact Or.inr (Or.inr ⟨fun ce => disjoint_uses b c e hbc ⟨be,ce⟩,cf⟩)
      · exact Or.inr (Or.inl ⟨be,bf⟩)
    · exact Or.inl ⟨ae,af⟩

#print axioms three_unmarked
#print axioms three_no_right
#print axioms three_both_marked
#print axioms two_nonadjacent
#print axioms two_ears_survive
-- Finite marked-square pattern arithmetic; the graph correspondence is analytic.
abbrev Pattern := Nat × Nat × Nat × Nat

def patterns : List Pattern := (List.range 3).flatMap fun a =>
  (List.range 3).flatMap fun b => (List.range 3).flatMap fun c =>
    (List.range 3).filterMap fun d =>
      if a+b+c+d=4 ∧ 0<a+b ∧ 0<b+c ∧ 0<c+d ∧ 0<d+a then
        some (a,b,c,d)
      else none

def rev (p : Pattern) : Pattern := (p.2.1,p.1,p.2.2.2,p.2.2.1)
def mixed (p : Pattern) : Bool := p.2.2.1 * p.2.2.2 == 0

theorem pattern_counts : patterns.length = 15 ∧ (patterns.filter mixed).length = 8 ∧
    (patterns.filter (fun p => rev p == p)).length = 1 ∧
    ((patterns.filter mixed).filter (fun p => rev p == p)).length = 0 := by decide

theorem orbit_arithmetic : (15*15 + 15 + 1 + 15 : Nat)/4 = 64 ∧
    (2*15*8 : Nat)/4 = 60 ∧ (8*8 + 8 + 0 + 8 : Nat)/4 = 20 ∧
    23*23 = 529 ∧ 64+60+20+7 = (151 : Nat) := by decide

#print axioms pattern_counts
#print axioms orbit_arithmetic
end AnnulusSplice43
