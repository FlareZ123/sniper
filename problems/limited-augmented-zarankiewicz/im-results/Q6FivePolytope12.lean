import Std
namespace Q6FivePolytope12
set_option maxRecDepth 10000
set_option maxHeartbeats 0
abbrev Port := Nat × Nat
abbrev Price := Nat × List Nat × List Nat
def cols := [0,1,2,3,4]
def supports := [1,2,4,8,16,3,5,9,17,6,10,18,12,20,24,7,11,19,13,21,25,14,22,26,28,15,23,27,29,30,31]
def triples := [7,11,19,13,21,25,14,22,26,28]
def allowed (h s : Nat) : Bool := s > 0 && s < 32 && triples.zipIdx.all (fun (t,i) => (t &&& s) != t || h.testBit i)
def rowTypes (h : Nat) : List Port := (supports.filter (allowed h)).flatMap (fun s => (cols.filter s.testBit).map (fun c => (s,c)))
def portTypes (h : Nat) : List Port := (rowTypes h).filter (fun (s,c) => s != 2^c)
def inShadow (h m : Nat) : Bool := h.testBit (triples.idxOf m)
def compat (h : Nat) (u v : Port) : Bool :=
  let (s,c) := u; let (t,d) := v
  if c == d then (s &&& t) == 2^c else
    !(s.testBit d && t.testBit c) &&
      (cols.all (fun l => l == c || l == d || !((s &&& t).testBit l && inShadow h (2^c+2^d+2^l))))
def validPrice (p : Price) : Bool :=
  let (D,a,y) := p
  let rs := rowTypes 235; let ps := portTypes 235; let yp := ps.zip y
  D > 0 && a.length == 5 && y.length == ps.length &&
  rs.all (fun (s,b) => ((yp.filter (fun ((t,c),_) => s == t && c != b)).map Prod.snd).sum ≤ a[b]!) &&
  yp.all (fun (u,x) => yp.all (fun (v,z) => !(compat 235 u v) || D ≤ x+z))
def prices : List Price := [
  (3,[2,6,6,6,6],[6,2,6,2,6,2,6,2,6,6,6,6,6,6,6,6,6,6,6,6,5,1,1,1,1,0,1,1,0,2,0,2,3,3,3,3,3,3,1,1,1,0]),
  (2,[2,3,3,2,2],[3,2,3,2,2,2,2,2,3,3,2,3,2,3,2,3,2,3,2,2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,0,1,1,0]),
  (12,[13,14,14,14,14],[14,13,14,13,14,13,14,13,14,14,14,14,14,14,14,14,14,14,14,14,7,6,6,5,5,5,5,5,5,6,5,8,7,7,7,7,7,7,5,4,4,5]),
  (20,[22,23,23,22,22],[23,22,23,22,22,22,22,22,23,23,22,23,22,23,22,23,22,23,22,22,11,11,11,9,9,9,9,9,9,9,9,13,11,11,11,11,11,12,8,7,7,8]),
  (8,[9,9,9,9,8],[9,9,9,9,9,9,8,9,9,9,9,9,8,9,9,9,8,9,8,9,4,4,4,4,4,4,4,4,4,4,4,5,4,4,4,4,4,5,3,3,3,3]),
  (20,[23,22,22,23,22],[22,23,22,23,23,23,22,23,22,22,23,22,22,22,23,22,22,22,22,23,9,9,9,11,11,11,11,11,11,11,11,12,9,9,9,9,9,13,7,8,8,7]),
  (24,[28,26,28,28,28],[26,28,28,28,28,28,28,28,28,26,28,26,28,26,28,28,28,28,28,28,10,10,10,13,14,13,14,14,14,14,14,14,10,10,10,11,10,16,8,10,10,8]),
  (24,[28,28,26,28,28],[28,28,26,28,28,28,28,28,26,28,28,28,28,28,28,26,28,26,28,28,10,10,10,14,14,14,13,14,13,14,14,14,10,10,16,10,11,16,8,10,10,8]),
  (24,[28,28,28,26,28],[28,28,28,28,26,28,28,28,28,28,26,28,28,28,26,28,28,28,28,26,14,14,14,10,10,10,10,10,10,10,11,16,13,13,14,14,14,14,10,8,8,10]),
  (2,[3,2,2,3,2],[2,3,2,3,3,3,2,3,2,2,3,2,2,2,3,2,2,2,2,3,1,1,1,1,1,1,1,1,1,1,1,2,1,1,1,1,1,1,1,0,0,1]),
  (3,[6,2,6,6,6],[2,6,6,6,6,6,6,6,6,2,6,2,6,2,6,6,6,6,6,6,1,1,0,1,5,1,3,3,3,3,3,3,1,0,1,2,0,2,1,1,0,1]),
  (3,[6,6,2,6,6],[6,6,2,6,6,6,6,6,2,6,6,6,6,6,6,2,6,2,6,6,1,0,1,3,3,3,1,5,1,3,3,3,0,1,1,0,2,2,1,0,1,1]),
  (3,[6,6,6,2,6],[6,6,6,6,2,6,6,6,6,6,2,6,6,6,2,6,6,6,6,2,3,3,3,0,1,1,0,1,1,0,2,2,1,1,5,3,3,3,0,1,1,1])
]
def ratio (a d : Nat) : Rat := (a : Rat) / (d : Rat)
def pricePoint (p : Price) : List Rat := p.2.1.map (fun x => ratio x p.1)
def A := [0,3]
def B := [1,2]
def expectedPrices : List (List Rat) :=
  [[9/8,9/8,9/8,9/8,1]] ++
  ([0,1,2,3].flatMap (fun j => [cols.map (fun i => if i == j then 2/3 else 2),
    cols.map (fun i => if i == j then 13/12 else 7/6)])) ++
  ([A,B].flatMap (fun X => [cols.map (fun i => if X.contains i then 3/2 else 1),
    cols.map (fun i => if X.contains i then 23/20 else 11/10)]))
