import Gossip42

namespace Gossip42
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def s5_9 : Schedule (5*9) := [
  partner [(1,6),(2,7),(3,43),(4,44),(5,9),(8,13),(10,14),(11,16),(12,17),(15,19),(18,23),(20,24),(21,22),(25,30),(26,27),(28,29),(31,36),(32,37),(33,38),(34,39),(35,40),(41,42)],
  partner [(0,40),(1,41),(2,42),(3,8),(4,9),(5,10),(6,7),(11,12),(13,14),(15,20),(16,21),(17,22),(18,19),(23,24),(25,26),(27,28),(29,34),(30,35),(32,33),(36,37),(38,43),(39,44)],
  partner [(0,5),(1,6),(2,7),(3,43),(4,44),(8,9),(10,15),(11,16),(12,17),(13,18),(14,19),(20,25),(21,26),(22,27),(23,28),(24,29),(31,32),(33,34),(35,40),(36,41),(37,42),(38,39)],
  partner [(0,40),(1,41),(2,42),(3,4),(5,10),(6,11),(7,12),(8,13),(9,14),(15,20),(16,21),(17,22),(18,23),(19,24),(25,30),(26,31),(27,32),(28,33),(29,34),(35,36),(37,38),(39,44)],
  partner [(0,4),(2,3),(5,6),(7,8),(10,15),(11,16),(12,17),(13,18),(14,19),(20,24),(21,26),(22,27),(23,28),(25,29),(30,35),(31,32),(33,38),(34,39),(36,37),(40,41),(43,44)],
  partner [(0,5),(1,2),(3,8),(6,7),(9,14),(11,12),(15,19),(16,21),(17,18),(20,25),(22,23),(27,28),(30,34),(31,36),(32,37),(35,40),(38,43),(39,44),(41,42)],
  partner [(0,40),(1,6),(3,43),(4,44),(5,9),(7,12),(8,13),(10,14),(15,16),(17,22),(18,19),(20,21),(23,24),(25,30),(26,31),(27,32),(28,29),(33,34),(35,39),(36,41),(37,38)],
  partner [(0,5),(1,41),(2,7),(3,4),(6,11),(8,9),(10,15),(12,17),(13,14),(18,23),(19,24),(20,25),(21,26),(22,27),(28,33),(29,34),(30,31),(32,37),(35,36),(38,39),(40,44),(42,43)]
]

