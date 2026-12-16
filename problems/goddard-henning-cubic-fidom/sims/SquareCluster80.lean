import Std

set_option autoImplicit false

namespace SquareCluster80

abbrev Edge := Nat × Nat
abbrev Outcome := List Nat × Nat
abbrev Row := List Nat × List Outcome

def adj (edges : List Edge) (u v : Nat) : Bool :=
  edges.contains (u,v) || edges.contains (v,u)

def dom (edges : List Edge) (s : List Nat) (v : Nat) : Bool :=
  s.contains v || s.any (fun u => adj edges u v)

def degree (n : Nat) (edges : List Edge) (v : Nat) : Nat :=
  ((List.range n).filter (fun w => adj edges v w)).length

def legal (n : Nat) (edges : List Edge) (ports : List Nat)
    (c : List Nat) (s : List Nat) (allInner : Bool) : Bool :=
  s.all (fun v => v < n && (!ports.contains v || c.contains v)) &&
  s.all (fun u => s.all (fun v => !adj edges u v)) &&
  c.all (dom edges s) &&
  (!allInner || (List.range n).all (fun v => ports.contains v || dom edges s v))

def total (r : Row) : Nat := (r.2.map Prod.snd).sum

def sel (r : Row) (v : Nat) : Nat :=
  (r.2.map (fun (s,w) => if s.contains v then w else 0)).sum

def res (edges : List Edge) (r : Row) (v : Nat) : Nat :=
  (r.2.map (fun (s,w) => if dom edges s v then 0 else w)).sum

def sets : List Nat → List (List Nat)
  | [] => [[]]
  | v::vs => let ss := sets vs; ss ++ ss.map (v::·)

def permitted (pairs : List Edge) (c : List Nat) : Bool :=
  pairs.all (fun (a,b) => c.contains a != c.contains b)

def sameSet (a b : List Nat) : Bool :=
  a.all b.contains && b.all a.contains

def lookup (rows : List Row) (c : List Nat) : Row :=
  (rows.find? (fun r => sameSet r.1 c)).getD ([],[])

def compl (ports : List Nat) (r : Row) : List Nat :=
  ports.filter (fun v => !r.1.contains v)

def tableOK (n : Nat) (edges : List Edge) (ports : List Nat) (pairs : List Edge)
    (d : Nat) (rows : List Row) (allInner : Bool) : Bool :=
  (List.range n).all (fun v => degree n edges v == (if ports.contains v then 2 else 3)) &&
  (sets ports).all (fun c => !permitted pairs c || rows.any (fun r => sameSet r.1 c)) &&
  rows.all (fun r => permitted pairs r.1 && total r == d &&
    r.2.all (fun (s,w) => w > 0 && legal n edges ports r.1 s allInner) &&
    r.1.all (fun v => 2 * sel r v >= d))

def boundThird (n : Nat) (edges : List Edge) (ports : List Nat) (d : Nat)
    (rows : List Row) : Bool :=
  rows.all (fun r =>
    let t := lookup rows (compl ports r)
    (List.range n).all (fun v =>
      12 * (sel r v + sel t v) + 8 * (res edges r v + res edges t v) <= 9*d))

def cornerEdges : List Edge := [(0,1),(0,6),(1,2),(1,5),(2,4),(3,4),(3,6),(4,5),(5,6)]
def cornerPorts : List Nat := [0,2,3]
def cornerRows : List Row := [
  ([0],[([0,4],3),([0,5],3),([1,4,6],2)]),
  ([2],[([2,5],3),([2,6],3),([1,4,6],2)]),
  ([0,3],[([0,4],4),([1,3],4)]),
  ([2,3],[([1,3],4),([2,6],4)])]

def edgeEdges : List Edge := [(0,3),(0,4),(1,2),(1,7),(2,3),(2,6),(3,5),(4,5),(4,7),(5,6),(6,7)]
def edgePorts : List Nat := [0,1]
def edgeRows : List Row := [
  ([0],[([0,6],2),([2,4],3),([0,2,5,7],1)]),
  ([1],[([1,5],2),([3,7],3),([1,3,4,6],1)])]

