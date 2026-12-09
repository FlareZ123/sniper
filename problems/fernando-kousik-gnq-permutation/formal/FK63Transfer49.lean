import Std
namespace FK63Transfer49
set_option maxHeartbeats 0
set_option maxRecDepth 20000

def rows : List Nat := [0,1,2,3]
def bit (n j : Nat) : Nat := (n >>> j) &&& 1
def pop (n : Nat) : Nat := rows.foldl (fun s j => s + bit n j) 0
def rotMask (n : Nat) : Nat := ((n <<< 1) &&& 15) ||| (n >>> 3)
def encE (x : Nat) : Nat := rows.foldl (fun s j => s + (((x >>> (2*j)) &&& 3) <<< (3*j))) 0
def decE (e : Nat) : Nat := rows.foldl (fun s j => s + (((e >>> (3*j)) &&& 3) <<< (2*j))) 0
def sumE (e : Nat) : Nat := rows.foldl (fun s j => s + ((e >>> (3*j)) &&& 7)) 0
def unit (j : Nat) : Nat := 1 <<< (3*(j%4))
def stateCodes : Array Nat := ((List.range 4096).filter fun c => sumE (encE (c/16)) == 2 + pop (c%16)).toArray
-- Compact code: borrow mask in the low four bits, four base-four carry digits above it.
def indexAux (code : Nat) : Nat → Nat → Nat → Nat
  | 0, l, _ => l
  | f+1, l, r => if l >= r then l else
    let m := (l+r)/2
    if stateCodes[m]! < code then indexAux code f (m+1) r else indexAux code f l m

def stateIndex (code : Nat) : Nat := indexAux code 10 0 stateCodes.size
def rotState (code : Nat) : Nat :=
  let e := code/16
  rotMask (code%16) + 16*(((e <<< 2) &&& 255) ||| (e >>> 6))
def rotIndex (i : Nat) : Nat := stateIndex (rotState stateCodes[i]!)
def subsets (I : Nat) : List Nat := (List.range 16).filter fun j => j &&& I == j

def mono (I J K : Nat) : List Nat :=
  let A := rows.foldl (fun s j => if bit I j == 1 && bit J j == 0 then s+unit (j+1) else s) 0
  let tr := rows.foldl (fun L j => if bit J j == 0 then L else L.flatMap fun a => rows.map fun r => a+unit r) [A]
  rows.foldl (fun L j => if bit K j == 0 then L else L.flatMap fun a => [a+unit (j+2),a+unit (j+3)]) tr

def rawNext (I : Nat) (full : Bool) (code : Nat) : List Nat :=
  let b := code%16; let e := encE (code/16)
  (subsets I).flatMap fun J =>
    let A := rotMask J
    let K := A ^^^ J ^^^ b
    let b' := ((15 ^^^ A) &&& (J ||| b)) ||| (J &&& b)
    if full && K != 15 then [] else
      (mono I J K).filterMap fun n =>
        let z := e+n
        if z &&& 585 != 0 then none else
          some (b' + 16*decE (z/2))
-- Multiplicities are retained. The transfer operation is XOR, so duplicates cancel exactly.
def nextRow (I : Nat) (full : Bool) (i : Nat) : List Nat :=
  (rawNext I full stateCodes[i]!).map stateIndex

def makeGraph (I : Nat) (full : Bool) : Array (List Nat) := (List.range stateCodes.size).toArray.map (nextRow I full)

def diag : Array Nat := (List.range stateCodes.size).toArray.map (fun i => 1 <<< i)
def apply (G : Array (List Nat)) (F : Array Nat) : Array Nat :=
  G.map (fun L => L.foldl (fun s d => s ^^^ F[d]!) 0)
def iterate (G : Array (List Nat)) : Nat → Array Nat → Array Nat
  | 0, F => F
  | n+1, F => iterate G n (apply G F)
-- Prefix 3,3,5 in low-to-high column order; bulk is 3.
def moment (G H : Array (List Nat)) (F : Array Nat) : Bool :=
  let T := apply G (apply G (apply H F))
  (List.range stateCodes.size).foldl (fun s i => Bool.xor s (Nat.testBit T[rotIndex i]! i)) false

def periodTest (full : Bool) (a b : Nat) : Bool :=
  let G := makeGraph 3 full
  iterate G a diag == iterate G b diag

def momentTest (full : Bool) (count : Nat) : Bool :=
  let G := makeGraph 3 full; let H := makeGraph 5 full
  let r := (List.range count).foldl (fun st _ => (st.1 && (moment G H st.2 == full),apply G st.2)) (true,diag)
  r.1

#eval stateCodes.size
#eval periodTest false 3 15
#eval periodTest true 2 3
#eval momentTest false 15
#eval momentTest true 3
end FK63Transfer49
