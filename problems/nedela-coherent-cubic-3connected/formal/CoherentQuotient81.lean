import Std

namespace CoherentQuotient81

/-- (active-port bitmask, internal J-edge count). Each representative state
    has no closed A-component and either zero or one open A-component. -/
abbrev State := Nat × Nat
abbrev Sig := List State

def reps : List Sig := [
  [(0,0),(7,0)],
  [(0,1),(6,0),(5,0),(3,0)],
  [(0,0),(6,1),(5,1),(7,0)],
  [(0,1),(6,0),(5,0),(7,1)],
  [(0,0),(6,1),(5,1)],
  [(0,1),(3,0),(7,1)],
  [(0,1),(5,0),(7,1)],
  [(0,1),(6,0),(7,1)],
  [(0,1)], [(3,1)], [(5,1)], [(6,1)],
  [(6,1),(5,1)], [], [(0,1),(7,1)] ]

def countBoth (a b : Nat) (active : Bool) : Nat :=
  ([0,1,2] : List Nat).countP (fun i => (a.testBit i == active) && (b.testBit i == active))

/-- 0 = impossible, 1 = stable but incoherent, 2 = coherent. Two or more
    A-A port edges form a cycle because each side has at most one A-block. -/
def glueState (a b : State) : Nat :=
  let aa := countBoth a.1 b.1 true
  let jj := countBoth a.1 b.1 false
  let k := a.2 + b.2 + jj
  let c := (if a.1 == 0 then 0 else 1) + (if b.1 == 0 then 0 else 1) - aa
  if aa > 1 || k > 1 then 0
  else if c == 1 then 2
  else if c == 2 && k == 0 then 1 else 0

def glue (a b : Sig) : Nat :=
  a.foldl (fun m x => b.foldl (fun m y => max m (glueState x y)) m) 0

/-- All 225 ordered representative pairs: stable implies coherent.
    Checked by kernel evaluation of the explicit finite table. -/
theorem no_stable_only_pair :
    reps.all (fun a => reps.all (fun b => glue a b != 1)) = true := by decide

end CoherentQuotient81
#print axioms CoherentQuotient81.no_stable_only_pair