def ladderEdges (n : Nat) : List Edge :=
  ((List.range (n-1)).map (fun i => (i,i+1))) ++
  ((List.range (n-1)).map (fun i => (n+i,n+i+1))) ++
  ((List.range n).map (fun i => (i,n+i)))

def ladder5Ports : List Nat := [0,4,5,9]
def ladder5Rows : List Row := [
  ([0,9],[([1,8],2),([0,2,6,9],1),([0,3,7,9],1)]),
  ([0,5],[([0,3,7],1),([2,5,8],1),([0,2,6,8],1),([1,3,5,7],1)]),
  ([4,9],[([1,4,7],1),([1,4,8],1),([2,6,9],1),([3,6,9],1)]),
  ([4,5],[([3,6],2),([1,4,5,7],1),([2,4,5,8],1)])]

def squareLike (n : Nat) (edges : List Edge) (ports : List Nat)
    (d : Nat) (rows : List Row) : Bool :=
  rows.all (fun r =>
    let t := lookup rows (compl ports r)
    ports.all (fun v => if r.1.contains v then 2*sel r v == d && res edges r v == 0
      else sel r v == 0 && 2*res edges r v == d) &&
    (List.range n).all (fun v => ports.contains v || 4*(sel r v + sel t v) <= 3*d))

theorem corner_table : tableOK 7 cornerEdges cornerPorts [(0,2)] 8 cornerRows true = true := by decide
theorem corner_bound : boundThird 7 cornerEdges cornerPorts 8 cornerRows = true := by decide
theorem cube_edge_table : tableOK 8 edgeEdges edgePorts [(0,1)] 6 edgeRows true = true := by decide
theorem cube_edge_bound : boundThird 8 edgeEdges edgePorts 6 edgeRows = true := by decide
theorem ladder_five_table : tableOK 10 (ladderEdges 5) ladder5Ports [(0,4),(5,9)] 4 ladder5Rows true = true := by decide
theorem ladder_five_squarelike : squareLike 10 (ladderEdges 5) ladder5Ports 4 ladder5Rows = true := by decide

-- Three rungs: opposite candidate port on each end rung. The same-rail
-- rows have two equal-weight choices; diagonal rows choose both ports with
-- weight 4/10, or one port and opposite internal vertex with weight 3/10.
def ladder3Ports : List Nat := [0,2,3,5]
def ladder3Rows : List Row := [
  ([0,2],[([0,2],5),([1],5)]),
  ([3,5],[([3,5],5),([4],5)]),
  ([0,5],[([0,5],4),([0,4],3),([1,5],3)]),
  ([2,3],[([2,3],4),([2,4],3),([1,3],3)])]

def rowRisk2 (n : Nat) (edges : List Edge) (ports : List Nat) (r : Row) (v : Nat) : Nat :=
  if v < n && ports.contains v then 2*sel r v + res edges r v
  else 2*(sel r v + res edges r v)

def averagedRisk (n : Nat) (edges : List Edge) (ports : List Nat)
    (rows : List Row) (d : Nat) : Bool :=
  (List.range n).all (fun v => 5*((rows.map (fun r => rowRisk2 n edges ports r v)).sum)
    <= 4*d*rows.length)

def diagonalRows : List Row := [
  ([0,5],[([0,5],2),([0,4],4),([1,5],4)]),
  ([2,3],[([2,3],2),([2,4],4),([1,3],4)])]

theorem ladder_three_table : tableOK 6 (ladderEdges 3) ladder3Ports [(0,3),(2,5)] 10 ladder3Rows false = true := by decide
theorem ladder_three_independent_bound : averagedRisk 6 (ladderEdges 3) ladder3Ports ladder3Rows 10 = true := by decide
theorem ladder_three_diagonal_legal : diagonalRows.all (fun r => total r == 10 && r.2.all (fun (s,w) => w > 0 && legal 6 (ladderEdges 3) ladder3Ports r.1 s false) && r.1.all (fun v => 2*sel r v >= 10)) = true := by decide
theorem ladder_three_diagonal_bound : averagedRisk 6 (ladderEdges 3) ladder3Ports diagonalRows 10 = true := by decide

