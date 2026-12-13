import Std

/-! A finite counterexample to MSE 5158273, Conjecture B.
    Integer-grid rule reflection; no finite-board assumption in the forcing test. -/
namespace DominoSquare10
abbrev Cell := Int × Int
abbrev Move := Cell × Cell -- (non-highlighted cell, highlighted cell)

def neighbors (q : Cell) : List Cell :=
  [(q.1 + 1,q.2), (q.1 - 1,q.2), (q.1,q.2 + 1), (q.1,q.2 - 1)]
def Adj (p q : Cell) : Prop :=
  (p.1 - q.1).natAbs + (p.2 - q.2).natAbs = 1

theorem neighbors_spec (p q : Cell) : p ∈ neighbors q ↔ Adj p q := by
  rcases p with ⟨a,b⟩; rcases q with ⟨c,d⟩
  simp only [neighbors, Adj, List.mem_cons, List.not_mem_nil, or_false,
    Prod.mk.injEq]
  constructor
  · rintro (⟨h1,h2⟩ | ⟨h1,h2⟩ | ⟨h1,h2⟩ | ⟨h1,h2⟩) <;>
      simp [h1,h2] <;> omega
  · intro h
    have H : ((a-c).natAbs = 0 ∧ (b-d).natAbs = 1) ∨
             ((a-c).natAbs = 1 ∧ (b-d).natAbs = 0) := by omega
    rcases H with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;>
      rw [Int.natAbs_eq_zero] at * <;>
      rw [Int.natAbs_eq_iff] at * <;> simp at * <;> omega

def block (p : Cell) : List Cell :=
  [p,(p.1+1,p.2),(p.1,p.2+1),(p.1+1,p.2+1)]
def positions (c : Cell) : List Cell :=
  [c,(c.1-1,c.2),(c.1,c.2-1),(c.1-1,c.2-1)]

theorem positions_spec (p c : Cell) : p ∈ positions c ↔ c ∈ block p := by
  rcases p with ⟨a,b⟩; rcases c with ⟨c,d⟩
  simp only [positions, block, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq]
  omega

def Filled (S : List Cell) (p : Cell) : Prop := ∀ c ∈ block p, c ∈ S
def fills (S : List Cell) (p : Cell) : Bool := (block p).all fun c => S.contains c

theorem fills_spec (S : List Cell) (p : Cell) : fills S p = true ↔ Filled S p := by
  simp [fills, Filled, List.all_eq_true]

def after (S : List Cell) (m : Move) : List Cell := m.1 :: m.2 :: S
def New (S : List Cell) (m : Move) (p : Cell) : Prop :=
  Filled (after S m) p ∧ ¬ Filled S p
def newPositions (S : List Cell) (m : Move) : List Cell :=
  (positions m.1 ++ positions m.2).filter fun p =>
    fills (after S m) p && !(fills S p)

