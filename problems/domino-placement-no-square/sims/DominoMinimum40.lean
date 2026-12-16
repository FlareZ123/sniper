import DominoSquare10

namespace DominoMinimum40
open DominoSquare10
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def advanceMode (recent : Bool) (s : State) (m : Move) : State :=
  let C := newPositions s.occ m
  ⟨after s.occ m,m.2,if recent || !C.isEmpty then C else s.last,horizontal m⟩

def LegalTailMode (recent : Bool) (s : State) : List Move → Prop
  | [] => True
  | m::ms => Legal s m ∧ LegalTailMode recent (advanceMode recent s m) ms

def checkTailMode (recent : Bool) (s : State) : List Move → Bool
  | [] => true
  | m::ms => legal s m && checkTailMode recent (advanceMode recent s m) ms

theorem checkTailMode_spec (recent : Bool) (s : State) (ms : List Move) :
    checkTailMode recent s ms = true ↔ LegalTailMode recent s ms := by
  induction ms generalizing s with
  | nil => simp [checkTailMode,LegalTailMode]
  | cons m ms ih => simp [checkTailMode,LegalTailMode,Bool.and_eq_true,legal_spec,ih]

def LegalPlayMode (recent : Bool) : List Move → Prop
  | [] => False
  | m::ms => Adj m.2 m.1 ∧ LegalTailMode recent (initial m) ms

def checkPlayMode (recent : Bool) : List Move → Bool
  | [] => false
  | m::ms => (neighbors m.1).contains m.2 && checkTailMode recent (initial m) ms

theorem checkPlayMode_spec (recent : Bool) (ms : List Move) :
    checkPlayMode recent ms = true ↔ LegalPlayMode recent ms := by
  cases ms <;> simp [checkPlayMode,LegalPlayMode,Bool.and_eq_true,neighbors_spec,checkTailMode_spec]

def replayMode (recent : Bool) (s : State) : List Move → State
  | [] => s
  | m::ms => replayMode recent (advanceMode recent s m) ms

def finalMode (recent : Bool) : List Move → List Cell
  | [] => []
  | m::ms => (replayMode recent (initial m) ms).occ

def variantWitness : List Move := [
  ((0,0),(0,1)), ((1,1),(1,0)), ((1,-1),(2,-1)), ((2,0),(2,1)),
  ((3,1),(3,0)), ((4,0),(5,0)), ((5,1),(4,1)), ((4,2),(5,2)),
  ((5,3),(5,4)), ((4,4),(4,3)), ((3,3),(3,2)), ((2,2),(1,2)),
  ((1,3),(2,3)), ((2,4),(1,4)), ((1,5),(1,6)), ((2,6),(2,5)),
  ((3,5),(3,4))]

theorem variantLegal : LegalPlayMode true variantWitness :=
  (checkPlayMode_spec true variantWitness).mp (by decide)

def fiveAt (S : List Cell) (p : Cell) : Bool :=
  (List.finRange 5).all fun i => (List.finRange 5).all fun j =>
    S.contains (p.1+(i.val : Int),p.2+(j.val : Int))

theorem fiveAt_spec (S : List Cell) (p : Cell) : fiveAt S p = true ↔ FiveSquare S p := by
  simp [fiveAt,FiveSquare,List.all_eq_true]

theorem variantFilled : FiveSquare (finalMode true variantWitness) (1,0) :=
  (fiveAt_spec _ _).mp (by decide)

theorem variantBFalse : ¬ ∀ ms, LegalPlayMode true ms → ∀ p, ¬ FiveSquare (finalMode true ms) p := by
  intro h; exact h variantWitness variantLegal (1,0) variantFilled

def hasFive (S : List Cell) : Bool := S.any fun p => fiveAt S p

theorem hasFive_spec (S : List Cell) : hasFive S = true ↔ ∃ p, FiveSquare S p := by
  simp only [hasFive,List.any_eq_true,fiveAt_spec]
  constructor
  · rintro ⟨p,_,h⟩; exact ⟨p,h⟩
  · rintro ⟨p,h⟩
    refine ⟨p,?_,h⟩
    simpa using h ⟨0,by decide⟩ ⟨0,by decide⟩

