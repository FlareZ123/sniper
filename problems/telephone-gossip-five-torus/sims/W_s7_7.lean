import Gossip42

namespace Gossip42
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def s7_7 : Schedule (7*7) := [
  partner [(0,1),(2,3),(4,11),(5,6),(7,8),(9,10),(12,13),(14,15),(16,17),(19,20),(21,28),(22,29),(23,30),(24,31),(25,32),(26,33),(27,34),(35,42),(36,43),(37,38),(39,40),(41,48),(44,45),(46,47)],
  partner [(0,6),(1,8),(2,9),(3,45),(4,46),(5,47),(7,13),(10,17),(11,12),(14,20),(15,16),(18,19),(21,22),(23,24),(25,26),(28,29),(31,32),(33,34),(35,36),(37,44),(38,39),(40,41),(42,43)],
  partner [(0,7),(1,2),(3,4),(5,12),(6,13),(9,16),(10,11),(14,21),(15,22),(17,24),(18,25),(19,20),(26,27),(28,35),(29,36),(30,37),(31,38),(32,33),(34,41),(39,40),(42,48),(44,45),(46,47)],
  partner [(0,42),(1,43),(2,9),(3,10),(4,11),(5,6),(7,8),(12,13),(14,20),(15,16),(17,18),(19,26),(21,27),(22,23),(24,31),(25,32),(28,34),(29,30),(33,40),(35,41),(36,37),(38,45),(39,46),(47,48)],
  partner [(0,1),(2,3),(4,46),(5,47),(6,48),(7,13),(9,16),(10,17),(11,18),(12,19),(14,15),(20,27),(21,28),(22,29),(23,30),(24,25),(26,33),(31,32),(35,36),(37,44),(38,39),(40,41),(42,43)],
  partner [(0,6),(1,2),(4,11),(5,12),(7,14),(8,15),(9,10),(13,20),(16,17),(18,19),(21,22),(23,24),(25,26),(27,34),(28,29),(30,37),(31,38),(32,39),(33,40),(35,41),(36,43),(42,48),(44,45),(46,47)],
  partner [(0,7),(1,8),(2,9),(3,45),(4,5),(6,13),(11,12),(14,21),(15,22),(16,23),(17,24),(18,25),(19,26),(20,27),(28,34),(29,36),(30,31),(32,33),(35,42),(37,38),(39,46),(40,47),(41,48),(43,44)],
  partner [(0,42),(1,43),(2,44),(3,4),(5,6),(7,14),(8,15),(9,16),(10,11),(12,13),(17,18),(19,20),(22,23),(24,31),(25,32),(26,27),(28,35),(29,30),(33,40),(34,41),(36,37),(38,39),(45,46),(47,48)]
]