theorem newPositions_spec (S : List Cell) (m : Move) (p : Cell) :
    p ∈ newPositions S m ↔ New S m p := by
  have hfalse : fills S p = false ↔ ¬ Filled S p := by
    rw [Bool.eq_false_iff]
    exact not_congr (fills_spec S p)
  simp only [newPositions, List.mem_filter, List.mem_append, Bool.and_eq_true,
    Bool.not_eq_true', hfalse, fills_spec, positions_spec, New]
  constructor
  · exact fun h => h.2
  · intro h
    refine ⟨?_,h⟩
    by_cases hx : m.1 ∈ block p
    · exact Or.inl hx
    · right
      by_cases hy : m.2 ∈ block p
      · exact hy
      · exfalso
        apply h.2
        intro c hc
        have hmem := h.1 c hc
        simp only [after, List.mem_cons] at hmem
        rcases hmem with e | e | hs
        · exact False.elim (hx (e ▸ hc))
        · exact False.elim (hy (e ▸ hc))
        · exact hs

def HasNew (S : List Cell) (m : Move) : Prop := ∃ p, New S m p

theorem hasNew_spec (S : List Cell) (m : Move) :
    (newPositions S m).isEmpty = false ↔ HasNew S m := by
  rw [List.isEmpty_eq_false_iff]
  constructor
  · intro h
    cases e : newPositions S m with
    | nil => exact False.elim (h e)
    | cons p ps =>
      exact ⟨p,(newPositions_spec S m p).1 (e ▸ List.mem_cons_self)⟩
  · rintro ⟨p,hp⟩ e
    have hh := (newPositions_spec S m p).2 hp
    rw [e] at hh
    exact List.not_mem_nil hh

def horizontal (m : Move) : Bool := m.1.1 == m.2.1

def Nonaligned (p q : Cell) : Prop := p.1 ≠ q.1 ∧ p.2 ≠ q.2
def nonaligned (p q : Cell) : Bool := (p.1 != q.1) && (p.2 != q.2)

theorem nonaligned_spec (p q : Cell) : nonaligned p q = true ↔ Nonaligned p q := by
  simp [nonaligned, Nonaligned]

structure State where
  occ : List Cell
  highlight : Cell
  last : List Cell  -- all positions from most recent completing turn; duplicates immaterial
  hor : Bool

def Admissible (s : State) (m : Move) : Prop :=
  Adj m.1 s.highlight ∧ Adj m.2 m.1 ∧ m.1 ∉ s.occ ∧ m.2 ∉ s.occ

def admissible (s : State) (m : Move) : Bool :=
  (neighbors s.highlight).contains m.1 && (neighbors m.1).contains m.2 &&
    !(s.occ.contains m.1) && !(s.occ.contains m.2)

theorem admissible_spec (s : State) (m : Move) : admissible s m = true ↔ Admissible s m := by
  simp [admissible,Admissible,Bool.and_eq_true,Bool.eq_false_iff,
    neighbors_spec,and_assoc]

def Alignment (s : State) (m : Move) : Prop :=
  s.last = [] ∨ ∀ p, New s.occ m p → ∃ q ∈ s.last, Nonaligned p q

def alignment (s : State) (m : Move) : Bool :=
  s.last.isEmpty || (newPositions s.occ m).all fun p => s.last.any fun q => nonaligned p q

theorem alignment_spec (s : State) (m : Move) : alignment s m = true ↔ Alignment s m := by
  simp [alignment,Alignment,List.isEmpty_iff,List.all_eq_true,List.any_eq_true,
    newPositions_spec,nonaligned_spec]

def Perpendicularity (s : State) (m : Move) : Prop :=
  ¬ HasNew s.occ m → horizontal m ≠ s.hor

def perpendicularity (s : State) (m : Move) : Bool :=
  !(newPositions s.occ m).isEmpty || (horizontal m != s.hor)

theorem perpendicularity_spec (s : State) (m : Move) :
    perpendicularity s m = true ↔ Perpendicularity s m := by
  simp only [perpendicularity, Bool.or_eq_true, Bool.not_eq_true', hasNew_spec,
    bne_iff_ne, Perpendicularity]
  by_cases h : HasNew s.occ m <;> simp [h]

def Basic (s : State) (m : Move) : Prop := Admissible s m ∧ Alignment s m ∧ Perpendicularity s m

def basic (s : State) (m : Move) : Bool := admissible s m && alignment s m && perpendicularity s m

theorem basic_spec (s : State) (m : Move) : basic s m = true ↔ Basic s m := by
  simp [basic,Basic,Bool.and_eq_true,admissible_spec,alignment_spec,perpendicularity_spec,and_assoc]

def allMoves (s : State) : List Move := (neighbors s.highlight).flatMap fun x =>
  (neighbors x).map fun y => (x,y)

theorem allMoves_spec (s : State) (m : Move) : m ∈ allMoves s ↔ Adj m.1 s.highlight ∧ Adj m.2 m.1 := by
  rcases m with ⟨x,y⟩
  simp only [allMoves,List.mem_flatMap,List.mem_map,Prod.mk.injEq,neighbors_spec]
  constructor
  · rintro ⟨a,ha,b,hb,e1,e2⟩; subst a; subst b; exact ⟨ha,hb⟩
  · rintro ⟨hx,hy⟩; exact ⟨x,hx,y,hy,rfl,rfl⟩

def CanComplete (s : State) : Prop := ∃ m, Basic s m ∧ HasNew s.occ m

def canComplete (s : State) : Bool := (allMoves s).any fun m => basic s m && !(newPositions s.occ m).isEmpty

theorem canComplete_spec (s : State) : canComplete s = true ↔ CanComplete s := by
  simp only [canComplete,List.any_eq_true,Bool.and_eq_true,basic_spec,Bool.not_eq_true',
    hasNew_spec,allMoves_spec,CanComplete]
  constructor
  · rintro ⟨m,_,h⟩; exact ⟨m,h⟩
  · rintro ⟨m,hb,hn⟩; exact ⟨m,⟨hb.1.1,hb.1.2.1⟩,hb,hn⟩

def Legal (s : State) (m : Move) : Prop := Basic s m ∧ (CanComplete s → HasNew s.occ m)

def legal (s : State) (m : Move) : Bool := basic s m && (!canComplete s || !(newPositions s.occ m).isEmpty)

theorem legal_spec (s : State) (m : Move) : legal s m = true ↔ Legal s m := by
  have hfalse : canComplete s = false ↔ ¬ CanComplete s := by
    rw [Bool.eq_false_iff]
    exact not_congr (canComplete_spec s)
  simp only [legal,Bool.and_eq_true,basic_spec,Bool.or_eq_true,Bool.not_eq_true',
    hfalse,hasNew_spec,Legal]
  by_cases h : CanComplete s <;> simp [h]

def advance (s : State) (m : Move) : State :=
  let C := newPositions s.occ m
  ⟨after s.occ m,m.2,if C.isEmpty then s.last else C,horizontal m⟩
def initial (m : Move) : State := ⟨after [] m,m.2,newPositions [] m,horizontal m⟩

def replay (s : State) : List Move → State
  | [] => s
  | m::ms => replay (advance s m) ms

def LegalTail (s : State) : List Move → Prop
  | [] => True
  | m::ms => Legal s m ∧ LegalTail (advance s m) ms

def checkTail (s : State) : List Move → Bool
  | [] => true
  | m::ms => legal s m && checkTail (advance s m) ms

theorem checkTail_spec (s : State) (ms : List Move) : checkTail s ms = true ↔ LegalTail s ms := by
  induction ms generalizing s with
  | nil => simp [checkTail,LegalTail]
  | cons m ms ih => simp [checkTail,LegalTail,Bool.and_eq_true,legal_spec,ih]

def LegalPlay : List Move → Prop
  | [] => False
  | m::ms => Adj m.2 m.1 ∧ LegalTail (initial m) ms

def checkPlay : List Move → Bool
  | [] => false
  | m::ms => (neighbors m.1).contains m.2 && checkTail (initial m) ms

theorem checkPlay_spec (ms : List Move) : checkPlay ms = true ↔ LegalPlay ms := by
  cases ms <;> simp [checkPlay,LegalPlay,Bool.and_eq_true,neighbors_spec,checkTail_spec]

def finalOccupied : List Move → List Cell
  | [] => []
  | m::ms => (replay (initial m) ms).occ

def FiveSquare (S : List Cell) (p : Cell) : Prop :=
  ∀ i j : Fin 5, (p.1 + (i.val : Int),p.2 + (j.val : Int)) ∈ S

def witness : List Move := [
  ((3,6),(3,7)), ((4,7),(4,6)), ((4,5),(5,5)), ((5,6),(6,6)),
  ((7,6),(7,7)), ((8,7),(8,6)), ((8,5),(9,5)), ((9,4),(8,4)),
  ((7,4),(7,3)), ((8,3),(8,2)), ((8,1),(7,1)), ((6,1),(6,0)),
  ((5,0),(5,1)), ((5,2),(4,2)), ((4,1),(3,1)), ((2,1),(2,0)),
  ((1,0),(1,1)), ((1,2),(0,2)), ((0,3),(1,3)), ((1,4),(1,5)),
  ((2,5),(3,5)), ((3,4),(2,4)), ((2,3),(2,2)), ((3,2),(3,3)),
  ((4,3),(4,4)), ((5,4),(5,3))]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_legal : LegalPlay witness := (checkPlay_spec witness).1 (by decide)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_filled : FiveSquare (finalOccupied witness) (1,1) := by
  have h : ((List.finRange 5).all fun i => (List.finRange 5).all fun j =>
    (finalOccupied witness).contains (1 + (i.val : Int),1 + (j.val : Int))) = true := by decide
  intro i j
  exact List.contains_iff_mem.mp (List.all_eq_true.mp (List.all_eq_true.mp h i (List.mem_finRange i)) j (List.mem_finRange j))

theorem conjecture_B_false : ¬ ∀ ms, LegalPlay ms → ∀ p, ¬ FiveSquare (finalOccupied ms) p := by
  intro h; exact h witness witness_legal (1,1) witness_filled

#print axioms neighbors_spec
#print axioms newPositions_spec
#print axioms canComplete_spec
#print axioms legal_spec
#print axioms witness_legal
#print axioms witness_filled
#print axioms conjecture_B_false
end DominoSquare10
