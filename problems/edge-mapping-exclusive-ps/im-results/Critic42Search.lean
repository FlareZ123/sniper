import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Critic42Search
abbrev Mask := UInt64
abbrev Domain := List Mask
def disjoint (a b : Mask) : Bool := (a &&& b) == 0
def feasible : List Domain → Mask → Prop
  | [], _ => True
  | d :: ds, used => ∃ c ∈ d, disjoint c used = true ∧ feasible ds (c ||| used)
def search : List Domain → Mask → Bool
  | [], _ => true
  | d :: ds, used => d.any (fun c => disjoint c used && search ds (c ||| used))
theorem search_correct (ds : List Domain) (used : Mask) :
    search ds used = true ↔ feasible ds used := by
  induction ds generalizing used with
  | nil => simp [search, feasible]
  | cons d ds ih => simp [search, feasible, List.any_eq_true, ih]

def bit (i : Nat) : Mask := (1 : Mask) <<< i.toUInt64
def edges : Array Mask := ((List.range 8).flatMap (fun a =>
  ((List.range 8).filter (fun b => a < b)).map (fun b => bit a ||| bit b))).toArray
def triples : Array Mask := ((List.range 8).flatMap (fun a =>
  ((List.range 8).filter (fun b => a < b)).flatMap (fun b =>
    ((List.range 8).filter (fun c => b < c)).map (fun c => bit a ||| bit b ||| bit c)))).toArray
def contains (x y : Mask) : Bool := (x &&& y) == x
def bitcount (x : Mask) : Nat :=
  let x : Mask := x - ((x >>> 1) &&& (0x5555555555555555 : Mask))
  let x : Mask := (x &&& (0x3333333333333333 : Mask)) + ((x >>> 2) &&& (0x3333333333333333 : Mask))
  let x : Mask := (x + (x >>> 4)) &&& (0x0f0f0f0f0f0f0f0f : Mask)
  ((x * (0x0101010101010101 : Mask)) >>> 56).toNat

def edgeSet (es : Array Mask) (p : Mask → Bool) : Mask :=
  (List.range 28).foldl (fun m i => if p es[i]! then m ||| bit i else m) 0

def bad (es ts : Array Mask) (i j : Nat) : Mask := (List.range 56).foldl (fun m t =>
  if contains es[i]! ts[t]! && disjoint es[j]! ts[t]! then m ||| bit t else m) 0

def domain (es : Array Mask) (bt : Array (Array Mask)) (h : List Nat) (i : Nat) : Domain :=
  (h.filter (fun j => disjoint es[i]! es[j]!)).map (fun j => bt[i]![j]!)

def run (d : Nat) : Nat × Nat × Nat × Bool := Id.run do
  let es := edges
  let ts := triples
  let vm := (List.range 8).map (fun v => edgeSet es (fun e => contains (bit v) e))
  let tm := (List.range 56).map (fun t => edgeSet es (fun e => contains e ts[t]!))
  let bt := ((List.range 28).map (fun i => ((List.range 28).map (bad es ts i)).toArray)).toArray
  let mut raw := 0
  let mut degree := 0
  let mut candidates := 0
  let mut ok := true
  for m in [:2097152] do
    let m := m.toUInt64
    if bitcount m == 13-d then
      raw := raw + 1
      let h := (m <<< 7) ||| (bit d - 1)
      if vm.all (fun v => bitcount (v &&& h) ≤ d) then
        degree := degree + 1
        if tm.countP (fun t => disjoint t h) ≤ 4 then
          candidates := candidates + 1
          let hs := (List.range 28).filter (fun i => contains (bit i) h)
          let ds := (hs.map (domain es bt hs)).mergeSort (fun a b => a.length ≤ b.length)
          if search ds 0 then ok := false
  return (raw,degree,candidates,ok)
#eval run 4
#eval run 5
end Critic42Search
#print axioms Critic42Search.search_correct
