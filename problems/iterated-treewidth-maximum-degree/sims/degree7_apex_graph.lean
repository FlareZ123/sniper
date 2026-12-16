import Std

def edges : List (Nat × Nat) := [
  (0,1),(0,2),(0,4),(0,10),(0,11),
  (1,3),(1,5),(1,8),(1,9),(1,12),
  (2,5),(2,6),(2,7),(2,10),
  (3,6),(3,7),(3,9),(3,10),
  (4,8),(4,9),(4,10),(4,11),
  (5,8),(5,9),(5,10),(5,12),
  (6,7),(6,9),(6,11),(6,12),
  (7,8),(7,11),(7,12),
  (8,11),(8,12),
  (10,12)
]

def adjacent (u v : Nat) : Bool :=
  edges.contains (u,v) || edges.contains (v,u)

def neighbours (u : Nat) : List Nat :=
  (List.range 13).filter (fun v => adjacent u v)

def nonneighboursOfApex : List Nat :=
  (List.range 12).filter (fun v => !(adjacent 12 v))

def baseDegree (u : Nat) : Nat :=
  ((List.range 12).filter (fun v => adjacent u v)).length

def baseDegrees : List Nat :=
  (List.range 12).map baseDegree

def degrees : List Nat :=
  (List.range 13).map (fun v => (neighbours v).length)

theorem apex_neighbours_exact : neighbours 12 = [1,5,6,7,8,10] := by decide

theorem apex_nonneighbours_exact : nonneighboursOfApex = [0,2,3,4,9,11] := by decide

theorem base_is_5_regular : baseDegrees = List.replicate 12 5 := by decide

theorem degrees_exact : degrees = [5,6,5,5,5,6,6,6,6,5,6,5,6] := by decide

theorem apex_degree_six : (neighbours 12).length = 6 := by decide

theorem apex_has_six_nonneighbours : nonneighboursOfApex.length = 6 := by decide

theorem graph_has_36_edges : edges.length = 36 := by decide
