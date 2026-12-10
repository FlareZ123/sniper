import Gossip42

namespace Gossip42
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def s3_13 : Schedule (3*13) := [
  partner [(1,2),(3,4),(5,8),(6,7),(9,10),(11,14),(12,13),(15,16),(17,20),(18,19),(21,22),(23,26),(24,25),(27,28),(29,32),(30,31),(33,34),(35,38),(36,37)],
  partner [(0,1),(2,5),(3,6),(4,7),(8,11),(9,12),(10,13),(14,17),(15,18),(16,19),(20,23),(22,25),(24,27),(26,29),(28,31),(30,33),(32,35),(34,37),(36,38)],
  partner [(0,36),(1,4),(2,38),(5,8),(6,9),(7,10),(11,14),(12,15),(13,16),(18,20),(19,22),(21,24),(23,26),(25,28),(27,30),(29,32),(31,34),(33,35)],
  partner [(0,3),(1,37),(2,5),(4,7),(9,12),(10,11),(13,14),(15,17),(16,19),(18,21),(20,23),(22,25),(24,27),(26,29),(28,31),(30,32),(33,36),(35,38)],
  partner [(0,36),(1,4),(2,38),(3,6),(5,8),(7,10),(9,11),(12,14),(13,16),(15,18),(17,20),(19,22),(21,24),(23,26),(25,28),(27,30),(31,32),(33,35),(34,37)],
  partner [(0,3),(1,37),(2,5),(4,7),(6,9),(8,11),(10,13),(12,15),(14,17),(16,19),(20,23),(21,22),(24,27),(25,26),(28,29),(30,33),(31,34),(32,35),(36,38)],
  partner [(0,2),(1,4),(3,6),(7,10),(9,12),(11,14),(13,16),(15,18),(17,20),(19,22),(21,24),(23,26),(27,30),(28,31),(29,32),(33,36),(34,37),(35,38)],
  partner [(0,36),(1,37),(2,38),(3,5),(4,7),(6,9),(8,11),(10,13),(12,15),(14,17),(16,19),(18,21),(20,23),(24,27),(25,28),(26,29),(30,33),(31,34),(32,35)],
  partner [(0,3),(1,4),(2,5),(7,8),(9,12),(10,11),(13,14),(15,18),(16,17),(19,20),(21,24),(22,25),(23,26),(27,30),(28,29),(31,32),(33,36),(34,37),(35,38)]
]

