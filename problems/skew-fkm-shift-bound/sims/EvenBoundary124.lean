import Std
namespace EvenBoundary124
abbrev Pair := Nat × Nat
def gens (A B : Nat) : List Pair :=
  ((List.range (A-1)).flatMap fun i =>
    (List.range (A-1-i)).map fun j =>
      let a := i+1
      let b := i+j+1
      (a*b,(A-a)*(A-b))).filter fun p => p.1 ≤ B && p.2 ≤ B && p.1 % A != 0
def covers (A B : Nat) (g : List Pair) : Bool :=
  let residues := 0 :: (g.map fun p => p.1 % A) ++
    (g.flatMap fun p => g.filterMap fun q =>
      if p.1+q.1 ≤ B && p.2+q.2 ≤ B then some ((p.1+q.1) % A) else none)
  (List.range A).all fun r => residues.contains r
def coreRow (A B k P Q : Nat) (g : List Pair) : Bool :=
  let L := A-1
  (List.range (k+3)).all fun z =>
    let x := P*L^z
    let y := Q*L^2
    let denx := L^k
    let deny := L^z
    let r := if (z+k)%2 == 0 then P%A else (A-P%A)%A
    if x ≤ B*denx && y ≤ B*deny && r != 0 then
      g.any fun p => p.1%A == r && p.1*denx ≤ x && p.2*deny ≤ y
    else true
def checkCore (A B : Nat) (g : List Pair) : Nat → Nat → Nat → Nat → Nat → Bool
  | 0, k, _, P, Q => coreRow A B k P Q g
  | fuel+1, k, start, P, Q =>
    coreRow A B k P Q g &&
      (List.range (A-1-start)).all fun i =>
        let a := start+i
        let p := P*a
        let q := Q*(A-a)
        if p*q*(A-1)^2 ≤ B^2*(A-1)^(k+1) then
          checkCore A B g fuel (k+1) a p q
        else true
def rowOK (A B : Nat) : Bool :=
  let g := gens A B
  let H := A/2
  B ≤ (A-1)^2 && covers A B g &&
  (if B < H*(A-H) then true else
    (if A == 3 then true else (2*(A-2))^8*(A-1)^2 > B^2*(A-1)^8) &&
    checkCore A B g 7 0 2 1 1)
end EvenBoundary124
