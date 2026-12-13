import Boundary74

namespace Rectangle74
open Boundary74
abbrev Move := Cell × Cell

def Occ (S : List Cell) : Occupancy := fun p => p ∈ S

def nbr (p : Cell) : List Cell := [(p.1+1,p.2),(p.1-1,p.2),(p.1,p.2+1),(p.1,p.2-1)]
def incident (x : Cell) : List Cell := [x,(x.1-1,x.2),(x.1,x.2-1),(x.1-1,x.2-1)]
def fillB (S : List Cell) (p : Cell) : Bool :=
  S.contains p && S.contains (p.1+1,p.2) && S.contains (p.1,p.2+1) && S.contains (p.1+1,p.2+1)
def blocks (S : List Cell) (x y : Cell) : List Cell :=
  (incident x ++ incident y).filter (fun p => fillB (x::y::S) p && !fillB S p)

theorem nbr_spec (p q : Cell) : q ∈ nbr p ↔ Adj p q := by simp [nbr,Adj]

theorem incident_spec (x p : Cell) : p ∈ incident x ↔ InBlock p x := by
  rcases x with ⟨a,b⟩; rcases p with ⟨c,d⟩
  simp [incident, InBlock]
  omega

theorem fill_spec (S : List Cell) (p : Cell) : fillB S p = true ↔ Fill (Occ S) p := by
  simp [fillB, Fill, Occ, and_assoc]

theorem add_spec (S : List Cell) (x y p : Cell) : Occ (x::y::S) p ↔ Boundary74.Add (Occ S) x y p := by
  simp [Occ, Boundary74.Add, or_assoc, or_comm]

