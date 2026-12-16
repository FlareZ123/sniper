import Std

/- Independent finite certificate for the exact H-polytope in A17's
   candidate. Analytic vertex completeness and the support/face bridges
   are in the review, not asserted as Lean theorems here. -/
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option warningAsError true

namespace AdmissibleFive112
abbrev Row := List Int
abbrev Point := Row × Int
abbrev HRow := Row × Int

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | i::is => let s := subsets is; s ++ s.map (i :: ·)

def pairs (n : Nat) : List (List Nat) := (subsets (List.range n)).filter (·.length == 2)
def triples (n : Nat) : List (List Nat) := (subsets (List.range n)).filter (·.length == 3)
def binary (n : Nat) (t : List Nat) : Point := ((List.range n).map fun i => if t.contains i then 1 else 0,1)
def spike (n i : Nat) (j : List Nat) : Point :=
  let r : Int := j.length
  ((List.range n).map fun k => if k == i then 2*r-3 else if j.contains k then 1 else 0,r-1)

def old (n : Nat) : List Point :=
  (triples n).map (binary n) ++ (List.range n).flatMap fun i =>
    ((subsets ((List.range n).filter (· != i))).filter (fun j => j.length >= 3)).map (spike n i)

def dot (a x : Row) : Int := (a.zipWith (· * ·) x).foldl (· + ·) 0
def cutNormal : Row := [0,2,4,200,202,204]
def u : Point := binary 6 [0,1,2]
def w (i j : Nat) : Point := spike 6 i (((List.range 3).filter (· != i)) ++ [j])
def cutpoint (v : Point) : Point :=
  let D := dot cutNormal v.1 - 6*v.2
  (u.1.zipWith (fun a b => D*a+97*(b-v.2*a)) v.1,D)

def vertices5 : List Point :=
  (old 6).filter (fun v => dot cutNormal v.1 >= 103*v.2) ++
  ((List.range 3).flatMap fun i => [3,4,5].filterMap fun j =>
    if i == 0 && j == 3 then none else some (cutpoint (w i j)))
def vertices4 : List Point := old 5

def inequalities (n : Nat) (cut : Bool) : List HRow :=
  (List.range n).map (fun i => ((List.range n).map (fun j => if j == i then -1 else 0),0)) ++
  (pairs n).map (fun p => ((List.range n).map (fun i => if p.contains i then 1 else 0),2)) ++
  (if cut then [(cutNormal.map Neg.neg,-103)] else [])

def P5 := inequalities 6 true
def P4 := inequalities 5 false

def normalize (r : Row) : Row :=
  let g := r.foldl (fun g x => Nat.gcd g x.natAbs) 0
  if g == 0 then r else r.map (· / (Int.ofNat g))

def eliminate (p r : Row) : Row :=
  normalize (p.tail.zipWith (fun a b => p.headD 0*b-r.headD 0*a) r.tail)

/-- Fraction-free elimination of the first `n` columns. The returned count
    is the pivot count and the remaining rows are residual augmented rows. -/
def elim : Nat → List Row → Nat × List Row
  | 0, rows => (0,rows)
  | n+1, rows =>
    match rows.find? (fun r => r.headD 0 != 0) with
    | none => elim n (rows.map List.tail)
    | some p =>
      let rest := (rows.erase p).map (eliminate p)
      let (k,r) := elim n rest
      (k+1,r)

def rank (n : Nat) (rs : List Row) : Nat := (elim n rs).1

def reduced (r : Row) : Row := r.take (r.length-1) |>.map (· - r.getLastD 0)
def feasible (x : Point) (hs : List HRow) : Bool :=
  x.2 > 0 && x.1.foldl (·+·) 0 == 3*x.2 && hs.all (fun (a,b) => dot a x.1 <= b*x.2)
def active (x : Point) (hs : List HRow) : List Nat :=
  (List.range hs.length).filter fun i => let (a,b) := hs[i]!; dot a x.1 == b*x.2