theorem s5_9_valid : Valid (torusEdge 5 9) s5_9 := valid_of_check (by decide)
private theorem s5_9_c0 : ∀ v, v ∈ reach s5_9 (0 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c1 : ∀ v, v ∈ reach s5_9 (1 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c2 : ∀ v, v ∈ reach s5_9 (2 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c3 : ∀ v, v ∈ reach s5_9 (3 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c4 : ∀ v, v ∈ reach s5_9 (4 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c5 : ∀ v, v ∈ reach s5_9 (5 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c6 : ∀ v, v ∈ reach s5_9 (6 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c7 : ∀ v, v ∈ reach s5_9 (7 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c8 : ∀ v, v ∈ reach s5_9 (8 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c9 : ∀ v, v ∈ reach s5_9 (9 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c10 : ∀ v, v ∈ reach s5_9 (10 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c11 : ∀ v, v ∈ reach s5_9 (11 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c12 : ∀ v, v ∈ reach s5_9 (12 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c13 : ∀ v, v ∈ reach s5_9 (13 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c14 : ∀ v, v ∈ reach s5_9 (14 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c15 : ∀ v, v ∈ reach s5_9 (15 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c16 : ∀ v, v ∈ reach s5_9 (16 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c17 : ∀ v, v ∈ reach s5_9 (17 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c18 : ∀ v, v ∈ reach s5_9 (18 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c19 : ∀ v, v ∈ reach s5_9 (19 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c20 : ∀ v, v ∈ reach s5_9 (20 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c21 : ∀ v, v ∈ reach s5_9 (21 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c22 : ∀ v, v ∈ reach s5_9 (22 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c23 : ∀ v, v ∈ reach s5_9 (23 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c24 : ∀ v, v ∈ reach s5_9 (24 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c25 : ∀ v, v ∈ reach s5_9 (25 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c26 : ∀ v, v ∈ reach s5_9 (26 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c27 : ∀ v, v ∈ reach s5_9 (27 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c28 : ∀ v, v ∈ reach s5_9 (28 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c29 : ∀ v, v ∈ reach s5_9 (29 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c30 : ∀ v, v ∈ reach s5_9 (30 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c31 : ∀ v, v ∈ reach s5_9 (31 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c32 : ∀ v, v ∈ reach s5_9 (32 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c33 : ∀ v, v ∈ reach s5_9 (33 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c34 : ∀ v, v ∈ reach s5_9 (34 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c35 : ∀ v, v ∈ reach s5_9 (35 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c36 : ∀ v, v ∈ reach s5_9 (36 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c37 : ∀ v, v ∈ reach s5_9 (37 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c38 : ∀ v, v ∈ reach s5_9 (38 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c39 : ∀ v, v ∈ reach s5_9 (39 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c40 : ∀ v, v ∈ reach s5_9 (40 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c41 : ∀ v, v ∈ reach s5_9 (41 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c42 : ∀ v, v ∈ reach s5_9 (42 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c43 : ∀ v, v ∈ reach s5_9 (43 : Vertex 45) := source_of_check (by decide)
private theorem s5_9_c44 : ∀ v, v ∈ reach s5_9 (44 : Vertex 45) := source_of_check (by decide)
theorem s5_9_complete : Complete s5_9 := by
  intro u
  have H := u.isLt
  have hu : u.val=0 ∨ u.val=1 ∨ u.val=2 ∨ u.val=3 ∨ u.val=4 ∨ u.val=5 ∨ u.val=6 ∨ u.val=7 ∨ u.val=8 ∨ u.val=9 ∨ u.val=10 ∨ u.val=11 ∨ u.val=12 ∨ u.val=13 ∨ u.val=14 ∨ u.val=15 ∨ u.val=16 ∨ u.val=17 ∨ u.val=18 ∨ u.val=19 ∨ u.val=20 ∨ u.val=21 ∨ u.val=22 ∨ u.val=23 ∨ u.val=24 ∨ u.val=25 ∨ u.val=26 ∨ u.val=27 ∨ u.val=28 ∨ u.val=29 ∨ u.val=30 ∨ u.val=31 ∨ u.val=32 ∨ u.val=33 ∨ u.val=34 ∨ u.val=35 ∨ u.val=36 ∨ u.val=37 ∨ u.val=38 ∨ u.val=39 ∨ u.val=40 ∨ u.val=41 ∨ u.val=42 ∨ u.val=43 ∨ u.val=44 := by omega
  rcases hu with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · have he : u=(0 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c0
  · have he : u=(1 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c1
  · have he : u=(2 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c2
  · have he : u=(3 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c3
  · have he : u=(4 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c4
  · have he : u=(5 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c5
  · have he : u=(6 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c6
  · have he : u=(7 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c7
  · have he : u=(8 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c8
  · have he : u=(9 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c9
  · have he : u=(10 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c10
  · have he : u=(11 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c11
  · have he : u=(12 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c12
  · have he : u=(13 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c13
  · have he : u=(14 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c14
  · have he : u=(15 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c15
  · have he : u=(16 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c16
  · have he : u=(17 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c17
  · have he : u=(18 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c18
  · have he : u=(19 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c19
  · have he : u=(20 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c20
  · have he : u=(21 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c21
  · have he : u=(22 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c22
  · have he : u=(23 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c23
  · have he : u=(24 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c24
  · have he : u=(25 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c25
  · have he : u=(26 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c26
  · have he : u=(27 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c27
  · have he : u=(28 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c28
  · have he : u=(29 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c29
  · have he : u=(30 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c30
  · have he : u=(31 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c31
  · have he : u=(32 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c32
  · have he : u=(33 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c33
  · have he : u=(34 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c34
  · have he : u=(35 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c35
  · have he : u=(36 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c36
  · have he : u=(37 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c37
  · have he : u=(38 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c38
  · have he : u=(39 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c39
  · have he : u=(40 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c40
  · have he : u=(41 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c41
  · have he : u=(42 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c42
  · have he : u=(43 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c43
  · have he : u=(44 : Vertex 45) := Fin.ext h
    rw [he]
    exact s5_9_c44
theorem s5_9_exact : Exact 5 9 8 := by
  apply exact_of_witness (t:=8) s5_9_valid s5_9_complete rfl
  intro s hv hc
  exact odd_torus_lower 2 4 (by decide) (by decide) hv hc
#print axioms s5_9_exact

end Gossip42
