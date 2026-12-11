import Std
set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace PaletteThinCubic21

def bit (b : Bool) : Nat := if b then 1 else 0
def R (r : Nat) : Nat := (1+r)%4
def low (r : Nat) : Bool := R r % 2 == 1
def high (r : Nat) : Bool := R r / 2 == 1
def safe (c d : Bool) (r s : Nat) : Bool :=
  if c != d then R r != R s else !((low r != low s) && (high r != high s))

-- Complementing physical edge bits and baseline colors preserves f and
-- the strong comparison test, for every possible degree-three count.
theorem complement_safe : ∀ (c d : Bool) (r s : Fin 4),
  safe c d r.val s.val = safe (!c) (!d) (3-r.val) (3-s.val) := by decide

-- A type-1 cap is exactly the strong test at degree three (type 0 is
-- always safe), once the common physical bit t is feasible at both ends.
def capBad (D t : Bool) (r s : Nat) : Bool :=
  let i := 2*bit D+bit t
  let o := 2*(1-bit D)+1-bit t
  (R r == i && R s == o) || (R s == i && R r == o)
def feasible (t : Bool) (r : Nat) : Bool := decide (bit t<=r ∧ r<=2+bit t)
theorem cap_exact : ∀ (D t : Bool) (r s : Fin 4),
  feasible t r.val = true → feasible t s.val = true →
  capBad D t r.val s.val = (D && !(safe false false r.val s.val)) := by decide

-- If f is different at the center and neighbor, strong safety is exactly
-- equality of the transformed high bits.
theorem defect_high : ∀ (c d : Bool) (r s : Fin 4),
  ((low r.val != c) != (low s.val != d)) = true →
  safe c d r.val s.val = ((high r.val != c) == (high s.val != d)) := by decide

-- Center color zero; a neighbor color zero is a cap, one is genuine.
-- h is the common transformed high bit on the defective star.
def center (h : Bool) : Nat := if h then 2 else 0
def target (h c : Bool) : Nat := if h then (if c then 0 else 1) else (if c then 2 else 3)
def localOK (h c1 c2 c3 x1 x2 x3 : Bool) : Bool :=
  bit x1 + bit x2 + bit x3 == center h &&
  feasible x1 (target h c1) && feasible x2 (target h c2) && feasible x3 (target h c3)
def kcap (c1 c2 c3 : Bool) : Nat := 3-bit c1-bit c2-bit c3

theorem star_k1_impossible : ∀ (h c1 c2 c3 x1 x2 x3 : Bool),
  kcap c1 c2 c3=1 → localOK h c1 c2 c3 x1 x2 x3 = false := by decide

theorem star_k0_forces_red_exterior : ∀ (h x1 x2 x3 : Bool),
  localOK h true true true x1 x2 x3 = true →
  h=false ∧ x1=false ∧ x2=false ∧ x3=false ∧ target h true=2 := by decide

theorem star_k2_forces_blue_exterior : ∀ (h x1 x2 x3 : Bool),
  localOK h false false true x1 x2 x3 = true →
  h=true ∧ x1=true ∧ x2=true ∧ x3=false ∧ target h false=1 ∧ target h true=0 := by decide

theorem star_targets : ∀ h c : Bool,
  low (center h)=true ∧ high (center h)=h ∧ low (target h c)=c ∧ (high (target h c) != c)=h := by decide

-- Odd minimum cuts cannot cross in all four nonempty terminal sectors.
-- Sector order A∩C, A\C, C\A, complement(A∪C).
theorem no_crossing_threecuts (e12 e13 e14 e23 e24 e34 : Nat)
  (ha : e13+e14+e23+e24=3) (hc : e12+e14+e23+e34=3)
  (h1 : 3<=e12+e13+e14) (h2 : 3<=e12+e23+e24)
  (h3 : 3<=e13+e23+e34) (h4 : 3<=e14+e24+e34) : False := by omega

theorem distinct_boundary_endpoints (k cutAfter : Nat)
  (hk : k<=3) (h : cutAfter+2*k=6) (hmin : 3<=cutAfter) : k<=1 := by omega

