import CapTenAgent24

namespace MinTetAgent24
open CapTenAgent24

def tets : List Face :=
  [[0,1,2,5],[0,1,2,6],[0,1,3,4],[0,1,3,6],[0,1,4,5],
   [0,2,3,4],[0,2,3,5],[0,2,4,6],[0,3,5,6],[0,4,5,6],
   [1,2,5,6],[1,3,4,6],[1,4,5,6],[2,3,4,6],[2,3,5,6]]

def tris : List Face :=
  [[0,1,2],[0,1,3],[0,1,4],[0,1,5],[0,1,6],
   [0,2,3],[0,2,4],[0,2,5],[0,2,6],[0,3,4],[0,3,5],[0,3,6],
   [0,4,5],[0,4,6],[0,5,6],[1,2,5],[1,2,6],[1,3,4],[1,3,6],
   [1,4,5],[1,4,6],[1,5,6],[2,3,4],[2,3,5],[2,3,6],
   [2,4,6],[2,5,6],[3,4,6],[3,5,6],[4,5,6]]

def es : List Face :=
  [[0,1],[0,2],[0,3],[0,4],[0,5],[0,6],[1,2],[1,3],[1,4],[1,5],[1,6],
   [2,3],[2,4],[2,5],[2,6],[3,4],[3,5],[3,6],[4,5],[4,6],[5,6]]

def z7 : List Int := tris.map (fun f =>
  if [[0,4,6],[0,1,4]].contains f then 1
  else if [[0,1,6],[1,4,6]].contains f then -1
  else 0)

def y7 : List Int := [1,-1,1,-1,-1,-1,1,-1,-1,1,1,1,-1,-1,1]

def w7 : List Int :=
  tris.map (fun f => if [[0,1,4],[0,1,5],[0,2,3],[0,2,5],[0,3,4]].contains f then 1 else 0)

theorem sizes : tets.length = 15 ∧ tris.length = 30 ∧ es.length = 21 := by decide

theorem closure :
    tets.Nodup ∧ tris.Nodup ∧ es.Nodup ∧
    tets.all (fun s => (facets s).all tris.contains) = true ∧
    tris.all (fun s => (facets s).all es.contains) = true := by decide

theorem degrees :
    (List.range 7).map (fun v => (tets.filter (fun t => t.contains v)).length) =
      [10,8,8,8,8,8,10] := by decide

theorem triangle_degrees :
    tris.all (fun f => (tets.filter (fun t => (facets t).contains f)).length == 2) = true := by decide

theorem cycle : bd tris z7 es = List.replicate 21 0 := by decide

theorem double_boundary : bd tets y7 tris = z7.map (fun c => 2*c) := by decide

def values : List Int := tets.map (fun t => dot w7 (col t tris))

theorem odd : dot w7 z7 % 2 = 1 := by decide

theorem even_values : values.all (fun x => x % 2 == 0) = true := by decide

theorem no_boundary (cs : List Int) : bd tets cs tris ≠ z7 := by
  intro h
  have he := dot_bd tets cs tris w7
  rw [h] at he
  have hh := even_dot_of_even_left values cs even_values
  change dot w7 z7 = dot values cs at he
  rw [← he, odd] at hh
  contradiction

#print axioms cycle
#print axioms double_boundary
#print axioms no_boundary

end MinTetAgent24