def choices (s : State) : List Move :=
  let ms := (allMoves s).filter fun m => basic s m
  let cs := ms.filter fun m => !(newPositions s.occ m).isEmpty
  if cs.isEmpty then ms else cs

theorem choices_spec (s : State) (m : Move) : m ∈ choices s ↔ Legal s m := by
  let ms := (allMoves s).filter fun m => basic s m
  let cs := ms.filter fun m => !(newPositions s.occ m).isEmpty
  have hm (x : Move) : x ∈ ms ↔ Basic s x := by
    simp only [ms,List.mem_filter,basic_spec,allMoves_spec]
    exact ⟨And.right,fun h => ⟨⟨h.1.1,h.1.2.1⟩,h⟩⟩
  have hc (x : Move) : x ∈ cs ↔ Basic s x ∧ HasNew s.occ x := by
    simp only [cs,List.mem_filter,hm,Bool.not_eq_true',hasNew_spec]
  have he : cs.isEmpty = true ↔ ¬ CanComplete s := by
    rw [List.isEmpty_iff]
    constructor
    · intro h e
      obtain ⟨x,hx⟩ := e
      have hx' := (hc x).mpr hx
      rw [h] at hx'; exact List.not_mem_nil hx'
    · intro h
      cases e : cs with
      | nil => rfl
      | cons x xs => exact False.elim (h ⟨x,(hc x).mp (e ▸ List.mem_cons_self)⟩)
  change m ∈ (if cs.isEmpty then ms else cs) ↔ Legal s m
  by_cases h : CanComplete s
  · have hh : cs.isEmpty = false := by
      cases e : cs.isEmpty <;> simp_all
    simp [hh,hc,Legal,h]
  · have hh := he.mpr h
    simp [hh,hm,Legal,h]

def safeUntil (recent : Bool) : Nat → State → Bool
  | 0,s => !hasFive s.occ
  | n+1,s => !hasFive s.occ && (choices s).all (fun m => safeUntil recent n (advanceMode recent s m))

theorem safeUntil_sound (recent : Bool) (fuel : Nat) (s : State) (ms : List Move)
    (hlen : ms.length ≤ fuel) (hlegal : LegalTailMode recent s ms)
    (hs : safeUntil recent fuel s = true) : ∀ p, ¬ FiveSquare (replayMode recent s ms).occ p := by
  induction fuel generalizing s ms with
  | zero =>
    have he : ms=[] := List.length_eq_zero_iff.mp (by omega)
    subst ms
    simp only [safeUntil,Bool.not_eq_true'] at hs
    intro p hp
    have h := (hasFive_spec _).mpr ⟨p,hp⟩
    simp only [replayMode] at h
    rw [hs] at h
    contradiction
  | succ n ih =>
    simp only [safeUntil,Bool.and_eq_true,Bool.not_eq_true',List.all_eq_true] at hs
    cases ms with
    | nil =>
      intro p hp
      have h := (hasFive_spec _).mpr ⟨p,hp⟩
      simp only [replayMode] at h
      rw [hs.1] at h
      contradiction
    | cons m ms =>
      simp only [LegalTailMode] at hlegal
      have hmem := (choices_spec s m).mpr hlegal.1
      exact ih (advanceMode recent s m) ms (by simp at hlen; omega) hlegal.2 (hs.2 m hmem)

def normState : State := advanceMode false (initial ((0,0),(0,1))) ((1,1),(1,0))

theorem normStateSame : normState = advanceMode true (initial ((0,0),(0,1))) ((1,1),(1,0)) := rfl

-- All declarations below use kernel reduction, not native_decide.
#print axioms checkTailMode_spec
#print axioms variantBFalse
#print axioms hasFive_spec
#print axioms choices_spec
#print axioms safeUntil_sound
end DominoMinimum40
