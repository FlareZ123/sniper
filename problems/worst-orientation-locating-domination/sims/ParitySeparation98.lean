import Std

namespace ParitySeparation98

-- A cross-edge is absent or oriented in exactly one direction.
inductive Arc where
  | absent | toRight | toLeft
  deriving DecidableEq

def Arc.present : Arc -> Bool
  | .absent => false
  | _ => true

def Arc.rightward : Arc -> Bool
  | .toRight => true
  | _ => false

def Arc.leftward : Arc -> Bool
  | .toLeft => true
  | _ => false

def bit (b : Bool) : Nat := if b then 1 else 0

-- a,b,c,d are the 2-by-2 crossing entries, rows on the left.
def edges (a b c d : Arc) : Nat :=
  bit a.present + bit b.present + bit c.present + bit d.present

def separators (a b c d : Arc) : Nat :=
  bit (a.rightward != b.rightward) + bit (c.rightward != d.rightward) +
  bit (a.leftward != c.leftward) + bit (b.leftward != d.leftward)

-- Four edge directions give four possible distinguishing vertices.
-- All 3^4 possible crossing matrices are kernel-checked.
theorem crossing_parity (a b c d : Arc) :
    edges a b c d % 2 = separators a b c d % 2 := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem odd_cross_forces_separator (a b c d : Arc) :
    edges a b c d % 2 = 1 -> 0 < separators a b c d := by
  intro h
  have hp := crossing_parity a b c d
  omega

-- A set locates the vertices outside it, without yet requiring domination.
def Locates {V : Type} (arc : V -> V -> Bool) (S : V -> Prop) : Prop :=
  forall u v : V, u ≠ v -> ¬ S u -> ¬ S v ->
    exists w : V, S w /\ arc w u ≠ arc w v

def Dominates {V : Type} (arc : V -> V -> Bool) (S : V -> Prop) : Prop :=
  forall u : V, ¬ S u -> exists w : V, S w /\ arc w u = true

theorem locates_mono {V : Type} (arc : V -> V -> Bool) (S T : V -> Prop)
    (h : Locates arc S) (hST : forall w, S w -> T w) : Locates arc T := by
  intro u v huv hu hv
  obtain ⟨w, hw, hdiff⟩ := h u v huv (fun hs => hu (hST u hs)) (fun hs => hv (hST v hs))
  exact ⟨w, hST w hw, hdiff⟩

theorem at_most_one_empty_trace {V : Type} (arc : V -> V -> Bool) (S : V -> Prop)
    (h : Locates arc S) (u v : V) (hu : ¬ S u) (hv : ¬ S v)
    (hu0 : forall w, S w -> arc w u = false)
    (hv0 : forall w, S w -> arc w v = false) : u = v := by
  classical
  by_cases huv : u = v
  case pos => exact huv
  case neg =>
    obtain ⟨w, hw, hdiff⟩ := h u v huv hu hv
    exact False.elim (hdiff ((hu0 w hw).trans (hv0 w hw).symm))

theorem one_extra_repairs_domination {V : Type} (arc : V -> V -> Bool) (S : V -> Prop)
    (h : Locates arc S) :
    exists extra : Option V,
      Locates arc (fun w => S w ∨ extra = some w) /\
      Dominates arc (fun w => S w ∨ extra = some w) := by
  classical
  by_cases hd : Dominates arc S
  case pos =>
    refine ⟨none, ?_, ?_⟩
    case refine_1 => exact locates_mono arc S _ h (fun _ hw => Or.inl hw)
    case refine_2 =>
      intro u hu
      obtain ⟨w, hw, hw1⟩ := hd u (fun hs => hu (Or.inl hs))
      exact ⟨w, Or.inl hw, hw1⟩
  case neg =>
    have ex : exists u : V, ¬ S u /\ forall w, S w -> arc w u = false := by
      apply Classical.byContradiction; intro hex
      apply hd
      intro u hu
      apply Classical.byContradiction; intro hno
      apply hex
      refine ⟨u, hu, ?_⟩
      intro w hw
      cases ha : arc w u
      case false => rfl
      case true => exact False.elim (hno ⟨w, hw, ha⟩)
    obtain ⟨u, hu, hu0⟩ := ex
    refine ⟨some u, ?_, ?_⟩
    case refine_1 => exact locates_mono arc S _ h (fun _ hw => Or.inl hw)
    case refine_2 =>
      intro v hv
      have hvS : ¬ S v := fun hs => hv (Or.inl hs)
      have huv : u ≠ v := fun he => hv (Or.inr (congrArg some he))
      obtain ⟨w, hw, hdiff⟩ := h u v huv hu hvS
      have hw1 : arc w v = true := by
        have hw0 := hu0 w hw
        cases ha : arc w v
        case false => exact False.elim (hdiff (hw0.trans ha.symm))
        case true => rfl
      exact ⟨w, Or.inl hw, hw1⟩

end ParitySeparation98

#print axioms ParitySeparation98.crossing_parity
#print axioms ParitySeparation98.odd_cross_forces_separator
#print axioms ParitySeparation98.locates_mono
#print axioms ParitySeparation98.at_most_one_empty_trace
#print axioms ParitySeparation98.one_extra_repairs_domination
