import Std

/- Arithmetic replay of the canonical gluing-tree enumeration.
   The general geometric classification, automorphism counts, and Prüfer
   argument are proved in the accompanying manuscript, not assumed to be
   formalized by these finite numerical checks. -/
namespace WhiteSkeletonEnumeration7

set_option maxRecDepth 20000
set_option maxHeartbeats 0

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

def choose (n k : Nat) : Nat :=
  if k > n then 0 else fac n / (fac k * fac (n-k))

-- (number of labelled seed sets, number of ports, simplex count).
def seeds (d : Nat) : List (Nat × Nat × Nat) :=
  match d with
  | 0 => []
  | 1 => [(1,3,0)]
  | 2 => []
  | 3 => [(36,6,0)]
  | 4 => [(1944,8,0),(72,9,1)]
  | n+5 => [(fac (n+5)*6^(n+5)/(4*(n+5)),2*(n+5),0)]

-- Nondecreasing partitions of the labelled-coordinate count, ignoring size 2.
def partsAux : Nat → Nat → Nat → List (List Nat)
  | 0, n, _ => if n == 0 then [[]] else []
  | f+1, n, lo =>
    if n == 0 then [[]] else
      ((List.range (n+1)).filter (fun k => lo ≤ k && k != 2)).flatMap
        (fun k => (partsAux f (n-k) k).map (List.cons k))

def parts (n : Nat) : List (List Nat) := partsAux n n 1

def nPartitions (d : Nat) (ds : List Nat) : Nat :=
  fac d / ((ds.map fac).prod * ((List.range (d+1)).map
    (fun r => fac (ds.count r))).prod)

def options : List Nat → List (List (Nat × Nat × Nat))
  | [] => [[]]
  | d::ds => (seeds d).flatMap (fun s => (options ds).map (List.cons s))

def treeCount (ss : List Nat) : Nat :=
  if ss.length < 2 then 1 else
    fac (ss.length-2) * ss.prod * choose ((ss.map (fun s => s-1)).sum) (ss.length-2)

-- (multiplicity, total external ports, number of simplex blocks).
def active (d : Nat) : List (Nat × Nat × Nat) :=
  (parts d).flatMap fun ds =>
    if ds.isEmpty then [] else (options ds).map fun ts =>
      let a := (ts.map (fun t => t.1)).prod
      let ss := ts.map (fun t => t.2.1)
      (nPartitions d ds * a * treeCount ss,
       ss.sum - 2*(ss.length-1), (ts.map (fun t => t.2.2)).sum)

def ambient (d : Nat) : List (Nat × Nat × Nat) :=
  (List.range (d+1)).flatMap fun m =>
    (active m).map fun t => (choose d m * 3^(d-m) * t.1,t.2.1,t.2.2)

def raw (d : Nat) : Nat := ((ambient d).map Prod.fst).sum

def incidences (d : Nat) : Nat := ((ambient d).map (fun t => t.1*t.2.1)).sum

def containingZero (d : Nat) : Nat := incidences d / 3^d

def rawTable : List Nat := [1,15,306,12114,797391,68765841,7073858304,848955973140,117958501677933,18773671499992611]
def zeroTable : List Nat := [1,6,53,940,25985,885026,34765381,1564390808,80555850465,4707914033470]

theorem raw_counts : (List.range 10).map (fun i => raw (i+1)) = rawTable := by decide

theorem zero_counts : (List.range 10).map (fun i => containingZero (i+1)) = zeroTable := by decide

theorem incidence_divisibility : (List.range 10).all (fun i => incidences (i+1) % 3^(i+1) == 0) = true := by decide

#print axioms raw_counts
#print axioms zero_counts
#print axioms incidence_divisibility
end WhiteSkeletonEnumeration7