-- Unique-cap leaf repair: v needs odd red parity and its other shore B
-- needs even boundary parity. x1,x2 are freely chosen genuine-arm bits.
theorem leaf_ports : ∀ x1 x2 : Bool,
  let x0 := !(x1 != x2)
  (bit x0+bit x1+bit x2)%2=1 ∧
  (bit (!x0)+bit x1+bit x2)%2=0 ∧
  safe false true (if x1 then 0 else 2) (2*bit x1)=true ∧
  safe false true (if x2 then 0 else 2) (2*bit x2)=true ∧
  safe true true 1 2=true := by decide

-- Explicit 26-root graph; vertices 0,1 are the two separating centers.
def E : List (Nat × Nat) := [(0,2),(0,3),(0,4),(1,5),(1,6),(1,7),(2,11),(2,22),(3,8),(3,23),(4,14),(4,25),(5,18),(5,25),(6,15),(6,22),(7,21),(7,24),(8,9),(8,12),(9,10),(9,13),(10,11),(10,14),(11,12),(12,13),(13,14),(15,16),(15,19),(16,17),(16,20),(17,18),(17,21),(18,19),(19,20),(20,21),(22,23),(23,24),(24,25)]
def col (v : Nat) : Bool := ([1,2,3,4,9,11,13,15,17,19,21,23,25] : List Nat).contains v
def inc (v : Nat) (e : Nat × Nat) : Bool := v==e.1 || v==e.2
def deg (v : Nat) : Nat := (E.filter (inc v)).length
def caps (v : Nat) : Nat := (E.filter fun e => inc v e && col e.1 == col e.2).length
def adj (u v : Nat) : Bool := E.contains (u,v) || E.contains (v,u)
def near (u : Nat) : List Nat := (List.range 26).filter (adj u)
def cut (edges : List (Nat × Nat)) (mask : Nat) : Nat := (edges.filter fun e => mask.testBit e.1 != mask.testBit e.2).length

theorem example_cubic : ∀ v : Fin 26, deg v.val=3 := by decide
theorem example_simple : E.Nodup ∧ E.all (fun e => e.1<e.2 && e.2<26)=true := by decide
theorem example_trianglefree : E.all (fun e => (near e.1).all (fun u => !(adj e.2 u)))=true := by decide
theorem example_caps : ∀ v : Fin 26, caps v.val=(if v.val<2 then 0 else 1) := by decide
theorem example_odd : ((List.range 26).filter col).length=13 := by decide

def A : List Nat := [8,9,10,11,12,13,14]
def B : List Nat := [15,16,17,18,19,20,21]
def boundary (S : List Nat) : List (Nat × Nat) := E.filter fun e => S.contains e.1 != S.contains e.2
def demand (S : List Nat) (cv : Bool) : Nat := (S.filter fun v => !(col v != cv)).length%2

theorem example_blocked_centers :
  boundary A=[(2,11),(3,8),(4,14)] ∧ boundary B=[(5,18),(6,15),(7,21)] ∧
  demand A (col 0)=0 ∧ demand B (col 1)=0 := by decide

-- Three pairwise edge-disjoint paths from 0 to each other vertex are
-- a compact certificate of the full graph's 3-edge-connectivity.
def pathEdges (p : List Nat) : List (Nat × Nat) := (p.zip (p.drop 1)).map fun e => (min e.1 e.2,max e.1 e.2)
def checkPath (v : Nat) (p : List Nat) : Bool :=
  p.head? == some 0 && p.getLast? == some v && (pathEdges p).all (fun e => E.contains e)
def checkPaths (q : Nat × List (List Nat)) : Bool :=
  q.2.length == 3 && q.2.all (checkPath q.1) && decide ((q.2.flatMap pathEdges).Nodup)