theorem priceCertificates : prices.length = 13 ∧ prices.all validPrice = true := by decide +kernel
theorem priceForms : (prices.map pricePoint).all expectedPrices.contains = true ∧
    expectedPrices.all (prices.map pricePoint).contains = true := by decide +kernel
-- Explicit integer modules with all port balances checked.
abbrev Row := Nat × Nat × Nat
abbrev Edge := Nat × Nat × Nat × Nat × Nat
structure Mod where
  h : Nat
  D : Nat
  b : List Nat
  n : Nat
  rows : List Row
  edges : List Edge

def modValid (m : Mod) : Bool :=
  let rs := rowTypes m.h; let ps := portTypes m.h
  m.D > 0 && m.b.length == 5 &&
  m.rows.all (fun (s,b,k) => k > 0 && rs.contains (s,b)) &&
  m.edges.all (fun (s,c,t,d,k) => k > 0 && ps.contains (s,c) && ps.contains (t,d) && compat m.h (s,c) (t,d)) &&
  (m.rows.map (fun (_,_,k) => k)).sum == m.D &&
  (m.edges.map (fun (_,_,_,_,k) => k)).sum == m.n &&
  cols.all (fun j => ((m.rows.filter (fun (_,b,_) => b == j)).map (fun (_,_,k) => k)).sum == m.b[j]!) &&
  ps.all (fun (s,c) =>
    ((m.rows.filter (fun (t,b,_) => s == t && b != c)).map (fun (_,_,k) => k)).sum ==
    (m.edges.map (fun (u,e,v,f,k) => (if s == u && c == e then k else 0)+(if s == v && c == f then k else 0))).sum)
