import Std

namespace MakBoundaryAgent17

-- All data computed from literal relative order, not imported certificates.
def perms : List Nat → List (List Nat)
  | [] => [[]]
  | a::as => (perms as).flatMap fun w => (List.range (w.length+1)).map fun i => w.insertIdx i a

def orders (n : Nat) := perms (List.range n)

def std (w : List Nat) : List Nat := w.map fun a => (w.filter (· < a)).length

def triples : Array (List Nat) := #[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]]

def pidx (w : List Nat) : Nat := triples.toList.idxOf (std w)

def Q (w : List Nat) : Int := Int.ofNat <| ((List.range (w.length-1)).map fun i =>
  if w[i]! > w[i+1]! then
    ((w.drop (i+2)).filter (· < w[i]!)).length + ((w.take i).filter (· < w[i+1]!)).length
  else 0).sum

def inv (w : List Nat) : Nat := ((List.range w.length).map fun i =>
  ((w.drop (i+1)).filter (· < w[i]!)).length).sum

def desc (w : List Nat) : Int := Int.ofNat <| ((List.range (w.length-1)).filter fun i => w[i]! > w[i+1]!).length

def q3 : Array Int := triples.map Q

def hist (N : Nat) (vals : List Int) : Option (List Nat) := Id.run do
  let mut h := Array.replicate (N+1) (0 : Nat)
  for v in vals do
    if v < 0 || v > Int.ofNat N then return none
    h := h.modify v.toNat (·+1)
  return some h.toList

def target (n : Nat) : List Nat := (hist (n*(n-1)/2) ((orders n).map fun w => Int.ofNat (inv w))).getD []

def zlist : List (Array Int) := ((perms [0,1,1,2,2,3]).eraseDups).map fun z => z.toArray.map Int.ofNat

-- The two additive 3x3 blocks, indexed by orientation of the common edge.
def rows (g : Nat) : List Nat := if g=0 then [0,2,4] else [5,1,3]
def cols (g : Nat) : List Nat := if g=0 then [0,1,3] else [5,2,4]
-- Check that these are exactly the compatible triples, with a pivot on the monotone diagonal.
structure Row4 where
  p : Nat
  q : Nat
  base : Int
  deriving Repr, BEq

def fourRows (c : Array Int) : List Row4 := (orders 4).map fun w =>
  let p := pidx (w.take 3)
  let q := pidx (w.drop 1)
  ⟨p,q,Q w + c[q]!⟩

def group4 (c : Array Int) (g : Nat) := (fourRows c).filter fun r => (rows g).contains r.p

def valsAt (rs : List Row4) (p q : Nat) : List Int := (rs.filter fun r => r.p == p && r.q == q).map (·.base)

def rangeFor (bs : List Int) (off : Int) : List Int :=
  -- b + off + x lies in [0,6] for every base b.
  let lo := bs.foldl (fun a b => max a (-b-off)) (-bs.head!-off)
  let hi := bs.foldl (fun a b => min a (6-b-off)) (6-bs.head!-off)
  (List.range (Int.toNat (hi-lo+1))).map fun i => lo + Int.ofNat i

structure Table where
  x : Array Int
  y : Array Int
  h : List Nat
  deriving Repr, BEq

def fill (ix : List Nat) (vs : List Int) : Array Int :=
  (ix.zip vs).foldl (fun a (i,v) => a.set! i v) (Array.replicate 6 0)