def pathCert : List (Nat × List (List Nat)) := [
  (1,[[0,2,22,6,1],[0,3,23,24,7,1],[0,4,25,5,1]]),
  (2,[[0,2],[0,3,23,22,2],[0,4,14,10,11,2]]),
  (3,[[0,2,22,23,3],[0,3],[0,4,14,10,9,8,3]]),
  (4,[[0,2,11,10,14,4],[0,3,23,24,25,4],[0,4]]),
  (5,[[0,2,22,6,1,5],[0,3,23,24,7,21,17,18,5],[0,4,25,5]]),
  (6,[[0,2,22,6],[0,3,23,24,7,21,17,16,15,6],[0,4,25,5,1,6]]),
  (7,[[0,2,22,6,1,7],[0,3,23,24,7],[0,4,25,5,18,17,21,7]]),
  (8,[[0,2,11,12,8],[0,3,8],[0,4,14,10,9,8]]),
  (9,[[0,2,11,10,9],[0,3,8,9],[0,4,14,13,9]]),
  (10,[[0,2,11,10],[0,3,8,9,10],[0,4,14,10]]),
  (11,[[0,2,11],[0,3,8,12,11],[0,4,14,10,11]]),
  (12,[[0,2,11,12],[0,3,8,12],[0,4,14,13,12]]),
  (13,[[0,2,11,12,13],[0,3,8,9,13],[0,4,14,13]]),
  (14,[[0,2,11,10,14],[0,3,8,9,13,14],[0,4,14]]),
  (15,[[0,2,22,6,15],[0,3,23,24,7,21,17,16,15],[0,4,25,5,18,19,15]]),
  (16,[[0,2,22,6,15,16],[0,3,23,24,7,21,20,16],[0,4,25,5,18,17,16]]),
  (17,[[0,2,22,6,15,16,17],[0,3,23,24,7,21,17],[0,4,25,5,18,17]]),
  (18,[[0,2,22,6,15,19,18],[0,3,23,24,7,21,17,18],[0,4,25,5,18]]),
  (19,[[0,2,22,6,15,19],[0,3,23,24,7,21,20,19],[0,4,25,5,18,19]]),
  (20,[[0,2,22,6,15,16,20],[0,3,23,24,7,21,20],[0,4,25,5,18,19,20]]),
  (21,[[0,2,22,6,15,16,20,21],[0,3,23,24,7,21],[0,4,25,5,18,17,21]]),
  (22,[[0,2,22],[0,3,23,22],[0,4,25,5,1,6,22]]),
  (23,[[0,2,22,23],[0,3,23],[0,4,25,24,23]]),
  (24,[[0,2,22,6,1,7,24],[0,3,23,24],[0,4,25,24]]),
  (25,[[0,2,22,6,1,5,25],[0,3,23,24,25],[0,4,25]])
]

theorem connectivity_paths : pathCert.map Prod.fst = (List.range 25).map (fun n => n+1) ∧ pathCert.all checkPaths = true := by decide

-- Exact three-flip witness, checked independently of the discovery solver.
def red : List (Nat × Nat) := [(0,2),(1,5),(1,7),(2,11),(2,22),(4,14),(4,25),(6,15),(8,12),(10,11),(11,12),(15,16),(17,18),(17,21),(20,21),(24,25)]
def rc (v : Nat) : Nat := (red.filter (inc v)).length

theorem red_subset : red.Nodup ∧ red.all (fun e => E.contains e)=true := by decide
theorem red_safe : E.all (fun e => safe (col e.1) (col e.2) (rc e.1) (rc e.2))=true := by decide
theorem red_flips : (List.range 26).filter (fun v => low (rc v) != col v)=[2,11,12] := by decide

#print axioms complement_safe
#print axioms cap_exact
#print axioms defect_high
#print axioms star_k1_impossible
#print axioms star_k0_forces_red_exterior
#print axioms star_k2_forces_blue_exterior
#print axioms star_targets
#print axioms no_crossing_threecuts
#print axioms distinct_boundary_endpoints
#print axioms leaf_ports
#print axioms example_cubic
#print axioms example_simple
#print axioms example_trianglefree
#print axioms example_caps
#print axioms example_odd
#print axioms example_blocked_centers
#print axioms connectivity_paths
#print axioms red_subset
#print axioms red_safe
#print axioms red_flips
end PaletteThinCubic21