theorem s7_7_valid : Valid (torusEdge 7 7) s7_7 := valid_of_check (by decide)
private theorem s7_7_c0 : ∀ v, v ∈ reach s7_7 (0 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c1 : ∀ v, v ∈ reach s7_7 (1 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c2 : ∀ v, v ∈ reach s7_7 (2 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c3 : ∀ v, v ∈ reach s7_7 (3 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c4 : ∀ v, v ∈ reach s7_7 (4 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c5 : ∀ v, v ∈ reach s7_7 (5 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c6 : ∀ v, v ∈ reach s7_7 (6 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c7 : ∀ v, v ∈ reach s7_7 (7 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c8 : ∀ v, v ∈ reach s7_7 (8 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c9 : ∀ v, v ∈ reach s7_7 (9 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c10 : ∀ v, v ∈ reach s7_7 (10 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c11 : ∀ v, v ∈ reach s7_7 (11 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c12 : ∀ v, v ∈ reach s7_7 (12 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c13 : ∀ v, v ∈ reach s7_7 (13 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c14 : ∀ v, v ∈ reach s7_7 (14 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c15 : ∀ v, v ∈ reach s7_7 (15 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c16 : ∀ v, v ∈ reach s7_7 (16 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c17 : ∀ v, v ∈ reach s7_7 (17 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c18 : ∀ v, v ∈ reach s7_7 (18 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c19 : ∀ v, v ∈ reach s7_7 (19 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c20 : ∀ v, v ∈ reach s7_7 (20 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c21 : ∀ v, v ∈ reach s7_7 (21 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c22 : ∀ v, v ∈ reach s7_7 (22 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c23 : ∀ v, v ∈ reach s7_7 (23 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c24 : ∀ v, v ∈ reach s7_7 (24 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c25 : ∀ v, v ∈ reach s7_7 (25 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c26 : ∀ v, v ∈ reach s7_7 (26 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c27 : ∀ v, v ∈ reach s7_7 (27 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c28 : ∀ v, v ∈ reach s7_7 (28 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c29 : ∀ v, v ∈ reach s7_7 (29 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c30 : ∀ v, v ∈ reach s7_7 (30 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c31 : ∀ v, v ∈ reach s7_7 (31 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c32 : ∀ v, v ∈ reach s7_7 (32 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c33 : ∀ v, v ∈ reach s7_7 (33 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c34 : ∀ v, v ∈ reach s7_7 (34 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c35 : ∀ v, v ∈ reach s7_7 (35 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c36 : ∀ v, v ∈ reach s7_7 (36 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c37 : ∀ v, v ∈ reach s7_7 (37 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c38 : ∀ v, v ∈ reach s7_7 (38 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c39 : ∀ v, v ∈ reach s7_7 (39 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c40 : ∀ v, v ∈ reach s7_7 (40 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c41 : ∀ v, v ∈ reach s7_7 (41 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c42 : ∀ v, v ∈ reach s7_7 (42 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c43 : ∀ v, v ∈ reach s7_7 (43 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c44 : ∀ v, v ∈ reach s7_7 (44 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c45 : ∀ v, v ∈ reach s7_7 (45 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c46 : ∀ v, v ∈ reach s7_7 (46 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c47 : ∀ v, v ∈ reach s7_7 (47 : Vertex 49) := source_of_check (by decide)
private theorem s7_7_c48 : ∀ v, v ∈ reach s7_7 (48 : Vertex 49) := source_of_check (by decide)
theorem s7_7_complete : Complete s7_7 := by
  intro u
  have H := u.isLt
  have hu : u.val=0 ∨ u.val=1 ∨ u.val=2 ∨ u.val=3 ∨ u.val=4 ∨ u.val=5 ∨ u.val=6 ∨ u.val=7 ∨ u.val=8 ∨ u.val=9 ∨ u.val=10 ∨ u.val=11 ∨ u.val=12 ∨ u.val=13 ∨ u.val=14 ∨ u.val=15 ∨ u.val=16 ∨ u.val=17 ∨ u.val=18 ∨ u.val=19 ∨ u.val=20 ∨ u.val=21 ∨ u.val=22 ∨ u.val=23 ∨ u.val=24 ∨ u.val=25 ∨ u.val=26 ∨ u.val=27 ∨ u.val=28 ∨ u.val=29 ∨ u.val=30 ∨ u.val=31 ∨ u.val=32 ∨ u.val=33 ∨ u.val=34 ∨ u.val=35 ∨ u.val=36 ∨ u.val=37 ∨ u.val=38 ∨ u.val=39 ∨ u.val=40 ∨ u.val=41 ∨ u.val=42 ∨ u.val=43 ∨ u.val=44 ∨ u.val=45 ∨ u.val=46 ∨ u.val=47 ∨ u.val=48 := by omega
  rcases hu with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · have he : u=(0 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c0
  · have he : u=(1 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c1
  · have he : u=(2 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c2
  · have he : u=(3 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c3
  · have he : u=(4 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c4
  · have he : u=(5 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c5
  · have he : u=(6 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c6
  · have he : u=(7 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c7
  · have he : u=(8 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c8
  · have he : u=(9 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c9
  · have he : u=(10 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c10
  · have he : u=(11 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c11
  · have he : u=(12 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c12
  · have he : u=(13 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c13
  · have he : u=(14 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c14
  · have he : u=(15 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c15
  · have he : u=(16 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c16
  · have he : u=(17 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c17
  · have he : u=(18 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c18
  · have he : u=(19 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c19
  · have he : u=(20 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c20
  · have he : u=(21 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c21
  · have he : u=(22 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c22
  · have he : u=(23 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c23
  · have he : u=(24 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c24
  · have he : u=(25 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c25
  · have he : u=(26 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c26
  · have he : u=(27 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c27
  · have he : u=(28 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c28
  · have he : u=(29 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c29
  · have he : u=(30 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c30
  · have he : u=(31 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c31
  · have he : u=(32 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c32
  · have he : u=(33 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c33
  · have he : u=(34 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c34
  · have he : u=(35 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c35
  · have he : u=(36 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c36
  · have he : u=(37 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c37
  · have he : u=(38 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c38
  · have he : u=(39 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c39
  · have he : u=(40 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c40
  · have he : u=(41 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c41
  · have he : u=(42 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c42
  · have he : u=(43 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c43
  · have he : u=(44 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c44
  · have he : u=(45 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c45
  · have he : u=(46 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c46
  · have he : u=(47 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c47
  · have he : u=(48 : Vertex 49) := Fin.ext h
    rw [he]
    exact s7_7_c48
theorem s7_7_exact : Exact 7 7 8 := by
  apply exact_of_witness (t:=8) s7_7_valid s7_7_complete rfl
  intro s hv hc
  exact odd_torus_lower 3 3 (by decide) (by decide) hv hc
#print axioms s7_7_exact


end Gossip42
