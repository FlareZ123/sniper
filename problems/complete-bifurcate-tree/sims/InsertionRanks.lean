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

def samePattern (u v : Word) : Bool :=
  normalize u == normalize v || normalize u.reverse == normalize v

def containsPattern (w f : Word) : Bool :=
  (windows w f.length).any fun u => samePattern u f

def blocked (q p : Nat) (prior : List Word) (m : Marked) : Bool :=
  !hasSquare m.1 p && m.2 <= m.1.length && (List.range q).all fun x =>
    let v := insertAt m.1 m.2 x
    hasSquare v p || prior.any (containsPattern v)

def rankCertificate (q p : Nat) (prior : List Word) : List Marked → Bool
  | [] => true
  | m::ms => blocked q p prior m && rankCertificate q p (m.1::prior) ms

def fourLetterCert : List Marked := [([0,1,0,2,3,2],3),([0,1,2,3,2],2),([0,1,2,1],1),([0,1,2,3],2),([0,1,0],0),([0,1,2],1),([0,1],0),([0],0)]

def ziminCert : List Marked := [([0,1,0,3,4,3,2,3,4,3],3),([0,1,0,2,0,1,0,4,3],7),([0,2,3,2,1,2,3,2],1),([0,2,0,1,0,2,0],0)]

theorem fourLetterChecked : rankCertificate 4 2 [] fourLetterCert = true := by decide

theorem ziminChecked : rankCertificate 5 5 [] ziminCert = true := by decide

#eval rankCertificate 4 2 [] fourLetterCert
#eval rankCertificate 5 5 [] ziminCert