def modules : List Mod := [
  ⟨235,1,[0,0,0,0,1],0,[(16,4,1)],[]⟩,
  ⟨235,1,[0,0,0,1,0],0,[(8,3,1)],[]⟩,
  ⟨235,6,[0,0,0,0,6],4,[(16,4,1),(17,4,2),(25,4,1),(22,4,2)],[(17,0,22,1,2),(25,0,22,2,1),(25,3,22,2,1)]⟩,
  ⟨235,3,[0,0,0,3,0],2,[(24,3,2),(14,3,1)],[(24,4,14,1,1),(24,4,14,2,1)]⟩,
  ⟨235,2,[0,0,0,0,2],2,[(25,4,1),(22,4,1)],[(25,0,22,2,1),(25,3,22,1,1)]⟩,
  ⟨235,4,[0,0,0,3,1],4,[(25,3,2),(14,3,1),(22,4,1)],[(25,0,22,1,1),(25,0,22,2,1),(25,4,14,1,1),(25,4,14,2,1)]⟩,
  ⟨235,4,[0,0,1,3,0],4,[(25,3,2),(14,3,1),(22,2,1)],[(25,0,22,1,1),(25,0,22,4,1),(25,4,14,1,1),(25,4,14,2,1)]⟩,
  ⟨235,4,[0,1,3,0,0],4,[(11,1,1),(13,2,1),(22,2,2)],[(11,0,22,1,1),(11,3,22,1,1),(13,0,22,4,1),(13,3,22,4,1)]⟩,
  ⟨235,9,[0,0,2,6,1],10,[(25,3,4),(22,2,2),(22,4,1),(15,3,2)],[(25,0,22,1,3),(25,0,22,2,1),(25,4,15,1,2),(25,4,15,2,2),(22,4,15,0,2)]⟩,
  ⟨235,9,[0,0,3,6,0],10,[(25,3,4),(22,2,3),(15,3,2)],[(25,0,22,1,3),(25,0,22,4,1),(25,4,15,1,2),(25,4,15,2,2),(22,4,15,0,2)]⟩,
  ⟨235,9,[0,1,6,2,0],10,[(11,1,1),(25,3,2),(22,2,4),(15,2,2)],[(11,0,22,1,1),(11,3,22,1,1),(25,0,22,1,2),(25,4,15,1,2),(22,4,15,0,2),(22,4,15,3,2)]⟩,
  ⟨235,8,[0,0,4,4,0],9,[(25,3,3),(22,2,3),(15,2,1),(15,3,1)],[(25,0,22,1,3),(25,4,15,1,2),(25,4,15,2,1),(22,4,15,0,2),(22,4,15,3,1)]⟩,
  ⟨236,2,[2,0,0,0,0],2,[(19,0,1),(13,0,1)],[(19,1,13,3,1),(19,4,13,2,1)]⟩,
  ⟨236,2,[0,2,0,0,0],2,[(19,1,1),(14,1,1)],[(19,0,14,2,1),(19,4,14,3,1)]⟩,
  ⟨236,2,[0,0,2,0,0],2,[(13,2,1),(22,2,1)],[(13,0,22,1,1),(13,3,22,4,1)]⟩,
  ⟨236,2,[0,0,0,2,0],2,[(25,3,1),(14,3,1)],[(25,0,14,1,1),(25,4,14,2,1)]⟩,
  ⟨236,2,[0,0,0,0,2],2,[(25,4,1),(22,4,1)],[(25,0,22,2,1),(25,3,22,1,1)]⟩
]
def modPoint (m : Mod) : List Rat := (m.b.map (fun k => ratio k m.D)) ++ [ratio m.n m.D]
theorem modulesValid : modules.length = 17 ∧ modules.all modValid = true := by decide +kernel
-- Relabeling orbit of H235, fixing its singleton and permuting its two pairs.
def group : List (List Nat) := [[0,1,2,3,4],[0,2,1,3,4],[1,0,3,2,4],[1,3,0,2,4],
  [2,0,3,1,4],[2,3,0,1,4],[3,1,2,0,4],[3,2,1,0,4]]
def permTriple (p : List Nat) (t : Nat) : Nat := ((cols.filter t.testBit).map (fun j => 2^(p[j]!))).sum
def transform (p : List Nat) (h : Nat) : Nat := ((triples.zipIdx.filter (fun (_,i) => h.testBit i)).map (fun (t,_) => 2^(triples.idxOf (permTriple p t)))).sum
theorem groupValid : group.length = 8 ∧ group.all (fun p => p.length == 5 && cols.all p.contains && transform p 235 == 235) = true := by decide +kernel
def pointOrbit (v : List Rat) := group.map (fun p => p.map (fun j => v[j]!) ++ [v[5]!])
def attainable := ((modules.filter (fun m => m.h == 235)).map modPoint).flatMap pointOrbit
def baseline := (modules.filter (fun m => m.h == 236)).map modPoint
def unitPoints : List (List Rat) := cols.map (fun i => (cols.map (fun j => if i==j then 1 else 0)) ++ [1])
theorem baselineValid : baseline.length = 5 ∧ baseline.all unitPoints.contains = true ∧ unitPoints.all baseline.contains = true := by decide +kernel
-- Slice coordinates t = pair slope, M = coordinate cap, L = block floor,
-- S = total outside singleton floor. These are exactly the 13 price forms.
def mOptions (t : Rat) : List Rat := [1,(6-3*t)/4,14-12*t]
def lOptions (t : Rat) : List Rat := [0,2*t-2,20*t-22]
def sOptions (t : Rat) : List Rat := [0,8*t-8]
def M (t : Rat) : Rat := min 1 (min ((6-3*t)/4) (14-12*t))
def L (t : Rat) : Rat := max 0 (max (2*t-2) (20*t-22))
def S (t : Rat) : Rat := max 0 (8*t-8)
def breaks : List Rat := [0,2/3,1,10/9,9/8]
def intervals : List (Rat × Rat) := breaks.zip (breaks.drop 1)
def sameBranch (f : Rat → List Rat) (g : Rat → Rat) (u v : Rat) : Bool :=
  ((f u).zip (f v)).any (fun (a,b) => a == g u && b == g v)