-- The cyclic-rung count k can have either prescribed parity. For m >= 5,
-- k <= ceil(m/2)+1 gives the 4m/5 bound, hence k/(2m) <= 2/5.
theorem rung_count (m k : Nat) (hm : 5 <= m) (hk : k <= (m+1)/2+1) : 5*k <= 4*m := by omega

theorem short_rung_count : 2*2 <= 4 ∧ 4 <= 2*2 ∧ 5*2 <= 4*4 ∧
    3 <= 4 ∧ 4 <= 2*3 ∧ 5*3 <= 4*4 := by decide

-- A five-rung ladder with one additional edge between the end rungs.
def railChordEdges : List Edge := (0,4)::ladderEdges 5
def railChordPorts : List Nat := [5,9]
def railChordRows : List Row := [
  ([9],[([1,4,7],1),([1,4,8],3),([0,2,6,8],1),([0,2,6,9],3),([0,3,7,9],2)]),
  ([5],[([0,3,6],1),([0,3,7],1),([1,3,5,7],4),([2,4,5,8],1),([2,4,6,8],3)])]

def crossChordEdges : List Edge := (0,9)::ladderEdges 5
def crossChordPorts : List Nat := [4,5]
def crossChordRows : List Row := [
  ([4],[([0,3,7],2),([0,4,7],2),([1,4,8],3),([2,6,9],3)]),
  ([5],[([0,3,7],3),([1,5,8],1),([2,5,8],2),([2,5,9],2),([3,6,9],2)])]

def boundHalf (n : Nat) (edges : List Edge) (ports : List Nat) (d : Nat)
    (rows : List Row) : Bool :=
  rows.all (fun r =>
    let t := lookup rows (compl ports r)
    (List.range n).all (fun v =>
      10 * (sel r v + sel t v) + 5 * (res edges r v + res edges t v) <= 8*d))

theorem rail_chord_table : tableOK 10 railChordEdges railChordPorts [(5,9)] 10 railChordRows true = true := by decide
theorem rail_chord_bound : boundHalf 10 railChordEdges railChordPorts 10 railChordRows = true := by decide
theorem cross_chord_table : tableOK 10 crossChordEdges crossChordPorts [(4,5)] 10 crossChordRows true = true := by decide
theorem cross_chord_bound : boundThird 10 crossChordEdges crossChordPorts 10 crossChordRows = true := by decide

-- Full L3 transfer: pair the two endpoints of each rail. Diagonal candidate
-- rows use the earlier diagonal-only weights; at one end choose one uniformly.
def ladder3RailRows : List Row := [
  ([0,3],[([0],5),([3],5)]),
  ([2,5],[([2],5),([5],5)])] ++ diagonalRows

def portUpper (ports : List Nat) (rows : List Row) (d : Nat) : Bool :=
  rows.all (fun r => ports.all (fun v => !r.1.contains v || 4*sel r v <= 3*d))

def asymmetricMass (r : Row) (u v : Nat) : Nat :=
  (r.2.map (fun (s,w) => if !s.contains u && s.contains v then w else 0)).sum

def nonadjacentAsymBound (edges : List Edge) (rows : List Row) (d k : Nat) : Bool :=
  rows.all (fun r => r.1.all (fun u => r.1.all (fun v =>
    u == v || adj edges u v || 5*asymmetricMass r u v <= k*d)))

theorem ladder_three_rail_table : tableOK 6 (ladderEdges 3) ladder3Ports [(0,2),(3,5)] 10 ladder3RailRows false = true := by decide
theorem all_port_upper : portUpper cornerPorts cornerRows 8 && portUpper edgePorts edgeRows 6 &&
    portUpper ladder5Ports ladder5Rows 4 && portUpper railChordPorts railChordRows 10 &&
    portUpper crossChordPorts crossChordRows 10 && portUpper ladder3Ports ladder3RailRows 10 = true := by decide
