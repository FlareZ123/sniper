import Std

namespace Serraj79

def D : Nat := 4096
abbrev Box := Array (Nat × Nat)
def lo (b : Box) (i : Nat) : Nat := (b[i]!).1
def hi (b : Box) (i : Nat) : Nat := (b[i]!).2
def width (b : Box) (i : Nat) : Nat := hi b i - lo b i
def ids : List Nat := [0,1,2,3,4,5]
def left : List Nat := [0,1,2]
def right : List Nat := [3,4,5]
def sumOn (f : Nat → Nat) (is : List Nat) : Nat := (is.map f).sum

def empty (b : Box) : Bool :=
  sumOn (lo b) ids > 3*D || sumOn (hi b) ids < 3*D ||
  hi b 0 < lo b 1 || hi b 1 < lo b 2 ||
  sumOn (lo b) left > 3*D/2 || sumOn (hi b) left < D ||
  sumOn (lo b) right > 2*D || sumOn (hi b) right < 3*D/2

def ceilRoot (v : Nat) : Nat :=
  let r := Nat.sqrt v
  if r*r < v then r+1 else r

def varRoot (b : Box) (i : Nat) : Nat :=
  let x := max (lo b i) (min (D/2) (hi b i))
  ceilRoot (x*(D-x))

def others (i : Nat) : List Nat := (if i < 3 then right else left).filter (fun j => j%3 != i%3)

def row (b : Box) (i : Nat) : Bool :=
  let a := lo b i
  let r := ceilRoot (a*(D-a))
  let total := sumOn (fun j => 4*a*lo b j - r*varRoot b j) (others i)
  a > 0 && 3*total > 8*a*D

def reject (b : Box) : Bool := empty b || ids.any (row b)

def splitIndex (b : Box) : Nat := ids.foldl (fun j i => if width b i > width b j then i else j) 0

def cover : Nat → Box → Bool
  | 0, b => reject b
  | fuel+1, b =>
    if reject b then true else
      let i := splitIndex b
      let l := lo b i
      let h := hi b i
      if h-l ≤ 1 then false else
        let m := (l+h)/2
        cover fuel (b.set! i (l,m)) && cover fuel (b.set! i (m,h))

def initial : Box := Array.replicate 6 (0,D)

#eval cover 72 initial
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_cover : cover 72 initial = true := by native_decide
#print axioms exact_cover
end Serraj79
