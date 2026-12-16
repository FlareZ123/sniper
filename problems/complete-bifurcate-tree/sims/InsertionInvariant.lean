import Std

abbrev Word := List Nat
abbrev Marked := Word × Nat

def insertAt (w : Word) (i x : Nat) : Word := w.take i ++ [x] ++ w.drop i

def windows (w : Word) (n : Nat) : List Word :=
  (List.range (w.length + 1 - n)).map fun i => (w.drop i).take n

def squareAt (w : Word) (p : Nat) : Bool :=
  (windows w (2*p)).any fun v => v.take p == v.drop p

def hasSquare (w : Word) (p : Nat) : Bool :=
  (List.range p).any fun i => squareAt w (i+1)

def normalize (w : Word) : Word :=
  (w.foldl (fun (acc : Word × Word) x =>
    if acc.1.contains x then (acc.1, acc.2 ++ [acc.1.idxOf x])
    else (acc.1 ++ [x], acc.2 ++ [acc.1.length])) ([],[])).2

def good (p : Nat) (F : List Word) (w : Word) : Bool :=
  !hasSquare w p && !F.any (fun f => (windows w f.length).any fun v => normalize v == f)

def roots (q : Nat) : Nat → List Word
  | 0 => [[]]
  | n+1 => (roots q n).flatMap fun w =>
    let d := w.eraseDups.length
    (List.range (min q (d+1))).map fun x => w ++ [x]

def forbidden (q p : Nat) (F : List Word) : List Word :=
  ((List.range p).flatMap fun k => (roots q (k+1)).map fun w => w++w) ++ F

def nearPatterns (q p : Nat) (F : List Word) : List Marked :=
  ((forbidden q p F).flatMap fun w =>
    (List.range w.length).filterMap fun i =>
      let v := w.take i ++ w.drop (i+1)
      if good p F v then some (normalize v,i) else none).eraseDups

def allWords (q : Nat) : Nat → List Word
  | 0 => [[]]
  | n+1 => (allWords q n).flatMap fun w => (List.range q).map fun x => w ++ [x]

def markedUnions (q p : Nat) (F : List Word) : List Marked :=
  let W := nearPatterns q p F
  let perms := (allWords q q).filter fun w => w.eraseDups.length == q
  (W.flatMap fun (a,i) => W.flatMap fun (b,j) =>
    if i < j || a.length-i > b.length-j then [] else
      perms.filterMap fun perm =>
        let c := b.map fun x => perm[x]!
        let k := a.length-i+j
        if a.drop (i-j) == c.take k then some (normalize (a ++ c.drop k),i) else none).eraseDups

def checkInvariant (q p : Nat) (F : List Word) : Nat × Nat × Nat × Nat :=
  let W := nearPatterns q p F
  let U := markedUnions q p F
  let A := U.filter fun (w,_) => good p F w
  let D := A.filter fun (w,i) => !(List.range q).any fun x => good p F (insertAt w i x)
  (W.length,U.length,A.length,D.length)

def zimin : Word := [0,1,0,2,0,1,0]

#eval checkInvariant 5 3 []
#eval checkInvariant 5 4 [zimin]

theorem periodThreeChecked : checkInvariant 5 3 [] = (8,112,49,0) := by native_decide

theorem periodFourChecked : checkInvariant 5 4 [zimin] = (24,1278,597,0) := by native_decide
