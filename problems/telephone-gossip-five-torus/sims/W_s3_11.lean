import Gossip42

namespace Gossip42
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def s3_11 : Schedule (3*11) := [
  partner [(1,4),(2,32),(3,5),(6,7),(8,11),(9,10),(12,13),(14,17),(15,16),(18,19),(20,23),(21,22),(24,25),(26,29),(27,30),(28,31)],
  partner [(0,1),(2,5),(3,4),(6,9),(7,8),(10,13),(11,14),(12,15),(16,19),(17,20),(18,21),(22,25),(23,26),(27,28),(29,32),(30,31)],
  partner [(0,30),(1,4),(2,32),(3,6),(5,8),(7,10),(9,12),(13,16),(14,17),(15,18),(19,22),(20,23),(24,27),(25,28),(26,29)],
  partner [(0,3),(1,31),(2,5),(4,7),(6,9),(8,11),(10,13),(12,15),(16,19),(17,20),(21,24),(22,25),(23,26),(27,30),(29,32)],
  partner [(0,30),(1,4),(2,32),(3,6),(5,8),(7,10),(9,12),(11,14),(13,16),(15,17),(18,21),(19,22),(20,23),(24,27),(25,26),(28,31)],
  partner [(0,3),(1,31),(2,5),(4,7),(6,9),(8,11),(10,13),(12,15),(14,17),(16,19),(18,20),(21,24),(23,26),(25,28),(27,30),(29,32)],
  partner [(0,30),(2,32),(3,6),(4,5),(9,12),(10,11),(13,16),(15,18),(17,20),(21,23),(22,25),(24,27),(26,29),(28,31)],
  partner [(0,2),(1,4),(3,5),(6,8),(7,10),(9,11),(12,15),(13,14),(16,17),(18,21),(19,22),(20,23),(24,26),(25,28),(27,29),(30,32)]
]

theorem s3_11_valid : Valid (torusEdge 3 11) s3_11 := valid_of_check (by decide)
private theorem s3_11_c0 : ∀ v, v ∈ reach s3_11 (0 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c1 : ∀ v, v ∈ reach s3_11 (1 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c2 : ∀ v, v ∈ reach s3_11 (2 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c3 : ∀ v, v ∈ reach s3_11 (3 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c4 : ∀ v, v ∈ reach s3_11 (4 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c5 : ∀ v, v ∈ reach s3_11 (5 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c6 : ∀ v, v ∈ reach s3_11 (6 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c7 : ∀ v, v ∈ reach s3_11 (7 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c8 : ∀ v, v ∈ reach s3_11 (8 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c9 : ∀ v, v ∈ reach s3_11 (9 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c10 : ∀ v, v ∈ reach s3_11 (10 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c11 : ∀ v, v ∈ reach s3_11 (11 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c12 : ∀ v, v ∈ reach s3_11 (12 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c13 : ∀ v, v ∈ reach s3_11 (13 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c14 : ∀ v, v ∈ reach s3_11 (14 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c15 : ∀ v, v ∈ reach s3_11 (15 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c16 : ∀ v, v ∈ reach s3_11 (16 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c17 : ∀ v, v ∈ reach s3_11 (17 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c18 : ∀ v, v ∈ reach s3_11 (18 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c19 : ∀ v, v ∈ reach s3_11 (19 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c20 : ∀ v, v ∈ reach s3_11 (20 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c21 : ∀ v, v ∈ reach s3_11 (21 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c22 : ∀ v, v ∈ reach s3_11 (22 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c23 : ∀ v, v ∈ reach s3_11 (23 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c24 : ∀ v, v ∈ reach s3_11 (24 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c25 : ∀ v, v ∈ reach s3_11 (25 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c26 : ∀ v, v ∈ reach s3_11 (26 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c27 : ∀ v, v ∈ reach s3_11 (27 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c28 : ∀ v, v ∈ reach s3_11 (28 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c29 : ∀ v, v ∈ reach s3_11 (29 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c30 : ∀ v, v ∈ reach s3_11 (30 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c31 : ∀ v, v ∈ reach s3_11 (31 : Vertex 33) := source_of_check (by decide)
private theorem s3_11_c32 : ∀ v, v ∈ reach s3_11 (32 : Vertex 33) := source_of_check (by decide)
theorem s3_11_complete : Complete s3_11 := by
  intro u
  have H := u.isLt
  have hu : u.val=0 ∨ u.val=1 ∨ u.val=2 ∨ u.val=3 ∨ u.val=4 ∨ u.val=5 ∨ u.val=6 ∨ u.val=7 ∨ u.val=8 ∨ u.val=9 ∨ u.val=10 ∨ u.val=11 ∨ u.val=12 ∨ u.val=13 ∨ u.val=14 ∨ u.val=15 ∨ u.val=16 ∨ u.val=17 ∨ u.val=18 ∨ u.val=19 ∨ u.val=20 ∨ u.val=21 ∨ u.val=22 ∨ u.val=23 ∨ u.val=24 ∨ u.val=25 ∨ u.val=26 ∨ u.val=27 ∨ u.val=28 ∨ u.val=29 ∨ u.val=30 ∨ u.val=31 ∨ u.val=32 := by omega
  rcases hu with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · have he : u=(0 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c0
  · have he : u=(1 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c1
  · have he : u=(2 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c2
  · have he : u=(3 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c3
  · have he : u=(4 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c4
  · have he : u=(5 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c5
  · have he : u=(6 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c6
  · have he : u=(7 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c7
  · have he : u=(8 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c8
  · have he : u=(9 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c9
  · have he : u=(10 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c10
  · have he : u=(11 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c11
  · have he : u=(12 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c12
  · have he : u=(13 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c13
  · have he : u=(14 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c14
  · have he : u=(15 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c15
  · have he : u=(16 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c16
  · have he : u=(17 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c17
  · have he : u=(18 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c18
  · have he : u=(19 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c19
  · have he : u=(20 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c20
  · have he : u=(21 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c21
  · have he : u=(22 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c22
  · have he : u=(23 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c23
  · have he : u=(24 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c24
  · have he : u=(25 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c25
  · have he : u=(26 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c26
  · have he : u=(27 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c27
  · have he : u=(28 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c28
  · have he : u=(29 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c29
  · have he : u=(30 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c30
  · have he : u=(31 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c31
  · have he : u=(32 : Vertex 33) := Fin.ext h
    rw [he]
    exact s3_11_c32
theorem s3_11_exact : Exact 3 11 8 := by
  apply exact_of_witness (t:=8) s3_11_valid s3_11_complete rfl
  intro s hv hc
  exact odd_torus_lower 1 5 (by decide) (by decide) hv hc
#print axioms s3_11_exact

end Gossip42
