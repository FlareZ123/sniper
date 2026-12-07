import Std

/- Local finite/Boolean cores; the geometric/topological proof is in the manuscript. -/

theorem fourFaceApex (A B C D : α → Prop)
    (repeatABC : A = B ∨ A = C ∨ B = C)
    (acd : ∃ x, A x ∧ C x ∧ D x)
    (abd : ∃ x, A x ∧ B x ∧ D x) :
    ∃ x, A x ∧ B x ∧ C x ∧ D x := by
  rcases repeatABC with h | h | h
  · subst B
    obtain ⟨x, ha, hc, hd⟩ := acd
    exact ⟨x, ha, ha, hc, hd⟩
  · subst C
    obtain ⟨x, ha, hb, hd⟩ := abd
    exact ⟨x, ha, hb, ha, hd⟩
  · subst C
    obtain ⟨x, ha, hb, hd⟩ := abd
    exact ⟨x, ha, hb, hb, hd⟩

-- Local dense-link obstruction: six obligations, at most three further slots,
-- at most one slot covers three obligations, all other slots cover one.
theorem denseLinkImpossible (extra special ordinary : Nat)
    (hslots : extra ≤ 3) (hspecial : special ≤ 1)
    (hpartition : extra = special + ordinary)
    (hcover : 6 ≤ 3*special + ordinary) : False := by omega

-- A two-edge closed triangle-link branch has even odd-edge degree.
theorem oddIncidenceParity (t even odd : Nat)
    (h : 2*t = 2*even + odd) : odd % 2 = 0 := by omega

-- A connected branch surface with degrees 3 or 4 has at most six vertices.
theorem branchSurfaceBound (n e f chi : Nat)
    (htri : 3*f = 2*e) (hEuler : n + f = e + chi)
    (hdeg : 2*e ≤ 4*n) (hchi : chi ≤ 2) : n ≤ 6 := by omega

-- For the literal projective-plane triangulation, enumerate incidences.
def pp : List (List Nat) :=
  [[0,1,2],[0,1,3],[0,2,4],[0,3,5],[0,4,5],
   [1,2,5],[1,3,4],[1,4,5],[2,3,4],[2,3,5]]

def pairs : List (Nat × Nat) := (List.range 6).flatMap fun i =>
  ((List.range 6).filter (i < ·)).map fun j => (i,j)

def degree (v : Nat) (ts : List (List Nat)) : Nat :=
  (ts.filter fun t => t.contains v).length

def edgeDegree (e : Nat × Nat) (ts : List (List Nat)) : Nat :=
  (ts.filter fun t => t.contains e.1 && t.contains e.2).length

theorem ppEdgeDegrees : pairs.all (fun e => edgeDegree e pp == 2) = true := by decide

theorem ppVertexDegrees : (List.range 6).all (fun v => degree v pp == 5) = true := by decide

def suspendedPP : List (List Nat) := (pp.map (6 :: ·)) ++ (pp.map (7 :: ·))

theorem suspensionDegrees : (List.range 8).all (fun v => degree v suspendedPP == 10) = true := by decide

theorem suspensionTetrahedra : suspendedPP.length = 20 := by decide

#print axioms fourFaceApex
#print axioms denseLinkImpossible
#print axioms oddIncidenceParity
#print axioms branchSurfaceBound
#print axioms ppEdgeDegrees
#print axioms ppVertexDegrees
#print axioms suspensionDegrees
#print axioms suspensionTetrahedra

-- Walkup's lower bound and degree-six upper bound give the ten-vertex cap.
theorem tenVertexBound (n e : Nat) (hl : 4*n ≤ e+10) (hu : e ≤ 3*n) : n ≤ 10 := by omega

theorem stackedNineImpossible (e : Nat) (h : 26 ≤ e)
    (twoLowVertices : 2*e + 4 ≤ 6*9) : False := by omega

theorem splitCopyVertexBound (n a b overlap : Nat)
    (ha : 4 ≤ a) (hb : 4 ≤ b) (hi : overlap ≤ 1)
    (hunion : a+b+2 ≤ n+overlap) : 9 ≤ n := by omega

-- Four possible 2-regular complement graphs on nine vertices.
def compEdges (lengths : List Nat) : List (Nat × Nat) := Id.run do
  let mut offset := 0
  let mut es := []
  for l in lengths do
    for i in List.range l do
      let a := offset+i
      let b := offset+((i+1)%l)
      es := (min a b,max a b) :: es
    offset := offset+l
  return es

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

def indFour (lengths : List Nat) : Nat :=
  ((choose 4 (List.range 9)).filter fun s =>
    !(compEdges lengths).any (fun e => s.contains e.1 && s.contains e.2)).length

theorem compNineCounts : [indFour [9], indFour [6,3], indFour [5,4], indFour [3,3,3]] = [9,6,10,0] := by decide

def crossPolytope : List (List Nat) :=
  (choose 4 (List.range 8)).filter fun t =>
    (List.range 4).all fun i => (t.filter (fun v => v/2 == i)).length == 1

theorem crossPolytopeSize : crossPolytope.length = 16 := by decide

theorem crossPolytopeDegrees : (List.range 8).all (fun v => degree v crossPolytope == 8) = true := by decide

#print axioms tenVertexBound
#print axioms stackedNineImpossible
#print axioms splitCopyVertexBound
#print axioms compNineCounts
#print axioms crossPolytopeSize
#print axioms crossPolytopeDegrees
