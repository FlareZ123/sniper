import Std

namespace LowRankActions71

structure Ty where
  name : String
  exps : List Nat
  deriving Repr, DecidableEq, BEq, Inhabited

def Ty.dim (t : Ty) : Nat := (t.exps.map fun e => 2*e+1).sum
def Ty.rank (t : Ty) : Nat := t.exps.length
def Ty.top (t : Ty) : Nat := t.exps.foldl max 0
def Ty.codim (t : Ty) : Nat := ((List.range 25).filter fun c => t.dim <= c*(c+1)/2).headD 25

-- All compact simple Lie algebra types of dimension <= 300.
def types : List Ty := [
  ⟨"E8", [1, 7, 11, 13, 17, 19, 23, 29]⟩,
  ⟨"C12", [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23]⟩,
  ⟨"B12", [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23]⟩,
  ⟨"D12", [1, 3, 5, 7, 9, 11, 11, 13, 15, 17, 19, 21]⟩,
  ⟨"C11", [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21]⟩,
  ⟨"B11", [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21]⟩,
  ⟨"D11", [1, 3, 5, 7, 9, 10, 11, 13, 15, 17, 19]⟩,
  ⟨"C10", [1, 3, 5, 7, 9, 11, 13, 15, 17, 19]⟩,
  ⟨"B10", [1, 3, 5, 7, 9, 11, 13, 15, 17, 19]⟩,
  ⟨"D10", [1, 3, 5, 7, 9, 9, 11, 13, 15, 17]⟩,
  ⟨"C9", [1, 3, 5, 7, 9, 11, 13, 15, 17]⟩,
  ⟨"B9", [1, 3, 5, 7, 9, 11, 13, 15, 17]⟩,
  ⟨"E7", [1, 5, 7, 9, 11, 13, 17]⟩,
  ⟨"A16", [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]⟩,
  ⟨"A15", [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]⟩,
  ⟨"D9", [1, 3, 5, 7, 8, 9, 11, 13, 15]⟩,
  ⟨"C8", [1, 3, 5, 7, 9, 11, 13, 15]⟩,
  ⟨"B8", [1, 3, 5, 7, 9, 11, 13, 15]⟩,
  ⟨"A14", [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]⟩,
  ⟨"A13", [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13]⟩,
  ⟨"D8", [1, 3, 5, 7, 7, 9, 11, 13]⟩,
  ⟨"C7", [1, 3, 5, 7, 9, 11, 13]⟩,
  ⟨"B7", [1, 3, 5, 7, 9, 11, 13]⟩,
  ⟨"A12", [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]⟩,
  ⟨"A11", [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]⟩,
  ⟨"D7", [1, 3, 5, 6, 7, 9, 11]⟩,
  ⟨"E6", [1, 4, 5, 7, 8, 11]⟩,
  ⟨"C6", [1, 3, 5, 7, 9, 11]⟩,
  ⟨"B6", [1, 3, 5, 7, 9, 11]⟩,
  ⟨"F4", [1, 5, 7, 11]⟩,
  ⟨"A10", [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]⟩,
  ⟨"A9", [1, 2, 3, 4, 5, 6, 7, 8, 9]⟩,
  ⟨"D6", [1, 3, 5, 5, 7, 9]⟩,
  ⟨"C5", [1, 3, 5, 7, 9]⟩,
  ⟨"B5", [1, 3, 5, 7, 9]⟩,
  ⟨"A8", [1, 2, 3, 4, 5, 6, 7, 8]⟩,
  ⟨"A7", [1, 2, 3, 4, 5, 6, 7]⟩,
  ⟨"D5", [1, 3, 4, 5, 7]⟩,
  ⟨"C4", [1, 3, 5, 7]⟩,
  ⟨"B4", [1, 3, 5, 7]⟩,
  ⟨"A6", [1, 2, 3, 4, 5, 6]⟩,
  ⟨"A5", [1, 2, 3, 4, 5]⟩,
  ⟨"D4", [1, 3, 3, 5]⟩,
  ⟨"C3", [1, 3, 5]⟩,
  ⟨"B3", [1, 3, 5]⟩,
  ⟨"G2", [1, 5]⟩,
  ⟨"A4", [1, 2, 3, 4]⟩,
  ⟨"A3", [1, 2, 3]⟩,
  ⟨"B2", [1, 3]⟩,
  ⟨"A2", [1, 2]⟩,
  ⟨"A1", [1]⟩]

