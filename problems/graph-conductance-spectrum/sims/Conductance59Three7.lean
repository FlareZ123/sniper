import Conductance59ThreeData7

namespace Conductance59Three7
set_option maxRecDepth 10000
set_option maxHeartbeats 0

abbrev Graph := List Nat
abbrev Pattern := Nat × List Nat × Nat
abbrev Row := List Nat × List (Nat × List Nat)

def bit (i : Nat) : Nat := 2 ^ i
def adj (g : Graph) (i j : Nat) : Bool := (g[i]!).testBit j
def verts (g : Graph) := List.range g.length
def edges (g : Graph) : List (Nat × Nat) := (verts g).flatMap fun i =>
  ((verts g).filter fun j => i < j && adj g i j).map fun j => (i,j)
def nb (g : Graph) (i : Nat) := (verts g).filter (adj g i)
def degree (g : Graph) (i : Nat) := (nb g i).length
def mask (xs : List Nat) := (xs.map bit).sum
def goodGraph (g : Graph) : Bool :=
  (verts g).all fun i => g[i]! < bit g.length && !(adj g i i) &&
    (verts g).all fun j => adj g i j == adj g j i

def fromEdges (n : Nat) (es : List (Nat × Nat)) : Graph :=
  (List.range n).map fun i => mask ((es.filterMap fun (u,v) =>
    if i == u then some v else if i == v then some u else none).eraseDups)
def hubPairs : List (Nat × Nat) := [(0,1),(0,2),(1,2)]
def patternGraph (p : Pattern) (z : Nat) : Graph :=
  let (h,fs,e) := p
  let he := ((List.range 3).filter fun j => h.testBit j).map fun j => hubPairs[j]!
  let fe := (List.range fs.length).flatMap fun i =>
    ((List.range 3).filter fun j => fs[i]!.testBit j).map fun j => (j,3+i)
  let ee := if e == 1 then [(3,4)] else []
  let ze := (List.range z).flatMap fun i => (List.range 3).map fun j => (j,3+fs.length+i)
  fromEdges (3+fs.length+z) (he ++ fe ++ ee ++ ze)
def star (n : Nat) : Graph := (bit n - 2) :: List.replicate (n-1) 1

def twins (g : Graph) (i j : Nat) : Bool :=
  g[i]! - (if adj g i j then bit j else 0) == g[j]! - (if adj g j i then bit i else 0)
def groupsAux (g : Graph) (fuel : Nat) (vs : List Nat) : List (List Nat) :=
  match fuel,vs with
  | 0,_ => []
  | _,[] => []
  | n+1,i::rest =>
    (i::rest.filter (twins g i)) :: groupsAux g n (rest.filter fun j => !(twins g i j))
def groups (g : Graph) := groupsAux g g.length (verts g)
def ids (n : Nat) : List (List Nat) :=
  (List.range n).flatMap fun i => [ [i] ] ++
    ((List.range n).filter (fun j => i <= j)).flatMap fun j => [ [i,j] ] ++
      (((List.range n).filter fun k => j <= k).map fun k => [i,j,k])
def select (gs : List (List Nat)) (is : List Nat) :=
  (List.range gs.length).flatMap fun i => (gs[i]!).take (is.count i)
def extensions (g : Graph) : List Graph := Id.run do
  let gs := groups g
  let n := g.length
  let mut out := []
  for is in ids gs.length do
    let vs := select gs is
    if vs.length == is.length then
      for s in List.range (4-is.length) do
        let m := mask vs
        let newMask := m + (bit s - 1) * bit (n+1)
        let old := (verts g).map fun i => g[i]! + if m.testBit i then bit n else 0
        out := (old ++ [newMask] ++ List.replicate s (bit n)) :: out
  return out

def cutCounts (es : List (Nat × Nat)) (m : Nat) : Nat × Nat × Nat :=
  es.foldl (fun (a,b,c) (u,v) =>
    if m.testBit u then if m.testBit v then (a+1,b,c) else (a,b,c+1)
    else if m.testBit v then (a,b,c+1) else (a,b+1,c)) (0,0,0)