theorem ladder_five_asymmetry : nonadjacentAsymBound (ladderEdges 5) ladder5Rows 4 0 = true := by decide
theorem ladder_three_asymmetry : nonadjacentAsymBound (ladderEdges 3) ladder3RailRows 10 2 = true := by decide

-- Recourse after the external choices are seen. For an end candidate pair,
-- selection of one endpoint leaves a length-two path outer--middle--inner.
def endCompletion (middle outer inner : Nat) (removed : List Nat) (takeInner : Bool) : List Nat :=
  if removed.contains middle then [inner] ++ (if removed.contains outer then [] else [outer])
  else if removed.contains outer && takeInner then [inner] else [middle]

def finishOK (n : Nat) (edges : List Edge) (s removed t : List Nat) : Bool :=
  let residual := (List.range n).filter (fun v => !dom edges s v && !removed.contains v)
  t.all residual.contains && t.all (fun u => t.all (fun v => !adj edges u v)) &&
    residual.all (dom edges t)

def verifyEnd (s : List Nat) (middle outer inner : Nat) : Bool :=
  (sets [middle,outer]).all (fun removed => [false,true].all (fun takeInner =>
    finishOK 6 (ladderEdges 3) s removed (endCompletion middle outer inner removed takeInner)))

theorem end_recourse_valid : verifyEnd [0] 5 2 4 && verifyEnd [3] 2 5 1 &&
    verifyEnd [2] 3 0 4 && verifyEnd [5] 0 3 1 = true := by decide

-- For p=P(U=1), q=P(U=0,V=1), let a=P(U=0,V=1 and
-- choose inner instead of the available middle). Scale by d divisible by 5.
-- The resulting inner mass is (p+a)/(2d) and noncandidate port mass
-- is (d-p+q-a)/(2d). Both inequalities below are exact.
theorem end_recourse_budget (d p q : Nat)
    (hd : d % 5 = 0) (hl : d <= 2*p) (hu : 4*p <= 3*d)
    (hq : 5*q <= 2*d) (hpq : p+q <= d) :
    let a := (2*d/5 + q) - p
    a <= q ∧ 5*(p+a) <= 4*d ∧ 5*(d-p+q-a) <= 3*d := by
  dsimp
  omega

theorem independent_asymmetry (d p r : Nat)
    (hp : d <= 2*p) (hr : 4*r <= 3*d) (hd : p <= d) :
    5*((d-p)*r) <= 2*d*d := by
  have h1 : 2*(d-p) <= d := by omega
  have h2 := Nat.mul_le_mul h1 hr
  have h3 : 8*((d-p)*r) <= 3*(d*d) := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h2
  have h4 : 5*((d-p)*r) <= 2*(d*d) := by omega
  simpa [Nat.mul_assoc] using h4

-- Candidate marginal 1/2 paired with noncandidate completion <=3/10.
theorem same_end_average (d a b : Nat) (ha : 2*a <= d) (hb : 10*b <= 3*d) :
    5*(a+b) <= 4*d := by omega

#print axioms ladder_three_rail_table
#print axioms all_port_upper
#print axioms ladder_five_asymmetry
#print axioms ladder_three_asymmetry
#print axioms end_recourse_valid
#print axioms end_recourse_budget
#print axioms independent_asymmetry
#print axioms same_end_average
#print axioms rail_chord_table
#print axioms rail_chord_bound
#print axioms cross_chord_table
#print axioms cross_chord_bound
#print axioms corner_table
#print axioms corner_bound
#print axioms cube_edge_table
#print axioms cube_edge_bound
#print axioms ladder_five_table
#print axioms ladder_five_squarelike
#print axioms ladder_three_table
#print axioms ladder_three_independent_bound
#print axioms ladder_three_diagonal_legal
#print axioms ladder_three_diagonal_bound
#print axioms rung_count
#print axioms short_rung_count

end SquareCluster80
