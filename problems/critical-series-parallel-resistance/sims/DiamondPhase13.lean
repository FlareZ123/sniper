import Std
namespace DiamondPhase13

def M : Nat := 16
def Q : Nat := 2^40
def ceilDiv (a b : Nat) : Nat := (a+b-1)/b

def compress (z : List Nat) : List Nat :=
  let s := z.mergeSort
  (List.range M).map fun j => ceilDiv ((s.drop (j*M)).take M).sum M

def combine (x y : List Nat) (parallel : Bool) : List Nat :=
  compress (x.flatMap fun a => y.map fun b => if parallel then a+b else ceilDiv (a*b) (a+b))

def weighted (xs : List (Nat × List Nat)) (P : Nat) : List Nat :=
  let z := (xs.flatMap fun (w,vs) => vs.map fun v => (v,w)).mergeSort (fun a b => a.1 ≤ b.1)
  (List.range M).map fun j =>
    let r := z.foldl (fun (t,s) (v,w) =>
      (t+w,s+v*((min (t+w) ((j+1)*P))-(max t (j*P))))) (0,0)
    ceilDiv r.2 P

def step (x : List Nat) : List Nat :=
  let s2 := combine x x false
  let s3 := combine s2 x false
  let s4 := combine s3 x false
  let s5 := combine s4 x false
  let branch := weighted [(5,x),(10,s2),(10,s3),(5,s4),(1,s5)] 31
  let h1 := combine branch branch true
  let p2 := combine x x true
  let p3 := combine p2 x true
  let p4 := combine p3 x true
  let p5 := combine p4 x true
  let h2 := combine p5 p5 false
  weighted [(961,h1),(62,p5),(1,h2)] 1024

def iterate : Nat → List Nat → List Nat
  | 0,x => x
  | n+1,x => iterate n (step x)

-- Executable independent replay, not a kernel theorem of the whole iteration.
#eval (iterate 19 (List.replicate M Q)).sum
theorem final_integer_inequality : 17279123742979 < 17592186044416 := by decide
#print axioms final_integer_inequality
end DiamondPhase13