theorem blocks_spec (S : List Cell) (x y p : Cell) : p ∈ blocks S x y ↔ New (Occ S) x y p := by
  have he : Fill (Occ (x::y::S)) p ↔ Fill (Boundary74.Add (Occ S) x y) p := by
    simp only [Fill,add_spec]
  have hn : (!fillB S p) = true ↔ ¬Fill (Occ S) p := by
    rw [Bool.not_eq_true', Bool.eq_false_iff]
    exact not_congr (fill_spec S p)
  simp only [blocks,List.mem_filter,List.mem_append,incident_spec,Bool.and_eq_true,fill_spec,he,hn]
  constructor
  · intro h; exact ⟨h.2.1,h.2.2⟩
  · intro h; exact ⟨new_incident h,h.1,h.2⟩

def allMoves (h : Cell) : List Move := (nbr h).flatMap (fun x => (nbr x).map (fun y => (x,y)))

def alignsB (P C : List Cell) : Bool :=
  P.isEmpty || C.all (fun p => P.any (fun q => p.1 != q.1 && p.2 != q.2))

def validB (S : List Cell) (oldHor : Bool) (P : List Cell) (m : Move) : Bool :=
  let C := blocks S m.1 m.2
  !S.contains m.1 && !S.contains m.2 && alignsB P C && (!C.isEmpty || ((m.1.1 == m.2.1) != oldHor))

def basics (S : List Cell) (h : Cell) (oldHor : Bool) (P : List Cell) : List Move :=
  (allMoves h).filter (validB S oldHor P)
def completesB (S : List Cell) (m : Move) : Bool := !(blocks S m.1 m.2).isEmpty

def legalMoves (S : List Cell) (h : Cell) (oldHor : Bool) (P : List Cell) : List Move :=
  let L := basics S h oldHor P
  if L.any (completesB S) then L.filter (completesB S) else L

theorem empty_spec {α : Type} (L : List α) : L.isEmpty = true ↔ ¬ ∃ x, x ∈ L := by
  cases L <;> simp

theorem not_empty_spec {α : Type} (L : List α) : (!L.isEmpty) = true ↔ ∃ x, x ∈ L := by
  cases L <;> simp

theorem align_spec (P C : List Cell) : alignsB P C = true ↔ Align (Occ P) (Occ C) := by
  have hdiff (p q : Cell) : (p.1 != q.1 && p.2 != q.2) = true ↔ p.1 ≠ q.1 ∧ p.2 ≠ q.2 := by simp
  simp only [alignsB,Bool.or_eq_true,empty_spec,List.all_eq_true,List.any_eq_true,hdiff,Align,Occ]
  constructor
  · intro h p hp
    rcases h with h|h
    · exact Or.inl h
    · exact Or.inr (h p hp)
  · intro h
    by_cases he : ∃ q, q ∈ P
    · exact Or.inr (fun p hp => (h p hp).resolve_left (fun hn => hn he))
    · exact Or.inl he

theorem allMoves_spec (h x y : Cell) : (x,y) ∈ allMoves h ↔ Adj h x ∧ Adj x y := by
  simp [allMoves, List.mem_flatMap, List.mem_map, nbr_spec]

theorem completes_spec (S : List Cell) (x y : Cell) : completesB S (x,y) = true ↔ HasNew (Occ S) x y := by
  simp only [completesB, not_empty_spec, blocks_spec, HasNew]

theorem basics_spec (S P : List Cell) (h x y : Cell) (oldHor : Bool) :
  (x,y) ∈ basics S h oldHor P ↔ Basic (Occ S) h (oldHor=true) (Occ P) x y := by
  have hc : (!(blocks S x y).isEmpty) = true ↔ HasNew (Occ S) x y := completes_spec S x y
  have ho : (((x.1 == y.1) != oldHor)) = true ↔ ((x.1 = y.1) ↔ ¬ oldHor = true) := by
    cases oldHor <;> simp
  have hf (p : Cell) : (!S.contains p) = true ↔ ¬ Occ S p := by
    rw [Bool.not_eq_true',Bool.eq_false_iff]
    exact not_congr List.contains_iff_mem
  have hal : alignsB P (blocks S x y) = true ↔ Align (Occ P) (New (Occ S) x y) := by
    rw [align_spec]
    simp only [Align,Occ,blocks_spec]
  simp only [basics,List.mem_filter,allMoves_spec,validB,Bool.and_eq_true,hf,hal,Bool.or_eq_true,hc,ho,Basic]
  classical
  grind

theorem legal_spec (S P : List Cell) (h x y : Cell) (oldHor : Bool) :
  (x,y) ∈ legalMoves S h oldHor P ↔ Legal (Occ S) h (oldHor=true) (Occ P) x y := by
  have ha : ((basics S h oldHor P).any (completesB S)) = true ↔
    ∃ a b, Basic (Occ S) h (oldHor=true) (Occ P) a b ∧ HasNew (Occ S) a b := by
    rw [List.any_eq_true]
    constructor
    · rintro ⟨⟨a,b⟩,hm,hc⟩
      exact ⟨a,b,(basics_spec S P h a b oldHor).1 hm,(completes_spec S a b).1 hc⟩
    · rintro ⟨a,b,hm,hc⟩
      exact ⟨(a,b),(basics_spec S P h a b oldHor).2 hm,(completes_spec S a b).2 hc⟩
  unfold legalMoves Legal
  by_cases hh : ((basics S h oldHor P).any (completesB S)) = true
  · rw [ite_eq_left hh,List.mem_filter,basics_spec,completes_spec]
    have he := ha.1 hh
    grind
  · rw [ite_eq_right hh,basics_spec]
    have he : ¬ ∃ a b, Basic (Occ S) h (oldHor=true) (Occ P) a b ∧ HasNew (Occ S) a b := fun he => hh (ha.2 he)
    grind


-- A half-infinite height-four strip. Every width-w target is a subset of this strip.
def inStrip (p : Cell) : Bool := decide (0 ≤ p.1 ∧ p.1 < 4 ∧ 0 ≤ p.2)
def stripMoves (S : List Cell) (h : Cell) (oldHor : Bool) (P : List Cell) : List Move :=
  (legalMoves S h oldHor P).filter (fun m => inStrip m.1 && inStrip m.2)

def extend (S : List Cell) (m : Move) : List Cell := m.1::m.2::S

def first : List Cell := [(0,0),(0,1)]
def second := extend first ((1,1),(1,0))
def third := extend second ((2,0),(3,0))
def start := extend third ((3,1),(2,1))
def upper := extend start ((2,2),(1,2))
def upper2 := extend upper ((1,3),(1,4))
def upper3 := extend upper2 ((2,4),(2,3))
def lower := extend start ((2,2),(3,2))
def lower2 := extend lower ((3,3),(3,4))
def lower3 := extend lower2 ((2,4),(2,3))
def lower4left := extend lower3 ((1,3),(1,2))
def lower4right := extend lower3 ((1,3),(1,4))


theorem strip_spec (S P : List Cell) (h x y : Cell) (oldHor : Bool) :
  (x,y) ∈ stripMoves S h oldHor P ↔
    Legal (Occ S) h (oldHor=true) (Occ P) x y ∧
    (0 ≤ x.1 ∧ x.1 < 4 ∧ 0 ≤ x.2) ∧ (0 ≤ y.1 ∧ y.1 < 4 ∧ 0 ≤ y.2) := by
  simp only [stripMoves,List.mem_filter,legal_spec,Bool.and_eq_true,inStrip,decide_eq_true_eq]

def quadrantMoves (S : List Cell) (h : Cell) (oldHor : Bool) (P : List Cell) : List Move :=
  (legalMoves S h oldHor P).filter (fun m => decide (0 ≤ m.1.1 ∧ 0 ≤ m.1.2 ∧ 0 ≤ m.2.1 ∧ 0 ≤ m.2.2))

theorem quadrant_spec (S P : List Cell) (h x y : Cell) (oldHor : Bool) :
  (x,y) ∈ quadrantMoves S h oldHor P ↔ Legal (Occ S) h (oldHor=true) (Occ P) x y ∧
    0 ≤ x.1 ∧ 0 ≤ x.2 ∧ 0 ≤ y.1 ∧ 0 ≤ y.2 := by
  simp only [quadrantMoves,List.mem_filter,legal_spec,decide_eq_true_eq]

-- All exact memory lists below are computed from the actual previous move.
-- Duplicates in the list representation do not affect its occupancy predicate.
theorem corner_opening :
    quadrantMoves first (0,1) true [] = [((1,1),(1,0))] ∧
    quadrantMoves second (1,0) true (blocks first (1,1) (1,0)) = [((2,0),(3,0))] ∧
    quadrantMoves third (3,0) false (blocks second (2,0) (3,0)) = [((3,1),(2,1))] := by decide

theorem height_four_cases :
    stripMoves start (2,1) false (blocks third (3,1) (2,1)) = [((2,2),(3,2)),((2,2),(1,2))] ∧
    stripMoves upper (1,2) false (blocks start (2,2) (1,2)) = [((1,3),(1,4))] ∧
    stripMoves upper2 (1,4) true (blocks upper (1,3) (1,4)) = [((2,4),(2,3)),((0,4),(0,3))] ∧
    stripMoves upper3 (2,3) true (blocks upper2 (2,4) (2,3)) = [((3,3),(3,4)),((3,3),(3,2))] ∧
    stripMoves lower (3,2) false (blocks start (2,2) (3,2)) = [((3,3),(3,4))] ∧
    stripMoves lower2 (3,4) true (blocks lower (3,3) (3,4)) = [((2,4),(2,3))] ∧
    stripMoves lower3 (2,3) true (blocks lower2 (2,4) (2,3)) = [((1,3),(1,4)),((1,3),(1,2))] ∧
    stripMoves lower4left (1,2) true (blocks lower3 (1,3) (1,2)) = [((0,2),(0,3))] ∧
    stripMoves lower4right (1,4) true (blocks lower3 (1,3) (1,4)) = [((1,5),(0,5))] := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> decide

-- A positive control: vertical initial domino, then a completed 2-by-4 strip.
def vf : List Cell := [(0,0),(1,0)]
def vs := extend vf ((1,1),(0,1))
def vt := extend vs ((0,2),(0,3))
def vfour := extend vt ((1,3),(1,2))
theorem two_by_four_witness :
    ((1,1),(0,1)) ∈ legalMoves vf (1,0) false [] ∧
    ((0,2),(0,3)) ∈ legalMoves vs (0,1) false (blocks vf (1,1) (0,1)) ∧
    ((1,3),(1,2)) ∈ legalMoves vt (0,3) true (blocks vs (0,2) (0,3)) ∧
    vfour = [(1,3),(1,2),(0,2),(0,3),(1,1),(0,1),(0,0),(1,0)] := by
  refine ⟨?_,?_,?_,?_⟩ <;> decide

#print axioms blocks_spec
#print axioms legal_spec
#print axioms strip_spec
#print axioms quadrant_spec
#print axioms corner_opening
#print axioms height_four_cases
#print axioms two_by_four_witness
end Rectangle74