theorem s3_13_valid : Valid (torusEdge 3 13) s3_13 := valid_of_check (by decide)
private theorem s3_13_c0 : ∀ v, v ∈ reach s3_13 (0 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c1 : ∀ v, v ∈ reach s3_13 (1 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c2 : ∀ v, v ∈ reach s3_13 (2 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c3 : ∀ v, v ∈ reach s3_13 (3 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c4 : ∀ v, v ∈ reach s3_13 (4 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c5 : ∀ v, v ∈ reach s3_13 (5 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c6 : ∀ v, v ∈ reach s3_13 (6 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c7 : ∀ v, v ∈ reach s3_13 (7 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c8 : ∀ v, v ∈ reach s3_13 (8 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c9 : ∀ v, v ∈ reach s3_13 (9 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c10 : ∀ v, v ∈ reach s3_13 (10 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c11 : ∀ v, v ∈ reach s3_13 (11 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c12 : ∀ v, v ∈ reach s3_13 (12 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c13 : ∀ v, v ∈ reach s3_13 (13 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c14 : ∀ v, v ∈ reach s3_13 (14 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c15 : ∀ v, v ∈ reach s3_13 (15 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c16 : ∀ v, v ∈ reach s3_13 (16 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c17 : ∀ v, v ∈ reach s3_13 (17 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c18 : ∀ v, v ∈ reach s3_13 (18 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c19 : ∀ v, v ∈ reach s3_13 (19 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c20 : ∀ v, v ∈ reach s3_13 (20 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c21 : ∀ v, v ∈ reach s3_13 (21 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c22 : ∀ v, v ∈ reach s3_13 (22 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c23 : ∀ v, v ∈ reach s3_13 (23 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c24 : ∀ v, v ∈ reach s3_13 (24 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c25 : ∀ v, v ∈ reach s3_13 (25 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c26 : ∀ v, v ∈ reach s3_13 (26 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c27 : ∀ v, v ∈ reach s3_13 (27 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c28 : ∀ v, v ∈ reach s3_13 (28 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c29 : ∀ v, v ∈ reach s3_13 (29 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c30 : ∀ v, v ∈ reach s3_13 (30 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c31 : ∀ v, v ∈ reach s3_13 (31 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c32 : ∀ v, v ∈ reach s3_13 (32 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c33 : ∀ v, v ∈ reach s3_13 (33 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c34 : ∀ v, v ∈ reach s3_13 (34 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c35 : ∀ v, v ∈ reach s3_13 (35 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c36 : ∀ v, v ∈ reach s3_13 (36 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c37 : ∀ v, v ∈ reach s3_13 (37 : Vertex 39) := source_of_check (by decide)
private theorem s3_13_c38 : ∀ v, v ∈ reach s3_13 (38 : Vertex 39) := source_of_check (by decide)
theorem s3_13_complete : Complete s3_13 := by
  intro u
  have H := u.isLt
  have hu : u.val=0 ∨ u.val=1 ∨ u.val=2 ∨ u.val=3 ∨ u.val=4 ∨ u.val=5 ∨ u.val=6 ∨ u.val=7 ∨ u.val=8 ∨ u.val=9 ∨ u.val=10 ∨ u.val=11 ∨ u.val=12 ∨ u.val=13 ∨ u.val=14 ∨ u.val=15 ∨ u.val=16 ∨ u.val=17 ∨ u.val=18 ∨ u.val=19 ∨ u.val=20 ∨ u.val=21 ∨ u.val=22 ∨ u.val=23 ∨ u.val=24 ∨ u.val=25 ∨ u.val=26 ∨ u.val=27 ∨ u.val=28 ∨ u.val=29 ∨ u.val=30 ∨ u.val=31 ∨ u.val=32 ∨ u.val=33 ∨ u.val=34 ∨ u.val=35 ∨ u.val=36 ∨ u.val=37 ∨ u.val=38 := by omega
  rcases hu with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · have he : u=(0 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c0
  · have he : u=(1 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c1
  · have he : u=(2 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c2
  · have he : u=(3 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c3
  · have he : u=(4 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c4
  · have he : u=(5 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c5
  · have he : u=(6 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c6
  · have he : u=(7 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c7
  · have he : u=(8 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c8
  · have he : u=(9 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c9
  · have he : u=(10 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c10
  · have he : u=(11 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c11
  · have he : u=(12 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c12
  · have he : u=(13 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c13
  · have he : u=(14 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c14
  · have he : u=(15 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c15
  · have he : u=(16 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c16
  · have he : u=(17 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c17
  · have he : u=(18 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c18
  · have he : u=(19 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c19
  · have he : u=(20 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c20
  · have he : u=(21 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c21
  · have he : u=(22 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c22
  · have he : u=(23 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c23
  · have he : u=(24 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c24
  · have he : u=(25 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c25
  · have he : u=(26 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c26
  · have he : u=(27 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c27
  · have he : u=(28 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c28
  · have he : u=(29 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c29
  · have he : u=(30 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c30
  · have he : u=(31 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c31
  · have he : u=(32 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c32
  · have he : u=(33 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c33
  · have he : u=(34 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c34
  · have he : u=(35 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c35
  · have he : u=(36 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c36
  · have he : u=(37 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c37
  · have he : u=(38 : Vertex 39) := Fin.ext h
    rw [he]
    exact s3_13_c38
theorem s3_13_exact : Exact 3 13 9 := by
  apply exact_of_witness (t:=9) s3_13_valid s3_13_complete rfl
  intro s hv hc
  exact odd_torus_lower 1 6 (by decide) (by decide) hv hc
#print axioms s3_13_exact

end Gossip42