def tables (c : Array Int) (g : Nat) : List Table := Id.run do
  let rs := group4 c g
  let r := rows g
  let s := cols g
  let p := r[0]!
  let q := s[0]!
  let mut out : Array Table := #[]
  for gp in rangeFor (valsAt rs p q) 0 do
    let monoOK := (List.range' 4 1).all fun n =>
      let qmono : Int := if g=0 then 0 else Int.ofNat ((n-1)*(n-2)/2)
      let value := qmono+c[p]!+Int.ofNat (n-3)*gp
      0 ≤ value && value ≤ Int.ofNat (n*(n-1)/2)
    if monoOK then
      for x1 in rangeFor (valsAt rs r[1]! q) gp do
        for x2 in rangeFor (valsAt rs r[2]! q) gp do
          for y1 in rangeFor (valsAt rs p s[1]!) 0 do
            for y2 in rangeFor (valsAt rs p s[2]!) 0 do
              let x := fill r [0,x1,x2]
              let y := fill s [gp,y1,y2]
              if let some h := hist 6 (rs.map fun a => a.base+x[a.p]!+y[a.q]!) then
                out := out.push ⟨x,y,h⟩
  return out.toList

structure EvalRow where
  q : Int
  ts : List Nat
  deriving Repr, BEq

def evalRows (n : Nat) : List EvalRow := (orders n).map fun w =>
  ⟨Q w,(List.range (n-2)).map fun i => pidx ((w.drop i).take 3)⟩

structure Boundary where
  x : Array Int
  z : Array Int
  t : Array Int
  deriving Repr, BEq, DecidableEq

def evalB (a : Boundary) (r : EvalRow) : Int :=
  r.q + a.x[r.ts.head!]! + a.z[r.ts.getLast!]! +
    ((r.ts.dropLast.drop 1).map fun i => a.t[i]!).sum

def passesB (rs : List EvalRow) (h : List Nat) (a : Boundary) : Bool := Id.run do
  let mut rem := h.toArray
  for r in rs do
    let v := evalB a r
    if v < 0 || v >= Int.ofNat rem.size then return false
    if rem[v.toNat]! = 0 then return false
    rem := rem.modify v.toNat (·-1)
  return rem.all (· == 0)

structure Shift where
  t : Int
  h : List Nat
  deriving Repr, BEq

def shiftOptions (a : Boundary) (p : Nat) (rs : List EvalRow) (target5 : List Nat) (N : Nat) : List Shift := Id.run do
  let bs := ((rs.filter fun r => r.ts[1]! == p).map (evalB a))
  let lo := bs.foldl (fun x b => max x (-b)) (-bs.head!)
  let hi := bs.foldl (fun x b => min x (10-b)) (10-bs.head!)
  let mut out : Array Shift := #[]
  for i in List.range (Int.toNat (hi-lo+1)) do
    let t := lo+Int.ofNat i
    let monoOK := if p==0 || p==5 then
      (List.range' 5 (N-4)).all fun n =>
        let q : Int := if p==0 then 0 else Int.ofNat ((n-1)*(n-2)/2)
        let v := q+a.x[p]!+a.z[p]!+Int.ofNat (n-4)*t
        0 ≤ v && v ≤ Int.ofNat (n*(n-1)/2)
      else true
    if monoOK then
      if let some h := hist 10 (bs.map (·+t)) then
        if (h.zip target5).all (fun (u,v) => u ≤ v) then out := out.push ⟨t,h⟩
  return out.toList

-- Exact histogram completion, with no numerical optimization.
def complete (os : List (List Shift)) (h : List Nat) : List (List Int) :=
  match os with
  | [] => if h.all (· == 0) then [[]] else []
  | o::rest => o.flatMap fun s =>
    if (s.h.zip h).all (fun (a,b) => a ≤ b) then
      (complete rest (h.zipWith (·-·) s.h)).map (s.t::·)
    else []

def boundaryReport (N : Nat) : Nat × Nat × Nat × Nat × List Boundary := Id.run do
  let c := Array.replicate 6 (0 : Int)
  let t0 := tables c 0
  let t1 := tables c 1
  let h4 := target 4
  let h5 := target 5
  let h6 := target 6
  let rs5 := evalRows 5
  let rs6 := evalRows 6
  let mut m : Std.HashMap (List Nat) (List Table) := {}
  for t in t0 do m := m.insert t.h (t::m.getD t.h [])
  let mut n4 := 0
  let mut n5 := 0
  let mut out : Array Boundary := #[]
  for t in t1 do
    if (t.h.zip h4).all (fun (a,b) => a ≤ b) then
      let h := h4.zipWith (·-·) t.h
      for u in m.getD h [] do
        let a : Boundary := ⟨Array.ofFn (n:=6) (fun i => u.x[i]!+t.x[i]!),Array.ofFn (n:=6) (fun i => u.y[i]!+t.y[i]!),Array.replicate 6 0⟩
        n4 := n4+1
        let os := (List.range 6).map fun p => shiftOptions a p rs5 h5 N
        for ts in complete os h5 do
          n5 := n5+1
          let b := {a with t:=ts.toArray}
          if N=5 || passesB rs6 h6 b then out := out.push b
  return (t0.length,t1.length,n4,n5,out.toList)

def makBoundary : Boundary := ⟨#[0,-1,1,-1,1,0],#[0,1,2,1,2,3],#[0,-1,2,-1,2,1]⟩

theorem literal_triple_tables :
  (triples.toList.zipIdx).all (fun (p,i) =>
    let h : Int := if p[0]! > p[1]! then 1 else 0
    let t : Int := if p[1]! > p[2]! then 1 else 0
    makBoundary.x[i]! = h-t ∧ makBoundary.z[i]! = 2*h+t ∧ makBoundary.t[i]! = 2*h-t) = true := by decide

-- The complete unrestricted finite census, including exact S3 freedom.
set_option maxHeartbeats 0 in
set_option maxRecDepth 4096 in
theorem full_boundary_census : boundaryReport 6 = (4235,4235,10548,82,[makBoundary]) := by native_decide

-- One false survivor through order five, in the same integer gauge.
def sharpBoundary : Boundary := ⟨#[0,-2,1,1,1,0],#[0,0,4,1,2,1],#[0,-3,3,-1,3,1]⟩
theorem sharp_five : passesB (evalRows 4) (target 4) sharpBoundary = true ∧
    passesB (evalRows 5) (target 5) sharpBoundary = true ∧
    passesB (evalRows 6) (target 6) sharpBoundary = false := by native_decide

def compatible : List (Int × Int) → Prop
  | [] => True
  | [_] => True
  | a::b::bs => a.2 = b.1 ∧ compatible (b::bs)

def lastTail : List (Int × Int) → Int
  | [] => 0
  | [a] => a.2
  | _::b::bs => lastTail (b::bs)

def tailCost : List (Int × Int) → Int
  | [] => 0
  | [a] => 2*a.1+a.2
  | a::b::bs => 2*a.1-a.2+tailCost (b::bs)

theorem tailCost_identity (a : Int × Int) (as : List (Int × Int))
    (hc : compatible (a::as)) :
    tailCost (a::as) = ((a::as).map Prod.fst).sum + a.1 + lastTail (a::as) := by
  induction as generalizing a with
  | nil => simp [tailCost,lastTail]; omega
  | cons b bs ih =>
    have he : a.2=b.1 := hc.1
    have hb : compatible (b::bs) := hc.2
    simp only [tailCost,lastTail,List.map_cons,List.sum_cons]
    have H := ih b hb
    simp only [List.map_cons,List.sum_cons] at H
    omega

theorem telescope (a b : Int × Int) (bs : List (Int × Int))
    (hc : compatible (a::b::bs)) :
    a.1-a.2 + tailCost (b::bs) = ((a::b::bs).map Prod.fst).sum + lastTail (a::b::bs) := by
  have ht := tailCost_identity b bs hc.2
  have he : a.2=b.1 := hc.1
  simp only [List.map_cons,List.sum_cons,lastTail] at *
  omega


#print axioms literal_triple_tables
#print axioms full_boundary_census
#print axioms sharp_five
#print axioms tailCost_identity
#print axioms telescope
end MakBoundaryAgent17
