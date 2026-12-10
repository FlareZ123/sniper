import Std
namespace UniqueCore40

-- All positive k-tuples summing to s, with no symmetry reduction.
def comps : Nat → Nat → List (List Nat)
  | 0, s => if s = 0 then [[]] else []
  | k+1, s => (List.range s).flatMap fun i => (comps k (s-i-1)).map ((i+1)::·)

abbrev Pair := Int × Int
-- Equal and unequal terminal colors in a path, with four available colors.
def path (l : Nat) : Pair :=
  let u : Int := 3^l
  let v : Int := if l % 2 = 0 then 1 else -1
  ((u+3*v)/4,(u-v)/4)

def ser (x y : Pair) : Pair :=
  (x.1*y.1+3*x.2*y.2,x.1*y.2+x.2*y.1+2*x.2*y.2)

def par (x y : Pair) : Pair := (x.1*y.1,x.2*y.2)
def eval (x : Pair) : Int := x.1+3*x.2

def ring (l : List Nat) : Bool :=
  match l with
  | [a,b,c,d,e,f,g,h,i] =>
    if (a == 1 && b == 1) || (d == 1 && e == 1) || (g == 1 && h == 1) then false
    else
      let x := par (path a) (path b)
      let y := par (path d) (path e)
      let z := par (path g) (path h)
      let s := ser (ser (ser (ser x (path c)) y) (path f)) z
      eval (par s (path i)) == 62418
  | _ => false

def nested (l : List Nat) : Bool :=
  match l with
  | [a,b,c,d,e,f,g,h,i] =>
    if (c == 1 && d == 1) || (g == 1 && h == 1) then false
    else
      let x := ser (ser (path b) (par (path c) (path d))) (path e)
      let y := ser (ser (path f) (par (path g) (path h))) (path i)
      eval (par (par (path a) x) y) == 62418
  | _ => false

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem ring_unique : (comps 9 15).filter ring = [[2,2,1,2,2,1,2,2,1]] := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem nested_empty : (comps 9 15).filter nested = [] := by decide +kernel

#print axioms ring_unique
#print axioms nested_empty
end UniqueCore40
