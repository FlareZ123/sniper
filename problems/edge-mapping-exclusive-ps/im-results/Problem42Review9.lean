import Lean

namespace Problem42Review9
abbrev Edge := Nat × Nat
abbrev Rule := Edge × Edge

def pRules : List Rule := [
  ((0,1),(2,3)), ((0,2),(1,3)), ((0,3),(2,7)),
  ((1,2),(3,5)), ((1,3),(0,2)), ((2,3),(5,7)),
  ((2,5),(0,7)), ((3,7),(1,4)), ((4,5),(2,7)),
  ((4,6),(5,7)), ((4,7),(5,6)), ((5,6),(2,4)),
  ((5,7),(3,6)), ((6,7),(3,5))]

def sRules : List Rule := [
  ((0,1),(2,3)), ((0,2),(3,6)), ((0,3),(1,4)),
  ((0,4),(1,2)), ((1,2),(0,4)), ((1,3),(2,6)),
  ((1,4),(0,3)), ((2,3),(0,1)), ((2,6),(1,3)),
  ((3,6),(0,2)), ((5,6),(2,3)), ((5,7),(2,6))]

def triples : List (List Nat) := (List.range 8).flatMap fun a =>
  (List.range 8).flatMap fun b =>
    ((List.range 8).filter fun c => a < b && b < c).map fun c => [a,b,c]

def goodEdge (e : Edge) : Bool := e.1 < e.2 && e.2 < 8

def disjoint (e f : Edge) : Bool :=
  e.1 != f.1 && e.1 != f.2 && e.2 != f.1 && e.2 != f.2

def bad (T : List Nat) (r : Rule) : Bool :=
  T.contains r.1.1 && T.contains r.1.2 &&
  !T.contains r.2.1 && !T.contains r.2.2

def badCount (rs : List Rule) (T : List Nat) := (rs.filter (bad T)).length

def wellformed (rs : List Rule) : Bool :=
  (rs.map Prod.fst).eraseDups.length == rs.length &&
  rs.all (fun r => goodEdge r.1 && goodEdge r.2 && disjoint r.1 r.2)

def closedRules (rs : List Rule) : Bool := rs.all fun r => (rs.map Prod.fst).contains r.2

theorem triple_count : triples.length = 56 := by decide

theorem p_witness : pRules.length = 14 ∧ wellformed pRules = true ∧
    triples.all (fun T => badCount pRules T == 1) = true := by decide

theorem s_witness : sRules.length = 12 ∧ wellformed sRules = true ∧
    closedRules sRules = true ∧ triples.all (fun T => badCount sRules T ≤ 1) = true ∧
    (triples.filter (fun T => badCount sRules T == 1)).length = 48 := by decide

#print axioms triple_count
#print axioms p_witness
#print axioms s_witness
end Problem42Review9
