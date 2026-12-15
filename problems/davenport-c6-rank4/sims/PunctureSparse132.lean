import PunctureDual132
open Lean.Grind
namespace DavenportPunctureDual132

-- A sparse dual may name only the nonzero row multipliers. Out-of-bounds
-- indices denote the tautology 0=0, so no unchecked lookup is required.
abbrev Entry := Nat × F
def zeroRow : Row := ⟨[],0⟩
def rowAt (rs : List Row) (i : Nat) : Row := rs[i]?.getD zeroRow

def sparseCheck (rs : List Row) (es : List Entry) : Bool :=
  check (es.map (fun e => rowAt rs e.1)) (es.map Prod.snd)

theorem rowAt_holds (rs : List Row) (p : Poly) (h : ∀ r∈rs,Holds r p) (i : Nat) :
    Holds (rowAt rs i) p := by
  unfold rowAt
  cases he : rs[i]? with
  | none => rfl
  | some r =>
    have hm : r∈rs := List.mem_of_getElem? he
    exact h r hm

theorem sparseCheck_sound (rs : List Row) (es : List Entry) (p : Poly)
    (hd : degreeLE 3 p) (h : sparseCheck rs es=true) (hp : ∀ r∈rs,Holds r p) : False := by
  apply check_sound _ _ p hd h
  intro r hr
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hr
  exact rowAt_holds rs p hp e.1

#print axioms rowAt_holds
#print axioms sparseCheck_sound
end DavenportPunctureDual132
