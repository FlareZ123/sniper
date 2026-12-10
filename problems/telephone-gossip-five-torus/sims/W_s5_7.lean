import Gossip42

namespace Gossip42
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def s5_7 : Schedule (5*7) := [
  partner [(1,2),(3,4),(5,6),(7,8),(9,14),(10,11),(12,13),(15,16),(17,18),(19,24),(20,21),(22,23),(25,26),(27,28),(29,34),(30,31),(32,33)],
  partner [(0,1),(3,8),(4,9),(5,10),(6,11),(7,12),(13,18),(14,19),(15,20),(16,21),(17,22),(23,28),(24,29),(25,30),(26,27),(31,32),(33,34)],
  partner [(0,30),(1,2),(3,33),(4,34),(5,9),(6,7),(8,13),(10,15),(11,12),(16,17),(18,23),(19,24),(20,25),(21,22),(26,31),(27,32),(28,29)],
  partner [(0,4),(1,31),(2,7),(5,6),(8,9),(10,14),(11,16),(12,17),(13,18),(15,19),(21,26),(22,27),(23,24),(25,30),(28,33),(29,34)],
  partner [(0,5),(1,6),(2,32),(3,33),(4,9),(7,12),(10,11),(13,14),(16,21),(17,22),(18,23),(19,24),(20,25),(26,31),(28,29),(30,34)],
  partner [(0,1),(2,3),(4,34),(5,10),(6,11),(7,8),(9,14),(12,17),(13,18),(15,16),(20,24),(21,26),(22,23),(25,29),(27,32),(28,33),(30,31)],
  partner [(0,30),(1,6),(2,7),(3,8),(5,9),(10,15),(11,16),(12,13),(14,19),(17,18),(20,25),(21,22),(23,24),(26,31),(27,28),(29,34),(32,33)]
]

theorem s5_7_valid : Valid (torusEdge 5 7) s5_7 := valid_of_check (by decide)
private theorem s5_7_c0 : ∀ v, v ∈ reach s5_7 (0 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c1 : ∀ v, v ∈ reach s5_7 (1 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c2 : ∀ v, v ∈ reach s5_7 (2 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c3 : ∀ v, v ∈ reach s5_7 (3 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c4 : ∀ v, v ∈ reach s5_7 (4 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c5 : ∀ v, v ∈ reach s5_7 (5 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c6 : ∀ v, v ∈ reach s5_7 (6 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c7 : ∀ v, v ∈ reach s5_7 (7 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c8 : ∀ v, v ∈ reach s5_7 (8 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c9 : ∀ v, v ∈ reach s5_7 (9 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c10 : ∀ v, v ∈ reach s5_7 (10 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c11 : ∀ v, v ∈ reach s5_7 (11 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c12 : ∀ v, v ∈ reach s5_7 (12 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c13 : ∀ v, v ∈ reach s5_7 (13 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c14 : ∀ v, v ∈ reach s5_7 (14 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c15 : ∀ v, v ∈ reach s5_7 (15 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c16 : ∀ v, v ∈ reach s5_7 (16 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c17 : ∀ v, v ∈ reach s5_7 (17 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c18 : ∀ v, v ∈ reach s5_7 (18 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c19 : ∀ v, v ∈ reach s5_7 (19 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c20 : ∀ v, v ∈ reach s5_7 (20 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c21 : ∀ v, v ∈ reach s5_7 (21 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c22 : ∀ v, v ∈ reach s5_7 (22 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c23 : ∀ v, v ∈ reach s5_7 (23 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c24 : ∀ v, v ∈ reach s5_7 (24 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c25 : ∀ v, v ∈ reach s5_7 (25 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c26 : ∀ v, v ∈ reach s5_7 (26 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c27 : ∀ v, v ∈ reach s5_7 (27 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c28 : ∀ v, v ∈ reach s5_7 (28 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c29 : ∀ v, v ∈ reach s5_7 (29 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c30 : ∀ v, v ∈ reach s5_7 (30 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c31 : ∀ v, v ∈ reach s5_7 (31 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c32 : ∀ v, v ∈ reach s5_7 (32 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c33 : ∀ v, v ∈ reach s5_7 (33 : Vertex 35) := source_of_check (by decide)
private theorem s5_7_c34 : ∀ v, v ∈ reach s5_7 (34 : Vertex 35) := source_of_check (by decide)
theorem s5_7_complete : Complete s5_7 := by
  intro u
  have H := u.isLt
  have hu : u.val=0 ∨ u.val=1 ∨ u.val=2 ∨ u.val=3 ∨ u.val=4 ∨ u.val=5 ∨ u.val=6 ∨ u.val=7 ∨ u.val=8 ∨ u.val=9 ∨ u.val=10 ∨ u.val=11 ∨ u.val=12 ∨ u.val=13 ∨ u.val=14 ∨ u.val=15 ∨ u.val=16 ∨ u.val=17 ∨ u.val=18 ∨ u.val=19 ∨ u.val=20 ∨ u.val=21 ∨ u.val=22 ∨ u.val=23 ∨ u.val=24 ∨ u.val=25 ∨ u.val=26 ∨ u.val=27 ∨ u.val=28 ∨ u.val=29 ∨ u.val=30 ∨ u.val=31 ∨ u.val=32 ∨ u.val=33 ∨ u.val=34 := by omega
  rcases hu with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · have he : u=(0 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c0
  · have he : u=(1 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c1
  · have he : u=(2 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c2
  · have he : u=(3 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c3
  · have he : u=(4 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c4
  · have he : u=(5 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c5
  · have he : u=(6 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c6
  · have he : u=(7 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c7
  · have he : u=(8 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c8
  · have he : u=(9 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c9
  · have he : u=(10 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c10
  · have he : u=(11 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c11
  · have he : u=(12 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c12
  · have he : u=(13 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c13
  · have he : u=(14 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c14
  · have he : u=(15 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c15
  · have he : u=(16 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c16
  · have he : u=(17 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c17
  · have he : u=(18 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c18
  · have he : u=(19 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c19
  · have he : u=(20 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c20
  · have he : u=(21 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c21
  · have he : u=(22 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c22
  · have he : u=(23 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c23
  · have he : u=(24 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c24
  · have he : u=(25 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c25
  · have he : u=(26 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c26
  · have he : u=(27 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c27
  · have he : u=(28 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c28
  · have he : u=(29 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c29
  · have he : u=(30 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c30
  · have he : u=(31 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c31
  · have he : u=(32 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c32
  · have he : u=(33 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c33
  · have he : u=(34 : Vertex 35) := Fin.ext h
    rw [he]
    exact s5_7_c34
theorem s5_7_exact : Exact 5 7 7 := by
  apply exact_of_witness (t:=7) s5_7_valid s5_7_complete rfl
  intro s hv hc
  exact odd_torus_lower 2 3 (by decide) (by decide) hv hc
#print axioms s5_7_exact

end Gossip42
