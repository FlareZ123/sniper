import Lean

namespace CactusPaletteKernel

abbrev Mat := List Nat
abbrev State := Mat × Mat

structure G where
  q : Nat
  a : Nat
  b : Nat
  isXor : Bool

def elem : G := ⟨4,1,2,true⟩
def cyc : G := ⟨8,1,3,false⟩
def G.add (g : G) (x y : Nat) : Nat := if g.isXor then x ^^^ y else (x+y)%g.q
def G.sub (g : G) (x y : Nat) : Nat := if g.isXor then x ^^^ y else (x+g.q-y)%g.q
def G.lab (g : G) : List Nat := [g.a,g.b]
def G.full (g : G) : Nat := (1 <<< g.q)-1
def bit (i : Nat) : Nat := 1 <<< i
def setmask (q : Nat) (p : Nat → Bool) : Nat :=
  (List.range q).foldl (fun m i => if p i then m ||| bit i else m) 0
def sumset (g : G) (a b : Nat) : Nat :=
  (List.range g.q).foldl (fun m i =>
    if a.testBit i then (List.range g.q).foldl (fun m j =>
      if b.testBit j then m ||| bit (g.add i j) else m) m else m) 0

def combine (g : G) (A B : Mat) : Mat := List.zipWith (sumset g) A B
def totals (g : G) (A : Mat) (e : Nat) : Nat :=
  setmask g.q (fun s => (A[s]!).testBit (g.sub s e))
def clear (g : G) (m s : Nat) : Nat := m &&& (g.full ^^^ bit s)
def edge (g : G) (A : Mat) : Mat :=
  let ta := totals g A g.a
  let tb := totals g A g.b
  (List.range g.q).map (fun s =>
    (if clear g ta s != 0 then bit g.a else 0) |||
    (if clear g tb s != 0 then bit g.b else 0))
def trans (g : G) (A : Mat) : Mat :=
  g.lab.flatMap (fun l => g.lab.map (fun r => totals g A (g.add l r)))
def canon (g : G) (m : Nat) : Nat := if (m &&& (m-1)) != 0 then g.full else m
def avoid (g : G) (m : Nat) : Nat :=
  if m = 0 then 0 else if (m &&& (m-1)) != 0 then g.full else g.full ^^^ m
def start (g : G) (T : Mat) : Mat :=
  (List.range g.q).flatMap (fun s => T.map (fun m => canon g (clear g m s)))
def extendRows (g : G) (ta tb tc td : Nat) : Mat → Mat
  | a :: b :: c :: d :: rest =>
    let x := avoid g a
    let y := avoid g b
    let z := avoid g c
    let w := avoid g d
    canon g ((x &&& ta) ||| (y &&& tc)) ::
    canon g ((x &&& tb) ||| (y &&& td)) ::
    canon g ((z &&& ta) ||| (w &&& tc)) ::
    canon g ((z &&& tb) ||| (w &&& td)) ::
    extendRows g ta tb tc td rest
  | _ => []
def extend (g : G) (P T : Mat) : Mat :=
  match T with
  | [ta,tb,tc,td] => extendRows g ta tb tc td P
  | _ => []
def closeRows (g : G) (s : Nat) : Mat → Mat
  | a :: b :: c :: d :: rest =>
    ((if clear g a s != 0 then bit (g.add g.a g.a) else 0) |||
     (if clear g b s != 0 || clear g c s != 0 then bit (g.add g.a g.b) else 0) |||
     (if clear g d s != 0 then bit (g.add g.b g.b) else 0)) ::
     closeRows g (s+1) rest
  | _ => []
def close (g : G) (P : Mat) : Mat := closeRows g 0 P
def feasible (A : Mat) : Bool := (List.range A.length).any (fun s => A[s]!.testBit s)
def emptyE (A : State) : Bool := A.1.all (· == 0)
def below (A B : State) : Bool := A.1 == B.1 && A.2.length == B.2.length &&
  (List.zipWith (fun a b => (a &&& b) == a) A.2 B.2).all id
def cover (A B : State) : Bool := emptyE A || below B A
def pair1 (f : G → Mat → Mat) (A : State) : State := (f elem A.1,f cyc A.2)
def pair2 (f : G → Mat → Mat → Mat) (A B : State) : State := (f elem A.1 B.1,f cyc A.2 B.2)
def base : State := (List.replicate 4 1,List.replicate 8 1)

end CactusPaletteKernel