def f59 (t : Nat) : Nat := if t == 0 then 4 else if t == 1 then 2 else if t == 2 then 1 else 0
def dif (a b : Nat) := (a-b)+(b-a)
def goodCut (g : Graph) (es : List (Nat × Nat)) (m : Nat) : Bool :=
  let (a,b,c) := cutCounts es m
  0 < m && m < bit g.length - 1 && 0 < a && 0 < b &&
    2*c+f59 (dif a b) <= 5*min a b

def isStar (g : Graph) (es : List (Nat × Nat)) : Bool :=
  es.length == g.length-1 && (verts g).any fun i => degree g i == g.length-1

def hubMask (g : Graph) (hs : List Nat) : Nat := mask ((List.range 3).filter fun j =>
  let (u,v) := hubPairs[j]!
  adj g hs[u]! hs[v]!)
def spokeMask (g : Graph) (hs : List Nat) (u : Nat) : Nat :=
  mask ((List.range 3).filter fun j => adj g u hs[j]!)
def perm3 (a : List Nat) : List (List Nat) :=
  let x := a[0]!; let y := a[1]!; let z := a[2]!
  [[x,y,z],[x,z,y],[y,x,z],[y,z,x],[z,x,y],[z,y,x]]
def ins (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x <= y then x::y::ys else y::ins x ys
def sortNat (xs : List Nat) := xs.foldr ins []
def permPattern (p : Pattern) : List Pattern :=
  let g := patternGraph p 1
  (perm3 [0,1,2]).map fun hs =>
    (hubMask g hs, sortNat ((List.range p.2.1.length).map fun i => spokeMask g hs (3+i)), p.2.2)
def allPatterns : List Pattern := (patterns.flatMap permPattern).eraseDups

def patternAt (g : Graph) (hs : List Nat) : Bool :=
  let tail := (verts g).filter fun i => !(hs.contains i)
  let clean := tail.filter fun i => g[i]! == mask hs
  let fs := tail.filter fun i => !(clean.contains i)
  !clean.isEmpty && fs.length <= 2 &&
    allPatterns.contains (hubMask g hs, sortNat (fs.map (spokeMask g hs)),
      if fs.length == 2 && adj g fs[0]! fs[1]! then 1 else 0)
def patternMatch (g : Graph) (fixed : Bool) : Bool :=
  if fixed then patternAt g [0,1,2] else
  (verts g).any fun i => let hs := nb g i; hs.length == 3 && patternAt g hs

def isoCheck (g : Graph) (es : List (Nat × Nat)) (w : Nat × List Nat) : Bool :=
  let (i,p) := w
  let target := finiteAdj[i]!
  i < finiteAdj.length && target.length == g.length && p.length == g.length &&
    sortNat p == verts g && (edges target).length == es.length &&
    es.all (fun (u,v) => adj target p[u]! p[v]!)

def allBases : List (Graph × Bool) :=
  finiteAdj.map (·,false) ++ (List.range 8).map (fun i => (star (i+2),false)) ++
  patterns.flatMap (fun p => (List.range 8).map fun i => (patternGraph p (i+1), i==7))
def baseCases := allBases.zip rows
def checkExtension (base : Graph × Bool) (row : Row) (g : Graph) : Bool :=
  let es := edges g
  row.1.any (goodCut g es) ||
    (if base.2 then patternMatch g true else
      isStar g es || patternMatch g false || row.2.any (isoCheck g es))
def checkBase (b : (Graph × Bool) × Row) : Bool :=
  goodGraph b.1.1 && (extensions b.1.1).all (checkExtension b.1 b.2)

def countMasks (gs : List (List Nat)) : List Nat := match gs with
  | [] => [0]
  | g::rest => (List.range (g.length+1)).flatMap fun k =>
      (countMasks rest).map fun m => m + mask (g.take k)
def cutMasks (g : Graph) : List Nat := match groups g with
  | [] => []
  | a::rest => ((List.range a.length).flatMap fun k =>
      (countMasks rest).map fun m => m + mask (a.take k)).filter (· != 0)
def ratePair (_g : Graph) (es : List (Nat × Nat)) (m : Nat) : Nat × Nat :=
  let (a,b,c) := cutCounts es m
  (c,c+2*min a b)
def progressionPairs : List (Nat × Nat) := [(1,5),(2,1),(3,6),(4,11),(5,16)]
def progCheck (g d : Nat) : Bool := progressionPairs.any fun (g0,d0) =>
  g == g0 && d0 <= d && (d-d0)%9 == 0
def allowed (p q : Nat) : Bool := 9*p <= 5*q || 7*p == 5*q ||
  (let delta := 9*p-5*q; delta>0 && progressionPairs.any (fun (g,d) =>
    let n := 2*g*q; n%delta == 0 && d <= n/delta && (n/delta-d)%9 == 0))
def checkRatio (g : Graph) (r : Nat × Nat) : Bool :=
  let es := edges g
  let cs := (cutMasks g).map (ratePair g es)
  let (p,q) := r
  q>0 && allowed p q && cs.all (fun (c,d) => d>0 && p*d <= q*c) &&
    cs.any (fun (c,d) => p*d == q*c)
def ratioGraphs : List Graph := finiteAdj ++ patterns.flatMap (fun p =>
  (List.range 7).map fun i => patternGraph p (i+1))
def ratioCases := ratioGraphs.zip ratios

def liftCheck (t x y : Nat) : Bool :=
  f59 (dif t x) + 2*y <= f59 t + 5*min x t || f59 (t+y)+2*x <= f59 t

theorem liftSmall : (List.range 6).all (fun t => (List.range 4).all fun x =>
    (List.range (4-x)).all (liftCheck t x)) = true := by decide +kernel

theorem sizes : allBases.length = 197 ∧ rows.length = 197 ∧
    ratioGraphs.length = 171 ∧ ratios.length = 171 := by decide +kernel

-- All actual cuts are checked without a trusted graph-isomorphism oracle.
def cleanEdgeCount (p : Pattern) := (edges (patternGraph p 0)).length
def residual (p : Pattern) := patternGraph p 0
def fsVertices (p : Pattern) := (List.range p.2.1.length).map (·+3)
def fSubsets (p : Pattern) := ((List.range (bit p.2.1.length)).map fun m =>
  ((List.range p.2.1.length).filter fun j => m.testBit j).map (·+3))
def inside (es : List (Nat × Nat)) (vs : List Nat) := es.countP fun (u,v) => vs.contains u && vs.contains v
def volume (g : Graph) (vs : List Nat) := (vs.map (degree g)).sum
-- Signed u is the excess numerator (hcut - 5/9) * 9(m-r)/2.
def hubData (p : Pattern) (z : Nat) : List (Int × Nat) :=
  let g := residual p
  let es := edges g
  let m := es.length
  (List.range 3).flatMap fun i => (fSubsets p).map fun xs =>
    let d := degree g i
    let w := volume g xs
    let b := inside es (i::xs)
    let r := (2*z+m-d-w)%3
    let u : Int := (r : Int) - m + 3*d + 3*w - 9*b
    (u,r)
def nonHubData (p : Pattern) : List (Nat × Nat) :=
  let g := residual p
  let es := edges g
  ((fSubsets p).filter fun xs => !xs.isEmpty).map fun xs =>
    let w := volume g xs
    (w-2*inside es xs,w)
def lessPair (a b : Int × Nat) : Bool := a.1 < b.1 || (a.1 == b.1 && a.2 <= b.2)
def bestHub (hs : List (Int × Nat)) : Int × Nat := hs.foldl (fun a b => if lessPair a b then a else b) (1000,0)
def firstZ (p : Pattern) (rho : Nat) : Nat :=
  let lo := max 1 (cleanEdgeCount p)
  lo + (rho + 3 - lo%3)%3
def checkAsymptotic (p : Pattern) (rho : Nat) : Bool :=
  let z := firstZ p rho
  let m := 3*z+cleanEdgeCount p
  let hs := hubData p z
  let nh := nonHubData p
  let (g,r) := bestHub hs
  let d := m-r
  if g <= 0 || nh.any (fun (c,w) => 0<w && 9*c <= 5*w) then true
  else
    hs.contains (g,r) && 0<d && progCheck g.toNat d &&
    hs.all (fun (u,s) => g <= u && s<m && g.toNat*(m-s) <= u.toNat*d) &&
    nh.all (fun (c,w) => 0<w && (5*d+2*g.toNat)*w <= 9*d*c) &&
    5*d+2*g.toNat <= 9*d
-- Exact witness families: check the minimizing expression and all competitors.
def witnessCheck (p : Pattern) (z g d : Nat) : Bool :=
  let m := 3*z+cleanEdgeCount p
  let hs := hubData p z
  z >= max 1 (cleanEdgeCount p) && bestHub hs == ((g : Int),m-d) && d <= m &&
    checkAsymptotic p (z%3) && 0<g && 0<d

theorem asymptoticPatterns : patterns.all (fun p => (List.range 3).all (checkAsymptotic p)) = true := by decide +kernel

theorem explicitProgressions :
  [((0,[],0),2,1,5), ((0,[],0),1,2,1), ((3,[],0),2,3,6),
    ((7,[],0),3,4,11), ((7,[],0),5,5,16)].all
    (fun (p,z,g,d) => witnessCheck p z g d) = true := by decide +kernel

theorem explicitFiveSevenths : checkRatio
  (fromEdges 5 (((List.range 5).flatMap fun i => ((List.range 5).filter (i < ·)).map (i,·)).filter (· != (0,1))))
  (5,7) = true := by decide +kernel

theorem extensionCount : (allBases.map fun b => (extensions b.1).length).sum = 8137 := by decide +kernel
theorem extensionBatch0 : (((baseCases.drop 0).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch10 : (((baseCases.drop 10).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch20 : (((baseCases.drop 20).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch30 : (((baseCases.drop 30).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch40 : (((baseCases.drop 40).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch50 : (((baseCases.drop 50).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch60 : (((baseCases.drop 60).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch70 : (((baseCases.drop 70).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch80 : (((baseCases.drop 80).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch90 : (((baseCases.drop 90).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch100 : (((baseCases.drop 100).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch110 : (((baseCases.drop 110).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch120 : (((baseCases.drop 120).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch130 : (((baseCases.drop 130).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch140 : (((baseCases.drop 140).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch150 : (((baseCases.drop 150).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch160 : (((baseCases.drop 160).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch170 : (((baseCases.drop 170).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch180 : (((baseCases.drop 180).take 10).all checkBase) = true := by decide +kernel
theorem extensionBatch190 : (((baseCases.drop 190).take 10).all checkBase) = true := by decide +kernel
theorem ratioBatch0 : (((ratioCases.drop 0).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
theorem ratioBatch15 : (((ratioCases.drop 15).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
theorem ratioBatch30 : (((ratioCases.drop 30).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
theorem ratioBatch45 : (((ratioCases.drop 45).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
theorem ratioBatch60 : (((ratioCases.drop 60).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
theorem ratioBatch75 : (((ratioCases.drop 75).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
theorem ratioBatch90 : (((ratioCases.drop 90).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
theorem ratioBatch105 : (((ratioCases.drop 105).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
theorem ratioBatch120 : (((ratioCases.drop 120).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
theorem ratioBatch135 : (((ratioCases.drop 135).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
theorem ratioBatch150 : (((ratioCases.drop 150).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
theorem ratioBatch165 : (((ratioCases.drop 165).take 15).all fun (g,r) => checkRatio g r) = true := by decide +kernel
#print axioms liftSmall
#print axioms sizes
#print axioms asymptoticPatterns
#print axioms explicitProgressions
#print axioms explicitFiveSevenths
#print axioms extensionCount
#print axioms extensionBatch0
#print axioms extensionBatch10
#print axioms extensionBatch20
#print axioms extensionBatch30
#print axioms extensionBatch40
#print axioms extensionBatch50
#print axioms extensionBatch60
#print axioms extensionBatch70
#print axioms extensionBatch80
#print axioms extensionBatch90
#print axioms extensionBatch100
#print axioms extensionBatch110
#print axioms extensionBatch120
#print axioms extensionBatch130
#print axioms extensionBatch140
#print axioms extensionBatch150
#print axioms extensionBatch160
#print axioms extensionBatch170
#print axioms extensionBatch180
#print axioms extensionBatch190
#print axioms ratioBatch0
#print axioms ratioBatch15
#print axioms ratioBatch30
#print axioms ratioBatch45
#print axioms ratioBatch60
#print axioms ratioBatch75
#print axioms ratioBatch90
#print axioms ratioBatch105
#print axioms ratioBatch120
#print axioms ratioBatch135
#print axioms ratioBatch150
#print axioms ratioBatch165

end Conductance59Three7
