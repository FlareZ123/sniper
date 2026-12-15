import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace RegularTripleCounter107

abbrev Vertex := Fin 9
abbrev Mask := Fin 512

def vertices : List Vertex := List.finRange 9

def block (v : Vertex) : Nat := v.val / 3

def edge (u v : Vertex) : Bool :=
  if block u == block v then
    (v.val % 3 + 3 - u.val % 3) % 3 == 1
  else (block v + 3 - block u) % 3 == 1

def mem (s : Nat) (v : Vertex) : Bool := (s / 2^v.val) % 2 == 1

def card (s : Nat) : Nat := vertices.countP (mem s)

def outdeg (v : Vertex) : Nat := vertices.countP (edge v)

def good (s : Nat) : Bool :=
  s < 512 && card s == 3 &&
    vertices.any (fun v => mem s v &&
      vertices.countP (fun w => mem s w && edge v w) == 2)

def blockCard (s b : Nat) : Nat :=
  vertices.countP (fun v => mem s v && block v == b)

def closed (s : Nat) : Bool :=
  good s && blockCard s 0 == 1 && blockCard s 1 == 2 && blockCard s 2 == 0

def slide (s : Nat) (u v : Vertex) : Nat := s - 2^u.val + 2^v.val

def legal (s : Nat) (u v : Vertex) : Bool :=
  good s && mem s u && !mem s v && edge u v && good (slide s u v)

theorem loopless : ∀ u : Vertex, edge u u = false := by decide

theorem tournament : ∀ u v : Vertex, u ≠ v → edge u v = !edge v u := by decide

theorem regular : ∀ u : Vertex, outdeg u = 4 := by decide

theorem closedStep : ∀ s : Mask, closed s.val = true →
    ∀ u v : Vertex, legal s.val u v = true → closed (slide s.val u v) = true := by
  decide

def Step (s t : Mask) : Prop :=
  ∃ u v : Vertex, legal s.val u v = true ∧ t.val = slide s.val u v

inductive Reach : Mask → Mask → Prop where
  | refl (s : Mask) : Reach s s
  | step {a b c : Mask} : Reach a b → Step b c → Reach a c

theorem closedReach {s t : Mask} (h : Reach s t) (hs : closed s.val = true) :
    closed t.val = true := by
  induction h with
  | refl => exact hs
  | step hab hbc ih =>
    obtain ⟨u,v,hl,heq⟩ := hbc
    rw [heq]
    exact closedStep _ ih u v hl

theorem counterexample : ∃ s t : Mask, good s.val = true ∧ good t.val = true ∧
    ¬ Reach s t := by
  refine ⟨⟨25, by decide⟩, ⟨11, by decide⟩, by decide, by decide, ?_⟩
  intro h
  have hclosed : closed 25 = true := by decide
  have ht := closedReach h hclosed
  have hnot : closed 11 = false := by decide
  exact Bool.noConfusion (hnot.symm.trans ht)

#print axioms loopless
#print axioms tournament
#print axioms regular
#print axioms closedStep
#print axioms closedReach
#print axioms counterexample

end RegularTripleCounter107
