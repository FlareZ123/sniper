import Lean

/- Independent finite Boolean part of Liu C4 classification. Geometric
   implications and actual polygon constructions are verified separately. -/
namespace C4FiniteAgent23
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def b (m i : Nat) : Bool := m.testBit i

def easy (m : Nat) : Bool := b m 0 || b m 4 || b m 11

def cross (m : Nat) : Bool := b m 9 || b m 10

def left (p : Nat → Bool) : Bool :=
  !p 1 && ((p 3 && p 7 && !p 9 && !p 10) ||
    (p 3 && p 9 && !p 10) || (p 2 && p 3 && !p 10) ||
    (p 2 && p 7 && !p 9 && !p 10))

def reflectIndex (i : Nat) : Nat :=
  match i with
  | 1 => 5 | 5 => 1 | 2 => 6 | 6 => 2 | 3 => 8 | 8 => 3
  | 4 => 11 | 11 => 4 | 9 => 10 | 10 => 9 | _ => i

def neg (m : Nat) : Bool :=
  !easy m && ((b m 7 && !b m 1 && !b m 5 && !b m 9 && !b m 10) ||
    left (b m) || left (fun i => b m (reflectIndex i)))

def countMasks (p : Nat → Bool) : Nat := (List.range 4096).countP p

theorem exactCounts :
  countMasks easy = 3584 ∧
  countMasks (fun m => !easy m && cross m && !neg m) = 320 ∧
  countMasks (fun m => !easy m && cross m && neg m) = 64 ∧
  countMasks (fun m => !easy m && !cross m && !neg m) = 73 ∧
  countMasks (fun m => !easy m && !cross m && neg m) = 55 ∧
  countMasks neg = 119 := by decide

def baseWords : List Nat := [30,7,13,25,5,9,6,12,24,4,8,0]
def resWords : List Nat := [2,3,10,16,17,18,20]
def resIndex : List Nat := [1,2,3,5,6,7,8]
def bits (l : List Nat) : Nat := l.foldl (fun a i => a ||| (1 <<< i)) 0

def expand (m : Nat) (ws : List Nat) : Nat :=
  (ws.zipIdx).foldl (fun a (v,i) => if b m i then a ||| (1 <<< v) else a) 0

def compress (C : Nat) (ws : List Nat) : Nat :=
  (ws.zipIdx).foldl (fun a (v,i) => if b C v then a ||| (1 <<< i) else a) 0

def resCode (m : Nat) : Nat := bits baseWords ||| expand m resWords

def allowed : Nat := bits (baseWords ++ resWords)

def product (C A : Nat) : Nat :=
  (List.range 32).foldl (fun r x => if b C x then r ||| (1 <<< (x &&& A)) else r) C

def mark (R D : Nat) : Nat :=
  if D &&& allowed == D then R ||| (1 <<< compress D resWords) else R

def step (R m : Nat) : Nat :=
  if b R m then
    (List.range 32).foldl (fun r A =>
      let P := product (resCode m) A
      mark (mark r P) (P ||| (1 <<< A))) R
  else R

def reflWord (x : Nat) : Nat :=
  (x &&& 1) ||| ((x &&& 2) <<< 3) ||| ((x &&& 4) <<< 1) |||
  ((x &&& 8) >>> 1) ||| ((x &&& 16) >>> 3)

def reflCode (C : Nat) : Nat :=
  (List.range 32).foldl (fun r x => if b C x then r ||| (1 <<< reflWord x) else r) 0

def initial : Nat :=
  [0,4,8,68,72,130,134,264].foldl (fun R m =>
    let C := resCode (compress m resIndex)
    R ||| (1 <<< compress C resWords) ||| (1 <<< compress (reflCode C) resWords)) 0

def reached : Nat := (List.range 128).foldl step initial

def want : Nat :=
  (List.range 128).foldl (fun R m => if !neg (expand m resIndex) then R ||| (1 <<< m) else R) 0

theorem residualExact : reached = want := by decide

#print axioms exactCounts
#print axioms residualExact
end C4FiniteAgent23