def normals (hs : List HRow) : List Row := hs.map (reduced ·.1)
def facetMasks (vs : List Point) (hs : List HRow) : List Nat := hs.map fun (a,b) =>
  (vs.zipIdx).foldl (fun m (x,i) => if dot a x.1 == b*x.2 then m ||| (1 <<< i) else m) 0

def card (m : Nat) (n : Nat) : Nat := (List.range n).countP (fun i => m.testBit i)
def dimFace (hs : List HRow) (facets : List Nat) (n f : Nat) : Nat :=
  n-rank n ((facets.zip (normals hs)).filterMap fun (g,a) => if f &&& g == f then some a else none)
theorem old_vertex_counts : (old 6).length = 116 ∧ (old 5).length = 35 := by decide
theorem cut_vertex_count : vertices5.length = 123 := by decide

def masks5 : List Nat := [19648884121715682488373571748863, 304874621372427202464366143798287, 2293214927495712473620345342860401,
  9105060284566546015710181159513318802, 7573700205523077479863123090470185636, 4527683069934801132826927646021964616,
  27822186074899880662529883420754963, 33381677087587837593237280004245541, 509371741410510438441641054281,
  39244561107165738768988507897602182, 598824479903227497669619368202, 9137475847184058408796684,
  41232871073623617743991485876994224, 629163682153682500275025346896, 9600275913896261287412320,
  10467670466806212645608300917607629696, 41518092458674969357820046396173312, 633515815104293355707239650304,
  9666684190434196215076864, 9429211095099247120913276363609268224, 1287689620916637251877813824292061184,
  10592285591411048362202212513756479488]
def masks4 : List Nat := [1108377615, 2216690801, 4429253010, 8594264740, 277095240, 25467813907, 29015146533, 934281289, 31139266694, 973963530,31359500, 32212278448, 1006660944, 31487584, 1014656]
theorem exact_masks5 : facetMasks vertices5 P5 = masks5 := by decide
theorem exact_masks4 : facetMasks vertices4 P4 = masks4 := by decide

-- Support relations are reconstructed from the retained binary vertices,
-- with one additional cap-boundary relation. Every relation is checked
-- against both the reduced normals and a common incident vertex.
def triRelation (n : Nat) (t : List Nat) (cut : Bool) : Row :=
  (List.range n).map (fun i => if t.contains i then 0 else 2) ++
  (pairs n).map (fun p => if p.all t.contains then -1 else 0) ++
  (if cut then [0] else [])
def capRelation : Row := [0,0,0,0,99,101] ++
  (pairs 6).map (fun p => if p == [0,1] then 101 else if p == [0,2] then 99 else if p == [0,3] then -97 else 0) ++ [-1]
def rel5 : List Row := ((triples 6).filter (· != [0,1,2])).map (fun t => triRelation 6 t true) ++ [capRelation]
def rel4 : List Row := (triples 5).map (fun t => triRelation 5 t false)
def validRelation (hs : List HRow) (ms : List Nat) (n v : Nat) (r : Row) : Bool :=
  r.length == hs.length &&
  (List.range n).all (fun k => ((r.zip (normals hs)).map (fun (c,a) => c*a[k]!)).foldl (· + ·) 0 == 0) &&
  (r.zip ms).foldl (fun m (c,g) => if c == 0 then m else m &&& g) ((1 <<< v)-1) != 0

def goodPair (f : Nat) : Bool :=
  if f == 0 || dimFace P5 masks5 5 f != 3 then true else
    let fs := ((masks5.map (f &&& ·)).filter (fun g => g != 0 && g != f)).eraseDups
    let maximal := fs.filter (fun g => fs.all (fun h => g == h || g &&& h != g))
    card f 123 >= maximal.length + 1

def groupGood (i : Nat) : Bool :=
  ((masks5.drop (i+1)).map (masks5[i]! &&& ·)).all goodPair

def allFacets (hs : List HRow) (ms : List Nat) (n : Nat) : Bool :=
  ms.length == ms.eraseDups.length && ms.all (fun f => f != 0 && dimFace hs ms n f == n-1)