def endpoints (t : Rat) := [L t,M t,1]
def intervalValid (u v : Rat) : Bool :=
  u < v && sameBranch mOptions M u v && sameBranch lOptions L u v && sameBranch sOptions S u v &&
  (List.range 3).all (fun i => (List.range 3).all (fun j =>
    let x := (endpoints u)[i]!+(endpoints u)[j]!
    let y := (endpoints v)[i]!+(endpoints v)[j]!
    0 ≤ (S u-x)*(S v-y) && 0 ≤ (1-x)*(1-y)))
def endpointValid (t : Rat) : Bool := 0 ≤ L t && L t ≤ M t && M t ≤ 1 && 1 ≤ 2*M t && 0 ≤ S t && S t ≤ 1
theorem breakpointValues : (breaks.map (fun t => (M t,L t,S t))) = [(1,0,0),(1,0,0),(3/4,0,0),(2/3,2/9,8/9),(1/2,1/2,1)] := by decide +kernel
theorem intervalChecks : intervals.length = 4 ∧ intervals.all (fun (u,v) => intervalValid u v) = true ∧ breaks.all endpointValid = true := by decide +kernel
-- Enumerate every intersection of two independent boundary lines of the
-- rectangle [lo1,hi1] × [lo2,hi2] clipped by S ≤ a+b ≤ 1.
def prod (xs : List Rat) (ys : List Rat) : List (Rat × Rat) := xs.flatMap (fun x => ys.map (fun y => (x,y)))
def cell (lo1 hi1 lo2 hi2 s : Rat) : List (Rat × Rat) :=
  let cand := prod [lo1,hi1] [lo2,hi2] ++
    (prod [lo1,hi1] [s,1]).map (fun (a,z) => (a,z-a)) ++
    (prod [lo2,hi2] [s,1]).map (fun (b,z) => (z-b,b))
  cand.filter (fun (a,b) => lo1 ≤ a && a ≤ hi1 && lo2 ≤ b && b ≤ hi2 && s ≤ a+b && a+b ≤ 1)
def slicePoints (t : Rat) : List (List Rat) :=
  let m := M t; let l := L t; let s := S t
  let cells := [(l,m),(m,1)]
  cells.flatMap (fun (lo1,hi1) => cells.flatMap (fun (lo2,hi2) =>
    (cell lo1 hi1 lo2 hi2 s).flatMap (fun (a,b) =>
      (prod [max 0 (a-m),min a m] [max 0 (b-m),min b m]).map
        (fun (x,y) => [x,y,b-y,a-x,1-a-b,t]))))
theorem sliceCounts : (breaks.map (fun t => (slicePoints t).eraseDups.length)) = [5,5,17,24,4] := by decide +kernel
theorem endpointCoverage : (breaks.flatMap slicePoints).all attainable.contains = true ∧
    attainable.all (breaks.flatMap slicePoints).contains = true := by decide +kernel
-- Sign-preserving affine feasibility, scaled to integral data.
theorem noncross (u v x y : Int) (hu : 0 < u) (hv : 0 < v)
    (hxy : 0 ≤ x*y) (hm : 0 ≤ u*x+v*y) : 0 ≤ x ∧ 0 ≤ y := by
  constructor
  · by_cases hx : 0 ≤ x
    · exact hx
    · have hnx : x < 0 := by omega
      have hy : y ≤ 0 := by
        by_cases hy : y ≤ 0
        · exact hy
        · have hh := Int.mul_neg_of_neg_of_pos hnx (show 0 < y by omega)
          omega
      have h1 := Int.mul_neg_of_pos_of_neg hu hnx
      have h2 := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ v by omega) hy
      omega
  · by_cases hy : 0 ≤ y
    · exact hy
    · have hny : y < 0 := by omega
      have hx : x ≤ 0 := by
        by_cases hx : x ≤ 0
        · exact hx
        · have hh := Int.mul_neg_of_pos_of_neg (show 0 < x by omega) hny
          omega
      have h1 := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ u by omega) hx
      have h2 := Int.mul_neg_of_pos_of_neg hv hny
      omega

theorem extremePairing (q1 q2 q3 q4 : Int) (h12 : q1 ≤ q2) (h23 : q2 ≤ q3) (h34 : q3 ≤ q4) :
    min (q1+q2) (q3+q4) ≤ min (q1+q4) (q2+q3) ∧
    min (q1+q3) (q2+q4) ≤ min (q1+q4) (q2+q3) := by omega
#print axioms noncross
#print axioms extremePairing
#print axioms priceCertificates
#print axioms priceForms
#print axioms modulesValid
#print axioms groupValid
#print axioms baselineValid
#print axioms breakpointValues
#print axioms intervalChecks
#print axioms sliceCounts
#print axioms endpointCoverage
end Q6FivePolytope12