def target (s : String) : Ty := (types.find? fun t => t.name == s).getD ⟨"invalid", []⟩

def suffixes {α : Type} : List α → List (List α)
  | [] => []
  | a::as => (a::as) :: suffixes as

def gs : Nat → Nat → List Ty → List (List Ty)
  | 0, _, _ => [[]]
  | fuel+1, budget, ts => [] :: (suffixes ts).flatMap (fun ss =>
      match ss with
      | [] => []
      | t::_ => if t.codim <= budget then (gs fuel (budget-t.codim) ss).map (t::·) else [])

def sub : List Nat → List Nat → Option (List Nat)
  | a, [] => some a
  | a, b::bs => if a.contains b then sub (a.erase b) bs else none

def hs : Nat → List Nat → List Ty → List (List Ty)
  | 0, rem, _ => if rem.isEmpty then [[]] else []
  | fuel+1, rem, ts =>
      if rem.isEmpty then [[]] else (suffixes ts).flatMap (fun ss =>
        match ss with
        | [] => []
        | t::_ => if t.top != rem.foldl max 0 then [] else
          match sub rem t.exps with
          | none => []
          | some rem' => (hs fuel rem' ss).map (t::·))

def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x::xs => let s := subsets xs; s ++ s.map (x::·)

def overlaps (a b : List Nat) : Bool := a.any b.contains

def merge (a : List Nat) (cs : List (List Nat)) : List (List Nat) :=
  let (yes,no) := cs.partition (overlaps a)
  (a ++ yes.flatten) :: no

def connected : List (List (List Nat)) → List (List Nat) → Nat → Bool
  | [], cs, m => cs.length == 1 && (List.range m).all (cs.headD []).contains
  | os::oss, cs, m => os.any (fun o => connected oss (merge o cs) m)

def support (g h : List Ty) : Bool :=
  if h.isEmpty then g.length == 1 else
  let indices := List.range h.length
  let ss := (subsets indices).filter (!·.isEmpty)
  let opts := g.map (fun t => ss.filter (fun inds =>
    let xs := inds.map (fun i => h[i]!)
    (xs.map Ty.dim).sum <= t.dim - t.codim && (xs.map Ty.rank).sum <= t.rank))
  connected opts [] h.length

def candidates (s : String) : List (List String × List String) :=
  let t := target s
  let ts := types.filter (fun u => u.codim <= t.dim)
  let gs' := gs (t.dim/4) t.dim (ts.filter (fun u => u.name != "A1"))
  (gs'.flatMap (fun g =>
    match sub (g.flatMap Ty.exps) t.exps with
    | none => []
    | some rem => (hs rem.length rem ts).filterMap (fun h =>
      if support g h then some (g.map Ty.name, h.map Ty.name) else none)))

set_option maxRecDepth 100000
set_option maxHeartbeats 0

#eval candidates "A2"
#eval candidates "B2"
#eval candidates "A3"
#eval candidates "A4"
#eval candidates "C3"

theorem su3 : candidates "A2" = [(["A2"], [])] := by decide
theorem sp2 : candidates "B2" = [(["B2"], [])] := by decide
theorem su4 : candidates "A3" = [(["A3"], []), (["B2", "A2"], ["A1"])] := by decide
#print axioms su3
#print axioms sp2
#print axioms su4
end LowRankActions71