theorem relations_valid5 : rel5.all (validRelation P5 masks5 5 123) = true := by decide
theorem relations_valid4 : rel4.all (validRelation P4 masks4 4 35) = true := by decide
theorem relation_rank5 : rank 22 rel5 = 16 := by decide
theorem relation_rank4 : rank 15 rel4 = 10 := by decide
theorem all_facets5 : allFacets P5 masks5 5 = true := by decide
theorem all_facets4 : allFacets P4 masks4 4 = true := by decide
theorem vertices_feasible5 : vertices5.all (fun v => feasible v P5) = true := by decide
theorem vertices_feasible4 : vertices4.all (fun v => feasible v P4) = true := by decide
theorem group0 : groupGood 0 = true := by decide
theorem group1 : groupGood 1 = true := by decide
theorem group2 : groupGood 2 = true := by decide
theorem group3 : groupGood 3 = true := by decide
theorem group4 : groupGood 4 = true := by decide
theorem group5 : groupGood 5 = true := by decide
theorem group6 : groupGood 6 = true := by decide
theorem group7 : groupGood 7 = true := by decide
theorem group8 : groupGood 8 = true := by decide
theorem group9 : groupGood 9 = true := by decide
theorem group10 : groupGood 10 = true := by decide
theorem group11 : groupGood 11 = true := by decide
theorem group12 : groupGood 12 = true := by decide
theorem group13 : groupGood 13 = true := by decide
theorem group14 : groupGood 14 = true := by decide
theorem group15 : groupGood 15 = true := by decide
theorem group16 : groupGood 16 = true := by decide
theorem group17 : groupGood 17 = true := by decide
theorem group18 : groupGood 18 = true := by decide
theorem group19 : groupGood 19 = true := by decide
theorem group20 : groupGood 20 = true := by decide
theorem group21 : groupGood 21 = true := by decide

theorem all_pair_groups (i : Fin 22) : groupGood i.val = true := by
  have h : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 ∨ i.val = 6 ∨ i.val = 7 ∨ i.val = 8 ∨ i.val = 9 ∨ i.val = 10 ∨ i.val = 11 ∨ i.val = 12 ∨ i.val = 13 ∨ i.val = 14 ∨ i.val = 15 ∨ i.val = 16 ∨ i.val = 17 ∨ i.val = 18 ∨ i.val = 19 ∨ i.val = 20 ∨ i.val = 21 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · rw [h]; exact group0
  · rw [h]; exact group1
  · rw [h]; exact group2
  · rw [h]; exact group3
  · rw [h]; exact group4
  · rw [h]; exact group5
  · rw [h]; exact group6
  · rw [h]; exact group7
  · rw [h]; exact group8
  · rw [h]; exact group9
  · rw [h]; exact group10
  · rw [h]; exact group11
  · rw [h]; exact group12
  · rw [h]; exact group13
  · rw [h]; exact group14
  · rw [h]; exact group15
  · rw [h]; exact group16
  · rw [h]; exact group17
  · rw [h]; exact group18
  · rw [h]; exact group19
  · rw [h]; exact group20
  · rw [h]; exact group21

theorem triangular_face_exists :
  let f := masks5[3]! &&& masks5[4]! &&& masks5[21]!
  dimFace P5 masks5 5 f = 2 ∧ card f 123 = 3 := by decide
theorem unchanged_facet :
  (vertices4.all fun v => dot cutNormal (0::v.1) > 103*v.2) = true ∧ card masks5[0]! 123 = 35 := by decide
#print axioms old_vertex_counts
#print axioms cut_vertex_count
#print axioms exact_masks5
#print axioms exact_masks4
#print axioms relations_valid5
#print axioms relations_valid4
#print axioms relation_rank5
#print axioms relation_rank4
#print axioms all_facets5
#print axioms all_facets4
#print axioms vertices_feasible5
#print axioms vertices_feasible4
#print axioms all_pair_groups
#print axioms triangular_face_exists
#print axioms unchanged_facet
end AdmissibleFive112
