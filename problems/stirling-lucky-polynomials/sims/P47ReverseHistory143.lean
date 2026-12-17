import Lean

open List

namespace P47Exact143

abbrev Poly := List Nat
abbrev State := List Nat
abbrev Row := List (State × Poly)

def pAdd (a b : Poly) : Poly :=
  (List.range (max a.length b.length)).map fun i =>
    (a[i]?).getD 0 + (b[i]?).getD 0

def pScale (c : Nat) (p : Poly) : Poly := p.map (fun x => c * x)
def pShift (p : Poly) : Poly := 0 :: p

def pSum (ps : List Poly) : Poly := ps.foldl pAdd []

def admissibleStates : Nat → List State
  | 0 => [[]]
  | n + 1 =>
      (admissibleStates n).flatMap fun h =>
        (List.range (n + 1)).filterMap fun x =>
          let v := x + 1
          if h.isEmpty || h.getLast! ≤ v then some (h ++ [v]) else none

def lookup (row : Row) (h : State) : Poly :=
  match row.find? (fun p => p.1 == h) with
  | some p => p.2
  | none => []

def removeTwo (h : State) (v : Nat) : State := (h.erase v).erase v

def bTerms (row : Row) (h : State) (n : Nat) : List Poly :=
  let m := h.getLast!
  (h.eraseDups).flatMap fun v =>
    let c := h.count v
    if c < 2 then [] else
      (List.range (n - m)).map fun j =>
        let u := m + j
        let parent := removeTwo h v ++ [u]
        pScale (c - 1) (lookup row parent)

def statePoly (row : Row) (h : State) (n : Nat) : Poly :=
  let parentA := h.take (n - 1)
  pAdd (pShift (lookup row parentA)) (pSum (bTerms row h n))

def makeRow : Nat → Row
  | 0 => [([], [1])]
  | n + 1 =>
      let prev := makeRow n
      (admissibleStates (n + 1)).map fun h => (h, statePoly prev h (n + 1))

def fullPoly (n : Nat) : Poly := pSum ((makeRow n).map Prod.snd)

def cutoffSum (n : Nat) : Poly :=
  pSum ((makeRow n).filterMap fun entry =>
    let h := entry.1
    let p := entry.2
    if h.getLast! < n then some (pScale (n - h.getLast!) p) else none)

def pCoeff (p : Poly) (k : Nat) : Nat := (p[k]?).getD 0

/-- The statewise reverse A/B recurrence gives the exact fifth row. -/
theorem exactRowFive : fullPoly 5 = [0, 24, 194, 417, 268, 42] := by
  decide

/-- Sum of the five maximum-cutoff rows below the full maximum. -/
theorem exactCutoffSumFive : cutoffSum 5 = [0, 96, 662, 1138, 508, 48] := by
  decide

/-- The top two coefficients satisfy the terminal drop at order five. -/
theorem terminalDropFive : pCoeff (fullPoly 5) 4 ≥ pCoeff (fullPoly 5) 5 + 3 := by
  decide

end P47Exact143
